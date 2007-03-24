Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HVFjb-0006Ic-7V
	for mharc-grub-devel@gnu.org; Sat, 24 Mar 2007 19:33:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HVFjZ-0006Cq-T8
	for grub-devel@gnu.org; Sat, 24 Mar 2007 19:33:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HVFjY-00068t-Lr
	for grub-devel@gnu.org; Sat, 24 Mar 2007 19:33:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HVFjY-000688-IC
	for grub-devel@gnu.org; Sat, 24 Mar 2007 18:33:16 -0500
Received: from ik-out-1112.google.com ([66.249.90.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1HVFhT-0000BA-CS
	for grub-devel@gnu.org; Sat, 24 Mar 2007 19:31:08 -0400
Received: by ik-out-1112.google.com with SMTP id b32so1557705ika
	for <grub-devel@gnu.org>; Sat, 24 Mar 2007 16:31:06 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=Ew3g4X4IkxjwZtxS1TDmDpg8lSuGe+19d4tQCLyT5klY2ygQbe4P1qMnyjFW/5D+N3MIBzYIdVzpyEF3X7+pz10ZAWItZbXB0DMiw+GiswIkPRh1Zrvbpc6Wkmsp0iivwwZxBEjIGTy0xmv6VW/LGbv9zKTcYE0LFSYe+dK9dUo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=BdLdFljmnsgG96Gv1wFAAQuXw7UOMliwZH5zQ/q4d0OoCiZ5jQTuU0CECDUYwfu0DCvP1xhF6JigqedVaTfkUDWioW/KKjTazq72ZFt9/KoZY//UpW3Dk8MVOyCGl3p1BZPMJOAcOJgDGPFRYhtg4fv1qcab6oxwxKJrC3XeS/o=
Received: by 10.70.89.1 with SMTP id m1mr8231658wxb.1174779065761;
	Sat, 24 Mar 2007 16:31:05 -0700 (PDT)
Received: from ?71.201.1.13? ( [71.201.1.13])
	by mx.google.com with ESMTP id h14sm5636949wxd.2007.03.24.16.31.04;
	Sat, 24 Mar 2007 16:31:04 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <200703250001.45797.okuji@enbug.org>
References: <e12e59640703240526g5e9c112di550962f312f910b8@mail.gmail.com>
	<1174743325.22414.4.camel@colyT43.site>
	<F17A2FE4-7241-4E1A-A437-8F629FA79B3F@gmail.com>
	<200703250001.45797.okuji@enbug.org>
Content-Type: multipart/alternative; boundary=Apple-Mail-22-1051287706
Message-Id: <E78E9A1A-D550-4C82-B0C4-D2F054D1DC22@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Sat, 24 Mar 2007 18:38:19 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Two SoC ideas (comments are welcome!)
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
X-List-Received-Date: Sat, 24 Mar 2007 23:33:18 -0000


--Apple-Mail-22-1051287706
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

I was thinking something along an array of memory descriptor structs,  
listing -
- Base
- Length
- Type (Conventional memory, Kernel + Modules, GRUB structures like  
the MBI
- Attributes (read protected, write protected, cacheability attributes)

The advantages over the old mmap_ entries being that the kernel has a  
clear idea
of what is available memory, what is memory used by the bootloader  
(and its structures like the MBI), and what
memory is used by everything associated with the loaded kernel (which  
includes modules, additional ELF sections and the section headers  
loaded).

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


On 24.03.2007, at 18:01, Yoshinori K. Okuji wrote:

> On Saturday 24 March 2007 21:14, Andrei E. Warkentin wrote:
>> Actually, even now a Multiboot kernel has to do way too much work in
>> terms of memory initialization. The real problem is that GRUB only
>> gives you the BIOS memory map and the lowmem/highmem, which means you
>> need to figure out an  "in use" memory map for yourself, by seeing if
>> any kernel modules are present, if any ELF section headers  +
>> sections have been loaded, etc.
>>
>> It would be nicer if the memory map passed by GRUB was a bit more
>> complete than listing generally-available memory. If I could find out
>> which memory is used by GRUB structures, which memory is used to load
>> my kernel (+ modules), that would be much better.
>
> Could you suggest an example? How should information be passed to  
> make it
> easy?
>
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-22-1051287706
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=ISO-8859-5

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">I was thinking something along =
an array of memory descriptor structs, listing -<DIV>- Base</DIV><DIV>- =
Length=A0=A0</DIV><DIV>- Type (Conventional memory, Kernel + Modules, =
GRUB structures like the MBI</DIV><DIV>- Attributes (read protected, =
write protected, cacheability attributes)</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>The advantages over the old =
mmap_ entries being that the kernel has a clear idea=A0</DIV><DIV>of =
what is available memory, what is memory used by the bootloader (and its =
structures like the MBI), and what</DIV><DIV>memory is used by =
everything associated with the loaded kernel (which includes modules, =
additional ELF sections and the section headers loaded).</DIV><DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV><DIV> <SPAN =
class=3D"Apple-style-span" style=3D"border-collapse: separate; =
border-spacing: 0px 0px; color: rgb(0, 0, 0); font-family: Helvetica; =
font-size: 12px; font-style: normal; font-variant: normal; font-weight: =
normal; letter-spacing: normal; line-height: normal; text-align: auto; =
-khtml-text-decorations-in-effect: none; text-indent: 0px; =
-apple-text-size-adjust: auto; text-transform: none; orphans: 2; =
white-space: normal; widows: 2; word-spacing: 0px; "><DIV>Andrei =
Evgenievich Warkentin</DIV><DIV><A =
href=3D"mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</A><=
/DIV><DIV>Cell: (+1) (847) 321-15-55</DIV><BR =
class=3D"Apple-interchange-newline"></SPAN> </DIV><BR><DIV><DIV>On =
24.03.2007, at 18:01, Yoshinori K. Okuji wrote:</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">On Saturday 24 March 2007 21:14, Andrei E. Warkentin =
wrote:</DIV> <BLOCKQUOTE type=3D"cite"><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Actually, =
even now a Multiboot kernel has to do way too much work in</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">terms of memory initialization. The real problem is =
that GRUB only</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">gives you the BIOS memory map =
and the lowmem/highmem, which means you</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">need to =
figure out an<SPAN class=3D"Apple-converted-space">=A0 </SPAN>"in use" =
memory map for yourself, by seeing if</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">any =
kernel modules are present, if any ELF section headers<SPAN =
class=3D"Apple-converted-space">=A0 </SPAN>+</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">sections have been loaded, etc.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">It would =
be nicer if the memory map passed by GRUB was a bit more</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">complete than listing generally-available memory. If =
I could find out</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">which memory is used by GRUB =
structures, which memory is used to load</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">my =
kernel (+ modules), that would be much better.</DIV> </BLOCKQUOTE><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Could =
you suggest an example? How should information be passed to make it<SPAN =
class=3D"Apple-converted-space">=A0</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">easy?</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Okuji</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; =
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

--Apple-Mail-22-1051287706--


