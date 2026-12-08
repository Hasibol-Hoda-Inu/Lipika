import 'package:flutter/material.dart';

import '../widgets/legal_document_view.dart';
import '../widgets/legal_section.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalDocumentView(
      title: "Terms & Conditions",
      sections: <LegalSection>[
        LegalSection(
          title: "1. Acceptance of Terms",
          content: """
Welcome to Lipika.

By accessing or using Lipika, you agree to these Terms & Conditions and our Privacy Policy.

If you do not agree with these terms, please discontinue using the application.

You must be legally permitted to use the service and enter into any transactions you arrange.
""",
        ),
        LegalSection(
          title: "2. About Lipika",
          content: """
Lipika is a community-driven platform for discovering, collecting, selling, swapping, lending, and donating physical books.

Users can maintain personal digital bookshelves and create listings for books they wish to share with others.

Lipika provides the platform but does not currently act as the buyer, seller, lender, or delivery provider in user-to-user transactions.
""",
        ),
        LegalSection(
          title: "3. Account Registration",
          content: """
Some features require an authenticated Lipika account.

You agree to provide accurate account information and keep your credentials secure.

You are responsible for activities performed through your account, except where responsibility is otherwise determined by applicable law.

Please notify us if you suspect unauthorized access.
""",
        ),
        LegalSection(
          title: "4. Book Listings",
          content: """
When creating a book listing, you agree to:

• Provide accurate book information.
• Describe the book's condition honestly.
• Disclose significant defects or missing pages.
• Use appropriate and relevant photographs.
• Provide accurate pricing and availability.
• Avoid fraudulent or misleading listings.

Lipika may review, reject, hide, or remove listings that violate these terms or applicable law.

Submitting a listing does not guarantee its approval or public visibility.
""",
        ),
        LegalSection(
          title: "5. Buying and Selling",
          content: """
Buyers and sellers are responsible for discussing and agreeing on prices, payment methods, delivery arrangements, and other transaction terms.

Lipika does not currently collect payments or process transactions between users.

Users should verify relevant details before making payments, sharing personal information, or arranging delivery.
""",
        ),
        LegalSection(
          title: "6. Swapping, Lending, and Donations",
          content: """
Users may arrange book swaps, temporary lending, or donations through Lipika.

Participants are responsible for agreeing on the condition, availability, transfer, and return requirements of books.

For borrowed books, both parties should clearly establish the expected return date and responsibilities for loss or damage.

Lipika does not guarantee that another user will complete an agreed exchange or return a borrowed book.
""",
        ),
        LegalSection(
          title: "7. User Conduct",
          content: """
You agree not to:

• Create fraudulent or misleading listings.
• Harass, threaten, or deceive other users.
• Upload illegal, offensive, or unauthorized content.
• Violate another person's intellectual property rights.
• Attempt to access another user's private information.
• Interfere with the application's security or operation.
• Use Lipika for unlawful activities.

Violations may result in listing removal, restricted access, or account suspension.
""",
        ),
        LegalSection(
          title: "8. User Content and Ownership",
          content: """
You remain responsible for the information, descriptions, photographs, and other materials you upload to Lipika.

You must have the necessary rights or permissions to upload that content.

By submitting content, you grant Lipika permission to store, process, and display it as necessary to operate the service, including displaying approved public listings.

This permission does not transfer ownership of your content to Lipika.
""",
        ),
        LegalSection(
          title: "9. Privacy and Data Protection",
          content: """
Your use of Lipika is also governed by our Privacy Policy.

We use authentication and access controls to help protect personal information and private book collections.

Users must respect the privacy of others and must not access, collect, or misuse information without authorization.
""",
        ),
        LegalSection(
          title: "10. Platform Availability",
          content: """
We aim to provide a reliable application, but we cannot guarantee uninterrupted access or error-free operation.

Features may be updated, temporarily unavailable, or discontinued as the service develops.

We may perform maintenance or make changes necessary for security and performance.
""",
        ),
        LegalSection(
          title: "11. Disputes and Responsibility",
          content: """
Transactions between users are arranged independently.

Lipika does not guarantee the accuracy of every listing, the quality of books, or the conduct of individual users.

Users are responsible for evaluating transaction risks and resolving disagreements with other participants.

To the extent permitted by applicable law, Lipika is not responsible for losses arising solely from independently arranged transactions between users.

Nothing in these terms excludes liability or rights that cannot legally be excluded.
""",
        ),
        LegalSection(
          title: "12. Account Restrictions",
          content: """
We may restrict access, suspend accounts, or remove content where reasonably necessary to address violations of these terms, suspected fraud, security threats, or legal requirements.

Users may contact us to raise concerns about account restrictions or request account deletion.

Requests will be reviewed in accordance with applicable requirements.
""",
        ),
        LegalSection(
          title: "13. Changes to These Terms",
          content: """
We may update these Terms & Conditions to reflect changes in Lipika's features, operations, or legal obligations.

The updated terms will be available within the application.

Where required, we will provide appropriate notice or obtain consent before changes take effect.
""",
        ),
        LegalSection(
          title: "14. Contact and Support",
          content: """
If you have questions about these terms, your account, or the Lipika platform, please contact us.

Our contact information is provided below.
""",
        ),
      ],
    );
  }
}
