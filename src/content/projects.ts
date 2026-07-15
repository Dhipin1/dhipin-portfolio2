export type ProjectTag =
  | "RAG"
  | "LLM"
  | "Computer Vision"
  | "Machine Learning"
  | "Explainable AI"
  | "FastAPI";

export const projectTags: ProjectTag[] = [
  "RAG",
  "LLM",
  "Computer Vision",
  "Machine Learning",
  "Explainable AI",
  "FastAPI",
];

export const projects = [
  {
    title: "Intelligent Document Question-Answering Chatbot (RAG)",
    description:
      "Built a Retrieval-Augmented Generation (RAG) chatbot using a locally deployed LLM via Ollama, with FAISS and vector embeddings for semantic search. Included a FastAPI-based REST API for document indexing and low-latency question answering.",
    tech: ["Python", "Ollama", "FAISS", "LLM", "FastAPI"],
    tags: ["RAG", "LLM", "FastAPI"] as ProjectTag[],
    github: "https://github.com/Dhipin1/intelligent-doc-qa-rag-app",
  },
  {
    title: "Explainable Multi-Crop Disease Diagnosis",
    description:
      "Combined CNN models (MobileNet and DINOv3) with a locally deployed LLM and Retrieval-Augmented Generation for multi-crop disease diagnosis. Implemented Grad-CAM explainability for transparent predictions.",
    tech: ["Python", "CNN", "MobileNet", "DINOv3", "Ollama", "RAG", "Grad-CAM"],
    tags: ["Computer Vision", "RAG", "LLM", "Explainable AI"] as ProjectTag[],
    github: "https://github.com/Dhipin1/PhyllAi",
  },
  {
    title: "Customer Churn Prediction & Business Intelligence Platform",
    description:
      "Developed a CatBoost-based customer churn prediction model with SHAP explainability. Built a FastAPI-powered BI dashboard using Plotly for churn driver analysis and visualization.",
    tech: ["Python", "CatBoost", "SHAP", "FastAPI", "Plotly"],
    tags: ["Machine Learning", "Explainable AI", "FastAPI"] as ProjectTag[],
    github: "https://github.com/Dhipin1/customer-churn-bi-platform",
  },
  {
    title: "E-Commerce Fraud Detection using Machine Learning",
    description:
      "Built fraud detection classification models using Decision Tree and SVM with SMOTE to handle imbalanced datasets. Developed a Python Tkinter application for real-time fraud prediction.",
    tech: ["Python", "Scikit-learn", "Decision Tree", "SVM", "SMOTE", "Tkinter"],
    tags: ["Machine Learning"] as ProjectTag[],
    github: "https://github.com/Dhipin1/ecommerce-fraud-detection-gui",
  },
] as const;
