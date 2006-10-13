Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYTI6-0005xK-Ny
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2006 16:05:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYTI3-0005rt-ON
	for grub-devel@gnu.org; Fri, 13 Oct 2006 16:05:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYTI2-0005q0-RL
	for grub-devel@gnu.org; Fri, 13 Oct 2006 16:05:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYTI2-0005pP-Hn
	for grub-devel@gnu.org; Fri, 13 Oct 2006 16:05:54 -0400
Received: from [64.233.166.183] (helo=py-out-1112.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYTQW-0000ED-Sg
	for grub-devel@gnu.org; Fri, 13 Oct 2006 16:14:41 -0400
Received: by py-out-1112.google.com with SMTP id d42so1047101pyd
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 13:05:48 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=bIyCkdLAIBCGFDowSGa5OyCrD6pR8eb0Bf/3g8sFOZtTynKeWr0TcX92uyQ6pAKGWe0btzq/tDudLyV60v1bPdAFAwnTl4xZ0tcJvsjGDLXLWV7vDZgfaparSIVxIGzp8oIHiUXxb98NX05zsNdJBlZIcGTYVc8EzENniNbrMlc=
Received: by 10.35.97.17 with SMTP id z17mr6394362pyl;
	Fri, 13 Oct 2006 13:05:48 -0700 (PDT)
Received: from ?10.66.69.71? ( [131.193.227.202])
	by mx.google.com with ESMTP id m1sm344825nzf.2006.10.13.13.05.48;
	Fri, 13 Oct 2006 13:05:48 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <1160768651.21017.39.camel@basalt.austin.ibm.com>
References: <1160768651.21017.39.camel@basalt.austin.ibm.com>
Content-Type: multipart/alternative; boundary=Apple-Mail-62--73343621
Message-Id: <5CF1F36C-E30B-4950-AF47-9C8CB5274863@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Fri, 13 Oct 2006 15:06:06 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
Subject: Re: multiboot for PowerPC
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
X-List-Received-Date: Fri, 13 Oct 2006 20:05:56 -0000


--Apple-Mail-62--73343621
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

I just stalk this mailing list, but I think it'd be great to turn the  
Multiboot specification less PC BIOS-centric. The Multiboot spec  
exposes various legacy structures for the x86 PC. How do you intend  
to work in platform specifics? Just expose the OF interface, or clone  
the device tree? What about non-OF systems?

Slightly OT, but has any work been done to make Multiboot ia32/x64  
EFI-friendly?

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


On 13.10.2006, at 14:44, Hollis Blanchard wrote:

> For Xen development, I need multiboot for PowerPC. In a week or so, I
> will be starting this work based on Okuji-san's wiki page at
> http://grub.enbug.org/MultibootDraft .
>
> I just wanted to let people know in case anybody has some additional
> comments about it. (I haven't read the page fully yet myself.)
>
> -Hollis
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-62--73343621
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=US-ASCII

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">I just stalk this mailing list, =
but I think it'd be great to turn the Multiboot specification less PC =
BIOS-centric. The Multiboot spec exposes various legacy structures for =
the x86 PC. How do you intend to work in platform specifics? Just expose =
the OF interface, or clone the device tree? What about non-OF =
systems?<DIV><BR class=3D"khtml-block-placeholder"></DIV><DIV>Slightly =
OT, but has any work been done to make Multiboot ia32/x64 =
EFI-friendly?</DIV><DIV><BR><DIV> <SPAN class=3D"Apple-style-span" =
style=3D"border-collapse: separate; border-spacing: 0px 0px; color: =
rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: =
normal; font-variant: normal; font-weight: normal; letter-spacing: =
normal; line-height: normal; text-align: auto; =
-khtml-text-decorations-in-effect: none; text-indent: 0px; =
-apple-text-size-adjust: auto; text-transform: none; orphans: 2; =
white-space: normal; widows: 2; word-spacing: 0px; "><DIV>Andrei =
Evgenievich Warkentin</DIV><DIV><A =
href=3D"mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</A><=
/DIV><DIV>Cell: (+1) (847) 321-15-55</DIV><BR =
class=3D"Apple-interchange-newline"></SPAN> </DIV><BR><DIV><DIV>On =
13.10.2006, at 14:44, Hollis Blanchard wrote:</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">For Xen development, I need multiboot for PowerPC. =
In a week or so, I</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">will be starting this work =
based on Okuji-san's wiki page at</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><A =
href=3D"http://grub.enbug.org/MultibootDraft">http://grub.enbug.org/Multib=
ootDraft</A> .</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">I just wanted to let people know in case anybody has =
some additional</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">comments about it. (I haven't =
read the page fully yet myself.)</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">-Hollis</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; =
">_______________________________________________</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Grub-devel mailing list</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><A =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; "><A =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu=
.org/mailman/listinfo/grub-devel</A></DIV> =
</BLOCKQUOTE></DIV><BR></DIV></BODY></HTML>=

--Apple-Mail-62--73343621--


