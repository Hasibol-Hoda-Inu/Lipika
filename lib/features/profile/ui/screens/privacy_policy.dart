import 'package:flutter/material.dart';

import '../widgets/legal_document_view.dart';
import '../widgets/legal_section.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalDocumentView(
      title: "Privacy Policy",
      sections: <LegalSection>[
        LegalSection(
          title: "1. Introduction",
          content: """
Welcome to Lipika, a community-driven book-sharing platform.

We respect your privacy and are committed to handling your personal information responsibly.

This Privacy Policy explains what information we collect, how we use it, and how we protect it when you use Lipika.
""",
        ),
        LegalSection(
          title: "2. Information We Collect",
          content: """
Account Information:
When you register or sign in, we collect information such as your email address, account identifier, and profile details you provide.

Google Sign-In:
If you use Google Sign-In, we may receive basic account information authorized by Google, such as your name, email address, and profile picture.

Book Information:
We collect information you provide about books, including titles, authors, categories, descriptions, conditions, prices, and photographs.

Technical Information:
Our service providers may process technical information, including device details, authentication logs, and error information, to operate and secure the service.
""",
        ),
        LegalSection(
          title: "3. How We Use Your Information",
          content: """
We use your information to:

• Create and manage your account.
• Maintain your personal book collection.
• Create and manage public book listings.
• Help users discover books for sale, swapping, lending, or donation.
• Review and moderate submitted listings.
• Prevent unauthorized access and misuse.
• Provide support and maintain application functionality.
""",
        ),
        LegalSection(
          title: "4. Private and Public Books",
          content: """
Private Bookshelf:
Books added only to your personal library are intended to be visible only to your authenticated account.

Public Listings:
Books submitted for selling, swapping, lending, or donation may become publicly visible after approval.

Public listings may display book titles, authors, descriptions, prices, conditions, and photographs.

Please avoid including sensitive personal information in public descriptions or images.
""",
        ),
        LegalSection(
          title: "5. Camera and Photo Access",
          content: """
Lipika may request permission to access your camera or photo library when you choose to add book photographs.

Selected photographs are used for your book collection or listings.

Photos associated with private books are stored with access restrictions. Photos belonging to approved public listings may be accessible to other users.
""",
        ),
        LegalSection(
          title: "6. Data Storage and Security",
          content: """
Lipika uses Supabase for authentication, database management, and file storage.

We use authentication and database access controls to protect private information and restrict unauthorized access.

Although we take reasonable security precautions, no online service can guarantee complete security.
""",
        ),
        LegalSection(
          title: "7. Information Sharing",
          content: """
Your information may be shared when:

• You choose to publish a book listing.
• Service providers process information necessary to operate Lipika.
• Disclosure is required by applicable law.
• Disclosure is reasonably necessary to investigate security incidents or misuse.

We do not sell users' personal information to advertisers or data brokers.
""",
        ),
        LegalSection(
          title: "8. Third-Party Services",
          content: """
Lipika uses third-party services, including Supabase and Google Sign-In.

These providers may process information according to their respective privacy policies.

Some information may be processed or stored outside Bangladesh.
""",
        ),
        LegalSection(
          title: "9. Data Retention and Deletion",
          content: """
We retain information while it is reasonably necessary to provide Lipika's services, maintain account functionality, and meet applicable legal requirements.

You may request access to, correction of, or deletion of your personal information by contacting us.

Deletion requests will be reviewed and processed subject to applicable legal and operational requirements.
""",
        ),
        LegalSection(
          title: "10. Children's Privacy",
          content: """
Lipika is not specifically designed for children.

Where parental or guardian consent is required by applicable law, that consent must be obtained.

If you believe a child has provided personal information without the necessary consent, please contact us.
""",
        ),
        LegalSection(
          title: "11. Changes to This Policy",
          content: """
We may update this Privacy Policy as our services, security practices, or legal requirements change.

The latest version will be available within Lipika, with the updated revision date.

For privacy questions or data-related requests, please contact us using the information below.
""",
        ),
      ],
    );
  }
}
