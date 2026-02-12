import React, { useMemo, useState } from 'react';
import { sortCaseStudies, sampleCaseStudies } from '../utils/sortUtils';
import './CaseStudies.css';

const CaseStudies = ({ studies = sampleCaseStudies, title = "Intel Partner Case Studies" }) => {
  const [expandedId, setExpandedId] = useState(null);
  
  // Memoize sorted data - only recalculates when studies change
  const sortedStudies = useMemo(() => {
    try {
      return sortCaseStudies(studies);
    } catch (error) {
      console.error('Error sorting case studies:', error);
      return studies;
    }
  }, [studies]);

  // Priority color mapping
  const priorityColors = {
    High: { bg: '#ff6b6b', text: 'white' },
    Medium: { bg: '#ffd93d', text: '#2c3e50' },
    Low: { bg: '#6bcf7f', text: 'white' }
  };

  const formatDate = (dateString) => {
    try {
      return new Date(dateString).toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'long',
        day: 'numeric'
      });
    } catch (error) {
      return dateString;
    }
  };

  return (
    <div className="case-studies-container">
      <div className="case-studies-header">
        <h2>{title}</h2>
        <p className="case-studies-subtitle">
          Real-world Intel technology implementations with our partners
        </p>
      </div>

      <div className="case-studies-grid">
        {sortedStudies.map((study) => (
          <div 
            key={study.id || study.title} 
            className={`case-study-card ${expandedId === study.id ? 'expanded' : ''}`}
            onClick={() => setExpandedId(expandedId === study.id ? null : study.id)}
          >
            <div className="card-header">
              <span 
                className="priority-badge"
                style={{
                  backgroundColor: priorityColors[study.priority]?.bg || '#95a5a6',
                  color: priorityColors[study.priority]?.text || 'white'
                }}
              >
                {study.priority} Priority
              </span>
              <span className="partner-badge">{study.partner}</span>
            </div>

            <div className="card-content">
              <h3>{study.title}</h3>
              <p className="description">{study.description}</p>
              
              <div className="meta-info">
                <span className="date">
                  📅 {formatDate(study.date)}
                </span>
                <span className="technology">⚡ Intel Powered</span>
              </div>

              <button 
                className="read-more-btn"
                onClick={(e) => {
                  e.stopPropagation();
                  window.location.href = `/case-studies/${study.id}`;
                }}
              >
                Read Case Study →
              </button>
            </div>
          </div>
        ))}
      </div>

      <div className="case-studies-footer">
        <p className="immutable-note">
          ⚡ Using modern <code>toSorted()</code> - immutable, stable sort guaranteed
        </p>
        <p className="location-badge">
          📍 Lahore, Pakistan | © {new Date().getFullYear()} Samar Hussain Syed
        </p>
      </div>
    </div>
  );
};

export default CaseStudies;
