Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EgITZ-0002R3-UD
	for mharc-grub-devel@gnu.org; Sun, 27 Nov 2005 04:05:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EgITX-0002Qr-3B
	for grub-devel@gnu.org; Sun, 27 Nov 2005 04:05:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EgITV-0002QX-1W
	for grub-devel@gnu.org; Sun, 27 Nov 2005 04:05:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EgITT-0002QJ-LW
	for grub-devel@gnu.org; Sun, 27 Nov 2005 04:05:32 -0500
Received: from [64.233.162.198] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EgITT-0000Rq-7m
	for grub-devel@gnu.org; Sun, 27 Nov 2005 04:05:31 -0500
Received: by zproxy.gmail.com with SMTP id x3so2168661nzd
	for <grub-devel@gnu.org>; Sun, 27 Nov 2005 01:05:30 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:in-reply-to:references:mime-version:x-gpgmail-state:content-type:message-id:cc:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=ZPXP1rmmNd9zqtyuEXlNfMaEsxYdC8tcUa6H7/C+DNRwn4JPCJ6kJPPOx1lo93gNKslKjSXgCs/BCLYxRuEvo5XTrtNCkbL4USEGGI7gNi6y5TxU6LlELeXTISYksEBZVk7FYA59P/A4CmhsbSYso0fKh8tB6zd7J7+nsHVf1r4=
Received: by 10.36.250.46 with SMTP id x46mr2384981nzh;
	Sun, 27 Nov 2005 01:05:30 -0800 (PST)
Received: from ?192.168.1.101? ( [64.135.199.23])
	by mx.gmail.com with ESMTP id 14sm5793070nzp.2005.11.27.01.05.29;
	Sun, 27 Nov 2005 01:05:29 -0800 (PST)
In-Reply-To: <DD5C2ADA-BB14-4AA7-A321-BA5BEDE36347@gmail.com>
References: <DD5C2ADA-BB14-4AA7-A321-BA5BEDE36347@gmail.com>
Mime-Version: 1.0 (Apple Message framework v746.2)
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <7A608D8E-3D8B-49EA-95AE-26D4B1DF26C9@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Sun, 27 Nov 2005 03:05:26 -0600
To: Andrei Warkentin <andrey.warkentin@gmail.com>
X-Mailer: Apple Mail (2.746.2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: PowerPC C++ kernel woes.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 27 Nov 2005 09:05:36 -0000

Hello,

I would just like to provide an update and re-cast some of my  
questions. I've tried doing various things, and initially I put sbss/ 
sdata in different sections, however I kept getting CLAIM failed  
while trying to boot the file. I later completely rewrote my linker  
script (which I'll paste at the end of this email), sticking in sbss 
{1,2} into the bss section, and sdata{1,2} into data section, during  
which I found out I forgot about .gnu.linkonce.sb. The file loaded  
and worked just fine after that, and I presume it  was because of the  
now non-missing  .gnu.linkonce.sb and not because of I coalesced the  
sdata/sbss sections. Somewhere in the last 6 hours I've even tried  
converting to XCOFF (using objcopy), but I would get "bad omagic"  
from OF.

So now that works, which is good :). But what about _SDA_BASE_ and  
SDA_BASE2_? The linker sticks these at the very end. If I disassemble  
my kernel, I don't see any references to r13, r14 or _SDA_BASE_/ 
_SDA_BASE2_. Do I need to care about these? Somehow it seems the  
small data/bss can be accessed without these, which seems to  
contradict what I've gathered from the PowerPC EABI document. Hmmm.

I've examined the build instructions for GRUB2 (under conf/), and  
nothing special appears to be done aside from linking at 2MB (that  
is, no handling of SDA_BASE-stuff). AFAIK, some default ld-script is  
used while building GRUB2. Am I correct? Is this the standard ld- 
script used to be exec-objects under PPCLinux?

My other question is one of alignment. Looking at various PPC-related  
ld-scripts I found through Google, a lot seem concerned with aligning  
data/bss by 4 bytes or by 8. Is there any reason for this? AFAIK, the  
default linux one does not care about alignment a whole lot. As far  
as I understand, PPC can cope with misaligned data in hardware. I  
know that, on the x86 some cpu structures (like the GDT) have to be  
aligned...

Thanks again for all of your help. I'm attaching my current ld script  
in case someone is interested.

/*
    Output will be an ELF file, that can be
    loaded by OpenFirmware 3.0 on a PowerMac.
*/
OUTPUT_FORMAT("elf32-powerpc")

/* Defined in head.cpp */
ENTRY(ld_start)
SECTIONS
{

/* Kernel will be linked at 2MB. */
. = 0x200000;

/* The text section is already page
     aligned since 2MB is page aligned.
*/
.text : {

   /* Symbols to mark start of section. */
   ld_text = .;

   /* Code. */
   *(.text)
   *(.text.*)

   /* C++ templates/vtables. */
   *(.gnu.linkonce.t.*)

   /* Read-only data (ELF only). */
   *(.rodata)
   *(.rodata.*)
   *(.gnu.linkonce.r.*)
/* C++ global/static constructors. */
   ld_text_ctors = .;
   *(SORT(.ctor*))
   ld_text_ctors_end = .;

   /* C++ global/static destructors. */
   ld_text_dtors = .;
   *(SORT(.dtor*))
   ld_text_dtors_end = .;

   /* End. */
   ld_text_end = .;
}

/* The data section. */
.data : {
   ld_data = .;

   /* Data. */
   *(.data)
   *(.data.*)
   *(.gnu.linkonce.d.*)

   /* Small data. */
   *(.sdata)
   *(.sdata.*)
   *(.gnu.linkonce.s.*)

   /* Small data 2. */
   *(.sdata2)
   *(.sdata2.*)
   *(.gnu.linkonce.s2.*)
   ld_data_end = .;
}

/* The BSS section. */
.bss : {
   ld_bss = .;

   /* BSS. */
   *(.bss)
   *(.bss.*)
   *(.gnu.linkonce.b.*)

   /* SBSS. */
   *(.sbss)
   *(.sbss.*)
   *(.scommon)
   *(.gnu.linkonce.sb.*)

   /* SBSS2. */
   *(.sbss2)
   *(.sbss2.*)
   *(.gnu.linkonce.sb2.*)

   /* "common" variables. */
   *(COMMON)
   ld_bss_end = .;
}

/* The stack section. */
.stack : {
   ld_stack = .;

   /* Stack will be 16K */
   . = ld_stack + 0x4000;
   ld_stack_end = .;
}
ld_end = .;
}


On Nov 26, 2005, at 6:42 PM, Andrei Warkentin wrote:

> Hello,
>
> I've been trying to get some C++ running (now that I can print  
> "Hello World" from OF, I'd like to move my "Hello World" C++ kernel  
> to PowerPC), but it has been without much success.
> I've finally figured out that there are these small data sections  
> which I was not taking care of in my ld script (sdata, sbss,  
> sdata2, sbss2). Prior to me figuring this out, I would get a crash.  
> After I added these sections, I've noticed several globals appear  
> in .sbss (using powerpc-linux-nm to see all syms), but now I get  
> CLAIM failed while loading my kernel in OF. Odd.
>
> So I guess I have several questions:
>     Am I doing something wrong w.r.t sdata, sbss, sbss2, and sdata2  
> in my ld script? I am also not sure as to how these should be  
> aligned, if at all.
>     What about _SDA_BASE_ and _SDA_BASE2_? AFAIK, these should  
> point in the middle of the sdata+sbss and sdata2+sbss2. Should I  
> load r13 and r14 with these values?
>    So far my code doesn't appear to use either register.
>
> I 've been doing this for SDA_BASE and SDA2_BASE
>  PROVIDE (_SDA_BASE_ = ld_sdata + ((ld_sbss_end - ld_sdata) / 2));
>  PROVIDE (_SDA2_BASE_ = ld_sdata2 + ((ld_sbss2_end - ld_sdata2) / 2));
>
> ... but the linker seems to ignore my values and gives
>  0020f000 G _SDA_BASE_
> 00210000 G _SDA2_BASE_
> ( kernel linked @ 2MB, same way as I linked my C hello world  
> example, which works just fine).
>
> Thanks and have a great day.
>
> /* The sdata section. */
> .sdata ALIGN(0x1000): {
>   ld_sdata = .;
>
>   /* SData. */
>   *(.sdata)
>   *(.gnu.linkonce.s.*)
>   ld_sdata_end = .;
> }
>
> .sbss : {
>   ld_sbss = .;
>
>   /* BSS. */
>   *(.sbss)
>   *(.scommon)
>   ld_sbss_end = .;
> }
>
> /* The sdata2 section. */
> .sdata2 ALIGN(0x1000): {
>   ld_sdata2 = .;
>
>   /* SData2. */
>   *(.sdata2)
>   *(.gnu.linkonce.s2.*)
>   ld_sdata2_end = .;
> }
>
> /* The SBSS2 section. */
> .sbss2 : {
>   ld_sbss2 = .;
>
>   /* SBSS2. */
>   *(.sbss2)
>   *(.gnu.linkonce.sb2.*)
>   ld_sbss2_end = .;
> }



