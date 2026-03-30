import svgPaths from "./svg-8x2bnhpvgj";
import imgImageWithFallback from "figma:asset/f617bec464aa8f4e8312849fe529ab9f0ccfc9b3.png";

function Container1() {
  return <div className="absolute h-[852.224px] left-0 top-0 w-[389.996px]" data-name="Container" />;
}

function Container() {
  return (
    <div className="absolute h-[852.224px] left-0 top-0 w-[389.996px]" data-name="Container">
      <Container1 />
    </div>
  );
}

function ImageWithFallback() {
  return (
    <div className="absolute h-[225px] left-0 top-0 w-[390px]" data-name="ImageWithFallback">
      <div className="absolute inset-0 overflow-hidden pointer-events-none">
        <img alt="" className="absolute h-[131.92%] left-[-8.79%] max-w-none top-[-27.06%] w-[113.94%]" src={imgImageWithFallback} />
      </div>
    </div>
  );
}

function Icon() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p1d9abf40} id="Vector" stroke="var(--stroke-0, white)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
          <path d="M15.8322 9.99928H4.16637" id="Vector_2" stroke="var(--stroke-0, white)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function Button() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.3)] content-stretch flex items-center justify-center left-[23.99px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[35173300px] size-[39.997px] top-[56px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[35173300px]" />
      <Icon />
    </div>
  );
}

function Heading() {
  return (
    <div className="h-[35.984px] relative shrink-0 w-full" data-name="Heading 1">
      <p className="absolute font-['SF_Pro_Text:Semibold',sans-serif] leading-[36px] left-0 not-italic text-[24px] text-white top-[-0.86px] tracking-[0.0703px] whitespace-nowrap">John 3</p>
    </div>
  );
}

function Paragraph() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Paragraph">
      <p className="absolute font-['SF_Pro_Text:Semibold',sans-serif] leading-[24px] left-0 not-italic text-[16px] text-[rgba(255,255,255,0.9)] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">The Gospel of New Birth</p>
    </div>
  );
}

function Container4() {
  return (
    <div className="absolute content-stretch flex flex-col gap-[7.993px] h-[67.972px] items-start left-[24px] top-[138px] w-[342.007px]" data-name="Container">
      <Heading />
      <Paragraph />
    </div>
  );
}

function Container3() {
  return (
    <div className="absolute bg-white h-[225px] left-0 overflow-clip top-0 w-[390px]" data-name="Container">
      <ImageWithFallback />
      <Button />
      <Container4 />
    </div>
  );
}

function ReaderView() {
  return (
    <div className="absolute h-[1417px] left-0 top-0 w-[390px]" data-name="ReaderView">
      <Container3 />
    </div>
  );
}

function Icon1() {
  return (
    <div className="relative shrink-0 size-[23.995px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 23.995 23.995">
        <g id="Icon">
          <path d="M11.9975 3.99917V19.9958" id="Vector" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
          <path d={svgPaths.pad81700} id="Vector_2" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
          <path d="M8.99812 19.9958H14.9969" id="Vector_3" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
        </g>
      </svg>
    </div>
  );
}

function Text() {
  return (
    <div className="h-[16.002px] relative shrink-0 w-[25.305px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[16px] left-0 not-italic text-[#4a5565] text-[12px] top-[1.05px] whitespace-nowrap">Font</p>
      </div>
    </div>
  );
}

function Button1() {
  return (
    <div className="absolute content-stretch flex flex-col gap-[7.993px] h-[47.99px] items-center left-[21.16px] top-0 w-[25.305px]" data-name="Button">
      <Icon1 />
      <Text />
    </div>
  );
}

function Icon2() {
  return (
    <div className="relative shrink-0 size-[23.995px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 23.995 23.995">
        <g id="Icon">
          <path d={svgPaths.p360b2880} id="Vector" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
          <path d={svgPaths.p28a6b580} id="Vector_2" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
        </g>
      </svg>
    </div>
  );
}

function Text1() {
  return (
    <div className="h-[16.002px] relative shrink-0 w-[50.955px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[16px] left-0 not-italic text-[#4a5565] text-[12px] top-[1.05px] whitespace-nowrap">Highlight</p>
      </div>
    </div>
  );
}

function Button2() {
  return (
    <div className="absolute content-stretch flex flex-col gap-[7.993px] h-[47.99px] items-center left-[88.81px] top-0 w-[50.955px]" data-name="Button">
      <Icon2 />
      <Text1 />
    </div>
  );
}

function Icon3() {
  return (
    <div className="relative shrink-0 size-[23.995px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 23.995 23.995">
        <g id="Icon">
          <path d={svgPaths.pbbc3f00} id="Vector" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
          <path d={svgPaths.p2f5fa80} id="Vector_2" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
        </g>
      </svg>
    </div>
  );
}

function Text2() {
  return (
    <div className="h-[16.002px] relative shrink-0 w-[27.107px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[16px] left-0 not-italic text-[#4a5565] text-[12px] top-[1.05px] whitespace-nowrap">Note</p>
      </div>
    </div>
  );
}

function Button3() {
  return (
    <div className="absolute content-stretch flex flex-col gap-[7.993px] h-[47.99px] items-center left-[182.1px] top-0 w-[27.107px]" data-name="Button">
      <Icon3 />
      <Text2 />
    </div>
  );
}

function Icon4() {
  return (
    <div className="relative shrink-0 size-[23.995px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 23.995 23.995">
        <g id="Icon">
          <path d={svgPaths.p11a11080} id="Vector" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
          <path d="M11.9975 6.99854V12.9973" id="Vector_2" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
          <path d="M14.9969 9.99791H8.99812" id="Vector_3" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.99958" />
        </g>
      </svg>
    </div>
  );
}

function Text3() {
  return (
    <div className="h-[16.002px] relative shrink-0 w-[27.156px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[16px] left-0 not-italic text-[#4a5565] text-[12px] top-[1.05px] whitespace-nowrap">Save</p>
      </div>
    </div>
  );
}

function Button4() {
  return (
    <div className="absolute content-stretch flex flex-col gap-[7.993px] h-[47.99px] items-center left-[251.55px] top-0 w-[27.156px]" data-name="Button">
      <Icon4 />
      <Text3 />
    </div>
  );
}

function ReaderView1() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-full" data-name="ReaderView">
      <Button1 />
      <Button2 />
      <Button3 />
      <Button4 />
    </div>
  );
}

function GlassCard() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[90.084px] items-start left-[24px] pb-[1.048px] pt-[21.047px] px-[21.047px] rounded-[28px] top-[1211px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <ReaderView1 />
    </div>
  );
}

function Text4() {
  return (
    <div className="absolute h-[87.791px] left-0 top-[4px] w-[6.355px]" data-name="Text">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[21px] left-0 not-italic text-[14px] text-[rgba(43,127,255,0.7)] top-[0.1px] tracking-[-0.1504px] whitespace-nowrap">1</p>
    </div>
  );
}

function Paragraph1() {
  return (
    <div className="absolute h-[91.787px] left-[22.34px] top-0 w-[319.666px]" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[30.6px] left-0 not-italic text-[#1e2939] text-[17px] top-[1.24px] tracking-[-0.4316px] w-[308px]">Now there was a Pharisee, a man named Nicodemus who was a member of the Jewish ruling council.</p>
    </div>
  );
}

function Container6() {
  return (
    <div className="absolute h-[91.787px] left-0 top-0 w-[342.007px]" data-name="Container">
      <Text4 />
      <Paragraph1 />
    </div>
  );
}

function Text5() {
  return (
    <div className="absolute h-[148.982px] left-0 top-[4px] w-[8.304px]" data-name="Text">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[21px] left-0 not-italic text-[14px] text-[rgba(43,127,255,0.7)] top-[0.1px] tracking-[-0.1504px] whitespace-nowrap">2</p>
    </div>
  );
}

function Paragraph2() {
  return (
    <div className="absolute h-[152.978px] left-[24.29px] top-0 w-[317.717px]" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[30.6px] left-0 not-italic text-[#1e2939] text-[17px] top-[1.24px] tracking-[-0.4316px] w-[303px]">{`He came to Jesus at night and said, 'Rabbi, we know that you are a teacher who has come from God. For no one could perform the signs you are doing if God were not with him.'`}</p>
    </div>
  );
}

function Container7() {
  return (
    <div className="absolute h-[152.978px] left-0 top-[115.78px] w-[342.007px]" data-name="Container">
      <Text5 />
      <Paragraph2 />
    </div>
  );
}

function Text6() {
  return (
    <div className="absolute h-[87.791px] left-0 top-[4px] w-[8.632px]" data-name="Text">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[21px] left-0 not-italic text-[14px] text-[rgba(43,127,255,0.7)] top-[0.1px] tracking-[-0.1504px] whitespace-nowrap">3</p>
    </div>
  );
}

function Paragraph3() {
  return (
    <div className="absolute h-[91.787px] left-[24.62px] top-0 w-[317.389px]" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[30.6px] left-0 not-italic text-[#1e2939] text-[17px] top-[1.24px] tracking-[-0.4316px] w-[316px]">{`Jesus replied, 'Very truly I tell you, no one can see the kingdom of God unless they are born again.'`}</p>
    </div>
  );
}

function Container8() {
  return (
    <div className="absolute h-[91.787px] left-0 top-[292.76px] w-[342.007px]" data-name="Container">
      <Text6 />
      <Paragraph3 />
    </div>
  );
}

function Text7() {
  return (
    <div className="absolute h-[118.386px] left-0 top-[4px] w-[8.861px]" data-name="Text">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[21px] left-0 not-italic text-[14px] text-[rgba(43,127,255,0.7)] top-[0.1px] tracking-[-0.1504px] whitespace-nowrap">4</p>
    </div>
  );
}

function Paragraph4() {
  return (
    <div className="absolute h-[122.383px] left-[24.85px] top-0 w-[317.16px]" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[30.6px] left-0 not-italic text-[#1e2939] text-[17px] top-[1.24px] tracking-[-0.4316px] w-[304px]">{`'How can someone be born when they are old?' Nicodemus asked. 'Surely they cannot enter a second time into their mother's womb to be born!'`}</p>
    </div>
  );
}

function Container9() {
  return (
    <div className="absolute h-[122.383px] left-0 top-[408.54px] w-[342.007px]" data-name="Container">
      <Text7 />
      <Paragraph4 />
    </div>
  );
}

function Text8() {
  return (
    <div className="absolute h-[87.791px] left-0 top-[4px] w-[8.501px]" data-name="Text">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[21px] left-0 not-italic text-[14px] text-[rgba(43,127,255,0.7)] top-[0.1px] tracking-[-0.1504px] whitespace-nowrap">5</p>
    </div>
  );
}

function Paragraph5() {
  return (
    <div className="absolute h-[91.787px] left-[24.49px] top-0 w-[317.52px]" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[30.6px] left-0 not-italic text-[#1e2939] text-[17px] top-[1.24px] tracking-[-0.4316px] w-[313px]">{`Jesus answered, 'Very truly I tell you, no one can enter the kingdom of God unless they are born of water and the Spirit.'`}</p>
    </div>
  );
}

function Container10() {
  return (
    <div className="absolute h-[91.787px] left-0 top-[554.92px] w-[342.007px]" data-name="Container">
      <Text8 />
      <Paragraph5 />
    </div>
  );
}

function Text9() {
  return (
    <div className="absolute h-[118.386px] left-0 top-[4px] w-[15.101px]" data-name="Text">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[21px] left-0 not-italic text-[14px] text-[rgba(43,127,255,0.7)] top-[0.1px] tracking-[-0.1504px] whitespace-nowrap">16</p>
    </div>
  );
}

function Paragraph6() {
  return (
    <div className="absolute h-[122.383px] left-[31.09px] top-0 w-[310.919px]" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[30.6px] left-0 not-italic text-[#1e2939] text-[17px] top-[1.24px] tracking-[-0.4316px] w-[303px]">For God so loved the world that he gave his one and only Son, that whoever believes in him shall not perish but have eternal life.</p>
    </div>
  );
}

function Container11() {
  return (
    <div className="absolute h-[122.383px] left-[-5px] top-[687px] w-[342.007px]" data-name="Container">
      <Text9 />
      <Paragraph6 />
    </div>
  );
}

function Text10() {
  return (
    <div className="absolute h-[87.791px] left-0 top-[4px] w-[14.168px]" data-name="Text">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[21px] left-0 not-italic text-[14px] text-[rgba(43,127,255,0.7)] top-[0.1px] tracking-[-0.1504px] whitespace-nowrap">17</p>
    </div>
  );
}

function Paragraph7() {
  return (
    <div className="absolute h-[91.787px] left-[30.15px] top-0 w-[311.853px]" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[30.6px] left-0 not-italic text-[#1e2939] text-[17px] top-[1.24px] tracking-[-0.4316px] w-[306px]">For God did not send his Son into the world to condemn the world, but to save the world through him.</p>
    </div>
  );
}

function Container12() {
  return (
    <div className="absolute h-[91.787px] left-[-5px] top-[833.38px] w-[342.007px]" data-name="Container">
      <Text10 />
      <Paragraph7 />
    </div>
  );
}

function Container5() {
  return (
    <div className="absolute h-[939px] left-[24px] top-[252px] w-[342px]" data-name="Container">
      <Container6 />
      <Container7 />
      <Container8 />
      <Container9 />
      <Container10 />
      <Container11 />
      <Container12 />
    </div>
  );
}

function Container2() {
  return (
    <div className="absolute h-[1417px] left-0 top-0 w-[390px]" data-name="Container">
      <ReaderView />
      <GlassCard />
      <Container5 />
    </div>
  );
}

function Text11() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-[38.752px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#101828] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">09:36</p>
      </div>
    </div>
  );
}

function Icon5() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[16.985px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 16.9849 11.9893">
        <g clipPath="url(#clip0_5_1186)" id="Icon">
          <path d={svgPaths.p7284d00} fill="var(--fill-0, #101828)" id="Vector" />
          <path d={svgPaths.p3c5702c0} fill="var(--fill-0, #101828)" id="Vector_2" />
          <path d={svgPaths.p1df71400} fill="var(--fill-0, #101828)" id="Vector_3" />
        </g>
        <defs>
          <clipPath id="clip0_5_1186">
            <rect fill="white" height="11.9893" width="16.9849" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Icon6() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[15.986px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 15.9857 11.9893">
        <g clipPath="url(#clip0_5_1201)" id="Icon">
          <path clipRule="evenodd" d={svgPaths.p2d3ad900} fill="var(--fill-0, #101828)" fillRule="evenodd" id="Vector" />
        </g>
        <defs>
          <clipPath id="clip0_5_1201">
            <rect fill="white" height="11.9893" width="15.9857" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Icon7() {
  return (
    <div className="h-[11.997px] relative shrink-0 w-[24.994px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 24.9941 11.9972">
        <g clipPath="url(#clip0_5_1174)" id="Icon">
          <path d={svgPaths.p190a8d00} id="Vector" stroke="var(--stroke-0, #101828)" strokeWidth="0.999764" />
          <path d={svgPaths.p61b6d00} fill="var(--fill-0, #101828)" id="Vector_2" />
          <path d={svgPaths.p3a0b9980} fill="var(--fill-0, #101828)" id="Vector_3" />
        </g>
        <defs>
          <clipPath id="clip0_5_1174">
            <rect fill="white" height="11.9972" width="24.9941" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Container14() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[69.954px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex gap-[5.995px] items-center relative size-full">
        <Icon5 />
        <Icon6 />
        <Icon7 />
      </div>
    </div>
  );
}

function Container13() {
  return (
    <div className="absolute content-stretch flex h-[55.999px] items-center justify-between left-0 px-[23.995px] top-0 w-[389.996px]" data-name="Container">
      <Text11 />
      <Container14 />
    </div>
  );
}

function App() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0)] h-[1417px] left-[2px] overflow-clip shadow-[0px_25px_50px_-12px_rgba(0,0,0,0.25)] top-0 w-[389px]" data-name="App">
      <Container />
      <Container2 />
      <Container13 />
    </div>
  );
}

function ReadingMode() {
  return (
    <div className="absolute bg-[#fbfaf5] h-[1466px] left-[999px] top-[142px] w-[393px]" data-name="Reading Mode">
      <App />
    </div>
  );
}

function Container16() {
  return <div className="absolute bg-[#fbfaf5] h-[852.224px] left-0 top-0 w-[389.996px]" data-name="Container" />;
}

function Container15() {
  return (
    <div className="absolute h-[852.224px] left-0 top-0 w-[389.996px]" data-name="Container">
      <Container16 />
    </div>
  );
}

function Container20() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Genesis</p>
    </div>
  );
}

function Container21() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Law</p>
    </div>
  );
}

function Container19() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.079px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container20 />
        <Container21 />
      </div>
    </div>
  );
}

function Icon8() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents1() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container19 />
      <Icon8 />
    </div>
  );
}

function GlassCard1() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-0 w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents1 />
    </div>
  );
}

function Container23() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Exodus</p>
    </div>
  );
}

function Container24() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Law</p>
    </div>
  );
}

function Container22() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[52.642px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container23 />
        <Container24 />
      </div>
    </div>
  );
}

function Icon9() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents2() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container22 />
      <Icon9 />
    </div>
  );
}

function GlassCard2() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[94.05px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents2 />
    </div>
  );
}

function Container26() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Leviticus</p>
    </div>
  );
}

function Container27() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Law</p>
    </div>
  );
}

function Container25() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[63.91px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container26 />
        <Container27 />
      </div>
    </div>
  );
}

function Icon10() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents3() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container25 />
      <Icon10 />
    </div>
  );
}

function GlassCard3() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[188.09px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents3 />
    </div>
  );
}

function Container29() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Numbers</p>
    </div>
  );
}

function Container30() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Law</p>
    </div>
  );
}

function Container28() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[66.22px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container29 />
        <Container30 />
      </div>
    </div>
  );
}

function Icon11() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents4() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container28 />
      <Icon11 />
    </div>
  );
}

function GlassCard4() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[282.14px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents4 />
    </div>
  );
}

function Container32() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Deuteronomy</p>
    </div>
  );
}

function Container33() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Law</p>
    </div>
  );
}

function Container31() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[97.88px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container32 />
        <Container33 />
      </div>
    </div>
  );
}

function Icon12() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents5() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container31 />
      <Icon12 />
    </div>
  );
}

function GlassCard5() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[376.19px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents5 />
    </div>
  );
}

function Container35() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Joshua</p>
    </div>
  );
}

function Container36() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container34() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[52.134px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container35 />
        <Container36 />
      </div>
    </div>
  );
}

function Icon13() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents6() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container34 />
      <Icon13 />
    </div>
  );
}

function GlassCard6() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[470.24px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents6 />
    </div>
  );
}

function Container38() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Judges</p>
    </div>
  );
}

function Container39() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container37() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[53.166px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container38 />
        <Container39 />
      </div>
    </div>
  );
}

function Icon14() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents7() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container37 />
      <Icon14 />
    </div>
  );
}

function GlassCard7() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[564.28px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents7 />
    </div>
  );
}

function Container41() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Ruth</p>
    </div>
  );
}

function Container42() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container40() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[46.303px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container41 />
        <Container42 />
      </div>
    </div>
  );
}

function Icon15() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents8() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container40 />
      <Icon15 />
    </div>
  );
}

function GlassCard8() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[658.33px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents8 />
    </div>
  );
}

function Container44() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1 Samuel</p>
    </div>
  );
}

function Container45() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container43() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[64.877px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container44 />
        <Container45 />
      </div>
    </div>
  );
}

function Icon16() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents9() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container43 />
      <Icon16 />
    </div>
  );
}

function GlassCard9() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[752.38px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents9 />
    </div>
  );
}

function Container47() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2 Samuel</p>
    </div>
  );
}

function Container48() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container46() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[67.12px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container47 />
        <Container48 />
      </div>
    </div>
  );
}

function Icon17() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents10() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container46 />
      <Icon17 />
    </div>
  );
}

function GlassCard10() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[846.43px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents10 />
    </div>
  );
}

function Container50() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1 Kings</p>
    </div>
  );
}

function Container51() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container49() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[51.675px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container50 />
        <Container51 />
      </div>
    </div>
  );
}

function Icon18() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents11() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container49 />
      <Icon18 />
    </div>
  );
}

function GlassCard11() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[940.47px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents11 />
    </div>
  );
}

function Container53() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2 Kings</p>
    </div>
  );
}

function Container54() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container52() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[53.919px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container53 />
        <Container54 />
      </div>
    </div>
  );
}

function Icon19() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents12() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container52 />
      <Icon19 />
    </div>
  );
}

function GlassCard12() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1034.52px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents12 />
    </div>
  );
}

function Container56() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1 Chronicles</p>
    </div>
  );
}

function Container57() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container55() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[88.151px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container56 />
        <Container57 />
      </div>
    </div>
  );
}

function Icon20() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents13() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container55 />
      <Icon20 />
    </div>
  );
}

function GlassCard13() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1128.57px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents13 />
    </div>
  );
}

function Container59() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2 Chronicles</p>
    </div>
  );
}

function Container60() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container58() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[90.378px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container59 />
        <Container60 />
      </div>
    </div>
  );
}

function Icon21() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents14() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container58 />
      <Icon21 />
    </div>
  );
}

function GlassCard14() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1222.61px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents14 />
    </div>
  );
}

function Container62() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Ezra</p>
    </div>
  );
}

function Container63() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container61() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[46.303px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container62 />
        <Container63 />
      </div>
    </div>
  );
}

function Icon22() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents15() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container61 />
      <Icon22 />
    </div>
  );
}

function GlassCard15() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1316.66px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents15 />
    </div>
  );
}

function Container65() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Nehemiah</p>
    </div>
  );
}

function Container66() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container64() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[73.181px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container65 />
        <Container66 />
      </div>
    </div>
  );
}

function Icon23() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents16() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container64 />
      <Icon23 />
    </div>
  );
}

function GlassCard16() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1410.71px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents16 />
    </div>
  );
}

function Container68() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Esther</p>
    </div>
  );
}

function Container69() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container67() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[46.418px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container68 />
        <Container69 />
      </div>
    </div>
  );
}

function Icon24() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents17() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container67 />
      <Icon24 />
    </div>
  );
}

function GlassCard17() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1504.76px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents17 />
    </div>
  );
}

function Container71() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Job</p>
    </div>
  );
}

function Container72() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Poetry</p>
    </div>
  );
}

function Container70() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[42.126px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container71 />
        <Container72 />
      </div>
    </div>
  );
}

function Icon25() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents18() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container70 />
      <Icon25 />
    </div>
  );
}

function GlassCard18() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1598.8px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents18 />
    </div>
  );
}

function Container74() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Psalms</p>
    </div>
  );
}

function Container75() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Poetry</p>
    </div>
  );
}

function Container73() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[51.593px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container74 />
        <Container75 />
      </div>
    </div>
  );
}

function Icon26() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents19() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container73 />
      <Icon26 />
    </div>
  );
}

function GlassCard19() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1692.85px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents19 />
    </div>
  );
}

function Container77() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Proverbs</p>
    </div>
  );
}

function Container78() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Poetry</p>
    </div>
  );
}

function Container76() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[64.451px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container77 />
        <Container78 />
      </div>
    </div>
  );
}

function Icon27() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents20() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container76 />
      <Icon27 />
    </div>
  );
}

function GlassCard20() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1786.9px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents20 />
    </div>
  );
}

function Container80() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Ecclesiastes</p>
    </div>
  );
}

function Container81() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Poetry</p>
    </div>
  );
}

function Container79() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[89.527px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container80 />
        <Container81 />
      </div>
    </div>
  );
}

function Icon28() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents21() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container79 />
      <Icon28 />
    </div>
  );
}

function GlassCard21() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1880.95px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents21 />
    </div>
  );
}

function Container83() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Song of Solomon</p>
    </div>
  );
}

function Container84() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Poetry</p>
    </div>
  );
}

function Container82() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[124.135px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container83 />
        <Container84 />
      </div>
    </div>
  );
}

function Icon29() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents22() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container82 />
      <Icon29 />
    </div>
  );
}

function GlassCard22() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1974.99px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents22 />
    </div>
  );
}

function Container86() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Isaiah</p>
    </div>
  );
}

function Container87() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container85() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container86 />
        <Container87 />
      </div>
    </div>
  );
}

function Icon30() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents23() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container85 />
      <Icon30 />
    </div>
  );
}

function GlassCard23() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2069.04px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents23 />
    </div>
  );
}

function Container89() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Jeremiah</p>
    </div>
  );
}

function Container90() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container88() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[66.367px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container89 />
        <Container90 />
      </div>
    </div>
  );
}

function Icon31() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents24() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container88 />
      <Icon31 />
    </div>
  );
}

function GlassCard24() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2163.09px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents24 />
    </div>
  );
}

function Container92() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Lamentations</p>
    </div>
  );
}

function Container93() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container91() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[98.126px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container92 />
        <Container93 />
      </div>
    </div>
  );
}

function Icon32() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents25() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container91 />
      <Icon32 />
    </div>
  );
}

function GlassCard25() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2257.13px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents25 />
    </div>
  );
}

function Container95() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Ezekiel</p>
    </div>
  );
}

function Container96() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container94() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container95 />
        <Container96 />
      </div>
    </div>
  );
}

function Icon33() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents26() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container94 />
      <Icon33 />
    </div>
  );
}

function GlassCard26() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2351.18px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents26 />
    </div>
  );
}

function Container98() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Daniel</p>
    </div>
  );
}

function Container99() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container97() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container98 />
        <Container99 />
      </div>
    </div>
  );
}

function Icon34() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents27() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container97 />
      <Icon34 />
    </div>
  );
}

function GlassCard27() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2445.23px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents27 />
    </div>
  );
}

function Container101() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Hosea</p>
    </div>
  );
}

function Container102() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container100() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container101 />
        <Container102 />
      </div>
    </div>
  );
}

function Icon35() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents28() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container100 />
      <Icon35 />
    </div>
  );
}

function GlassCard28() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2539.28px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents28 />
    </div>
  );
}

function Container104() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Joel</p>
    </div>
  );
}

function Container105() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container103() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container104 />
        <Container105 />
      </div>
    </div>
  );
}

function Icon36() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents29() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container103 />
      <Icon36 />
    </div>
  );
}

function GlassCard29() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2633.32px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents29 />
    </div>
  );
}

function Container107() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Amos</p>
    </div>
  );
}

function Container108() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container106() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container107 />
        <Container108 />
      </div>
    </div>
  );
}

function Icon37() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents30() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container106 />
      <Icon37 />
    </div>
  );
}

function GlassCard30() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2727.37px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents30 />
    </div>
  );
}

function Container110() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Obadiah</p>
    </div>
  );
}

function Container111() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container109() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[60.831px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container110 />
        <Container111 />
      </div>
    </div>
  );
}

function Icon38() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents31() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container109 />
      <Icon38 />
    </div>
  );
}

function GlassCard31() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2821.42px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents31 />
    </div>
  );
}

function Container113() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Jonah</p>
    </div>
  );
}

function Container114() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container112() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container113 />
        <Container114 />
      </div>
    </div>
  );
}

function Icon39() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents32() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container112 />
      <Icon39 />
    </div>
  );
}

function GlassCard32() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2915.47px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents32 />
    </div>
  );
}

function Container116() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Micah</p>
    </div>
  );
}

function Container117() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container115() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container116 />
        <Container117 />
      </div>
    </div>
  );
}

function Icon40() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents33() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container115 />
      <Icon40 />
    </div>
  );
}

function GlassCard33() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[3009.51px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents33 />
    </div>
  );
}

function Container119() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Nahum</p>
    </div>
  );
}

function Container120() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container118() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container119 />
        <Container120 />
      </div>
    </div>
  );
}

function Icon41() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents34() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container118 />
      <Icon41 />
    </div>
  );
}

function GlassCard34() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[3103.56px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents34 />
    </div>
  );
}

function Container122() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Habakkuk</p>
    </div>
  );
}

function Container123() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container121() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[72.247px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container122 />
        <Container123 />
      </div>
    </div>
  );
}

function Icon42() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents35() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container121 />
      <Icon42 />
    </div>
  );
}

function GlassCard35() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[3197.61px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents35 />
    </div>
  );
}

function Container125() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Zephaniah</p>
    </div>
  );
}

function Container126() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container124() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[76.211px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container125 />
        <Container126 />
      </div>
    </div>
  );
}

function Icon43() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents36() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container124 />
      <Icon43 />
    </div>
  );
}

function GlassCard36() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[3291.66px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents36 />
    </div>
  );
}

function Container128() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Haggai</p>
    </div>
  );
}

function Container129() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container127() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container128 />
        <Container129 />
      </div>
    </div>
  );
}

function Icon44() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents37() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container127 />
      <Icon44 />
    </div>
  );
}

function GlassCard37() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[3385.7px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents37 />
    </div>
  );
}

function Container131() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Zechariah</p>
    </div>
  );
}

function Container132() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container130() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[72.149px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container131 />
        <Container132 />
      </div>
    </div>
  );
}

function Icon45() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents38() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container130 />
      <Icon45 />
    </div>
  );
}

function GlassCard38() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[3479.75px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents38 />
    </div>
  );
}

function Container134() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Malachi</p>
    </div>
  );
}

function Container135() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Prophets</p>
    </div>
  );
}

function Container133() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.128px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container134 />
        <Container135 />
      </div>
    </div>
  );
}

function Icon46() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents39() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container133 />
      <Icon46 />
    </div>
  );
}

function GlassCard39() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[3573.8px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents39 />
    </div>
  );
}

function Container18() {
  return (
    <div className="h-[3655.855px] relative shrink-0 w-full" data-name="Container">
      <GlassCard1 />
      <GlassCard2 />
      <GlassCard3 />
      <GlassCard4 />
      <GlassCard5 />
      <GlassCard6 />
      <GlassCard7 />
      <GlassCard8 />
      <GlassCard9 />
      <GlassCard10 />
      <GlassCard11 />
      <GlassCard12 />
      <GlassCard13 />
      <GlassCard14 />
      <GlassCard15 />
      <GlassCard16 />
      <GlassCard17 />
      <GlassCard18 />
      <GlassCard19 />
      <GlassCard20 />
      <GlassCard21 />
      <GlassCard22 />
      <GlassCard23 />
      <GlassCard24 />
      <GlassCard25 />
      <GlassCard26 />
      <GlassCard27 />
      <GlassCard28 />
      <GlassCard29 />
      <GlassCard30 />
      <GlassCard31 />
      <GlassCard32 />
      <GlassCard33 />
      <GlassCard34 />
      <GlassCard35 />
      <GlassCard36 />
      <GlassCard37 />
      <GlassCard38 />
      <GlassCard39 />
    </div>
  );
}

function Container138() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Matthew</p>
    </div>
  );
}

function Container139() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Gospels</p>
    </div>
  );
}

function Container137() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[63.19px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container138 />
        <Container139 />
      </div>
    </div>
  );
}

function Icon47() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents40() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container137 />
      <Icon47 />
    </div>
  );
}

function GlassCard40() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-0 w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents40 />
    </div>
  );
}

function Container141() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Mark</p>
    </div>
  );
}

function Container142() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Gospels</p>
    </div>
  );
}

function Container140() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[52.396px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container141 />
        <Container142 />
      </div>
    </div>
  );
}

function Icon48() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents41() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container140 />
      <Icon48 />
    </div>
  );
}

function GlassCard41() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[94.05px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents41 />
    </div>
  );
}

function Container144() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Luke</p>
    </div>
  );
}

function Container145() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Gospels</p>
    </div>
  );
}

function Container143() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[52.396px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container144 />
        <Container145 />
      </div>
    </div>
  );
}

function Icon49() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents42() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container143 />
      <Icon49 />
    </div>
  );
}

function GlassCard42() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[188.09px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents42 />
    </div>
  );
}

function Container147() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">John</p>
    </div>
  );
}

function Container148() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Gospels</p>
    </div>
  );
}

function Container146() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[52.396px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container147 />
        <Container148 />
      </div>
    </div>
  );
}

function Icon50() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents43() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container146 />
      <Icon50 />
    </div>
  );
}

function GlassCard43() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[282.14px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents43 />
    </div>
  );
}

function Container150() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Acts</p>
    </div>
  );
}

function Container151() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">History</p>
    </div>
  );
}

function Container149() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[46.303px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container150 />
        <Container151 />
      </div>
    </div>
  );
}

function Icon51() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents44() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container149 />
      <Icon51 />
    </div>
  );
}

function GlassCard44() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[376.19px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents44 />
    </div>
  );
}

function Container153() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Romans</p>
    </div>
  );
}

function Container154() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container152() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[58.26px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container153 />
        <Container154 />
      </div>
    </div>
  );
}

function Icon52() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents45() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container152 />
      <Icon52 />
    </div>
  );
}

function GlassCard45() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[470.24px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents45 />
    </div>
  );
}

function Container156() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1 Corinthians</p>
    </div>
  );
}

function Container157() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container155() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[93.851px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container156 />
        <Container157 />
      </div>
    </div>
  );
}

function Icon53() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents46() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container155 />
      <Icon53 />
    </div>
  );
}

function GlassCard46() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[564.28px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents46 />
    </div>
  );
}

function Container159() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2 Corinthians</p>
    </div>
  );
}

function Container160() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container158() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[96.095px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container159 />
        <Container160 />
      </div>
    </div>
  );
}

function Icon54() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents47() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container158 />
      <Icon54 />
    </div>
  );
}

function GlassCard47() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[658.33px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents47 />
    </div>
  );
}

function Container162() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Galatians</p>
    </div>
  );
}

function Container163() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container161() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[67.137px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container162 />
        <Container163 />
      </div>
    </div>
  );
}

function Icon55() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents48() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container161 />
      <Icon55 />
    </div>
  );
}

function GlassCard48() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[752.38px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents48 />
    </div>
  );
}

function Container165() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Ephesians</p>
    </div>
  );
}

function Container166() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container164() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[73.901px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container165 />
        <Container166 />
      </div>
    </div>
  );
}

function Icon56() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents49() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container164 />
      <Icon56 />
    </div>
  );
}

function GlassCard49() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[846.43px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents49 />
    </div>
  );
}

function Container168() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Philippians</p>
    </div>
  );
}

function Container169() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container167() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[78.111px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container168 />
        <Container169 />
      </div>
    </div>
  );
}

function Icon57() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents50() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container167 />
      <Icon57 />
    </div>
  );
}

function GlassCard50() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[940.47px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents50 />
    </div>
  );
}

function Container171() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Colossians</p>
    </div>
  );
}

function Container172() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container170() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[78.356px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container171 />
        <Container172 />
      </div>
    </div>
  );
}

function Icon58() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents51() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container170 />
      <Icon58 />
    </div>
  );
}

function GlassCard51() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1034.52px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents51 />
    </div>
  );
}

function Container174() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1 Thessalonians</p>
    </div>
  );
}

function Container175() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container173() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[114.668px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container174 />
        <Container175 />
      </div>
    </div>
  );
}

function Icon59() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents52() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container173 />
      <Icon59 />
    </div>
  );
}

function GlassCard52() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1128.57px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents52 />
    </div>
  );
}

function Container177() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2 Thessalonians</p>
    </div>
  );
}

function Container178() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container176() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[116.896px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container177 />
        <Container178 />
      </div>
    </div>
  );
}

function Icon60() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents53() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container176 />
      <Icon60 />
    </div>
  );
}

function GlassCard53() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1222.61px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents53 />
    </div>
  );
}

function Container180() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1 Timothy</p>
    </div>
  );
}

function Container181() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container179() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[70.02px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container180 />
        <Container181 />
      </div>
    </div>
  );
}

function Icon61() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents54() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container179 />
      <Icon61 />
    </div>
  );
}

function GlassCard54() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1316.66px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents54 />
    </div>
  );
}

function Container183() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2 Timothy</p>
    </div>
  );
}

function Container184() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container182() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[72.247px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container183 />
        <Container184 />
      </div>
    </div>
  );
}

function Icon62() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents55() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container182 />
      <Icon62 />
    </div>
  );
}

function GlassCard55() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1410.71px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents55 />
    </div>
  );
}

function Container186() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Titus</p>
    </div>
  );
}

function Container187() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container185() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[50.349px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container186 />
        <Container187 />
      </div>
    </div>
  );
}

function Icon63() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents56() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container185 />
      <Icon63 />
    </div>
  );
}

function GlassCard56() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1504.76px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents56 />
    </div>
  );
}

function Container189() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Philemon</p>
    </div>
  );
}

function Container190() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container188() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[66.924px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container189 />
        <Container190 />
      </div>
    </div>
  );
}

function Icon64() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents57() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container188 />
      <Icon64 />
    </div>
  );
}

function GlassCard57() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1598.8px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents57 />
    </div>
  );
}

function Container192() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Hebrews</p>
    </div>
  );
}

function Container193() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container191() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[64.172px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container192 />
        <Container193 />
      </div>
    </div>
  );
}

function Icon65() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents58() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container191 />
      <Icon65 />
    </div>
  );
}

function GlassCard58() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1692.85px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents58 />
    </div>
  );
}

function Container195() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">James</p>
    </div>
  );
}

function Container196() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container194() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[50.349px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container195 />
        <Container196 />
      </div>
    </div>
  );
}

function Icon66() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents59() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container194 />
      <Icon66 />
    </div>
  );
}

function GlassCard59() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1786.9px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents59 />
    </div>
  );
}

function Container198() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1 Peter</p>
    </div>
  );
}

function Container199() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container197() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[50.349px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container198 />
        <Container199 />
      </div>
    </div>
  );
}

function Icon67() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents60() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container197 />
      <Icon67 />
    </div>
  );
}

function GlassCard60() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1880.95px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents60 />
    </div>
  );
}

function Container201() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2 Peter</p>
    </div>
  );
}

function Container202() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container200() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[51.97px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container201 />
        <Container202 />
      </div>
    </div>
  );
}

function Icon68() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents61() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container200 />
      <Icon68 />
    </div>
  );
}

function GlassCard61() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[1974.99px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents61 />
    </div>
  );
}

function Container204() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1 John</p>
    </div>
  );
}

function Container205() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container203() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[50.349px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container204 />
        <Container205 />
      </div>
    </div>
  );
}

function Icon69() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents62() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container203 />
      <Icon69 />
    </div>
  );
}

function GlassCard62() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2069.04px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents62 />
    </div>
  );
}

function Container207() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2 John</p>
    </div>
  );
}

function Container208() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container206() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[50.349px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container207 />
        <Container208 />
      </div>
    </div>
  );
}

function Icon70() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents63() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container206 />
      <Icon70 />
    </div>
  );
}

function GlassCard63() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2163.09px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents63 />
    </div>
  );
}

function Container210() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">3 John</p>
    </div>
  );
}

function Container211() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container209() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[50.349px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container210 />
        <Container211 />
      </div>
    </div>
  );
}

function Icon71() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents64() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container209 />
      <Icon71 />
    </div>
  );
}

function GlassCard64() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2257.14px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents64 />
    </div>
  );
}

function Container213() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Jude</p>
    </div>
  );
}

function Container214() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Epistles</p>
    </div>
  );
}

function Container212() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[50.349px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.997px] items-start relative size-full">
        <Container213 />
        <Container214 />
      </div>
    </div>
  );
}

function Icon72() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents65() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container212 />
      <Icon72 />
    </div>
  );
}

function GlassCard65() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2351.18px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents65 />
    </div>
  );
}

function Container216() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Revelation</p>
    </div>
  );
}

function Container217() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Container">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Revelation</p>
    </div>
  );
}

function Container215() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[74.999px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Container216 />
        <Container217 />
      </div>
    </div>
  );
}

function Icon73() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2800eb00} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function BooksTableOfContents66() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="BooksTableOfContents">
      <Container215 />
      <Icon73 />
    </div>
  );
}

function GlassCard66() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex flex-col h-[82.058px] items-start left-0 pb-[1.048px] pt-[17.034px] px-[21.047px] rounded-[28px] top-[2445.23px] w-[342.007px]" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <BooksTableOfContents66 />
    </div>
  );
}

function Container136() {
  return (
    <div className="h-[2527.287px] relative shrink-0 w-full" data-name="Container">
      <GlassCard40 />
      <GlassCard41 />
      <GlassCard42 />
      <GlassCard43 />
      <GlassCard44 />
      <GlassCard45 />
      <GlassCard46 />
      <GlassCard47 />
      <GlassCard48 />
      <GlassCard49 />
      <GlassCard50 />
      <GlassCard51 />
      <GlassCard52 />
      <GlassCard53 />
      <GlassCard54 />
      <GlassCard55 />
      <GlassCard56 />
      <GlassCard57 />
      <GlassCard58 />
      <GlassCard59 />
      <GlassCard60 />
      <GlassCard61 />
      <GlassCard62 />
      <GlassCard63 />
      <GlassCard64 />
      <GlassCard65 />
      <GlassCard66 />
    </div>
  );
}

function Container17() {
  return (
    <div className="absolute content-stretch flex flex-col gap-[91.951px] h-[6359.051px] items-start left-0 pt-[59.963px] px-[23.995px] top-[186.03px] w-[389.996px]" data-name="Container">
      <Container18 />
      <Container136 />
    </div>
  );
}

function Heading1() {
  return (
    <div className="absolute h-[19.999px] left-[23.99px] top-[198.02px] w-[342.007px]" data-name="Heading 2">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[0.5496px] whitespace-nowrap">OLD TESTAMENT</p>
    </div>
  );
}

function Heading2() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.5)] h-[19.999px] left-[23.99px] top-[3945.83px] w-[342.007px]" data-name="Heading 2">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[0.5496px] whitespace-nowrap">NEW TESTAMENT</p>
    </div>
  );
}

function Icon74() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p1d9abf40} id="Vector" stroke="var(--stroke-0, #101828)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
          <path d="M15.8322 9.99928H4.16637" id="Vector_2" stroke="var(--stroke-0, #101828)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function Button5() {
  return (
    <div className="bg-[rgba(255,255,255,0.8)] relative rounded-[35173300px] shrink-0 size-[39.997px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[35173300px]" />
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex items-center justify-center pl-[1.048px] pr-[1.064px] py-[1.048px] relative size-full">
        <Icon74 />
      </div>
    </div>
  );
}

function Heading3() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[131.113px]" data-name="Heading 1">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Books of the Bible</p>
      </div>
    </div>
  );
}

function Container219() {
  return (
    <div className="content-stretch flex gap-[15.986px] h-[39.997px] items-center relative shrink-0 w-full" data-name="Container">
      <Button5 />
      <Heading3 />
    </div>
  );
}

function TextInput() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] h-[50.054px] left-0 rounded-[20px] top-0 w-[342.007px]" data-name="Text Input">
      <div className="content-stretch flex items-center overflow-clip pl-[48px] pr-[16px] py-[12px] relative rounded-[inherit] size-full">
        <p className="font-['Inter:Regular',sans-serif] font-normal leading-[normal] not-italic relative shrink-0 text-[#99a1af] text-[16px] tracking-[-0.3125px] whitespace-nowrap">Search book or chapter</p>
      </div>
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
    </div>
  );
}

function Icon75() {
  return (
    <div className="absolute left-[15.99px] size-[19.999px] top-[15.03px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p15053100} id="Vector" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
          <path d={svgPaths.p27b1bf80} id="Vector_2" stroke="var(--stroke-0, #99A1AF)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function Container220() {
  return (
    <div className="h-[50.054px] relative shrink-0 w-full" data-name="Container">
      <TextInput />
      <Icon75 />
    </div>
  );
}

function Container218() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.6)] content-stretch flex flex-col gap-[23.995px] h-[130px] items-start left-0 px-[23.995px] top-[56px] w-[390px]" data-name="Container">
      <Container219 />
      <Container220 />
    </div>
  );
}

function BooksTableOfContents() {
  return (
    <div className="absolute h-[6614px] left-[0.46px] overflow-clip top-0 w-[390px]" data-name="BooksTableOfContents">
      <Container17 />
      <Heading1 />
      <Heading2 />
      <Container218 />
    </div>
  );
}

function Text12() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-[38.752px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#101828] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">09:36</p>
      </div>
    </div>
  );
}

function Icon76() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[16.985px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 16.9849 11.9893">
        <g clipPath="url(#clip0_5_1186)" id="Icon">
          <path d={svgPaths.p7284d00} fill="var(--fill-0, #101828)" id="Vector" />
          <path d={svgPaths.p3c5702c0} fill="var(--fill-0, #101828)" id="Vector_2" />
          <path d={svgPaths.p1df71400} fill="var(--fill-0, #101828)" id="Vector_3" />
        </g>
        <defs>
          <clipPath id="clip0_5_1186">
            <rect fill="white" height="11.9893" width="16.9849" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Icon77() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[15.986px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 15.9857 11.9893">
        <g clipPath="url(#clip0_5_1201)" id="Icon">
          <path clipRule="evenodd" d={svgPaths.p2d3ad900} fill="var(--fill-0, #101828)" fillRule="evenodd" id="Vector" />
        </g>
        <defs>
          <clipPath id="clip0_5_1201">
            <rect fill="white" height="11.9893" width="15.9857" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Icon78() {
  return (
    <div className="h-[11.997px] relative shrink-0 w-[24.994px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 24.9941 11.9972">
        <g clipPath="url(#clip0_5_1174)" id="Icon">
          <path d={svgPaths.p190a8d00} id="Vector" stroke="var(--stroke-0, #101828)" strokeWidth="0.999764" />
          <path d={svgPaths.p61b6d00} fill="var(--fill-0, #101828)" id="Vector_2" />
          <path d={svgPaths.p3a0b9980} fill="var(--fill-0, #101828)" id="Vector_3" />
        </g>
        <defs>
          <clipPath id="clip0_5_1174">
            <rect fill="white" height="11.9972" width="24.9941" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Container222() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[69.954px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex gap-[5.995px] items-center relative size-full">
        <Icon76 />
        <Icon77 />
        <Icon78 />
      </div>
    </div>
  );
}

function Container221() {
  return (
    <div className="absolute content-stretch flex h-[55.999px] items-center justify-between left-0 px-[23.995px] top-0 w-[389.996px]" data-name="Container">
      <Text12 />
      <Container222 />
    </div>
  );
}

function App1() {
  return (
    <div className="bg-[rgba(255,255,255,0)] h-[1346px] overflow-clip relative shadow-[0px_25px_50px_-12px_rgba(0,0,0,0.25)] shrink-0 w-full" data-name="App">
      <Container15 />
      <BooksTableOfContents />
      <Container221 />
    </div>
  );
}

function TableOfContents() {
  return (
    <div className="absolute bg-white content-stretch flex flex-col h-[1363px] items-start left-[39px] pl-[1.54px] pr-[1.556px] top-[142px] w-[393px]" data-name="Table of Contents">
      <App1 />
    </div>
  );
}

function Container224() {
  return <div className="absolute bg-[#fbfaf5] h-[852.224px] left-0 top-0 w-[389.996px]" data-name="Container" />;
}

function Container223() {
  return (
    <div className="absolute h-[852.224px] left-0 top-0 w-[389.996px]" data-name="Container">
      <Container224 />
    </div>
  );
}

function Icon79() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p1d9abf40} id="Vector" stroke="var(--stroke-0, #101828)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
          <path d="M15.8322 9.99928H4.16637" id="Vector_2" stroke="var(--stroke-0, #101828)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function Button6() {
  return (
    <div className="bg-[rgba(255,255,255,0.8)] relative rounded-[35173300px] shrink-0 size-[39.997px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[35173300px]" />
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex items-center justify-center pl-[1.048px] pr-[1.064px] py-[1.048px] relative size-full">
        <Icon79 />
      </div>
    </div>
  );
}

function Heading4() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[131.113px]" data-name="Heading 1">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Books</p>
      </div>
    </div>
  );
}

function Container227() {
  return (
    <div className="flex-[1_0_0] h-[39.997px] min-h-px min-w-px relative" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex gap-[15.986px] items-center relative size-full">
        <Button6 />
        <Heading4 />
      </div>
    </div>
  );
}

function Icon80() {
  return (
    <div className="relative shrink-0 size-[19.999px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 19.9986 19.9986">
        <g id="Icon">
          <path d={svgPaths.p2c3acb80} id="Vector" stroke="var(--stroke-0, #4A5565)" strokeLinecap="round" strokeLinejoin="round" strokeWidth="1.66655" />
        </g>
      </svg>
    </div>
  );
}

function Button7() {
  return (
    <div className="bg-[rgba(255,255,255,0.8)] relative rounded-[35173300px] shrink-0 size-[39.997px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[35173300px]" />
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex items-center justify-center pl-[1.048px] pr-[1.064px] py-[1.048px] relative size-full">
        <Icon80 />
      </div>
    </div>
  );
}

function Container226() {
  return (
    <div className="h-[39.997px] relative shrink-0 w-full" data-name="Container">
      <div className="flex flex-row items-center size-full">
        <div className="content-stretch flex items-center justify-between relative size-full">
          <Container227 />
          <Button7 />
        </div>
      </div>
    </div>
  );
}

function Heading5() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Heading 1">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#101828] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">Genesis</p>
    </div>
  );
}

function Paragraph8() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#6a7282] text-[14px] top-[0.05px] tracking-[-0.1504px] w-[120px]">50 Chapters • Law</p>
    </div>
  );
}

function Container225() {
  return (
    <div className="bg-[rgba(255,255,255,0.6)] h-[139px] relative shrink-0 w-full" data-name="Container">
      <div className="content-stretch flex flex-col gap-[11.989px] items-start px-[23.995px] relative size-full">
        <Container226 />
        <Heading5 />
        <Paragraph8 />
      </div>
    </div>
  );
}

function ChapterView1() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="ChapterView">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#101828] text-[14px] top-[0.05px] tracking-[0.5496px] whitespace-nowrap">ABOUT THIS BOOK</p>
    </div>
  );
}

function ChapterView2() {
  return (
    <div className="h-[68.251px] relative shrink-0 w-full" data-name="ChapterView">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[22.75px] left-0 not-italic text-[#4a5565] text-[14px] top-[0.1px] tracking-[-0.1504px] w-[295px]">{`Genesis records the creation of the world, the beginnings of humanity, and the covenant with Abraham's descendants.`}</p>
    </div>
  );
}

function GlassCard67() {
  return (
    <div className="bg-[rgba(255,255,255,0.8)] h-[142.332px] relative rounded-[28px] shrink-0 w-full" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <div className="content-stretch flex flex-col gap-[11.989px] items-start pb-[1.048px] pt-[21.047px] px-[21.047px] relative size-full">
        <ChapterView1 />
        <ChapterView2 />
      </div>
    </div>
  );
}

function Paragraph9() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#4a5565] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">Continue Reading</p>
    </div>
  );
}

function Paragraph10() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-full" data-name="Paragraph">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-[-0.04px] not-italic text-[#101828] text-[16px] top-[-1.4px] tracking-[-0.3125px] w-[88px]">Chapter 1</p>
    </div>
  );
}

function Container229() {
  return (
    <div className="h-[47.99px] relative shrink-0 w-[114.259px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex flex-col gap-[3.996px] items-start relative size-full">
        <Paragraph9 />
        <Paragraph10 />
      </div>
    </div>
  );
}

function Container230() {
  return (
    <div className="bg-[#155dfc] h-[39.981px] relative rounded-[35173300px] shrink-0 w-[72.657px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-[20px] not-italic text-[14px] text-white top-[10.04px] tracking-[-0.1504px] whitespace-nowrap">Read</p>
      </div>
    </div>
  );
}

function ChapterView3() {
  return (
    <div className="content-stretch flex h-[47.99px] items-center justify-between relative shrink-0 w-full" data-name="ChapterView">
      <Container229 />
      <Container230 />
    </div>
  );
}

function GlassCard68() {
  return (
    <div className="bg-[rgba(255,255,255,0.8)] h-[90.084px] relative rounded-[28px] shrink-0 w-full" data-name="GlassCard">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[28px] shadow-[0px_8px_32px_0px_rgba(31,38,135,0.15)]" />
      <div className="content-stretch flex flex-col items-start pb-[1.048px] pt-[21.047px] px-[21.047px] relative size-full">
        <ChapterView3 />
      </div>
    </div>
  );
}

function Heading6() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-full" data-name="Heading 3">
      <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#101828] text-[14px] top-[0.05px] tracking-[0.5496px] whitespace-nowrap">SELECT A CHAPTER TO BEGIN READING</p>
    </div>
  );
}

function Text13() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[7.108px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[16px] text-white top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">1</p>
      </div>
    </div>
  );
}

function Button8() {
  return (
    <div className="absolute bg-[#155dfc] content-stretch flex items-center justify-center left-0 rounded-[20px] shadow-[0px_10px_15px_0px_rgba(21,93,252,0.3),0px_4px_6px_0px_rgba(21,93,252,0.3)] size-[58.8px] top-0" data-name="Button">
      <Text13 />
    </div>
  );
}

function Text14() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[9.352px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">2</p>
      </div>
    </div>
  );
}

function Button9() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] p-[1.048px] rounded-[20px] size-[58.816px] top-0" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text14 />
    </div>
  );
}

function Text15() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[9.729px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">3</p>
      </div>
    </div>
  );
}

function Button10() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] p-[1.048px] rounded-[20px] size-[58.8px] top-0" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text15 />
    </div>
  );
}

function Text16() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[9.991px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">4</p>
      </div>
    </div>
  );
}

function Button11() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-0" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text16 />
    </div>
  );
}

function Text17() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[9.582px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">5</p>
      </div>
    </div>
  );
}

function Button12() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] p-[1.048px] rounded-[20px] size-[58.816px] top-0" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text17 />
    </div>
  );
}

function Text18() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[9.876px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">6</p>
      </div>
    </div>
  );
}

function Button13() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[70.81px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text18 />
    </div>
  );
}

function Text19() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[8.795px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">7</p>
      </div>
    </div>
  );
}

function Button14() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] p-[1.048px] rounded-[20px] size-[58.816px] top-[70.81px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text19 />
    </div>
  );
}

function Text20() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[9.909px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">8</p>
      </div>
    </div>
  );
}

function Button15() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[70.81px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text20 />
    </div>
  );
}

function Text21() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[9.876px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">9</p>
      </div>
    </div>
  );
}

function Button16() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] p-[1.048px] rounded-[20px] size-[58.816px] top-[70.81px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text21 />
    </div>
  );
}

function Text22() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.887px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">10</p>
      </div>
    </div>
  );
}

function Button17() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] p-[1.048px] rounded-[20px] size-[58.816px] top-[70.81px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text22 />
    </div>
  );
}

function Text23() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[14.217px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">11</p>
      </div>
    </div>
  );
}

function Button18() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 p-[1.048px] rounded-[20px] size-[58.8px] top-[141.61px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text23 />
    </div>
  );
}

function Text24() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.461px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">12</p>
      </div>
    </div>
  );
}

function Button19() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] p-[1.048px] rounded-[20px] size-[58.816px] top-[141.61px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text24 />
    </div>
  );
}

function Text25() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.837px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">13</p>
      </div>
    </div>
  );
}

function Button20() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] p-[1.048px] rounded-[20px] size-[58.8px] top-[141.61px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text25 />
    </div>
  );
}

function Text26() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[17.1px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">14</p>
      </div>
    </div>
  );
}

function Button21() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[141.61px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text26 />
    </div>
  );
}

function Text27() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.69px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">15</p>
      </div>
    </div>
  );
}

function Button22() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] p-[1.048px] rounded-[20px] size-[58.816px] top-[141.61px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text27 />
    </div>
  );
}

function Text28() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.985px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">16</p>
      </div>
    </div>
  );
}

function Button23() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[212.42px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text28 />
    </div>
  );
}

function Text29() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[15.904px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">17</p>
      </div>
    </div>
  );
}

function Button24() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] p-[1.048px] rounded-[20px] size-[58.816px] top-[212.42px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text29 />
    </div>
  );
}

function Text30() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[17.018px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">18</p>
      </div>
    </div>
  );
}

function Button25() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[212.42px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text30 />
    </div>
  );
}

function Text31() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.985px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">19</p>
      </div>
    </div>
  );
}

function Button26() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] p-[1.048px] rounded-[20px] size-[58.816px] top-[212.42px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text31 />
    </div>
  );
}

function Text32() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.114px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">20</p>
      </div>
    </div>
  );
}

function Button27() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] p-[1.048px] rounded-[20px] size-[58.816px] top-[212.42px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text32 />
    </div>
  );
}

function Text33() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.461px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">21</p>
      </div>
    </div>
  );
}

function Button28() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[283.22px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text33 />
    </div>
  );
}

function Text34() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[18.688px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">22</p>
      </div>
    </div>
  );
}

function Button29() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] p-[1.048px] rounded-[20px] size-[58.816px] top-[283.22px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text34 />
    </div>
  );
}

function Text35() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.065px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">23</p>
      </div>
    </div>
  );
}

function Button30() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] p-[1.048px] rounded-[20px] size-[58.8px] top-[283.22px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text35 />
    </div>
  );
}

function Text36() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.098px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">24</p>
      </div>
    </div>
  );
}

function Button31() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[283.22px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text36 />
    </div>
  );
}

function Text37() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[18.918px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">25</p>
      </div>
    </div>
  );
}

function Button32() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] p-[1.048px] rounded-[20px] size-[58.816px] top-[283.22px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text37 />
    </div>
  );
}

function Text38() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.229px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">26</p>
      </div>
    </div>
  );
}

function Button33() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 p-[1.048px] rounded-[20px] size-[58.8px] top-[354.03px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text38 />
    </div>
  );
}

function Text39() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[18.148px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">27</p>
      </div>
    </div>
  );
}

function Button34() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[354.03px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text39 />
    </div>
  );
}

function Text40() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.262px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">28</p>
      </div>
    </div>
  );
}

function Button35() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] p-[1.048px] rounded-[20px] size-[58.8px] top-[354.03px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text40 />
    </div>
  );
}

function Text41() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.229px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">29</p>
      </div>
    </div>
  );
}

function Button36() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[354.03px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text41 />
    </div>
  );
}

function Text42() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.491px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">30</p>
      </div>
    </div>
  );
}

function Button37() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[354.03px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text42 />
    </div>
  );
}

function Text43() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.837px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">31</p>
      </div>
    </div>
  );
}

function Button38() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 p-[1.048px] rounded-[20px] size-[58.8px] top-[424.83px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text43 />
    </div>
  );
}

function Text44() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.065px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">32</p>
      </div>
    </div>
  );
}

function Button39() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[424.83px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text44 />
    </div>
  );
}

function Text45() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.442px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">33</p>
      </div>
    </div>
  );
}

function Button40() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[424.83px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text45 />
    </div>
  );
}

function Text46() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.704px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">34</p>
      </div>
    </div>
  );
}

function Button41() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] p-[1.048px] rounded-[20px] size-[58.816px] top-[424.83px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text46 />
    </div>
  );
}

function Text47() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.294px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">35</p>
      </div>
    </div>
  );
}

function Button42() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[424.83px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text47 />
    </div>
  );
}

function Text48() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.605px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">36</p>
      </div>
    </div>
  );
}

function Button43() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[495.64px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text48 />
    </div>
  );
}

function Text49() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[18.524px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">37</p>
      </div>
    </div>
  );
}

function Button44() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] p-[1.048px] rounded-[20px] size-[58.816px] top-[495.64px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text49 />
    </div>
  );
}

function Text50() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.622px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">38</p>
      </div>
    </div>
  );
}

function Button45() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] p-[1.048px] rounded-[20px] size-[58.8px] top-[495.64px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text50 />
    </div>
  );
}

function Text51() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.605px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">39</p>
      </div>
    </div>
  );
}

function Button46() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] p-[1.048px] rounded-[20px] size-[58.816px] top-[495.64px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text51 />
    </div>
  );
}

function Text52() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.753px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">40</p>
      </div>
    </div>
  );
}

function Button47() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[495.64px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text52 />
    </div>
  );
}

function Text53() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[16.936px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">41</p>
      </div>
    </div>
  );
}

function Button48() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 p-[1.048px] rounded-[20px] size-[58.8px] top-[566.45px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text53 />
    </div>
  );
}

function Text54() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.327px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">42</p>
      </div>
    </div>
  );
}

function Button49() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.816px] top-[566.45px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text54 />
    </div>
  );
}

function Text55() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.704px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">43</p>
      </div>
    </div>
  );
}

function Button50() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[566.45px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text55 />
    </div>
  );
}

function Text56() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.966px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">44</p>
      </div>
    </div>
  );
}

function Button51() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] p-[1.048px] rounded-[20px] size-[58.816px] top-[566.45px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text56 />
    </div>
  );
}

function Text57() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.573px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">45</p>
      </div>
    </div>
  );
}

function Button52() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] p-[1.048px] rounded-[20px] size-[58.816px] top-[566.45px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text57 />
    </div>
  );
}

function Text58() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.868px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">46</p>
      </div>
    </div>
  );
}

function Button53() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-0 pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[637.25px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text58 />
    </div>
  );
}

function Text59() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[18.787px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">47</p>
      </div>
    </div>
  );
}

function Button54() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[70.79px] p-[1.048px] rounded-[20px] size-[58.816px] top-[637.25px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text59 />
    </div>
  );
}

function Text60() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.9px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">48</p>
      </div>
    </div>
  );
}

function Button55() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[141.6px] pl-[1.048px] pr-[1.064px] py-[1.048px] rounded-[20px] size-[58.8px] top-[637.25px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text60 />
    </div>
  );
}

function Text61() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.868px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">49</p>
      </div>
    </div>
  );
}

function Button56() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[212.38px] p-[1.048px] rounded-[20px] size-[58.816px] top-[637.25px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text61 />
    </div>
  );
}

function Text62() {
  return (
    <div className="h-[23.995px] relative shrink-0 w-[19.343px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[24px] left-0 not-italic text-[#364153] text-[16px] top-[-0.9px] tracking-[-0.3125px] whitespace-nowrap">50</p>
      </div>
    </div>
  );
}

function Button57() {
  return (
    <div className="absolute bg-[rgba(255,255,255,0.8)] content-stretch flex items-center justify-center left-[283.19px] p-[1.048px] rounded-[20px] size-[58.816px] top-[637.25px]" data-name="Button">
      <div aria-hidden="true" className="absolute border-[1.048px] border-[rgba(255,255,255,0.4)] border-solid inset-0 pointer-events-none rounded-[20px]" />
      <Text62 />
    </div>
  );
}

function Container232() {
  return (
    <div className="h-[696.068px] relative shrink-0 w-full" data-name="Container">
      <Button8 />
      <Button9 />
      <Button10 />
      <Button11 />
      <Button12 />
      <Button13 />
      <Button14 />
      <Button15 />
      <Button16 />
      <Button17 />
      <Button18 />
      <Button19 />
      <Button20 />
      <Button21 />
      <Button22 />
      <Button23 />
      <Button24 />
      <Button25 />
      <Button26 />
      <Button27 />
      <Button28 />
      <Button29 />
      <Button30 />
      <Button31 />
      <Button32 />
      <Button33 />
      <Button34 />
      <Button35 />
      <Button36 />
      <Button37 />
      <Button38 />
      <Button39 />
      <Button40 />
      <Button41 />
      <Button42 />
      <Button43 />
      <Button44 />
      <Button45 />
      <Button46 />
      <Button47 />
      <Button48 />
      <Button49 />
      <Button50 />
      <Button51 />
      <Button52 />
      <Button53 />
      <Button54 />
      <Button55 />
      <Button56 />
      <Button57 />
    </div>
  );
}

function Container231() {
  return (
    <div className="content-stretch flex flex-col gap-[15.986px] h-[732.052px] items-start relative shrink-0 w-full" data-name="Container">
      <Heading6 />
      <Container232 />
    </div>
  );
}

function Container228() {
  return (
    <div className="h-[1012px] relative shrink-0 w-full" data-name="Container">
      <div className="content-stretch flex flex-col gap-[23.995px] items-start px-[23.995px] relative size-full">
        <GlassCard67 />
        <GlassCard68 />
        <Container231 />
      </div>
    </div>
  );
}

function ChapterView() {
  return (
    <div className="absolute content-stretch flex flex-col gap-[15.986px] h-[1326px] items-start left-[0.46px] overflow-clip pt-[55.999px] top-0 w-[390px]" data-name="ChapterView">
      <Container225 />
      <Container228 />
    </div>
  );
}

function Text63() {
  return (
    <div className="h-[19.999px] relative shrink-0 w-[38.752px]" data-name="Text">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid relative size-full">
        <p className="absolute font-['Inter:Regular',sans-serif] font-normal leading-[20px] left-0 not-italic text-[#101828] text-[14px] top-[0.05px] tracking-[-0.1504px] whitespace-nowrap">09:36</p>
      </div>
    </div>
  );
}

function Icon81() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[16.985px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 16.9849 11.9893">
        <g clipPath="url(#clip0_5_1186)" id="Icon">
          <path d={svgPaths.p7284d00} fill="var(--fill-0, #101828)" id="Vector" />
          <path d={svgPaths.p3c5702c0} fill="var(--fill-0, #101828)" id="Vector_2" />
          <path d={svgPaths.p1df71400} fill="var(--fill-0, #101828)" id="Vector_3" />
        </g>
        <defs>
          <clipPath id="clip0_5_1186">
            <rect fill="white" height="11.9893" width="16.9849" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Icon82() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[15.986px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 15.9857 11.9893">
        <g clipPath="url(#clip0_5_1201)" id="Icon">
          <path clipRule="evenodd" d={svgPaths.p2d3ad900} fill="var(--fill-0, #101828)" fillRule="evenodd" id="Vector" />
        </g>
        <defs>
          <clipPath id="clip0_5_1201">
            <rect fill="white" height="11.9893" width="15.9857" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Icon83() {
  return (
    <div className="h-[11.997px] relative shrink-0 w-[24.994px]" data-name="Icon">
      <svg className="absolute block size-full" fill="none" preserveAspectRatio="none" viewBox="0 0 24.9941 11.9972">
        <g clipPath="url(#clip0_5_1174)" id="Icon">
          <path d={svgPaths.p190a8d00} id="Vector" stroke="var(--stroke-0, #101828)" strokeWidth="0.999764" />
          <path d={svgPaths.p61b6d00} fill="var(--fill-0, #101828)" id="Vector_2" />
          <path d={svgPaths.p3a0b9980} fill="var(--fill-0, #101828)" id="Vector_3" />
        </g>
        <defs>
          <clipPath id="clip0_5_1174">
            <rect fill="white" height="11.9972" width="24.9941" />
          </clipPath>
        </defs>
      </svg>
    </div>
  );
}

function Container234() {
  return (
    <div className="h-[11.989px] relative shrink-0 w-[69.954px]" data-name="Container">
      <div className="bg-clip-padding border-0 border-[transparent] border-solid content-stretch flex gap-[5.995px] items-center relative size-full">
        <Icon81 />
        <Icon82 />
        <Icon83 />
      </div>
    </div>
  );
}

function Container233() {
  return (
    <div className="absolute content-stretch flex h-[55.999px] items-center justify-between left-0 px-[23.995px] top-0 w-[389.996px]" data-name="Container">
      <Text63 />
      <Container234 />
    </div>
  );
}

function App2() {
  return (
    <div className="bg-[rgba(255,255,255,0)] h-[1326px] overflow-clip relative shadow-[0px_25px_50px_-12px_rgba(0,0,0,0.25)] shrink-0 w-full" data-name="App">
      <Container223 />
      <ChapterView />
      <Container233 />
    </div>
  );
}

function TableOfContentsBoookChapters() {
  return (
    <div className="absolute bg-white content-stretch flex flex-col h-[1326px] items-start left-[528px] pl-[1.54px] pr-[1.556px] top-[142px] w-[393px]" data-name="Table of Contents - Boook Chapters">
      <App2 />
    </div>
  );
}

export default function ReadMode() {
  return (
    <div className="bg-white relative size-full" data-name="Read mode">
      <ReadingMode />
      <TableOfContents />
      <TableOfContentsBoookChapters />
    </div>
  );
}