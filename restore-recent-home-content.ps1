$practiceCards = @(
@('Real Estate Law','We handle property acquisitions, sales, leases, and related documentation, ensuring clients’ interests are protected throughout the transaction process.','house'),
@('Corporate & Commercial Law','We assist with company formation, regulatory compliance, business structuring, and general commercial advisory services.','employee'),
@('Contract Drafting & Review','We prepare and review contracts to safeguard our clients’ rights and minimise commercial risks.','lawyer'),
@('Arbitration & Dispute Resolution','We represent clients in arbitration proceedings under the Arbitration and Mediation Act and support mediation and other alternative dispute resolution processes.','scale'),
@('Litigation','We handle commercial and civil matters before the courts with a focus on effective case strategy and representation.','network'),
@('Company Incorporation & Secretarial Services','We manage company registration with the CAC and provide ongoing secretarial support, including annual returns and statutory filings.','university-graduate-hat'),
@('Debt Recovery','We assist clients in recovering outstanding debts through demand notices, negotiations, and legal action where necessary.','scale'),
@('Employment & Labour Law','We advise on employment contracts, workplace issues, and labour-related disputes.','employee'),
@('Family Law','We handle matrimonial matters, custody issues, divorce proceedings, and other family-related legal matters.','parents'),
@('Criminal Defense','We provide legal representation for individuals facing criminal charges, ensuring their rights are protected throughout the judicial process.','thief'),
@('Intellectual Property','We assist clients with the protection and enforcement of intellectual property rights, including trademarks, copyrights, and related matters.','lawyer'),
@('ICT Law','We advise on legal issues relating to information and communication technology, data protection, online transactions, and digital compliance.','network'),
@('General Legal Advisory','We provide practical legal guidance on a wide range of personal and business matters to support informed decision-making.','scale')
)

function PracticeBlock {
  $cards = ''
  foreach ($item in $practiceCards) {
    $cards += "                <div class=`"col-lg-4 col-md-6`">`r`n                    <article class=`"practice-card`">`r`n                        <div class=`"practice-card-icon`"><i class=`"fi flaticon-$($item[2])`" aria-hidden=`"true`"></i></div>`r`n                        <h3>$($item[0])</h3>`r`n                        <p>$($item[1])</p>`r`n                    </article>`r`n                </div>`r`n"
  }
  return "    <!-- practice-area start -->`r`n    <section class=`"practice-area practice-area2 practice-cards`" aria-labelledby=`"practice-heading`">`r`n        <div class=`"container`">`r`n            <div class=`"col-l2`">`r`n                <div class=`"section-title text-center`">`r`n                    <span>Areas of Practice</span>`r`n                    <h2 id=`"practice-heading`">How Can We Help You</h2>`r`n                </div>`r`n            </div>`r`n            <div class=`"row practice-card-row`">`r`n$cards            </div>`r`n        </div>`r`n    </section>`r`n    <!-- practice-area end -->"
}

foreach ($root in @('C:\Users\Admin\Desktop\barristar-live','C:\Users\Admin\Desktop\barristar-live\barristar-live')) {
 $practicePath = Join-Path $root 'practice.html'
 if (Test-Path $practicePath) {
  $text = [IO.File]::ReadAllText($practicePath)
  $footer = $text.IndexOf('<!-- .footer-area start -->')
  $bread = $text.IndexOf('    <!-- .breadcumb-area end -->')
  if ($bread -ge 0 -and $footer -ge 0) {
   $insert = $bread + '    <!-- .breadcumb-area end -->'.Length
   $text = $text.Remove($insert, $footer - $insert).Insert($insert, "`r`n" + (PracticeBlock))
   [IO.File]::WriteAllText($practicePath, $text)
  }
 }
}
