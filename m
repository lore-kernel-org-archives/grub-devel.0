Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I00Wc-0004jC-Sp
	for mharc-grub-devel@gnu.org; Sun, 17 Jun 2007 15:35:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I00Wb-0004ga-4O
	for grub-devel@gnu.org; Sun, 17 Jun 2007 15:35:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I00Wa-0004fj-7D
	for grub-devel@gnu.org; Sun, 17 Jun 2007 15:35:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I00Wa-0004fe-5N
	for grub-devel@gnu.org; Sun, 17 Jun 2007 15:35:00 -0400
Received: from wa-out-1112.google.com ([209.85.146.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1I00WZ-0002Ni-73
	for grub-devel@gnu.org; Sun, 17 Jun 2007 15:34:59 -0400
Received: by wa-out-1112.google.com with SMTP id k34so1865255wah
	for <grub-devel@gnu.org>; Sun, 17 Jun 2007 12:34:58 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=PQ7S0jDFyzovvfkKNK/VyAmr8VqhUlqzt8q1ap/OyQBXskdBFiHbtqhzKPjfxfEhVd5SB1zYDMoc4NgWh2nqPFFxuOyq57QkrTMSJIL7mEqGL5TVuMagxKLZhcjSMTuFjoHPN3lkr9tQQm0mRaVEkRYG4xnpKsr2d+DK7m1euQI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=OJX9S5epGTcryFl+2bzw1L4irQb/8Qg6r7KtQFhsj3CX5D5AU2JQLW/t7uPSshs1DEnoT3rbq95SHveCSBt30jOj8kgJvc4Fiew1hX6pS8gqujmIXoL48TcIf4juoHuuGmecIWU7wWRRKci93+VNm1Ln+L+lw7AJbgaKIgjpPo0=
Received: by 10.114.38.2 with SMTP id l2mr5398116wal.1182108898285;
	Sun, 17 Jun 2007 12:34:58 -0700 (PDT)
Received: from ?192.168.1.101? ( [67.168.109.167])
	by mx.google.com with ESMTP id n20sm10709069pof.2007.06.17.12.34.57
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 17 Jun 2007 12:34:57 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <20070617112403.GA24100@coresystems.de>
References: <20070616160553.C62C1BFD7@mail.lfs-matrix.net>
	<4675BFB0.4010902@cross-lfs.org> <87d4zvjuza.wl@dekkers.cx>
	<20070617092639.GA14818@aragorn>
	<20070617093715.GA18112@coresystems.de> <87bqfekfkw.wl@dekkers.cx>
	<20070617112403.GA24100@coresystems.de>
Content-Type: multipart/alternative; boundary=Apple-Mail-3--209255545
Message-Id: <B25FE077-4BC2-42E8-8EA1-5C41B9BB49DE@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Sun, 17 Jun 2007 12:34:50 -0700
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: 64 Bit Support?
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
X-List-Received-Date: Sun, 17 Jun 2007 19:35:01 -0000


--Apple-Mail-3--209255545
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=KOI8-R;
	delsp=yes;
	format=flowed

I wouldn't go as far as saying it is overly complex. If all you want =20
to do is linearly map the first 4GB (which is likely enough), you can =20=

just pre-build the like... 6 or 7 tables you need (with 2m pages) in =20
an assembly source along with a 64-bit GDT and dummy IDT. Obviously =20
at start-up you're going to relocate that chunk out of ROM (for =20
firmware), but that's like what... another 5-6 instructions?

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


17.06.2007, =D7 4:24, Stefan Reinauer =D0=C9=D3=C1=CC(=C1):

> * Jeroen Dekkers <jeroen@vrijschrift.org> [070617 13:03]:
>>> Interesting would also be to boot pure 64bit kernels. I think =20
>>> some of
>>> the BSDs have their bootloader switch to 64bit long mode, so the =20
>>> kernel
>>> does not have to dot this anymore. Maybe grub could do the same =20
>>> thing.
>>
>> To enable long mode you have to enable paging and I don't think the
>> bootloader should be doing things like that. I also don't see any
>> problems with the OS enabling long mode.
>
> Yes, enabling long mode is overly complex and was not well designed,
> imho. So I partly agree. We considered enabling long mode in =20
> LinuxBIOS a
> while ago, to avoid the same "old cruft" situation like with 16bit =20
> BIOS
> and 32bit OS. But you can not enable long mode without a huge =20
> amount of
> overhead (ie. paging), so it can only be done when the RAM =20
> controller is
> enabled and RAM is working. By that time accessing 64bit address space
> has already become a lot less interesting for the boot firmware. So =20=

> the
> next place where it would make sense at all is in the bootloader.
>
> The problem might be that Grub2 locks out existing operating systems,
> if it does not support switching to long mode itself. I read rumours
> only, so I might be completely wrong.
>
> Is anyone booting non-Linux OSes like FreeBSD, NetBSD, OpenBSD,
> OpenSolaris, etc with GRUB2 yet?
>
> Stefan
>
> --=20
> coresystems GmbH =95 Brahmsstr. 16 =95 D-79104 Freiburg i. Br.
>       Tel.: +49 761 7668825 =95 Fax: +49 761 7664613
> Email: info@coresystems.de  =95 http://www.coresystems.de/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-3--209255545
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=KOI8-R

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">I wouldn't go as far as saying =
it is overly complex. If all you want to do is linearly map the first =
4GB (which is likely enough), you can just pre-build the like... 6 or 7 =
tables you need (with 2m pages) in an assembly source along with a =
64-bit GDT and dummy IDT. Obviously at start-up you're going to relocate =
that chunk out of ROM (for firmware), but that's like what... another =
5-6 instructions?<DIV><BR class=3D"khtml-block-placeholder"><DIV><DIV> =
<SPAN class=3D"Apple-style-span" style=3D"border-collapse: separate; =
border-spacing: 0px 0px; color: rgb(0, 0, 0); font-family: Helvetica; =
font-size: 12px; font-style: normal; font-variant: normal; font-weight: =
normal; letter-spacing: normal; line-height: normal; text-align: auto; =
-khtml-text-decorations-in-effect: none; text-indent: 0px; =
-apple-text-size-adjust: auto; text-transform: none; orphans: 2; =
white-space: normal; widows: 2; word-spacing: 0px; "><DIV>Andrei =
Evgenievich Warkentin</DIV><DIV><A =
href=3D"mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</A><=
/DIV><DIV>Cell: (+1) (847) 321-15-55</DIV><BR =
class=3D"Apple-interchange-newline"></SPAN> =
</DIV><BR><DIV><DIV>17.06.2007, =D7 4:24, Stefan Reinauer =
=D0=C9=D3=C1=CC(=C1):</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">* Jeroen Dekkers &lt;<A =
href=3D"mailto:jeroen@vrijschrift.org">jeroen@vrijschrift.org</A>&gt; =
[070617 13:03]:</DIV> <BLOCKQUOTE type=3D"cite"><BLOCKQUOTE =
type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Interesting would also be to =
boot pure 64bit kernels. I think some of</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">the BSDs =
have their bootloader switch to 64bit long mode, so the kernel</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">does not have to dot this anymore. Maybe grub could =
do the same thing.</DIV> </BLOCKQUOTE><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">To enable long mode you have to =
enable paging and I don't think the</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">bootloader =
should be doing things like that. I also don't see any</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">problems with the OS enabling long mode.</DIV> =
</BLOCKQUOTE><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Yes, enabling long mode is overly complex and was =
not well designed,</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">imho. So I partly agree. We =
considered enabling long mode in LinuxBIOS a</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">while ago, to avoid the same "old cruft" situation =
like with 16bit BIOS</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">and 32bit OS. But you can =
not enable long mode without a huge amount of</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">overhead (ie. paging), so it can only be done when =
the RAM controller is</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">enabled and RAM is working. =
By that time accessing 64bit address space</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">has =
already become a lot less interesting for the boot firmware. So =
the</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">next place where it would make =
sense at all is in the bootloader.</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">The problem might be that Grub2 =
locks out existing operating systems,<SPAN =
class=3D"Apple-converted-space">=9A</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">if it =
does not support switching to long mode itself. I read rumours</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">only, so I might be completely wrong.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Is =
anyone booting non-Linux OSes like FreeBSD, NetBSD, OpenBSD,</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">OpenSolaris, etc with GRUB2 yet?<SPAN =
class=3D"Apple-converted-space">=9A</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">Stefan</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">--<SPAN =
class=3D"Apple-converted-space">=9A</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">coresystems GmbH =95 Brahmsstr. 16 =95 D-79104 Freiburg i. =
Br.</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; "><SPAN =
class=3D"Apple-converted-space">=9A =9A =9A </SPAN>Tel.: +49 761 7668825 =
=95 Fax: +49 761 7664613</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Email: <A =
href=3D"mailto:info@coresystems.de">info@coresystems.de</A><SPAN =
class=3D"Apple-converted-space">=9A </SPAN>=95 <A =
href=3D"http://www.coresystems.de">http://www.coresystems.de</A>/</DIV><DI=
V style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">_______________________________________________</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Grub-devel mailing list</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><A =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; "><A =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu=
.org/mailman/listinfo/grub-devel</A></DIV> =
</BLOCKQUOTE></DIV><BR></DIV></DIV></BODY></HTML>=

--Apple-Mail-3--209255545--


