Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYsZL-0005yV-Sw
	for mharc-grub-devel@gnu.org; Tue, 13 Jul 2010 23:23:35 -0400
Received: from [140.186.70.92] (port=37848 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYsZH-0005y0-QA
	for grub-devel@gnu.org; Tue, 13 Jul 2010 23:23:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jason_michael_butler@yahoo.com>) id 1OYsZG-0005As-CA
	for grub-devel@gnu.org; Tue, 13 Jul 2010 23:23:31 -0400
Received: from web57404.mail.re1.yahoo.com ([66.196.100.55]:20374)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <jason_michael_butler@yahoo.com>) id 1OYsZG-0005Ac-5c
	for grub-devel@gnu.org; Tue, 13 Jul 2010 23:23:30 -0400
Received: (qmail 6304 invoked by uid 60001); 14 Jul 2010 03:23:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1279077809; bh=31EoF+iSz3ogI9m0NC3zc7ovxPkT39ZOWSaA4dMYOTQ=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=JXa0CsYk/wSvpSaTld8/pMjkw/+/WLvyqghPsEtrcoSqk716m8zD0ynbqObK4PuYWpFg6FIpN/Q2qBRniaYiQM/GVmkWm4sNkX7ZTU5qoGBkwY6UrADvufDQFAV78FrQ1hf8Nm1xejtLrK17GhdtZJbeAUjHgkWoQplStInLY1k=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=QJVjOpO5Y1XPTC2Zc/rWiA3+iCdgk62nDII1vBMV65DtaI/hcTqki/Gp7v+8Wr45AgCIfqD2zvjjeFXCc4kyjDw8KET6/+y1TLZSg4DSjJYRxLuAB3r5ZlGe1c+2vFFR0UkcQB0GVE7VwRQoURn0WVokTXCc42wC/2vTOYnxDO0=;
Message-ID: <115962.4331.qm@web57404.mail.re1.yahoo.com>
X-YMail-OSG: UQ2RKe0VM1m.Bh6cuG495MSd_vDu1L9VAXBr9MGAkgvkbXg
	raryjjwgIAOYQhfJc8MpmcvguvbvaBvPmAUb7tv2o7PnU1rkywd2N9Xzo.1G
	q9jkg4yK0xUFoaC75Qr.l9Tdm3cCJ80LB5NsnP35Y.vol9FmwfZ_pg9KuKZI
	OfsLQncBykXMdmk2o89IxMk1XhN9YkN7MNlzUXTRy2chAImbLWQtWs0uy5wY
	oH7wo8yien36rTkhKkGOASb8Vl7ozO440redDl85YSqEKuGthgjmAvetrbXl
	LEtkuOrv9bhmo41LJzg--
Received: from [206.248.156.194] by web57404.mail.re1.yahoo.com via HTTP;
	Tue, 13 Jul 2010 20:23:29 PDT
X-Mailer: YahooMailClassic/11.2.4 YahooMailWebService/0.8.104.276605
Date: Tue, 13 Jul 2010 20:23:29 -0700 (PDT)
From: Jason Butler <jason_michael_butler@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="0-478182409-1279077809=:4331"
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: Re:[Patch] configure --help message for grub-emu
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Jul 2010 03:23:33 -0000

--0-478182409-1279077809=:4331
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

Here is a patch to have configure --help print the build instructions for g=
rub-emu=0A=0A--- On Tue, 7/13/10, Colin Watson <cjwatson@ubuntu.com> wrote:=
=0A=0A> From: Colin Watson <cjwatson@ubuntu.com>=0A> Subject: Re: configure=
 --help message for grub-emu=0A> To: "The development of GNU GRUB" <grub-de=
vel@gnu.org>=0A> Received: Tuesday, July 13, 2010, 2:15 AM=0A> On Mon, Jul =
12, 2010 at 06:59:10PM=0A> -0700, Jason Butler wrote:=0A> > I want to alter=
 the configure script so the --help=0A> prints the=0A> > instructions for b=
uilding grub-emu. I saw it was asked=0A> a couple times=0A> > in #grub wher=
e to get it. I think this means altering=0A> the configure.ac=0A> > file bu=
t some open source projects generate=0A> configure.ac from a=0A> > script.=
=0A> =0A> This is rare; configure.ac is normally a source file.=0A> =0A> > =
Is configure.ac the correct file to alter?=0A> =0A> Yes.=0A> =0A> -- =0A> C=
olin Watson=A0 =A0 =A0 =A0 =A0 =A0=0A> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=0A> =
=A0 =A0 =A0 =A0 =A0=A0=A0[cjwatson@ubuntu.com]=0A> =0A> ___________________=
____________________________=0A> Grub-devel mailing list=0A> Grub-devel@gnu=
.org=0A> http://lists.gnu.org/mailman/listinfo/grub-devel=0A>=0A=0A
--0-478182409-1279077809=:4331
Content-Type: application/octet-stream; name="configureHelpPatch.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="configureHelpPatch.patch"

LS0tIGdydWItMS45OC9jb25maWd1cmUuYWMJMjAxMC0wNy0xMyAxMToxNDox
Ny4xMjI5Mzc1ODQgLTA0MDAKKysrIGdydWItMS45OC9jb25maWd1cmUubmV3
LmFjCTIwMTAtMDctMTIgMTI6MDk6MzguMjI3ODEzMTk5IC0wNDAwCkBAIC02
OCw3ICs2OCw3IEBAIGVzYWMKICMgU3BlY2lmeSB0aGUgcGxhdGZvcm0gKHN1
Y2ggYXMgZmlybXdhcmUpLgogQUNfQVJHX1dJVEgoW3BsYXRmb3JtXSwKICAg
ICAgICAgICAgIEFTX0hFTFBfU1RSSU5HKFstLXdpdGgtcGxhdGZvcm09UExB
VEZPUk1dLAotICAgICAgICAgICAgICAgICAgICAgICAgICAgW3NlbGVjdCB0
aGUgaG9zdCBwbGF0Zm9ybSBbW2d1ZXNzZWRdXV0pKQorICAgICAgICAgICAg
ICAgICAgICAgICAgICAgW3NlbGVjdCB0aGUgaG9zdCBwbGF0Zm9ybSBbW2d1
ZXNzZWRdXSBmb3IgZ3J1Yi1lbXUgdXNlIGVtdV0sWzI2XSxbNjVdKSkKIAog
IyBHdWVzcyB0aGUgcGxhdGZvcm0gaWYgbm90IHNwZWNpZmllZC4KIGlmIHRl
c3QgIngkd2l0aF9wbGF0Zm9ybSIgPSB4OyB0aGVuCg==

--0-478182409-1279077809=:4331--

