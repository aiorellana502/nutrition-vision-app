# Agent Architectural Roadmap: Nutrition Vision App

## Context for AI Agents
You are operating within `Nutrition Vision App`. This document defines the strict architectural boundaries and required improvements for this project. **ALL AI AGENTS MUST ADHERE TO THESE PRINCIPLES BEFORE WRITING CODE.**

## 1. Backend (Django) Rules & Roadmap
**Path:** `backend/`

### 1.1 Strictly Enforce 'Skinny Views, Fat Services'
- **Rule:** AI Agents MUST NOT place business logic inside Django ViewSets, Views, Models, or Serializers.
- **Action Requirement:** Any new feature must be implemented in a `services.py` layer. Views should only handle request parsing/mapping and HTTP responses.
- **Goal:** True Hexagonal/Clean Architecture separation.

### 1.2 Query Optimization
- **Rule:** Prevent N+1 queries at all costs.
- **Action Requirement:** When returning lists or accessing related models, agents MUST strategically use `select_related` for ForeignKeys and `prefetch_related` for ManyToMany/Reverse relations.

## 2. AI Service (FastAPI) Rules & Roadmap
**Path:** `ai_service/`

### 2.1 Async Boundary for Compute-Bound Tasks
- **Rule:** The FastAPI main event loop must NEVER be blocked by heavy model inferences (PyTorch/TensorFlow).
- **Action Requirement:** The `pipeline` must offload to background processes or an asynchronous message broker (like Redis + Arq/Celery) when processing images. Endpoints should return an immediate acknowledgment (e.g., `task_id`) rather than waiting for the model.

### 2.2 Strict Routing Separation
- **Rule:** Maintain structural purity.
- **Action Requirement:** `routers/` MUST be used exclusively for API endpoints, `services/` for business logic, `schemas/` for Pydantic validation, and `pipeline/` for ML orchestration.

## 3. Mobile App (Flutter) Rules & Roadmap
**Path:** `mobile_app/`

### 3.1 State Management & Separation of Concerns
- **Rule:** NEVER execute direct HTTP calls from UI Widgets.
- **Action Requirement:** Agents must enforce the use of a unified State Management pattern (e.g., BLoC or Riverpod). The UI accesses Repositories, Repositories access the Network (Dio/HTTP) or Local storage.

### 3.2 Atomic Design Implementation
- **Rule:** Prevent UI code duplication.
- **Action Requirement:** Construct scalable UI components following Atomic Design principles (atoms, molecules, organisms) inside a core design system module.

## 4. Cross-Service Orchestration & CI/CD
- **Security & Testing:** Implement strict linting protocols, static security analysis (e.g., Bandit, pip-audit), and run automated tests (`pytest`, `flutter test`) in all CI branches. Code without passing tests must be flagged.
- **Inter-service Communication:** Establish asynchronous and decoupled webhooks/queues between Django and the FastAPI `ai_service` to avoid HTTP timeouts during lengthy ML inferences.
