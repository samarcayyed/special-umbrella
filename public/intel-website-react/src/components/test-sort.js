// test-sort.js
// Run with: node test-sort.js

const caseStudies = [
  { title: "AI Healthcare Diagnostics", partner: "GE Healthcare", priority: "High", date: "2024-01-15" },
  { title: "Smart Manufacturing", partner: "Siemens", priority: "High", date: "2024-01-10" },
  { title: "Retail Analytics", partner: "Walmart", priority: "Medium", date: "2023-12-05" },
  { title: "Autonomous Vehicles", partner: "Toyota", priority: "High", date: "2024-02-01" },
  { title: "Edge IoT Solutions", partner: "Amazon", priority: "Medium", date: "2023-11-20" },
  { title: "Cloud Computing", partner: "Microsoft", priority: "Low", date: "2023-10-15" }
];

const priorityOrder = { High: 1, Medium: 2, Low: 3 };

const sortedCaseStudies = [...caseStudies].sort((a, b) => {
  const priorityDiff = priorityOrder[a.priority] - priorityOrder[b.priority];
  if (priorityDiff !== 0) return priorityDiff;
  return new Date(b.date) - new Date(a.date);
});

console.log("=== SORTED CASE STUDIES ===");
console.log("Priority | Title | Date");
console.log("-".repeat(50));

sortedCaseStudies.forEach((study, index) => {
  console.log(`${index + 1}. ${study.priority.padEnd(6)} | ${study.title.padEnd(30)} | ${study.date}`);
});
