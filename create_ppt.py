"""
ScholarBuddy Chatbot - PowerPoint Presentation Generator
Converts PROJECT_PRESENTATION_SLIDES.md content into a professional PPTX
"""

from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.enum.text import PP_ALIGN
from pptx.dml.color import RGBColor

# Create presentation object
prs = Presentation()
prs.slide_width = Inches(10)
prs.slide_height = Inches(7.5)

# Define color scheme
COLOR_DARK = RGBColor(31, 31, 31)  # Dark background
COLOR_ACCENT = RGBColor(106, 90, 205)  # Medium slate blue
COLOR_LIGHT = RGBColor(255, 255, 255)  # White
COLOR_HIGHLIGHT = RGBColor(147, 112, 219)  # Medium purple

def add_title_slide(title, subtitle):
    """Add a title slide"""
    slide = prs.slides.add_slide(prs.slide_layouts[6])  # Blank layout
    background = slide.background
    fill = background.fill
    fill.solid()
    fill.fore_color.rgb = COLOR_DARK
    
    # Add title
    title_box = slide.shapes.add_textbox(Inches(0.5), Inches(2.5), Inches(9), Inches(1.5))
    title_frame = title_box.text_frame
    title_frame.word_wrap = True
    title_p = title_frame.paragraphs[0]
    title_p.text = title
    title_p.font.size = Pt(54)
    title_p.font.bold = True
    title_p.font.color.rgb = COLOR_LIGHT
    title_p.alignment = PP_ALIGN.CENTER
    
    # Add subtitle
    subtitle_box = slide.shapes.add_textbox(Inches(0.5), Inches(4.2), Inches(9), Inches(2))
    subtitle_frame = subtitle_box.text_frame
    subtitle_frame.word_wrap = True
    subtitle_p = subtitle_frame.paragraphs[0]
    subtitle_p.text = subtitle
    subtitle_p.font.size = Pt(28)
    subtitle_p.font.color.rgb = COLOR_ACCENT
    subtitle_p.alignment = PP_ALIGN.CENTER
    
    return slide

def add_content_slide(title, content_points):
    """Add a content slide with bullet points"""
    slide = prs.slides.add_slide(prs.slide_layouts[6])  # Blank layout
    background = slide.background
    fill = background.fill
    fill.solid()
    fill.fore_color.rgb = COLOR_DARK
    
    # Add title bar
    title_shape = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(10), Inches(0.8))
    title_shape.fill.solid()
    title_shape.fill.fore_color.rgb = COLOR_ACCENT
    title_shape.line.color.rgb = COLOR_ACCENT
    
    # Add title text
    title_frame = title_shape.text_frame
    title_frame.clear()
    title_p = title_frame.paragraphs[0]
    title_p.text = title
    title_p.font.size = Pt(40)
    title_p.font.bold = True
    title_p.font.color.rgb = COLOR_LIGHT
    title_p.space_before = Pt(8)
    
    # Add content
    content_box = slide.shapes.add_textbox(Inches(0.5), Inches(1.2), Inches(9), Inches(6))
    text_frame = content_box.text_frame
    text_frame.word_wrap = True
    
    for i, point in enumerate(content_points):
        if i == 0:
            p = text_frame.paragraphs[0]
        else:
            p = text_frame.add_paragraph()
        
        p.text = point
        p.font.size = Pt(18)
        p.font.color.rgb = COLOR_LIGHT
        p.level = 0
        p.space_before = Pt(6)
        p.space_after = Pt(6)
    
    return slide

def add_section_slide(section_title):
    """Add a section divider slide"""
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    background = slide.background
    fill = background.fill
    fill.solid()
    fill.fore_color.rgb = RGBColor(70, 70, 70)
    
    title_box = slide.shapes.add_textbox(Inches(0.5), Inches(3), Inches(9), Inches(1.5))
    title_frame = title_box.text_frame
    title_p = title_frame.paragraphs[0]
    title_p.text = section_title
    title_p.font.size = Pt(48)
    title_p.font.bold = True
    title_p.font.color.rgb = COLOR_ACCENT
    title_p.alignment = PP_ALIGN.CENTER
    
    return slide

# SLIDE 1: Title Slide
add_title_slide(
    "ScholarBuddy",
    "Intelligent College Chatbot\nAI-Powered Assistant for College Queries"
)

# SLIDE 2: Project Overview
add_content_slide("Project Overview & Objectives", [
    "✓ Accessibility: 24/7 instant responses to student queries",
    "✓ Information Management: Centralized repository of college information",
    "✓ Multi-language Support: Serve diverse student population",
    "✓ AI Integration: Leverage advanced AI for intelligent responses",
    "✓ User Experience: Clean, intuitive interface",
    "",
    "Problem Solved: Students struggle to find accurate college information quickly",
    "Solution: Intelligent chatbot with database + AI intelligence"
])

# SLIDE 3: System Architecture
add_content_slide("System Architecture", [
    "Frontend Layer: HTML/CSS/JavaScript responsive interface",
    "Backend Layer: Flask web framework for request handling",
    "Database Layer: SQLite for college information storage",
    "AI Layer: Google Gemini 2.0 Flash for intelligent responses",
    "Translation Layer: Google Translate for 100+ language support",
    "",
    "Key Components:",
    "• Main_Api.py (Flask server) • API.py (Helper functions)",
    "• college.db (Database) • Templates (HTML pages)"
])

# SLIDE 4: Technology Stack
add_content_slide("Technology Stack", [
    "Backend: Flask (Python 3.12), SQLite3, Google Gemini API",
    "Frontend: HTML5, CSS3, JavaScript, Font Awesome",
    "AI & Translation: Google Generative AI, Google Translate",
    "Development: Git, Python venv, VS Code",
    "",
    "Key Features:",
    "• Fast & lightweight framework (Flask)",
    "• Advanced AI model (Gemini 2.0 Flash)",
    "• Multi-language support (100+ languages)",
    "• Modern responsive design with animations"
])

# SLIDE 5: Key Features
add_content_slide("Key Features", [
    "1. Intelligent Query Processing",
    "   - Natural language understanding, context-aware responses",
    "",
    "2. Comprehensive Database",
    "   - 10 courses (BCA, BBA, B.Com, BA, BSW, MCA, MBA, etc.)",
    "   - Fee structures, policies, general information",
    "",
    "3. Multi-Language Support",
    "   - Automatic language detection & translation",
    "",
    "4. Dual Response System",
    "   - Database → AI (Gemini) → Web Search (fallback)",
    "",
    "5. Modern User Interface",
    "   - Gradient design, responsive, smooth animations"
])

# SLIDE 6: Database Structure
add_content_slide("Database Structure (college.db)", [
    "Table 1: COURSES",
    "  • 10 undergraduate & postgraduate programs",
    "  • BCA, BBA, B.Com, BA, BSW, MCA, MBA, MA, MSW, M.Com",
    "",
    "Table 2: COLLEGE_QUERIES",
    "  • FAQ with answers, linked to courses",
    "  • Examples: Fee structure, admission info, policies",
    "",
    "Table 3: ADDITIONAL_FEES",
    "  • Library, Lab, Sports, Exam, Hostel, Uniform fees",
    "",
    "Foreign Key Relationships:",
    "  • college_queries → courses (course_id)"
])

# SLIDE 7: API Endpoints
add_content_slide("API Endpoints & Functions", [
    "GET / → Home page (home.html)",
    "POST /chat → Chat processing (core functionality)",
    "  Input: { query, language }",
    "  Output: { response }",
    "",
    "GET /ui → Chatbot interface (ui.html)",
    "GET /about → About page",
    "GET /services → Services page",
    "",
    "Core Functions:",
    "  • get_answer_from_db() - Database search",
    "  • get_course_fees() - Course fee lookup",
    "  • get_course_info() - Course information",
    "  • preprocess_input() - Input sanitization"
])

# SLIDE 8: AI Integration
add_content_slide("AI Integration: Google Gemini", [
    "Model: Gemini 2.0 Flash (Latest Google AI)",
    "",
    "Configuration:",
    "  • Temperature: 0.7 (balanced creativity & accuracy)",
    "  • Top P: 0.9 (response diversity)",
    "  • Max Tokens: 500 (response length limit)",
    "",
    "Why Gemini?",
    "  ✓ Fast response generation (1-3 seconds)",
    "  ✓ Excellent context understanding",
    "  ✓ Cost-effective token usage",
    "  ✓ Multi-language capability",
    "",
    "Security: API key stored in environment variables"
])

# SLIDE 9: Multi-Language Support
add_content_slide("Multi-Language Support", [
    "Google Translate Integration:",
    "  • 100+ languages supported",
    "  • Automatic language detection",
    "  • Real-time translation workflow",
    "",
    "Translation Flow:",
    "  1. User Input (Any Language)",
    "  2. Detect & Translate to English",
    "  3. Process Query",
    "  4. Generate Response (English)",
    "  5. Translate to User's Language",
    "  6. Return Response",
    "",
    "Supported Languages:",
    "  English, Spanish, French, German, Hindi, Chinese, Japanese, Korean, etc."
])

# SLIDE 10: User Interface
add_content_slide("User Interface & Pages", [
    "Home Page (home.html)",
    "  - Welcome banner, navigation, call-to-action",
    "",
    "Chat Interface (ui.html)",
    "  - Real-time messages, language selector, clean layout",
    "",
    "About Page (about.html)",
    "  - College information, mission, vision",
    "",
    "Services Page (services.html)",
    "  - Facilities, academic services, infrastructure",
    "",
    "Design Philosophy:",
    "  ✓ Modern gradient theme (Blue-Purple-Dark)",
    "  ✓ Responsive for all devices",
    "  ✓ Smooth animations & transitions"
])

# SLIDE 11: Chat Flow
add_content_slide("Chat Flow & User Interaction", [
    "Step 1: User arrives and sees home page",
    "",
    "Step 2: Clicks 'Start Chat' → Opens chat interface",
    "",
    "Step 3: User types query in any language",
    "",
    "Step 4: Processing Flow",
    "  → Preprocess input",
    "  → Translate to English",
    "  → Query database",
    "  → If found: Translate & return",
    "  → If not: Call AI (Gemini)",
    "  → If AI fails: Web search",
    "",
    "Step 5: Response displayed in chat",
    "",
    "Step 6: User can ask follow-up questions or exit"
])

# SLIDE 12: Database Examples
add_content_slide("Database Query Examples", [
    "Example 1: Exact Match",
    "  Q: 'What is the fee structure for BCA?'",
    "  A: '₹50,000/semester + additional fees'",
    "",
    "Example 2: Course + Keyword Search",
    "  Q: 'BCA fees'",
    "  → Identifies course, searches for 'fee' keyword",
    "",
    "Course Fees (Semester):",
    "  BCA: ₹50,000 | BBA: ₹45,000 | B.Com: ₹40,000",
    "  BA: ₹25,000 | BSW: ₹30,000 | MCA: ₹60,000",
    "  MBA: ₹70,000 | MA: ₹25,000 | MSW: ₹30,000",
    "",
    "Additional Fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500"
])

# SLIDE 13: Technical Implementation
add_content_slide("Technical Implementation", [
    "Backend (Main_Api.py - 170+ lines):",
    "  • Flask routes & configuration",
    "  • Database connectivity",
    "  • AI model integration",
    "  • Translation pipeline",
    "",
    "Frontend (HTML/CSS/JavaScript - 2000+ lines):",
    "  • Semantic HTML5",
    "  • CSS3 Flexbox & Gradients",
    "  • Fetch API for AJAX requests",
    "  • DOM manipulation for chat display",
    "",
    "Database (SQLite3):",
    "  • 3 tables with relationships",
    "  • Parameterized queries (SQL injection safe)"
])

# SLIDE 14: Deployment & Setup
add_content_slide("Deployment & Environment Setup", [
    "Virtual Environment:",
    "  python -m venv .venv",
    "  .venv\\Scripts\\activate",
    "",
    "Install Dependencies:",
    "  pip install flask google-generativeai googletrans",
    "",
    "Set Environment Variable:",
    "  set API_KEY=your_google_api_key",
    "",
    "Initialize Database:",
    "  python Data_test.py",
    "",
    "Run Application:",
    "  python Main_Api.py",
    "  Open: http://localhost:5000",
    "",
    "Project Structure: Organized with Templates, instance, .venv"
])

# SLIDE 15: Security & Best Practices
add_content_slide("Security & Best Practices", [
    "✓ API Key Protection",
    "  - Environment variables (not hardcoded)",
    "  - Protected in .gitignore",
    "",
    "✓ Database Security",
    "  - Parameterized queries (SQL injection prevention)",
    "  - Input validation & preprocessing",
    "",
    "✓ Error Handling",
    "  - Try-catch blocks for API calls",
    "  - Graceful fallback mechanisms",
    "  - User-friendly error messages",
    "",
    "✓ Code Organization",
    "  - Modular function design",
    "  - Separation of concerns",
    "  - Clear naming conventions"
])

# SLIDE 16: Future Enhancements
add_content_slide("Future Enhancements & Scalability", [
    "Phase 1 (Current): ✓ Core chatbot functionality",
    "",
    "Phase 2: Mobile app, advanced analytics, voice input",
    "",
    "Phase 3: Machine learning, custom AI model training",
    "",
    "Phase 4: Microservices, cloud deployment, load balancing",
    "",
    "Proposed Features:",
    "  • User authentication & profiles",
    "  • Chat history persistence",
    "  • WhatsApp/Telegram integration",
    "  • Video tutorials",
    "  • Appointment booking system"
])

# SLIDE 17: Metrics & Statistics
add_content_slide("Project Metrics & Statistics", [
    "Database: 10 courses, 10+ FAQs, 7 fee types (~1 KB)",
    "Features: 5 API endpoints, 7 HTML pages, 100+ languages",
    "",
    "Performance:",
    "  • Average response: <2 seconds",
    "  • Database queries: <100ms",
    "  • AI generation: 1-3 seconds",
    "  • Translation: <500ms",
    "",
    "Code: 200+ Python lines, 2000+ frontend lines",
    "Accuracy: 95%+ for database queries",
    "",
    "Scalability: Can handle 1000+ concurrent users (with enhancement)"
])

# SLIDE 18: Testing & QA
add_content_slide("Testing & Quality Assurance", [
    "Unit Testing: Database connection, API functions, translation",
    "",
    "Integration Testing:",
    "  • End-to-end chat flow",
    "  • Database to AI integration",
    "  • Translation pipeline",
    "",
    "Performance Testing:",
    "  • Single query: 500ms - 2s",
    "  • Concurrent requests: No degradation",
    "  • Database stress test: <200ms",
    "",
    "Quality Metrics:",
    "  ✓ High code cleanliness",
    "  ✓ Comprehensive documentation",
    "  ✓ Robust error handling"
])

# SLIDE 19: Challenges & Solutions
add_content_slide("Challenges & Solutions", [
    "Challenge 1: Language Barrier",
    "  Solution: Google Translate API integration (100+ languages)",
    "",
    "Challenge 2: Query Accuracy",
    "  Solution: 3-tier system (Database → AI → Web Search)",
    "",
    "Challenge 3: API Key Security",
    "  Solution: Environment variable storage, .gitignore",
    "",
    "Challenge 4: Response Time",
    "  Solution: Optimized queries + efficient AI model selection",
    "",
    "Challenge 5: Scalability",
    "  Solution: Microservices architecture (future phase)"
])

# SLIDE 20: Conclusion & Impact
add_content_slide("Conclusion & Project Impact", [
    "ScholarBuddy Features:",
    "  ✓ Full-stack web application with AI integration",
    "  ✓ 24/7 student support",
    "  ✓ Multi-language accessibility",
    "  ✓ Intelligent fallback mechanisms",
    "",
    "Business Impact:",
    "  • Save 40+ hours/month staff time",
    "  • Improve student satisfaction",
    "  • Handle 1000+ concurrent students",
    "  • Cost-effective solution",
    "",
    "Status: ✓ COMPLETE & READY FOR DEPLOYMENT"
])

# SLIDE 21: Live Demo Examples
add_content_slide("Live Demo Examples", [
    "Example 1: Database Query",
    "  User: 'How much is the BCA fee?'",
    "  Bot: '₹50,000 per semester + additional fees'",
    "",
    "Example 2: AI Response",
    "  User: 'Tell me about MBA program'",
    "  Bot: [Uses Gemini AI] Detailed MBA information...",
    "",
    "Example 3: Multi-language",
    "  User: 'हॉस्टल सुविधा उपलब्ध है?' (Hindi)",
    "  Bot: 'हाँ, होस्टल की सुविधा उपलब्ध है।'",
    "",
    "Example 4: Exit",
    "  User: 'exit'",
    "  Bot: 'Thank You For Chatting With Me. Goodbye!'"
])

# SLIDE 22: Resources & Documentation
add_content_slide("Resources & Documentation", [
    "Repository: C:\\Users\\Priya\\OneDrive\\Desktop\\ChatBot\\ChatBot\\",
    "",
    "Main Files:",
    "  • Main_Api.py (170+ lines)",
    "  • API.py (90+ lines)",
    "  • Data_test.py (Database setup)",
    "  • Templates/ (7 HTML pages)",
    "",
    "External Resources:",
    "  • Flask Documentation",
    "  • Google Generative AI",
    "  • Google Translate API",
    "  • SQLite3 Documentation"
])

# SLIDE 23: Questions & Contact
add_content_slide("Questions & Contact", [
    "Key Takeaways:",
    "  ✓ Modern full-stack web application",
    "  ✓ AI-powered intelligent responses",
    "  ✓ Multi-language accessibility",
    "  ✓ Secure & maintainable code",
    "  ✓ Scalable for future growth",
    "",
    "Developer: Priya",
    "Status: Ready for Deployment",
    "",
    "Thank You For Your Attention!",
    "",
    "Making college information accessible to everyone, in every language, anytime, anywhere."
])

# Save presentation
output_path = "ScholarBuddy_Chatbot_Presentation.pptx"
prs.save(output_path)
print(f"✓ PowerPoint presentation created successfully!")
print(f"✓ Saved as: {output_path}")
print(f"✓ Total slides: {len(prs.slides)}")
print(f"\nPresentation Details:")
print(f"  - 23 main content slides")
print(f"  - Professional color scheme (Dark background with accent colors)")
print(f"  - All project information included")
print(f"  - Ready for customization in PowerPoint")
