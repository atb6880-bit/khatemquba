<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>خاتم قباء - منصة ذكية مدعومة بالذكاء الاصطناعي</title>
    <link href="https://fonts.googleapis.com/css2?family=IBM_Plex_Sans_Arabic:wght@300;400;500;600;700&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --primary: #0f172a;
            --secondary: #1e293b;
            --accent: #00d9ff;
            --accent-secondary: #6366f1;
            --accent-tertiary: #a78bfa;
            --text-primary: #f1f5f9;
            --text-secondary: #cbd5e1;
            --glass-bg: rgba(15, 23, 42, 0.7);
            --glass-border: rgba(0, 217, 255, 0.2);
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'IBM_Plex_Sans_Arabic', 'Inter', sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1a1f35 50%, #0f172a 100%);
            color: var(--text-primary);
            overflow-x: hidden;
            background-attachment: fixed;
        }

        /* ============ ANIMATIONS ============ */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes glow {
            0%, 100% {
                text-shadow: 0 0 20px rgba(0, 217, 255, 0.5);
            }
            50% {
                text-shadow: 0 0 40px rgba(0, 217, 255, 0.8);
            }
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0px);
            }
            50% {
                transform: translateY(-20px);
            }
        }

        @keyframes pulse-border {
            0%, 100% {
                border-color: rgba(0, 217, 255, 0.2);
                box-shadow: 0 0 10px rgba(0, 217, 255, 0.1);
            }
            50% {
                border-color: rgba(0, 217, 255, 0.6);
                box-shadow: 0 0 30px rgba(0, 217, 255, 0.3);
            }
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(60px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes slideInLeft {
            from {
                opacity: 0;
                transform: translateX(-60px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes orbit {
            0% {
                transform: rotate(0deg);
            }
            100% {
                transform: rotate(360deg);
            }
        }

        @keyframes shimmer {
            0% {
                background-position: -1000px 0;
            }
            100% {
                background-position: 1000px 0;
            }
        }

        /* ============ SCROLLBAR ============ */
        ::-webkit-scrollbar {
            width: 12px;
        }

        ::-webkit-scrollbar-track {
            background: var(--primary);
        }

        ::-webkit-scrollbar-thumb {
            background: var(--accent);
            border-radius: 6px;
            border: 3px solid var(--primary);
        }

        ::-webkit-scrollbar-thumb:hover {
            background: var(--accent-secondary);
        }

        /* ============ GLASS MORPHISM ============ */
        .glass {
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid var(--glass-border);
            border-radius: 16px;
        }

        .glass-sm {
            background: rgba(15, 23, 42, 0.5);
            backdrop-filter: blur(8px);
            border: 1px solid rgba(0, 217, 255, 0.15);
            border-radius: 12px;
        }

        /* ============ HEADER & NAVIGATION ============ */
        header {
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            background: linear-gradient(to bottom, rgba(15, 23, 42, 0.9), transparent);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(0, 217, 255, 0.1);
            animation: fadeInDown 0.8s ease-out;
        }

        .header-content {
            max-width: 1400px;
            margin: 0 auto;
            padding: 1.5rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            background: linear-gradient(135deg, var(--accent), var(--accent-secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: -0.5px;
            animation: glow 3s ease-in-out infinite;
        }

        nav ul {
            list-style: none;
            display: flex;
            gap: 2rem;
            align-items: center;
        }

        nav a {
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 0.95rem;
            font-weight: 500;
            transition: all 0.3s ease;
            position: relative;
        }

        nav a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            width: 0;
            height: 2px;
            background: var(--accent);
            transition: width 0.3s ease;
            right: 0;
        }

        nav a:hover {
            color: var(--accent);
        }

        nav a:hover::after {
            width: 100%;
        }

        /* ============ HERO SECTION ============ */
        .hero {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
            padding-top: 80px;
        }

        .hero::before {
            content: '';
            position: absolute;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(0, 217, 255, 0.15) 0%, transparent 70%);
            border-radius: 50%;
            top: 10%;
            right: 10%;
            animation: float 6s ease-in-out infinite;
        }

        .hero::after {
            content: '';
            position: absolute;
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(99, 102, 241, 0.1) 0%, transparent 70%);
            border-radius: 50%;
            bottom: 5%;
            left: 5%;
            animation: float 8s ease-in-out infinite;
        }

        .hero-content {
            position: relative;
            z-index: 10;
            text-align: center;
            max-width: 1000px;
            padding: 2rem;
            animation: fadeInUp 1s ease-out 0.2s both;
        }

        .hero h1 {
            font-size: clamp(2.5rem, 8vw, 5rem);
            font-weight: 700;
            margin-bottom: 1.5rem;
            background: linear-gradient(135deg, var(--accent) 0%, var(--accent-secondary) 50%, var(--accent-tertiary) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: -1px;
            line-height: 1.2;
        }

        .hero p {
            font-size: 1.3rem;
            color: var(--text-secondary);
            margin-bottom: 3rem;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.8;
            font-weight: 300;
        }

        .hero-buttons {
            display: flex;
            gap: 1.5rem;
            justify-content: center;
            flex-wrap: wrap;
            animation: fadeInUp 1s ease-out 0.4s both;
        }

        .btn {
            padding: 1rem 2.5rem;
            border: 2px solid transparent;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            position: relative;
            overflow: hidden;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--accent), var(--accent-secondary));
            color: var(--primary);
            border: 2px solid var(--accent);
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 20px 40px rgba(0, 217, 255, 0.3);
        }

        .btn-secondary {
            background: transparent;
            color: var(--accent);
            border: 2px solid var(--accent);
        }

        .btn-secondary:hover {
            background: var(--glass-bg);
            transform: translateY(-3px);
            box-shadow: 0 20px 40px rgba(0, 217, 255, 0.2);
        }

        .scroll-indicator {
            position: absolute;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);
            animation: float 2s ease-in-out infinite;
            opacity: 0.7;
        }

        .scroll-indicator::after {
            content: '';
            display: block;
            width: 2px;
            height: 30px;
            background: var(--accent);
            margin: 0 auto;
            animation: pulse-border 2s ease-in-out infinite;
        }

        /* ============ SECTIONS CONTAINER ============ */
        section {
            padding: 6rem 2rem;
            max-width: 1400px;
            margin: 0 auto;
        }

        .section-title {
            font-size: clamp(2rem, 5vw, 3.5rem);
            font-weight: 700;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, var(--accent), var(--accent-secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .section-subtitle {
            font-size: 1.1rem;
            color: var(--text-secondary);
            margin-bottom: 4rem;
            max-width: 700px;
            line-height: 1.8;
        }

        /* ============ CONCEPT SECTION ============ */
        .concept {
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.5) 0%, rgba(30, 41, 59, 0.5) 100%);
        }

        .concept-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2rem;
        }

        .concept-card {
            padding: 2.5rem;
            border-radius: 16px;
            position: relative;
            overflow: hidden;
            transition: all 0.3s ease;
            animation: fadeInUp 0.8s ease-out backwards;
        }

        .concept-card:nth-child(1) { animation-delay: 0.1s; }
        .concept-card:nth-child(2) { animation-delay: 0.2s; }
        .concept-card:nth-child(3) { animation-delay: 0.3s; }
        .concept-card:nth-child(4) { animation-delay: 0.4s; }
        .concept-card:nth-child(5) { animation-delay: 0.5s; }

        .concept-card {
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(0, 217, 255, 0.2);
        }

        .concept-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 1px;
            background: linear-gradient(90deg, transparent, var(--accent), transparent);
        }

        .concept-card:hover {
            transform: translateY(-10px);
            border-color: var(--accent);
            box-shadow: 0 20px 50px rgba(0, 217, 255, 0.15);
        }

        .concept-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, var(--accent), var(--accent-secondary));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin-bottom: 1.5rem;
            transition: all 0.3s ease;
        }

        .concept-card:hover .concept-icon {
            transform: scale(1.1) rotate(5deg);
        }

        .concept-card h3 {
            font-size: 1.3rem;
            margin-bottom: 1rem;
            color: var(--text-primary);
        }

        .concept-card p {
            color: var(--text-secondary);
            line-height: 1.8;
            font-size: 0.95rem;
        }

        /* ============ SERVICES SECTION ============ */
        .services {
            background: linear-gradient(135deg, rgba(26, 31, 53, 0.5) 0%, rgba(15, 23, 42, 0.5) 100%);
        }

        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 2.5rem;
        }

        .service-card {
            padding: 2rem;
            border-radius: 16px;
            position: relative;
            overflow: hidden;
            cursor: pointer;
            animation: fadeInUp 0.8s ease-out backwards;
            transition: all 0.4s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        .service-card:nth-child(1) { animation-delay: 0.1s; }
        .service-card:nth-child(2) { animation-delay: 0.2s; }
        .service-card:nth-child(3) { animation-delay: 0.3s; }
        .service-card:nth-child(4) { animation-delay: 0.4s; }
        .service-card:nth-child(5) { animation-delay: 0.5s; }
        .service-card:nth-child(6) { animation-delay: 0.6s; }
        .service-card:nth-child(7) { animation-delay: 0.7s; }
        .service-card:nth-child(8) { animation-delay: 0.8s; }
        .service-card:nth-child(9) { animation-delay: 0.9s; }

        .service-card {
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(0, 217, 255, 0.15);
        }

        .service-card::before {
            content: '';
            position: absolute;
            top: -100%;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(0, 217, 255, 0.1), transparent);
            transition: top 0.4s ease;
        }

        .service-card:hover::before {
            top: 0;
        }

        .service-card:hover {
            transform: translateY(-15px);
            border-color: var(--accent);
            box-shadow: 0 30px 60px rgba(0, 217, 255, 0.2);
        }

        .service-header {
            position: relative;
            z-index: 1;
            display: flex;
            align-items: flex-start;
            gap: 1.5rem;
            margin-bottom: 1.5rem;
        }

        .service-icon {
            width: 50px;
            height: 50px;
            min-width: 50px;
            background: linear-gradient(135deg, var(--accent), var(--accent-secondary));
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            transition: all 0.3s ease;
        }

        .service-card:hover .service-icon {
            transform: scale(1.15) rotate(-10deg);
            box-shadow: 0 0 30px rgba(0, 217, 255, 0.4);
        }

        .service-number {
            font-size: 0.8rem;
            color: var(--text-secondary);
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .service-card h3 {
            font-size: 1.2rem;
            margin-bottom: 0.8rem;
            color: var(--text-primary);
            position: relative;
            z-index: 1;
        }

        .service-card p {
            color: var(--text-secondary);
            font-size: 0.95rem;
            line-height: 1.7;
            position: relative;
            z-index: 1;
        }

        .service-arrow {
            position: absolute;
            bottom: 1.5rem;
            right: 1.5rem;
            font-size: 1.5rem;
            transition: all 0.3s ease;
            opacity: 0;
            transform: translateX(-10px) translateY(10px);
        }

        .service-card:hover .service-arrow {
            opacity: 1;
            transform: translateX(0) translateY(0);
        }

        /* ============ INTERACTIVE SIMULATION ============ */
        .simulation {
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.7) 0%, rgba(26, 31, 53, 0.7) 100%);
        }

        .simulation-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2.5rem;
        }

        .sim-widget {
            padding: 2.5rem;
            border-radius: 16px;
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(0, 217, 255, 0.15);
            animation: fadeInUp 0.8s ease-out backwards;
        }

        .sim-widget:nth-child(1) { animation-delay: 0.1s; }
        .sim-widget:nth-child(2) { animation-delay: 0.2s; }
        .sim-widget:nth-child(3) { animation-delay: 0.3s; }
        .sim-widget:nth-child(4) { animation-delay: 0.4s; }

        .sim-widget:hover {
            border-color: var(--accent);
            box-shadow: 0 0 30px rgba(0, 217, 255, 0.15);
        }

        .sim-header {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            color: var(--accent);
        }

        /* ============ OCCUPANCY WIDGET ============ */
        .occupancy-bars {
            display: grid;
            gap: 1rem;
        }

        .occupancy-item {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }

        .occupancy-label {
            font-size: 0.9rem;
            color: var(--text-secondary);
            display: flex;
            justify-content: space-between;
        }

        .occupancy-value {
            color: var(--accent);
            font-weight: 600;
        }

        .progress-bar {
            height: 8px;
            background: rgba(0, 217, 255, 0.1);
            border-radius: 4px;
            overflow: hidden;
            border: 1px solid rgba(0, 217, 255, 0.2);
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, var(--accent), var(--accent-secondary));
            border-radius: 4px;
            animation: shimmer 2s infinite;
            background-size: 1000px 100%;
        }

        /* ============ HEATMAP ============ */
        .heatmap-container {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 0.8rem;
            margin-top: 1rem;
        }

        .heatmap-cell {
            aspect-ratio: 1;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 1px solid rgba(0, 217, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.8rem;
            font-weight: 600;
            color: var(--text-primary);
        }

        .heatmap-cell:hover {
            transform: scale(1.1);
        }

        .heat-1 { background: rgba(0, 217, 255, 0.2); }
        .heat-2 { background: rgba(0, 217, 255, 0.4); }
        .heat-3 { background: rgba(0, 217, 255, 0.6); }
        .heat-4 { background: rgba(99, 102, 241, 0.6); }
        .heat-5 { background: rgba(167, 139, 250, 0.7); }

        /* ============ AI CHAT WIDGET ============ */
        .chat-widget {
            display: flex;
            flex-direction: column;
            gap: 1rem;
            max-height: 350px;
        }

        .chat-messages {
            flex: 1;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            gap: 1rem;
            padding-bottom: 1rem;
        }

        .chat-message {
            padding: 1rem;
            border-radius: 12px;
            font-size: 0.9rem;
            line-height: 1.5;
            animation: fadeInUp 0.4s ease-out;
            max-width: 85%;
        }

        .message-user {
            background: linear-gradient(135deg, var(--accent), var(--accent-secondary));
            color: var(--primary);
            align-self: flex-start;
            margin-left: auto;
            margin-right: 0;
        }

        .message-ai {
            background: rgba(0, 217, 255, 0.15);
            color: var(--text-secondary);
            border: 1px solid rgba(0, 217, 255, 0.2);
        }

        .chat-input {
            display: flex;
            gap: 0.8rem;
        }

        .chat-input input {
            flex: 1;
            padding: 0.8rem 1rem;
            background: rgba(0, 217, 255, 0.05);
            border: 1px solid rgba(0, 217, 255, 0.2);
            border-radius: 8px;
            color: var(--text-primary);
            font-family: inherit;
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .chat-input input:focus {
            outline: none;
            border-color: var(--accent);
            background: rgba(0, 217, 255, 0.1);
            box-shadow: 0 0 15px rgba(0, 217, 255, 0.2);
        }

        .chat-input button {
            padding: 0.8rem 1.5rem;
            background: var(--accent);
            color: var(--primary);
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .chat-input button:hover {
            background: var(--accent-secondary);
            transform: translateY(-2px);
        }

        /* ============ CAMERA DETECTION ============ */
        .camera-preview {
            width: 100%;
            height: 200px;
            background: linear-gradient(135deg, rgba(0, 217, 255, 0.1), rgba(99, 102, 241, 0.1));
            border-radius: 12px;
            border: 2px solid rgba(0, 217, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1rem;
            position: relative;
            overflow: hidden;
        }

        .camera-preview::before {
            content: '📷';
            font-size: 2rem;
        }

        .camera-preview.detected {
            background: linear-gradient(135deg, rgba(0, 217, 255, 0.2), rgba(99, 102, 241, 0.2));
            border-color: var(--accent);
            box-shadow: 0 0 20px rgba(0, 217, 255, 0.3);
        }

        .detection-result {
            background: rgba(0, 217, 255, 0.1);
            border: 1px solid rgba(0, 217, 255, 0.3);
            padding: 1rem;
            border-radius: 8px;
            font-size: 0.9rem;
            color: var(--text-secondary);
        }

        .detection-label {
            color: var(--accent);
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        /* ============ MODAL ============ */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.8);
            z-index: 2000;
            align-items: center;
            justify-content: center;
            backdrop-filter: blur(5px);
            animation: fadeInUp 0.3s ease-out;
        }

        .modal.active {
            display: flex;
        }

        .modal-content {
            background: var(--glass-bg);
            border: 1px solid rgba(0, 217, 255, 0.2);
            border-radius: 16px;
            padding: 2.5rem;
            max-width: 500px;
            width: 90%;
            animation: fadeInUp 0.4s ease-out;
        }

        .modal-header {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: var(--accent);
        }

        .modal-close {
            position: absolute;
            top: 1.5rem;
            right: 1.5rem;
            background: none;
            border: none;
            color: var(--text-secondary);
            font-size: 1.5rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .modal-close:hover {
            color: var(--accent);
            transform: rotate(90deg);
        }

        .emergency-form {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }

        .form-group label {
            color: var(--text-secondary);
            font-size: 0.95rem;
            font-weight: 500;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            padding: 0.8rem 1rem;
            background: rgba(0, 217, 255, 0.05);
            border: 1px solid rgba(0, 217, 255, 0.2);
            border-radius: 8px;
            color: var(--text-primary);
            font-family: inherit;
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: var(--accent);
            background: rgba(0, 217, 255, 0.1);
            box-shadow: 0 0 15px rgba(0, 217, 255, 0.2);
        }

        /* ============ INTERFACES SECTION ============ */
        .interfaces {
            background: linear-gradient(135deg, rgba(26, 31, 53, 0.5) 0%, rgba(15, 23, 42, 0.5) 100%);
        }

        .interfaces-gallery {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2.5rem;
        }

        .phone-mockup {
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
            border-radius: 40px;
            border: 12px solid #000;
            box-shadow: 0 0 50px rgba(0, 217, 255, 0.2);
            overflow: hidden;
            animation: fadeInUp 0.8s ease-out backwards;
        }

        .phone-mockup:nth-child(1) { animation-delay: 0.1s; }
        .phone-mockup:nth-child(2) { animation-delay: 0.2s; }
        .phone-mockup:nth-child(3) { animation-delay: 0.3s; }
        .phone-mockup:nth-child(4) { animation-delay: 0.4s; }

        .phone-mockup:hover {
            box-shadow: 0 0 70px rgba(0, 217, 255, 0.4);
            transform: translateY(-10px);
        }

        .phone-content {
            width: 100%;
            aspect-ratio: 9 / 19.5;
            background: linear-gradient(135deg, #0f172a 0%, #1a1f35 100%);
            display: flex;
            flex-direction: column;
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
        }

        .phone-header {
            height: 40px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 20px;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.75rem;
            color: var(--text-secondary);
            border: 1px solid rgba(0, 217, 255, 0.1);
        }

        .phone-screen {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 1rem;
            overflow-y: auto;
        }

        .phone-screen::-webkit-scrollbar {
            width: 4px;
        }

        .phone-screen::-webkit-scrollbar-thumb {
            background: var(--accent);
            border-radius: 2px;
        }

        .phone-item {
            padding: 1rem;
            background: rgba(0, 217, 255, 0.08);
            border: 1px solid rgba(0, 217, 255, 0.2);
            border-radius: 10px;
            font-size: 0.8rem;
            color: var(--text-secondary);
            animation: fadeInUp 0.6s ease-out;
        }

        .phone-item-title {
            color: var(--accent);
            font-weight: 600;
            margin-bottom: 0.3rem;
        }

        .phone-label {
            font-size: 0.8rem;
            color: var(--accent-secondary);
            font-weight: 600;
            margin-top: 1rem;
            text-align: center;
        }

        /* ============ IMPACT SECTION ============ */
        .impact {
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.7) 0%, rgba(26, 31, 53, 0.7) 100%);
        }

        .impact-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2.5rem;
        }

        .impact-card {
            padding: 2.5rem;
            border-radius: 16px;
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(0, 217, 255, 0.15);
            animation: fadeInUp 0.8s ease-out backwards;
            position: relative;
            overflow: hidden;
        }

        .impact-card:nth-child(1) { animation-delay: 0.1s; }
        .impact-card:nth-child(2) { animation-delay: 0.2s; }
        .impact-card:nth-child(3) { animation-delay: 0.3s; }
        .impact-card:nth-child(4) { animation-delay: 0.4s; }
        .impact-card:nth-child(5) { animation-delay: 0.5s; }

        .impact-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0, 217, 255, 0.1), transparent);
            transition: left 0.5s ease;
        }

        .impact-card:hover::before {
            left: 100%;
        }

        .impact-card:hover {
            transform: translateY(-10px);
            border-color: var(--accent);
            box-shadow: 0 20px 50px rgba(0, 217, 255, 0.15);
        }

        .impact-number {
            font-size: clamp(2rem, 5vw, 3rem);
            font-weight: 700;
            background: linear-gradient(135deg, var(--accent), var(--accent-secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.5rem;
        }

        .impact-card h3 {
            font-size: 1.2rem;
            margin-bottom: 1rem;
            color: var(--text-primary);
        }

        .impact-card p {
            color: var(--text-secondary);
            line-height: 1.8;
            font-size: 0.95rem;
            position: relative;
            z-index: 1;
        }

        /* ============ MAP SECTION ============ */
        .map-section {
            background: linear-gradient(135deg, rgba(26, 31, 53, 0.5) 0%, rgba(15, 23, 42, 0.5) 100%);
        }

        .map-container {
            padding: 3rem;
            border-radius: 16px;
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(0, 217, 255, 0.15);
            animation: fadeInUp 0.8s ease-out;
        }

        .map-placeholder {
            width: 100%;
            height: 400px;
            background: linear-gradient(135deg, rgba(0, 217, 255, 0.08) 0%, rgba(99, 102, 241, 0.08) 100%);
            border: 2px dashed rgba(0, 217, 255, 0.3);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            gap: 1.5rem;
            color: var(--text-secondary);
            position: relative;
        }

        .map-placeholder::before {
            content: '🗺️';
            font-size: 3rem;
            opacity: 0.5;
        }

        .map-info {
            text-align: center;
            line-height: 1.8;
        }

        .map-info p {
            font-size: 0.95rem;
            margin-bottom: 0.8rem;
        }

        .map-highlight {
            color: var(--accent);
            font-weight: 600;
        }

        /* ============ FOOTER ============ */
        footer {
            padding: 3rem 2rem;
            text-align: center;
            border-top: 1px solid rgba(0, 217, 255, 0.1);
            background: linear-gradient(to top, rgba(15, 23, 42, 0.8), transparent);
        }

        .footer-content {
            max-width: 1400px;
            margin: 0 auto;
        }

        .footer-title {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, var(--accent), var(--accent-secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .footer-text {
            color: var(--text-secondary);
            margin-bottom: 2rem;
            line-height: 1.8;
        }

        .footer-meta {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
            color: var(--text-secondary);
            font-size: 0.9rem;
        }

        .footer-meta span {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        /* ============ SCROLL ANIMATIONS ============ */
        .fade-in-on-scroll {
            opacity: 0;
            transform: translateY(40px);
            transition: all 0.6s ease-out;
        }

        .fade-in-on-scroll.visible {
            opacity: 1;
            transform: translateY(0);
        }

        /* ============ RESPONSIVE ============ */
        @media (max-width: 768px) {
            .header-content {
                padding: 1rem 1.5rem;
            }

            nav ul {
                gap: 1rem;
                font-size: 0.9rem;
            }

            .logo {
                font-size: 1.3rem;
            }

            section {
                padding: 3rem 1.5rem;
            }

            .hero h1 {
                font-size: clamp(2rem, 6vw, 3rem);
            }

            .hero p {
                font-size: 1.1rem;
            }

            .hero-buttons {
                flex-direction: column;
                align-items: center;
            }

            .btn {
                width: 100%;
                max-width: 300px;
            }

            .services-grid,
            .concept-grid,
            .impact-grid {
                grid-template-columns: 1fr;
            }

            .simulation-grid {
                grid-template-columns: 1fr;
            }

            .interfaces-gallery {
                grid-template-columns: repeat(2, 1fr);
            }

            .phone-mockup {
                border-width: 8px;
                border-radius: 30px;
            }

            .modal-content {
                padding: 2rem;
                max-width: 90%;
            }

            .section-title {
                font-size: 2rem;
            }

            .chat-messages {
                max-height: 200px;
            }
        }

        @media (max-width: 480px) {
            nav ul {
                flex-direction: column;
                gap: 0.5rem;
            }

            .hero {
                padding-top: 60px;
            }

            .hero h1 {
                font-size: 1.8rem;
                margin-bottom: 1rem;
            }

            .hero p {
                font-size: 1rem;
            }

            .section-title {
                font-size: 1.5rem;
            }

            .section-subtitle {
                font-size: 0.95rem;
            }

            .interfaces-gallery {
                grid-template-columns: 1fr;
            }

            .phone-mockup {
                border-radius: 25px;
                border-width: 6px;
                margin: 0 auto;
                max-width: 300px;
            }

            .service-card {
                padding: 1.5rem;
            }

            .concept-card {
                padding: 1.5rem;
            }

            .impact-card {
                padding: 1.5rem;
            }
        }

        /* ============ LIGHT TEXT FOR LONGER CONTENT ============ */
        .concept-card p,
        .service-card p,
        .impact-card p {
            font-weight: 300;
        }

        /* ============ SMOOTH TRANSITIONS ============ */
        * {
            transition: background-color 0.3s ease, color 0.3s ease, border-color 0.3s ease;
        }
    </style>
</head>
<body>
    <!-- ============ HEADER ============ -->
    <header>
        <div class="header-content">
            <div class="logo">خاتم قباء</div>
            <nav>
                <ul>
                    <li><a href="#hero">الرئيسية</a></li>
                    <li><a href="#concept">الفكرة</a></li>
                    <li><a href="#services">الخدمات</a></li>
                    <li><a href="#simulation">التجربة</a></li>
                    <li><a href="#impact">الأثر</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <!-- ============ HERO SECTION ============ -->
    <section id="hero" class="hero">
        <div class="hero-content">
            <h1>خاتم قباء</h1>
            <p>منصة ذكية مدعومة بالذكاء الاصطناعي لتحسين تجربة زوار مسجد قباء المبارك</p>
            <div class="hero-buttons">
                <button class="btn btn-primary" onclick="document.getElementById('simulation').scrollIntoView({behavior: 'smooth'})">تجربة الخدمات</button>
                <button class="btn btn-secondary" onclick="document.getElementById('services').scrollIntoView({behavior: 'smooth'})">اكتشف المزيد</button>
            </div>
        </div>
        <div class="scroll-indicator"></div>
    </section>

    <!-- ============ CONCEPT SECTION ============ -->
    <section id="concept" class="concept">
        <h2 class="section-title fade-in-on-scroll">نبذة الفكرة</h2>
        <p class="section-subtitle fade-in-on-scroll">منصة ذكية متكاملة تجمع بين أحدث التقنيات لتقديم تجربة استثنائية للزوار</p>
        
        <div class="concept-grid">
            <div class="concept-card fade-in-on-scroll">
                <div class="concept-icon">👥</div>
                <h3>تحسين تجربة الزائر</h3>
                <p>توفير تجربة سلسة وشاملة من البداية حتى النهاية من خلال تقنيات الذكاء الاصطناعي والتوجيه الذكي</p>
            </div>

            <div class="concept-card fade-in-on-scroll">
                <div class="concept-icon">🧭</div>
                <h3>التوجيه الذكي</h3>
                <p>نظام ملاحة متقدم يرشد الزوار إلى الأماكن التي يبحثون عنها بدقة وسهولة</p>
            </div>

            <div class="concept-card fade-in-on-scroll">
                <div class="concept-icon">🤖</div>
                <h3>الخدمات الذكية</h3>
                <p>مساعد ذكي متعدد اللغات يجيب على جميع استفسارات الزوار بشكل فوري وموثوق</p>
            </div>

            <div class="concept-card fade-in-on-scroll">
                <div class="concept-icon">👁️</div>
                <h3>إدارة الحشود</h3>
                <p>مراقبة فعالة لكثافة الزوار والحشود مع توصيات ذكية لتوزيع أفضل</p>
            </div>

            <div class="concept-card fade-in-on-scroll">
                <div class="concept-icon">📚</div>
                <h3>الإرشاد السياحي</h3>
                <p>معلومات تاريخية وثقافية شاملة عن مسجد قباء ومميزاته والمعالم المحيطة</p>
            </div>
        </div>
    </section>

    <!-- ============ SERVICES SECTION ============ -->
    <section id="services" class="services">
        <h2 class="section-title fade-in-on-scroll">الخدمات الذكية</h2>
        <p class="section-subtitle fade-in-on-scroll">تجربة خدمات متكاملة ومستقبلية مصممة لراحة وسهولة الزوار</p>
        
        <div class="services-grid">
            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">💬</div>
                    <div>
                        <div class="service-number">01</div>
                        <h3>المساعد الذكي</h3>
                    </div>
                </div>
                <p>محادثة فورية مع مساعد ذكي يجيب على جميع استفساراتك بلحظات</p>
                <div class="service-arrow">→</div>
            </div>

            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">🧭</div>
                    <div>
                        <div class="service-number">02</div>
                        <h3>التوجيه الذكي</h3>
                    </div>
                </div>
                <p>ملاحة دقيقة تساعدك في الوصول إلى أي مكان داخل المسجد والساحات</p>
                <div class="service-arrow">→</div>
            </div>

            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">📊</div>
                    <div>
                        <div class="service-number">03</div>
                        <h3>معلومات الحشود</h3>
                    </div>
                </div>
                <p>معرفة فورية عن كثافة الزوار ونسبة امتلاء المسجد والساحات</p>
                <div class="service-arrow">→</div>
            </div>

            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">🗺️</div>
                    <div>
                        <div class="service-number">04</div>
                        <h3>الخرائط الذكية</h3>
                    </div>
                </div>
                <p>خرائط تفاعلية توضح المرافق والخدمات مع معلومات تفصيلية</p>
                <div class="service-arrow">→</div>
            </div>

            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">🎫</div>
                    <div>
                        <div class="service-number">05</div>
                        <h3>الإرشاد السياحي</h3>
                    </div>
                </div>
                <p>معلومات تاريخية وثقافية عميقة عن المسجد ومعالمه</p>
                <div class="service-arrow">→</div>
            </div>

            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">📸</div>
                    <div>
                        <div class="service-number">06</div>
                        <h3>التعرف بالكاميرا</h3>
                    </div>
                </div>
                <p>التقط صورة لأي معلم وتعرف على معلوماته بسهولة</p>
                <div class="service-arrow">→</div>
            </div>

            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">🚨</div>
                    <div>
                        <div class="service-number">07</div>
                        <h3>الإبلاغ الطارئ</h3>
                    </div>
                </div>
                <p>إبلاغ فوري عن أي حالة طارئة أو حاجة عاجلة</p>
                <div class="service-arrow">→</div>
            </div>

            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">🛂</div>
                    <div>
                        <div class="service-number">08</div>
                        <h3>غرفة التحكم</h3>
                    </div>
                </div>
                <p>ربط مباشر مع غرفة التحكم والإدارة العليا عند الحاجة</p>
                <div class="service-arrow">→</div>
            </div>

            <div class="service-card fade-in-on-scroll">
                <div class="service-header">
                    <div class="service-icon">🌍</div>
                    <div>
                        <div class="service-number">09</div>
                        <h3>دعم اللغات</h3>
                    </div>
                </div>
                <p>دعم شامل لجميع اللغات لخدمة الزوار من جميع أنحاء العالم</p>
                <div class="service-arrow">→</div>
            </div>
        </div>
    </section>

    <!-- ============ INTERACTIVE SIMULATION ============ -->
    <section id="simulation" class="simulation">
        <h2 class="section-title fade-in-on-scroll">التجربة التفاعلية</h2>
        <p class="section-subtitle fade-in-on-scroll">تفاعل مباشر مع محاكاة الخدمات الذكية</p>
        
        <div class="simulation-grid">
            <!-- OCCUPANCY WIDGET -->
            <div class="sim-widget fade-in-on-scroll">
                <div class="sim-header">📊 معلومات الحشود</div>
                <div class="occupancy-bars">
                    <div class="occupancy-item">
                        <div class="occupancy-label">
                            <span>الصحن الرئيسي</span>
                            <span class="occupancy-value" id="occ1">72%</span>
                        </div>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 72%; animation-delay: 0s;"></div>
                        </div>
                    </div>
                    <div class="occupancy-item">
                        <div class="occupancy-label">
                            <span>الساحة الغربية</span>
                            <span class="occupancy-value" id="occ2">45%</span>
                        </div>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 45%; animation-delay: 0.3s;"></div>
                        </div>
                    </div>
                    <div class="occupancy-item">
                        <div class="occupancy-label">
                            <span>الساحة الشرقية</span>
                            <span class="occupancy-value" id="occ3">58%</span>
                        </div>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 58%; animation-delay: 0.6s;"></div>
                        </div>
                    </div>
                    <div class="occupancy-item">
                        <div class="occupancy-label">
                            <span>الممرات الداخلية</span>
                            <span class="occupancy-value" id="occ4">38%</span>
                        </div>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 38%; animation-delay: 0.9s;"></div>
                        </div>
                    </div>
                </div>
                <button class="btn btn-secondary" style="width: 100%; margin-top: 1.5rem; padding: 0.8rem;" onclick="updateOccupancy()">تحديث البيانات</button>
            </div>

            <!-- HEATMAP WIDGET -->
            <div class="sim-widget fade-in-on-scroll">
                <div class="sim-header">🔥 خريطة توزيع الحشود</div>
                <p style="color: var(--text-secondary); font-size: 0.9rem; margin-bottom: 1rem;">توزيع الزوار حسب المناطق</p>
                <div class="heatmap-container">
                    <div class="heatmap-cell heat-1">خ1</div>
                    <div class="heatmap-cell heat-2">خ2</div>
                    <div class="heatmap-cell heat-3">خ3</div>
                    <div class="heatmap-cell heat-4">خ4</div>
                    <div class="heatmap-cell heat-5">خ5</div>
                    <div class="heatmap-cell heat-2">س1</div>
                    <div class="heatmap-cell heat-3">س2</div>
                    <div class="heatmap-cell heat-4">س3</div>
                    <div class="heatmap-cell heat-2">م1</div>
                    <div class="heatmap-cell heat-1">م2</div>
                    <div class="heatmap-cell heat-3">م3</div>
                    <div class="heatmap-cell heat-2">م4</div>
                </div>
                <div style="margin-top: 1.5rem; font-size: 0.8rem; color: var(--text-secondary);">
                    <p style="margin-bottom: 0.5rem;"><span style="color: var(--accent);">●</span> منخفضة - <span style="color: var(--accent-secondary);">●</span> متوسطة - <span style="color: var(--accent-tertiary);">●</span> مرتفعة</p>
                </div>
            </div>

            <!-- AI CHAT WIDGET -->
            <div class="sim-widget fade-in-on-scroll">
                <div class="sim-header">💬 المساعد الذكي</div>
                <div class="chat-widget">
                    <div class="chat-messages" id="chatMessages">
                        <div class="chat-message message-ai">أهلاً بك! كيف يمكنني مساعدتك اليوم؟</div>
                        <div class="chat-message message-user">أين توجد دورات المياه؟</div>
                        <div class="chat-message message-ai">دورات المياه موجودة في الممرات الداخلية، بالقرب من الساحة الشرقية. سأساعدك للوصول إليها 🚻</div>
                    </div>
                    <div class="chat-input">
                        <input type="text" id="chatInput" placeholder="اسأل سؤالك..." onkeypress="handleChatInput(event)">
                        <button onclick="sendMessage()">إرسال</button>
                    </div>
                </div>
            </div>

            <!-- CAMERA DETECTION WIDGET -->
            <div class="sim-widget fade-in-on-scroll">
                <div class="sim-header">📸 التعرف على المعالم</div>
                <div class="camera-preview" id="cameraPreview" onclick="simulateCameraDetection()"></div>
                <button class="btn btn-secondary" style="width: 100%; padding: 0.8rem; margin-bottom: 1rem;" onclick="simulateCameraDetection()">محاكاة التقاط صورة</button>
                <div class="detection-result" id="detectionResult" style="display: none;">
                    <div class="detection-label">✓ تم التعرف على المعلم</div>
                    <p>منارة مسجد قباء</p>
                    <p style="font-size: 0.85rem; margin-top: 0.8rem; color: var(--text-secondary);">أول مسجد أسس على التقوى، بناه الرسول ﷺ عند قدومه المدينة المنورة. تتميز بعمارتها التقليدية الفريدة والمنارة التاريخية.</p>
                </div>
            </div>
        </div>

        <!-- EMERGENCY REPORT BUTTON -->
        <div style="text-align: center; margin-top: 3rem;">
            <button class="btn btn-primary" onclick="openEmergencyModal()">الإبلاغ عن حالة طارئة (محاكاة)</button>
        </div>
    </section>

    <!-- ============ INTERFACES SECTION ============ -->
    <section id="interfaces" class="interfaces">
        <h2 class="section-title fade-in-on-scroll">واجهات التطبيق الجوال</h2>
        <p class="section-subtitle fade-in-on-scroll">تصميمات مستقبلية للتطبيق على الأجهزة الذكية</p>
        
        <div class="interfaces-gallery">
            <div class="phone-mockup fade-in-on-scroll">
                <div class="phone-content">
                    <div class="phone-header">9:41</div>
                    <div class="phone-screen">
                        <div class="phone-item" style="animation-delay: 0.1s;">
                            <div class="phone-item-title">خاتم قباء</div>
                            <p>مرحباً بك</p>
                        </div>
                        <div class="phone-item" style="animation-delay: 0.2s;">
                            <div class="phone-item-title">💬 الدردشة</div>
                            <p>تحدث مع المساعد</p>
                        </div>
                        <div class="phone-item" style="animation-delay: 0.3s;">
                            <div class="phone-item-title">🧭 التوجيه</div>
                            <p>ابحث عن الأماكن</p>
                        </div>
                    </div>
                    <div class="phone-label">الشاشة الرئيسية</div>
                </div>
            </div>

            <div class="phone-mockup fade-in-on-scroll">
                <div class="phone-content">
                    <div class="phone-header">9:41</div>
                    <div class="phone-screen">
                        <div class="phone-item" style="animation-delay: 0.1s;">
                            <div class="phone-item-title">📊 الحشود</div>
                            <p>الصحن: 72%</p>
                            <p style="font-size: 0.75rem;">الساحة الغربية: 45%</p>
                        </div>
                        <div class="phone-item" style="animation-delay: 0.2s;">
                            <div class="phone-item-title">⏱️ أوقات الصلاة</div>
                            <p>الظهر: 12:30</p>
                            <p style="font-size: 0.75rem;">العصر: 15:45</p>
                        </div>
                        <div class="phone-item" style="animation-delay: 0.3s;">
                            <div class="phone-item-title">📍 الخدمات</div>
                            <p>دورات مياه</p>
                            <p style="font-size: 0.75rem;">أماكن جلوس</p>
                        </div>
                    </div>
                    <div class="phone-label">شاشة المعلومات</div>
                </div>
            </div>

            <div class="phone-mockup fade-in-on-scroll">
                <div class="phone-content">
                    <div class="phone-header">9:41</div>
                    <div class="phone-screen">
                        <div class="phone-item" style="animation-delay: 0.1s;">
                            <div class="phone-item-title">🗺️ الخريطة</div>
                            <p>موقعك الحالي</p>
                        </div>
                        <div class="phone-item" style="animation-delay: 0.2s;">
                            <div class="phone-item-title">🧭 المسار</div>
                            <p>إلى دورات المياه</p>
                            <p style="font-size: 0.75rem;">مسافة: 85 متر</p>
                        </div>
                        <div class="phone-item" style="animation-delay: 0.3s;">
                            <div class="phone-item-title">✓ وصلت للوجهة</div>
                            <p>أنت بالقرب من الهدف</p>
                        </div>
                    </div>
                    <div class="phone-label">شاشة الملاحة</div>
                </div>
            </div>

            <div class="phone-mockup fade-in-on-scroll">
                <div class="phone-content">
                    <div class="phone-header">9:41</div>
                    <div class="phone-screen">
                        <div class="phone-item" style="animation-delay: 0.1s;">
                            <div class="phone-item-title">📚 المعلومات</div>
                            <p>مسجد قباء التاريخي</p>
                        </div>
                        <div class="phone-item" style="animation-delay: 0.2s;">
                            <div class="phone-item-title">⭐ السيرة</div>
                            <p>أول مسجد بني على التقوى</p>
                        </div>
                        <div class="phone-item" style="animation-delay: 0.3s;">
                            <div class="phone-item-title">📸 المعالم</div>
                            <p>الصور والفيديوهات</p>
                        </div>
                    </div>
                    <div class="phone-label">شاحة المعلومات السياحية</div>
                </div>
            </div>
        </div>
    </section>

    <!-- ============ MAP SECTION ============ -->
    <section id="map" class="map-section">
        <h2 class="section-title fade-in-on-scroll">الخريطة التفاعلية</h2>
        <p class="section-subtitle fade-in-on-scroll">ملاحة ذكية داخل المسجد والساحات المحيطة</p>
        
        <div class="map-container fade-in-on-scroll">
            <div class="map-placeholder">
                <div class="map-info">
                    <p><strong>خريطة مسجد قباء التفاعلية</strong></p>
                    <p>سيتم تزويد الموقع بصورة تفصيلية لخريطة المسجد موضح فيها:</p>
                    <p style="margin-top: 1rem; line-height: 2;">
                        <span class="map-highlight">• مواقف السيارات</span><br>
                        <span class="map-highlight">• الساحات والمرافق</span><br>
                        <span class="map-highlight">• دورات المياه والخدمات</span><br>
                        <span class="map-highlight">• الممرات والمخارج الآمنة</span>
                    </p>
                    <p style="margin-top: 1.5rem; font-size: 0.9rem; color: var(--accent);">سيتم استخدام هذه الخريطة كنظام ملاحة تفاعلي ذكي داخل العرض</p>
                </div>
            </div>
        </div>
    </section>

    <!-- ============ IMPACT SECTION ============ -->
    <section id="impact" class="impact">
        <h2 class="section-title fade-in-on-scroll">الأثر المتوقع</h2>
        <p class="section-subtitle fade-in-on-scroll">مشروع استراتيجي يساهم في تحقيق رؤية السعودية 2030</p>
        
        <div class="impact-grid">
            <div class="impact-card fade-in-on-scroll">
                <div class="impact-number">+40%</div>
                <h3>تحسين التجربة</h3>
                <p>زيادة رضا الزوار وتحسين تجربتهم بنسبة تتجاوز 40% من خلال الخدمات الذكية</p>
            </div>

            <div class="impact-card fade-in-on-scroll">
                <div class="impact-number">-30%</div>
                <h3>تقليل الازدحام</h3>
                <p>تقليل الازدحام في المناطق الحساسة من خلال توجيه ذكي وتوزيع أفضل للزوار</p>
            </div>

            <div class="impact-card fade-in-on-scroll">
                <div class="impact-number">24/7</div>
                <h3>خدمة مستمرة</h3>
                <p>توفر المساعد الذكي 24 ساعة طوال أيام السنة لخدمة الزوار في أي وقت</p>
            </div>

            <div class="impact-card fade-in-on-scroll">
                <div class="impact-number">15</div>
                <h3>لغات متعددة</h3>
                <p>دعم أكثر من 15 لغة لخدمة زوار من جميع أنحاء العالم بسهولة</p>
            </div>

            <div class="impact-card fade-in-on-scroll">
                <div class="impact-number">📱</div>
                <h3>التحول الرقمي</h3>
                <p>مساهمة فعالة في تحقيق رؤية السعودية 2030 للتحول الرقمي والحكومة الذكية</p>
            </div>
        </div>
    </section>

    <!-- ============ FOOTER ============ -->
    <footer>
        <div class="footer-content">
            <div class="footer-title">خاتم قباء</div>
            <p class="footer-text">منصة ذكية تجمع بين الابتكار والتقنية لخدمة زوار مسجد قباء المبارك</p>
            <div class="footer-meta">
                <span>💡 مشروع تنفيذي 2026</span>
                <span>🏛️ مسجد قباء</span>
                <span>🇸🇦 السعودية</span>
                <span>🌟 رؤية 2030</span>
            </div>
        </div>
    </footer>

    <!-- ============ EMERGENCY MODAL ============ -->
    <div class="modal" id="emergencyModal">
        <div class="modal-content">
            <button class="modal-close" onclick="closeEmergencyModal()">×</button>
            <div class="modal-header">الإبلاغ عن حالة طارئة</div>
            
            <form class="emergency-form" onsubmit="submitEmergency(event)">
                <div class="form-group">
                    <label>نوع الحالة الطارئة</label>
                    <select id="emergencyType" required>
                        <option value="">-- اختر نوع الحالة --</option>
                        <option value="medical">حالة صحية</option>
                        <option value="accident">حادث أو إصابة</option>
                        <option value="safety">مشكلة أمان</option>
                        <option value="lost">شخص مفقود</option>
                        <option value="other">أخرى</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>الموقع الحالي</label>
                    <input type="text" id="emergencyLocation" placeholder="حدد موقعك" required>
                </div>

                <div class="form-group">
                    <label>وصف الحالة</label>
                    <textarea id="emergencyDescription" placeholder="اشرح الحالة بالتفصيل" required></textarea>
                </div>

                <div class="form-group">
                    <label>رقم الهاتف</label>
                    <input type="tel" id="emergencyPhone" placeholder="أدخل رقم الهاتف" required>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">إرسال البلاغ الطارئ</button>
            </form>
        </div>
    </div>

    <!-- ============ JAVASCRIPT ============ -->
    <script>
        // ============ SMOOTH SCROLL ANIMATIONS ============
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -100px 0px'
        };

        const observer = new IntersectionObserver(function(entries) {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                }
            });
        }, observerOptions);

        document.querySelectorAll('.fade-in-on-scroll').forEach(element => {
            observer.observe(element);
        });

        // ============ OCCUPANCY SIMULATION ============
        function updateOccupancy() {
            const occupancies = [
                { id: 'occ1', min: 60, max: 85 },
                { id: 'occ2', min: 30, max: 60 },
                { id: 'occ3', min: 40, max: 75 },
                { id: 'occ4', min: 20, max: 50 }
            ];

            occupancies.forEach(occ => {
                const newValue = Math.floor(Math.random() * (occ.max - occ.min + 1)) + occ.min;
                const element = document.getElementById(occ.id);
                element.textContent = newValue + '%';
                element.parentElement.parentElement.querySelector('.progress-fill').style.width = newValue + '%';
            });

            // Visual feedback
            const button = event.target;
            button.textContent = 'جاري التحديث...';
            setTimeout(() => {
                button.textContent = 'تحديث البيانات';
            }, 500);
        }

        // ============ CHAT SIMULATION ============
        function sendMessage() {
            const input = document.getElementById('chatInput');
            const message = input.value.trim();

            if (!message) return;

            const chatMessages = document.getElementById('chatMessages');
            
            // Add user message
            const userMsg = document.createElement('div');
            userMsg.className = 'chat-message message-user';
            userMsg.textContent = message;
            chatMessages.appendChild(userMsg);

            input.value = '';
            chatMessages.scrollTop = chatMessages.scrollHeight;

            // Simulate AI response
            setTimeout(() => {
                const responses = [
                    'تمام! سأساعدك بأفضل طريقة ممكنة 🚀',
                    'معلومة رائعة! دعني أجد لك الإجابة 💡',
                    'فهمت سؤالك، لحظة من الوقت من فضلك ⏳',
                    'ممكن تساعدني بمزيد من التفاصيل؟ 🤔',
                    'شكراً على سؤالك، إليك الجواب ✨'
                ];

                const aiMsg = document.createElement('div');
                aiMsg.className = 'chat-message message-ai';
                aiMsg.textContent = responses[Math.floor(Math.random() * responses.length)];
                chatMessages.appendChild(aiMsg);
                chatMessages.scrollTop = chatMessages.scrollHeight;
            }, 800);
        }

        function handleChatInput(event) {
            if (event.key === 'Enter') {
                sendMessage();
            }
        }

        // ============ CAMERA DETECTION SIMULATION ============
        function simulateCameraDetection() {
            const preview = document.getElementById('cameraPreview');
            const result = document.getElementById('detectionResult');

            preview.classList.add('detected');
            result.style.display = 'block';

            setTimeout(() => {
                preview.classList.remove('detected');
            }, 2000);
        }

        // ============ EMERGENCY MODAL ============
        function openEmergencyModal() {
            document.getElementById('emergencyModal').classList.add('active');
        }

        function closeEmergencyModal() {
            document.getElementById('emergencyModal').classList.remove('active');
        }

        function submitEmergency(event) {
            event.preventDefault();
            
            const type = document.getElementById('emergencyType').value;
            const location = document.getElementById('emergencyLocation').value;
            const description = document.getElementById('emergencyDescription').value;
            const phone = document.getElementById('emergencyPhone').value;

            // Show success message
            alert(`✓ تم إرسال البلاغ الطارئ بنجاح\n\nنوع الحالة: ${type}\nالموقع: ${location}\nسيتم الرد عليك قريباً على الرقم: ${phone}`);

            // Reset form and close modal
            event.target.reset();
            closeEmergencyModal();
        }

        // Close modal when clicking outside
        document.getElementById('emergencyModal').addEventListener('click', function(event) {
            if (event.target === this) {
                closeEmergencyModal();
            }
        });

        // ============ HEADER SCROLL EFFECT ============
        window.addEventListener('scroll', function() {
            const header = document.querySelector('header');
            if (window.scrollY > 50) {
                header.style.background = 'linear-gradient(to bottom, rgba(15, 23, 42, 0.95), transparent)';
            } else {
                header.style.background = 'linear-gradient(to bottom, rgba(15, 23, 42, 0.9), transparent)';
            }
        });

        // ============ PREVENT SCROLL ON LOAD ============
        window.addEventListener('load', function() {
            document.documentElement.scrollTop = 0;
        });
    </script>
</body>
</html>
