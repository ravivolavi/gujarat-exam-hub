'use client';
import Link from 'next/link';
import { useState } from 'react';
import { BookOpen, Menu, X, Languages } from 'lucide-react';

export default function Header() {
  const [open, setOpen] = useState(false);
  const [english, setEnglish] = useState(false);
  const links = english
    ? [['Home','/'],['Government Jobs','/#jobs'],['Study Material','/#study'],['Mock Tests','/#tests'],['Previous Papers','/#papers']]
    : [['હોમ','/'],['સરકારી ભરતી','/#jobs'],['અભ્યાસ સામગ્રી','/#study'],['મોક ટેસ્ટ','/#tests'],['જૂનાં પેપર','/#papers']];
  return <header className="site-header"><div className="container nav-wrap">
    <Link href="/" className="brand"><span className="brand-mark"><BookOpen size={22}/></span><span><b>Gujarat Exam Hub</b><small>તમારી સફળતાની તૈયારી</small></span></Link>
    <nav className={open ? 'nav-links show' : 'nav-links'}>{links.map(([label,href])=><Link key={href} href={href} onClick={()=>setOpen(false)}>{label}</Link>)}</nav>
    <div className="nav-actions"><button className="language-btn" onClick={()=>setEnglish(!english)} aria-label="Change language"><Languages size={17}/>{english?'ગુજરાતી':'English'}</button><Link className="btn btn-small btn-primary desktop-login" href="/#study">મફત અભ્યાસ શરૂ કરો</Link><button className="menu-btn" onClick={()=>setOpen(!open)} aria-label="Toggle menu">{open?<X/>:<Menu/>}</button></div>
  </div></header>;
}
