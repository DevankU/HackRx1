# LLM-Powered Intelligent Query-Retrieval System

A production-ready RAG (Retrieval-Augmented Generation) system designed for hackathons, capable of processing large documents and making contextual decisions for insurance, legal, HR, and compliance domains.

## Features

- **Multi-format Document Processing**: Supports PDFs, DOCX, and email documents
- **Advanced Embeddings**: Uses Pinecone for semantic search and FAISS for fallback
- **Multi-Agent Architecture**: LangGraph-powered intelligent document processing pipeline
- **Insurance-Specific Processing**: Specialized entity extraction and query enhancement
- **Ultra-Fast Performance**: Optimized with document caching and Pinecone vector store
- **Production Ready**: FastAPI with proper authentication, CORS, and error handling

## Tech Stack

- **Backend**: FastAPI with Uvicorn
- **LLM**: Groq with Llama3-8b-8192
- **Vector Database**: Pinecone (primary), FAISS (fallback)
- **Embeddings**: SentenceTransformers (all-MiniLM-L6-v2)
- **Document Processing**: PyPDF2, python-docx, email parsing
- **Multi-Agent System**: LangGraph with LangChain

## API Documentation

### Base URL
```
https://your-railway-app.railway.app
```

### Authentication
```
Authorization: Bearer dbbdb701cfc45d4041e22a03edbfc65753fe9d7b4b9ba1df4884e864f3bb934d
```

### Endpoints

#### POST /hackrx/run
Main query processing endpoint with Pinecone optimization.

**Request Body:**
```json
{
    "documents": "https://example.com/document.pdf",
    "questions": [
        "What is the grace period for premium payment?",
        "What is the waiting period for pre-existing diseases?"
    ]
}
```

**Response:**
```json
{
    "answers": [
        "A grace period of thirty days is provided...",
        "There is a waiting period of thirty-six (36) months..."
    ]
}
```

#### GET /health
Health check endpoint.

#### GET /metrics
System metrics and status (requires authentication).

## Environment Variables

Required environment variables:

```env
GROQ_API_KEY=your_groq_api_key
PINECONE_API_KEY=your_pinecone_api_key
LANGSMITH_API_KEY=your_langsmith_api_key (optional)
LANGSMITH_TRACING=true (optional)
LANGSMITH_PROJECT=your_project_name (optional)
PORT=8000
```

## Deployment

### Railway Deployment

1. Fork this repository
2. Connect your Railway account to GitHub
3. Create a new Railway project from this repository
4. Set the required environment variables in Railway dashboard
5. Deploy automatically

### Local Development

1. Clone the repository:
```bash
git clone <repository-url>
cd rag-system
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

3. Set up environment variables in `.env` file

4. Run the application:
```bash
python rag.py
```

The API will be available at `http://localhost:8000`

## System Architecture

```
Input Documents (PDF/DOCX/Email) 
    ↓
Document Processor Agent
    ↓
Query Analysis Agent
    ↓
Adaptive Retrieval Agent (Pinecone/FAISS)
    ↓
Insurance-Enhanced LLM Agent
    ↓
Structured JSON Response
```

## Performance Features

- **Document Caching**: Prevents re-processing of same documents
- **Adaptive Retrieval**: Dynamic similarity thresholds based on query type
- **Insurance Entity Extraction**: Specialized pattern matching for insurance terms
- **Concurrent Processing**: Optimized for handling multiple queries
- **Background Cleanup**: Automatic embedding cleanup to manage resources

## Sample Query

```bash
curl -X POST "https://your-app.railway.app/hackrx/run" \
     -H "Authorization: Bearer dbbdb701cfc45d4041e22a03edbfc65753fe9d7b4b9ba1df4884e864f3bb934d" \
     -H "Content-Type: application/json" \
     -d '{
       "documents": "https://example.com/policy.pdf",
       "questions": ["Does this policy cover knee surgery, and what are the conditions?"]
     }'
```

## License

MIT License - See LICENSE file for details.
