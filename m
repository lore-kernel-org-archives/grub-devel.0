Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YiBc6-0004cZ-GP
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2015 20:55:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34696)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <derek.yuan@zoho.com>) id 1YiBc3-0004cH-TQ
	for grub-devel@gnu.org; Tue, 14 Apr 2015 20:55:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <derek.yuan@zoho.com>) id 1YiBbz-0000ZV-QT
	for grub-devel@gnu.org; Tue, 14 Apr 2015 20:55:31 -0400
Received: from sender1.zohomail.com ([74.201.84.155]:35237)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <derek.yuan@zoho.com>) id 1YiBbz-0000YE-Hi
	for grub-devel@gnu.org; Tue, 14 Apr 2015 20:55:27 -0400
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=zapps768; d=zoho.com; 
	h=date:from:to:message-id:in-reply-to:references:subject:mime-version:content-type:user-agent;
	b=NXr5ditZ5PuFDtBNOnVyTeTK3UW3SSCrCQEzFknLVl6+sHq94GiklCKXuAwy/fXkaHtwELs5pxEp
	brqD5z9cpVz0/21ze3rojOt08hkjBf0zKGse6Ysv7e2L1Nz3GAum  
Received: from mail.zoho.com by mx.zohomail.com
	with SMTP id 1429059324926700.0901850795884;
	Tue, 14 Apr 2015 17:55:24 -0700 (PDT)
Date: Wed, 15 Apr 2015 08:55:24 +0800
From: derek yuan <derek.yuan@zoho.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <14cba908176.ea4ed1f74453.5660789349995532972@zoho.com>
In-Reply-To: <20150414134913.17a1e206@opensuse.site>
References: <14cb730d712.f8ac2b86186308.8072696517472569126@zoho.com>
	<20150414134913.17a1e206@opensuse.site>
Subject: Re: how to add a new platform support with GRUB2
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6194_1567006747.1429059324874"
X-Priority: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 74.201.84.155
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Apr 2015 00:55:33 -0000

------=_Part_6194_1567006747.1429059324874
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you so much! Your advice is very helpful to me, I will have a try.

---- On Tue, 14 Apr 2015 18:49:13 +0800 Andrei Borzenkov&lt;arvidjaar@gmail=
.com&gt; wrote ----=20

=D0=92 Tue, 14 Apr 2015 17:25:15 +0800
derek yuan &lt;derek.yuan@zoho.com&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

&gt; Hi, all:
&gt; I want to add Loongson3A+RS780E platform to grub, what i have to do? w=
here to begin?
&gt; More information about this platform:
&gt; CPU: loongson3A (mips64el)
&gt; NorthBridge: RS780E
&gt; SourthBridge: SB710
&gt;=20
&gt; Right now, grub supported loongson2F+cs5536 platform, loongson2F also =
the mips64el arch.
&gt;=20
&gt; Thank you so much!
&gt; Best regards!
&gt;=20
&gt; Derek
&gt;=20
&gt;=20

There are some comments indicating at least partial Loongson 3A
support. The main question is whether you can determine platform
at run time or not. If yes, just extend existing platform files. If
not, it probably can be implemented by building platform specific
module and selecting it at grub-mkimage/grub-install time.

Looks at loongson directories first

bor@opensuse:~/src/grub&gt; find grub-core include -name loongson=20
grub-core/boot/mips/loongson
grub-core/kern/mips/loongson
grub-core/commands/mips/loongson
grub-core/lib/mips/loongson
include/grub/mips/loongson

as well as grub-core/Makefile.core.def (for definitions how they all
are put together) as well as util/mkimage.c (that actually generates
grub image).

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel





------=_Part_6194_1567006747.1429059324874
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"><html><head>=
<meta content=3D"text/html;charset=3DUTF-8" http-equiv=3D"Content-Type"></h=
ead><body ><div style=3D'font-size:10pt;font-family:Verdana,Arial,Helvetica=
,sans-serif;'>Thank you so much! Your advice is very helpful to me, I will =
have a try.<br><div class=3D"zmail_extra"><div id=3D"1"><br>---- On Tue, 14=
 Apr 2015 18:49:13 +0800 <b>Andrei Borzenkov&lt;arvidjaar@gmail.com&gt;</b>=
 wrote ---- <br></div><blockquote style=3D"border-left: 1px solid #0000FF; =
padding-left: 6px; margin:0 0 0 5px">=D0=92 Tue, 14 Apr 2015 17:25:15 +0800=
<br>derek yuan &lt;<a subj=3D"" mailid=3D"derek.yuan%40zoho.com" href=3D"ma=
ilto:derek.yuan@zoho.com" target=3D"_blank">derek.yuan@zoho.com</a>&gt; =D0=
=BF=D0=B8=D1=88=D0=B5=D1=82:<br><br>&gt; Hi, all:<br>&gt;     I want to add=
 Loongson3A+RS780E platform to grub, what i have to do? where to begin?<br>=
&gt;     More information about this platform:<br>&gt;     CPU: loongson3A =
(mips64el)<br>&gt;     NorthBridge: RS780E<br>&gt;     SourthBridge: SB710<=
br>&gt; <br>&gt;     Right now, grub supported loongson2F+cs5536 platform, =
loongson2F also the mips64el arch.<br>&gt; <br>&gt; Thank you so much!<br>&=
gt; Best regards!<br>&gt; <br>&gt; Derek<br>&gt; <br>&gt; <br><br>There are=
 some comments indicating at least partial Loongson 3A<br>support. The main=
 question is whether you can determine platform<br>at run time or not. If y=
es, just extend existing platform files. If<br>not, it probably can be impl=
emented by building platform specific<br>module and selecting it at grub-mk=
image/grub-install time.<br><br>Looks at loongson directories first<br><br>=
bor@opensuse:~/src/grub&gt; find grub-core include -name loongson <br>grub-=
core/boot/mips/loongson<br>grub-core/kern/mips/loongson<br>grub-core/comman=
ds/mips/loongson<br>grub-core/lib/mips/loongson<br>include/grub/mips/loongs=
on<br><br>as well as grub-core/Makefile.core.def (for definitions how they =
all<br>are put together) as well as util/mkimage.c (that actually generates=
<br>grub image).<br><br>_______________________________________________<br>=
Grub-devel mailing list<br><a subj=3D"" mailid=3D"Grub-devel%40gnu.org" hre=
f=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org</a><br=
><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_b=
lank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote=
><br></div><br></div></body></html>
------=_Part_6194_1567006747.1429059324874--


