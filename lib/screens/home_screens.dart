import 'package:flutter/material.dart';




class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // User Icon
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.deepPurple,
                    child: const Text(
                      "S",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Welcome back,",
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                      Text(
                        "Mst. Sadia Siddika",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                  const Icon(Icons.notifications_none, size: 30),
                ],
              ),

              const SizedBox(height: 25),

              // Balance Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C4AF2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Total Balance",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        Text(
                          "\$8,945",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          ".32",
                          style: TextStyle(
                              color: Colors.white70,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Savings: \$5,500",
                            style:
                            TextStyle(color: Colors.white70, fontSize: 15)),
                        Text("Last 30 days: +\$300",
                            style:
                            TextStyle(color: Colors.white70, fontSize: 15)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  ActionButton(icon: Icons.swap_horiz, label: "Transfer"),
                  ActionButton(icon: Icons.receipt_long, label: "Pay Bills"),
                  ActionButton(icon: Icons.auto_graph, label: "Invest"),
                ],
              ),

              const SizedBox(height: 30),

              // Recent Transactions Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Recent Transactions",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(color: Colors.blue, fontSize: 15),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Transactions List
              const TransactionItem(
                icon: "🎬",
                title: "Netflix Subscription",
                subtitle: "Entertainment • Today",
                amount: "-\$19.99",
                isPositive: false,
              ),

              const TransactionItem(
                icon: "☕",
                title: "Coffee Shop",
                subtitle: "Food & Drink • Today",
                amount: "-\$4.50",
                isPositive: false,
              ),

              const TransactionItem(
                icon: "💰",
                title: "Salary Deposit",
                subtitle: "Income • Yesterday",
                amount: "+\$3500.00",
                isPositive: true,
              ),

              const TransactionItem(
                icon: "🛒",
                title: "Grocery Store",
                subtitle: "Shopping • Yesterday",
                amount: "-\$55.80",
                isPositive: false,
              ),

              const TransactionItem(
                icon: "📦",
                title: "Amazon Purchase",
                subtitle: "Shopping • 2 days ago",
                amount: "-\$120.45",
                isPositive: false,
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),


    );
  }
}

//--------------------------------------------
// Reusable Widgets
//--------------------------------------------

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xfff0f0f0),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: Colors.deepPurple),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

class TransactionItem extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final String amount;
  final bool isPositive;

  const TransactionItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 30)),
          const SizedBox(width: 12),

          // Title + Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                Text(subtitle,
                    style: const TextStyle(fontSize: 14, color: Colors.grey)),
              ],
            ),
          ),

          // Amount
          Text(
            amount,
            style: TextStyle(
              fontSize: 16,
              color: isPositive ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
