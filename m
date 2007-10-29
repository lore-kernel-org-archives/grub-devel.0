Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ImYCu-0005E2-18
	for mharc-grub-devel@gnu.org; Mon, 29 Oct 2007 13:15:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ImYCs-0005D1-Go
	for grub-devel@gnu.org; Mon, 29 Oct 2007 13:15:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ImYCq-0005CF-RA
	for grub-devel@gnu.org; Mon, 29 Oct 2007 13:15:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ImYCq-0005Bx-LU
	for grub-devel@gnu.org; Mon, 29 Oct 2007 13:15:16 -0400
Received: from el-out-1112.google.com ([209.85.162.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1ImYCp-00080Y-Lb
	for grub-devel@gnu.org; Mon, 29 Oct 2007 13:15:16 -0400
Received: by el-out-1112.google.com with SMTP id s27so381364ele
	for <grub-devel@gnu.org>; Mon, 29 Oct 2007 10:15:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	bh=wLH+ghWO+Gi4RKp4yxt3KdkvojTJaAVa+oX2RuhUup0=;
	b=SeAc17eEcpkXCQnJtAd1WZ6IGFcwaNja9IIuqKrycQSFvnbMGJ1YWZc9laLDgTPeScCTUGnG+yL/3h2oxZrJswoc01buW6FD+ToakwMseKp5XupS6JQckCxvUE8NeZDcl2t5aA9ghoEqY5JPuPgApOM8O97yNQJFmHDIi6eHnJk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=CjPAZiaVlKkx/C+SDcbv6UnlBSHYjZ1MUtnNtfd8ZPYdd5vpuxbGAau6IufVyif9DrImns/2W2I4C6yxtbxvmdgbHX5agIm6uRcdflsTnIyZIQfLilZa02C25t4zUPoE6Z7yExVNq8RFwVBa+LqFdVi6J1sRvy7ZdP8F4A3Vq2Y=
Received: by 10.142.191.2 with SMTP id o2mr1418481wff.1193678111692;
	Mon, 29 Oct 2007 10:15:11 -0700 (PDT)
Received: from ?192.168.198.110? ( [69.219.51.131])
	by mx.google.com with ESMTPS id p13sm3033878roh.2007.10.29.10.15.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 29 Oct 2007 10:15:10 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <13461040.post@talk.nabble.com>
References: <13461040.post@talk.nabble.com>
Content-Type: multipart/alternative; boundary=Apple-Mail-2-622528791
Message-Id: <D8C80422-4A5F-4E75-9890-DEC335C04790@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Mon, 29 Oct 2007 12:14:53 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Grub Memory Map - Processor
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
X-List-Received-Date: Mon, 29 Oct 2007 17:15:18 -0000


--Apple-Mail-2-622528791
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=UTF-8;
	delsp=yes;
	format=flowed

Juan,

You may use the CPUID instruction to correctly identify the processor =20=

your code is executing on. GRUB does not provide such information as =20
part of the Multiboot info.

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


29.10.2007, =D0=B2 12:00, Juan_2007 =D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0)=
:

>
> I need to make a Project for the University and i wanted to know if =20=

> any of
> you guys, knew if the Grub left any information regarding the type of
> microprocessor that the computer is using.  i know the grub leaves
> information about the amount of memory and i suppose it does the =20
> same with
> the microprocessor, if any of you have any clues about it, or where =20=

> can i
> get that info, i=C2=B4ll be glad to know.  The GRUB webpage has an =20
> incomplete
> manual, and the part of the memory map y incomplete so i can=C2=B4t =
read =20
> it from
> there.
>
> Thanks, Juan.
> --=20
> View this message in context: http://www.nabble.com/Grub-Memory-=20
> Map---Processor-tf4709406.html#a13461040
> Sent from the Grub - Dev mailing list archive at Nabble.com.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-2-622528791
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=UTF-8

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">Juan,<DIV><BR =
class=3D"khtml-block-placeholder"></DIV><DIV>You may use the CPUID =
instruction to correctly identify the processor your code is executing =
on. GRUB does not provide such information as part of the Multiboot =
info.=C2=A0</DIV><DIV><BR><DIV> <SPAN class=3D"Apple-style-span" =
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
class=3D"Apple-interchange-newline"></SPAN> =
</DIV><BR><DIV><DIV>29.10.2007, =D0=B2 12:00, Juan_2007 =
=D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0):</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">I need =
to make a Project for the University and i wanted to know if any =
of</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: =
0px; margin-left: 0px; ">you guys, knew if the Grub left any information =
regarding the type of</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">microprocessor that the =
computer is using.<SPAN class=3D"Apple-converted-space">=C2=A0 </SPAN>i =
know the grub leaves</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">information about the =
amount of memory and i suppose it does the same with</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">the microprocessor, if any of you have any clues =
about it, or where can i</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">get that =
info, i=C2=B4ll be glad to know.<SPAN class=3D"Apple-converted-space">=C2=A0=
 </SPAN>The GRUB webpage has an incomplete</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">manual, =
and the part of the memory map y incomplete so i can=C2=B4t read it =
from</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">there.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Thanks, =
Juan.</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">--<SPAN =
class=3D"Apple-converted-space">=C2=A0</SPAN></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">View this message in context: <A =
href=3D"http://www.nabble.com/Grub-Memory-Map---Processor-tf4709406.html#a=
13461040">http://www.nabble.com/Grub-Memory-Map---Processor-tf4709406.html=
#a13461040</A></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Sent from the Grub - Dev mailing =
list archive at Nabble.com.</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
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

--Apple-Mail-2-622528791--


