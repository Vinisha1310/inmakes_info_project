import 'package:flutter/material.dart';

class MockData {
  // Dashboard numbers (exact per screenshot description)
  static const salesClosedToday = 14;
  static const coldLeads = 2;
  static const paymentLinks = 14;
  static const partialPayment = 4;
  static const expectedSale = '₹1,10,000';
  static const actualSale = '₹80,000';
  static const pendingTarget = '₹1,10,000';
  static const performancePercent = 90;
  static const thisMonthSaleLabel = 'This month';
  static const thisMonthSaleMonth = 'March';
  static const thisMonthSaleAmount = '₹36,000';

  static const userGreeting = 'Hi Vinisha';

  static const notifications = [
    'New Lead - Vinisha',
    'New Lead - Varsha',
    'New Lead - Ram',
  ];

  static const leads = [
    {
      'name': 'Vinisha',
      'created': 'Created on 18-10-2021',
      'status': 'New Lead',
      'email': 'vinisha@gmail.com',
      'phone': '+91 6383109806',
      'date': '22.02.2022',
      'social': ['Facebook', 'Instagram'],
      'notes': [
        {
          'title': 'Note heading',
          'date': '18-Feb-2021',
          'content':
              'This is a note content for testing CRM application. This is a note content for testing CRM application.'
        }
      ],
      'statusHistory': [
        'Phone Switched Off',
        'Partial Payment',
      ]
    },
    {
      'name': 'Varsha',
      'created': '18-Feb-2021',
      'status': 'New Lead',
      'email': 'varshagmail.com',
      'phone': '+91 9442028300',
      'date': '22.02.2022',
      'social': ['Facebook', 'Instagram'],
      'notes': [],
      'statusHistory': ['Didn\'t Pickup'],
    },
  ];

  static const followUpEntries = [
    {
      'name': 'Ram',
      'product': 'Product details',
      'created': '15-10-2021',
      'email': 'ram80@gmail.com',
      'phone': '+91 9876543210',
      'address': 'House No 2006, Street Name, Town, 654321',
    },
    {
      'name': 'manoj',
      'product': 'Product details',
      'created': '15-10-2021',
      'email': 'manoj@gmail.com',
      'phone': '+91 745689000',
      'address': 'House No 2006, Street Name, Town, 654321',
    },
  ];
}

class StatusOptions {
  static const topStatuses = [
    'Phone Switched Off',
    'Didn\'t Pickup',
    'Success',
    'Option 4',
  ];

  static const paymentStatuses = [
    'Full Payment',
    'Partial Payment',
    'Offline Payment',
  ];

  static const paymentDescriptions = {
    'Partial Payment':
        'The remaining payment must be paid in 3 days. Failure in fulfilling the payment will result in the case of RTO/Claw.',
    'Offline Payment':
        'Payments that are made offline won\'t be updated and accounts verify them.',
  };
}
