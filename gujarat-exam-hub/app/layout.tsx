import type { Metadata } from 'next';
import './globals.css';
import Header from '@/components/header';
import Footer from '@/components/footer';

export const metadata: Metadata = {
  title: 'Gujarat Exam Hub | Free Government Exam Preparation',
  description: 'ગુજરાત સરકારની ભરતી માટે મફત અભ્યાસ સામગ્રી, Mock Tests, Previous Year Papers અને Job Updates.',
  applicationName: 'Gujarat Exam Hub',
};
export default function RootLayout({children}:{children:React.ReactNode}) {
  return <html lang="gu"><body><Header/><main>{children}</main><Footer/></body></html>;
}
