class PrivacyPolicyData {
  final String title;
  final String description;

  const PrivacyPolicyData({
    required this.title,
    required this.description,
  });
}

class PrivacyPolicyList {
  static const List<PrivacyPolicyData> items = [
    PrivacyPolicyData(
      title: '1. Information Collection',
      description:
          'The Task Manager App may collect limited information such as your name, email address, and preferences — strictly for the purpose of enhancing your task management experience. We do not collect sensitive personal information unnecessarily.',
    ),

    PrivacyPolicyData(
      title: '2. Local Storage',
      description:
          "Your tasks, subtasks, and user preferences are securely stored in our system or locally on your device (depending on platform settings). This data is used solely to support the app's features like scheduling, notifications, and user customization.",
    ),

    PrivacyPolicyData(
      title: '3. No Tracking',
      description:
          'We do not use third-party trackers or intrusive analytics tools to monitor your behavior. Any performance monitoring is strictly anonymized and used internally to improve the app experience.',
    ),

    PrivacyPolicyData(
      title: '4. Static Data Display',
      description:
          'If the app integrates with external tools (e.g., calendar, cloud storage), those services are governed by their own privacy policies. We do not control or assume responsibility for their data handling practices.',
    ),
    PrivacyPolicyData(
      title: '5. Third-Party Services',
      description: 'We implement industry-standard measures to ensure your information is protected from unauthorized access, alteration, or misuse. This includes encryption, secure servers, and routine maintenance.',
    ),
    PrivacyPolicyData(
      title: '6. Data Security',
      description: 'You retain full control over your account data. You can delete or export your tasks and personal information at any time through your profile settings (if applicable).',
    ),
    PrivacyPolicyData(
      title: '7. Policy Updates',
      description: 'This Privacy Policy may be updated periodically. Any changes will be clearly communicated within the app. Continued use after updates indicates your acceptance of the revised policy.',
    ),
  ];
}