import 'package:flutter/material.dart';

import '../widgets/legal_document_view.dart';
import '../widgets/legal_section.dart';

class ReturnPolicy extends StatelessWidget {
  const ReturnPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalDocumentView(
      title: "Return & Exchange Policy",
      sections: <LegalSection>[
        LegalSection(
          title: "1. Overview",
          content: """
Lipika is a community-driven platform that helps individuals sell, swap, lend, and donate physical books.

Lipika does not currently sell books directly, process payments, or manage deliveries.

Transactions and exchanges are arranged independently between participating users.
""",
        ),
        LegalSection(
          title: "2. Returns and Refunds",
          content: """
Return and refund arrangements are determined directly between the buyer and seller.

Before completing a transaction, both parties should agree on the book's condition, price, delivery arrangements, and any applicable return terms.

Lipika does not currently issue refunds or guarantee that a seller will accept a return.

Nothing in this policy removes rights or remedies available under applicable law.
""",
        ),
        LegalSection(
          title: "3. Incorrect or Damaged Books",
          content: """
Sellers are responsible for describing their books accurately and disclosing known defects.

If a received book differs significantly from its listing, the buyer should contact the seller to discuss a suitable resolution.

Users should keep relevant photographs, descriptions, and communications when resolving disputes.

Any applicable legal rights remain unaffected.
""",
        ),
        LegalSection(
          title: "4. Book Exchanges and Swaps",
          content: """
Users who exchange books should agree on the books being exchanged, their conditions, and the method of delivery before completing the swap.

Once an exchange is completed, any reversal must be agreed upon by the participating users or required by applicable law.

Lipika does not independently guarantee the condition or return of exchanged books.
""",
        ),
        LegalSection(
          title: "5. Borrowed and Lent Books",
          content: """
For lending arrangements, the owner and borrower should agree on:

• The borrowing period.
• The expected return date.
• The condition of the book.
• Delivery and return arrangements.
• Responsibility for loss or damage.

Borrowers are expected to return books according to the agreed terms.

Any compensation or replacement arrangements should be handled between the parties, subject to applicable law.
""",
        ),
        LegalSection(
          title: "6. Donated Books",
          content: """
Books offered as donations are intended to be transferred without a purchase price.

Users should confirm the condition and transfer arrangements before accepting a donation.

Requests to reverse a completed donation should be discussed with the recipient, subject to applicable law.
""",
        ),
        LegalSection(
          title: "7. Delivery and Shipping",
          content: """
Lipika does not currently provide shipping or delivery services.

Users are responsible for agreeing on delivery methods, locations, charges, and other arrangements.

Any delivery-related issue should be addressed with the relevant participant or delivery provider.
""",
        ),
        LegalSection(
          title: "8. Disputes and Support",
          content: """
If a dispute arises, we encourage users to communicate respectfully and attempt to resolve the matter directly.

Users may report misleading listings, suspected fraud, or inappropriate conduct to Lipika.

We may review reports and take appropriate action concerning accounts or listings, but we do not guarantee a financial resolution.

For assistance, please contact us using the information below.
""",
        ),
        LegalSection(
          title: "9. Policy Updates",
          content: """
We may revise this policy as Lipika's features and services evolve.

The most recent version will be made available within the application.

Any mandatory consumer protections under applicable law continue to apply.
""",
        ),
      ],
    );
  }
}
