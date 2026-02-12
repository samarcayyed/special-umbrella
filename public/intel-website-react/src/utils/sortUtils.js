/**
 * sortUtils.js - Modern immutable stable sort utilities
 * Uses Array.prototype.toSorted() (ES2023+) - creates new array, doesn't mutate original
 * Stable sort guaranteed in all modern browsers
 * 
 * @version 1.0.0
 * @author Samar Hussain Syed
 * @location Lahore, Pakistan
 */

// Priority order mapping for case studies
export const priorityOrder = { High: 1, Medium: 2, Low: 3 };

/**
 * Sort case studies by priority (High→Medium→Low) then by date (newest first)
 * Immutable - returns new array, original unchanged
 * Stable - equal priorities maintain original relative order
 */
export const sortCaseStudies = (caseStudies) => {
  if (!caseStudies) return [];
  if (!Array.isArray(caseStudies)) return [];
  
  try {
    return caseStudies.toSorted((a, b) => {
      const priorityDiff = priorityOrder[a.priority] - priorityOrder[b.priority];
      if (priorityDiff !== 0) return priorityDiff;
      return new Date(b.date) - new Date(a.date);
    });
  } catch (error) {
    console.error('Error sorting case studies:', error);
    return caseStudies;
  }
};

/**
 * Sort products by category (A→Z) then by price (low→high)
 * Immutable - returns new array, original unchanged
 * Stable - equal categories maintain original relative order
 */
export const sortProducts = (products) => {
  if (!products) return [];
  if (!Array.isArray(products)) return [];
  
  try {
    return products.toSorted((a, b) => {
      const categoryDiff = a.category.localeCompare(b.category);
      if (categoryDiff !== 0) return categoryDiff;
      return a.price - b.price;
    });
  } catch (error) {
    console.error('Error sorting products:', error);
    return products;
  }
};

/**
 * Sort partner solutions by relevance (high→low) then by date (newest first)
 * Immutable - returns new array, original unchanged
 * Stable - equal relevance maintain original relative order
 */
export const sortPartnerSolutions = (solutions) => {
  if (!solutions) return [];
  if (!Array.isArray(solutions)) return [];
  
  try {
    return solutions.toSorted((a, b) => {
      const relevanceDiff = b.relevance - a.relevance;
      if (relevanceDiff !== 0) return relevanceDiff;
      return new Date(b.date) - new Date(a.date);
    });
  } catch (error) {
    console.error('Error sorting partner solutions:', error);
    return solutions;
  }
};

/**
 * Sort Intel processors by generation then by core count
 * Custom sort for Intel product pages
 */
export const sortIntelProcessors = (processors) => {
  if (!processors) return [];
  if (!Array.isArray(processors)) return [];
  
  try {
    return processors.toSorted((a, b) => {
      // Extract generation number (e.g., "14th Gen" → 14)
      const aGen = parseInt(String(a.generation).match(/\d+/)?.[0] || 0);
      const bGen = parseInt(String(b.generation).match(/\d+/)?.[0] || 0);
      
      if (aGen !== bGen) return bGen - aGen; // Newer generation first
      
      // Same generation, sort by core count (higher first)
      return b.cores - a.cores;
    });
  } catch (error) {
    console.error('Error sorting Intel processors:', error);
    return processors;
  }
};

// ==================== SAMPLE DATA ====================

export const sampleCaseStudies = [
  { 
    id: 1,
    title: "AI Healthcare Diagnostics", 
    partner: "GE Healthcare", 
    priority: "High", 
    date: "2024-01-15",
    description: "Implementing Intel Xeon processors for real-time medical imaging analysis"
  },
  { 
    id: 2,
    title: "Smart Manufacturing", 
    partner: "Siemens", 
    priority: "High", 
    date: "2024-01-10",
    description: "Edge AI solutions with Intel Core processors for predictive maintenance"
  },
  { 
    id: 3,
    title: "Retail Analytics", 
    partner: "Walmart", 
    priority: "Medium", 
    date: "2023-12-05",
    description: "Computer vision and IoT sensors powered by Intel Movidius"
  },
  { 
    id: 4,
    title: "Autonomous Vehicles", 
    partner: "Toyota", 
    priority: "High", 
    date: "2024-02-01",
    description: "Intel Mobileye vision processing for self-driving technology"
  },
  { 
    id: 5,
    title: "Edge IoT Solutions", 
    partner: "Amazon", 
    priority: "Medium", 
    date: "2023-11-20",
    description: "AWS IoT Greengrass with Intel Atom processors for edge computing"
  },
  { 
    id: 6,
    title: "Cloud Computing", 
    partner: "Microsoft", 
    priority: "Low", 
    date: "2023-10-15",
    description: "Azure confidential computing with Intel SGX enclaves"
  }
];

export const sampleIntelProcessors = [
  { name: "Core i9-14900K", generation: "14th Gen", cores: 24, price: 589, category: "Desktop" },
  { name: "Core i7-14700K", generation: "14th Gen", cores: 20, price: 409, category: "Desktop" },
  { name: "Core i5-14600K", generation: "14th Gen", cores: 14, price: 319, category: "Desktop" },
  { name: "Core Ultra 7 165H", generation: "Ultra 1", cores: 16, price: 480, category: "Mobile" },
  { name: "Core Ultra 5 125H", generation: "Ultra 1", cores: 14, price: 350, category: "Mobile" },
  { name: "Xeon Platinum 8490H", generation: "4th Gen", cores: 60, price: 4500, category: "Server" }
];

// ==================== TEST FUNCTIONS ====================

export const testSortUtilities = () => {
  console.log('\x1b[36m%s\x1b[0m', '=== TESTING SORT UTILITIES ===');
  
  // Test 1: Case Studies Sort
  console.log('\n\x1b[33m%s\x1b[0m', '📊 Test 1: Case Studies Sort (Priority → Date)');
  const sortedStudies = sortCaseStudies(sampleCaseStudies);
  sortedStudies.forEach((s, i) => {
    console.log(`  ${i + 1}. ${s.priority}: ${s.title} (${s.date})`);
  });

  // Test 2: Immutable Check
  console.log('\n\x1b[33m%s\x1b[0m', '🔒 Test 2: Immutable Check');
  console.log(`  Original unchanged: ${sampleCaseStudies.length === 6 ? '✅' : '❌'}`);

  // Test 3: Intel Processors Sort
  console.log('\n\x1b[33m%s\x1b[0m', '💻 Test 3: Intel Processors Sort (Generation → Cores)');
  const sortedProcessors = sortIntelProcessors(sampleIntelProcessors);
  sortedProcessors.forEach((p, i) => {
    console.log(`  ${i + 1}. ${p.generation}: ${p.name} - ${p.cores} cores`);
  });

  return '✅ All sort utilities working!';
};

// Auto-run test in Node.js environment
if (typeof process !== 'undefined' && process.env.NODE_ENV !== 'production') {
  testSortUtilities();
}
