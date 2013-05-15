Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UcfCw-0001cR-Gw
	for mharc-grub-devel@gnu.org; Wed, 15 May 2013 13:09:42 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40390)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rcorujo@yahoo.com>) id 1UcfCr-0001Ts-4O
	for grub-devel@gnu.org; Wed, 15 May 2013 13:09:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rcorujo@yahoo.com>) id 1UcfCk-0001NH-Hj
	for grub-devel@gnu.org; Wed, 15 May 2013 13:09:36 -0400
Received: from nm28-vm4.bullet.mail.ne1.yahoo.com ([98.138.91.188]:47583)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rcorujo@yahoo.com>) id 1UcfCk-0001N3-4L
	for grub-devel@gnu.org; Wed, 15 May 2013 13:09:30 -0400
Received: from [98.138.90.49] by nm28.bullet.mail.ne1.yahoo.com with NNFMP;
	15 May 2013 17:09:29 -0000
Received: from [98.138.89.195] by tm2.bullet.mail.ne1.yahoo.com with NNFMP;
	15 May 2013 17:09:29 -0000
Received: from [127.0.0.1] by omp1053.mail.ne1.yahoo.com with NNFMP;
	15 May 2013 17:09:29 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 308416.87701.bm@omp1053.mail.ne1.yahoo.com
Received: (qmail 22178 invoked by uid 60001); 15 May 2013 17:09:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1368637769; bh=2a5JdHuUGlxqAcIMg1V8F+coH3zsC1VuOsme9Bb62Dc=;
	h=X-YMail-OSG:Received:X-Rocket-MIMEInfo:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:Cc:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=CBd8vbPgRmf99zN9CDQKzhAd+v3pDAtR3fs83yifb8/+m3n7/c8pDg1ZwvjRn4HiAFpK/Wij3UUm1VR6F4DB6HRclO/ZcBV33KjjG3Al5x9PCy1HJRuPmiz6h7JcL6PNw2qyX+LVSdv3LvHEzWFg99pU4g8qqe+OnZtpPH6obA4=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Rocket-MIMEInfo:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:Cc:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=X2LRDnVfOlofB//xnYOXmBN/h5yVdv6/SHfDYhusDt+iRXZol1+y7YgKPR/b3OVHBuEBBmWmxm4i1Xcc9uqX79LCTfgvGCKjz6BAoNkYmzgU5Lp6Q3pcyJac4HuMJThaHtJPm0p5IkwYMIq2xK5oXMTnGO/uiVCbPqIZV/iui6Y=;
X-YMail-OSG: 6VblssoVM1nbeBtvXguNHIbG4rT.NATYxVvZ0.YTkaHqFEw
	3IuEvwQxWPRvy791Cr6RMbOE4n8q3ipFUnC0wuBuVQHQW0mg.LWHjpwMKhWB
	oVIO3hK0Kxin3BUgmh89JWj7LZoPt.UzKnwVbjhgyspS._9uoZUt.yUwV288
	8def6k9kgCnl42.u8RY_xTKN09BveOMvZmCsYT8JOvDK0CTefCCZMexE0Aey
	.gWaEezRZmMRtXcsGUF3o6IfzuwAcsUAoaN6ORQ5xr1dfMoMFEEx._CbvY_i
	_FOSJ0S1nsOKeNi4aUV7I3S9ZXoznWJhAdH.2074IItGVfMzi63VGpdFn4KR
	iODYTFn3IzqNEjuXz4SE4RRZQ5VSm79wlZgX0C5QKKYJbRm1WK4kkTw_cF8r
	aNZ9ASIhv0c2i8jnteuS_V2JX9E4m1QwyhBuopuQx6G4JoJdpIwEXrMKPEIH
	QXwks306zIZPiFcMaSHcLAXiGMbg0TAIymdAkfZ0D_74C8yFUGuXOQb64pUE
	0gLtVpFAnuht59gJIt9wvFOLCb0BcfF0-
Received: from [15.203.233.79] by web120202.mail.ne1.yahoo.com via HTTP;
	Wed, 15 May 2013 10:09:28 PDT
X-Rocket-MIMEInfo: 002.001,
	Pl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gRnJvbTogQW5kcmV5IEJvcnplbmtvdiA8YXJ2aWRqYWFyQGdtYWlsLmNvbT4KPlRvOiBSaWdvYmVydG8gQ29ydWpvIDxyY29ydWpvQHlhaG9vLmNvbT4gCj5DYzogImhlbHAtZ3J1YkBnbnUub3JnIiA8aGVscC1ncnViQGdudS5vcmc.OyAiZ3J1Yi1kZXZlbEBnbnUub3JnIiA8Z3J1Yi1kZXZlbEBnbnUub3JnPiAKPlNlbnQ6IFNhdHVyZGF5LCBNYXkgMTEsIDIwMTMgMTI6NDcgQU0KPlN1YmplY3Q6IFJlOiBPYnRhaW5pbmcgdGhlIE1BQyBhZGRyZXMBMAEBAQE-
X-Mailer: YahooMailWebService/0.8.141.536
References: <1367240132.58582.YahooMailNeo@web120204.mail.ne1.yahoo.com>
	<20130501185934.3f2b9c28@opensuse.site>
	<1368034067.35751.YahooMailNeo@web120203.mail.ne1.yahoo.com>
	<20130508232529.45088742@opensuse.site>
	<1368202377.58319.YahooMailNeo@web120202.mail.ne1.yahoo.com>
	<20130511084702.3b23ee24@opensuse.site>
Message-ID: <1368637768.22116.YahooMailNeo@web120202.mail.ne1.yahoo.com>
Date: Wed, 15 May 2013 10:09:28 -0700 (PDT)
From: Rigoberto Corujo <rcorujo@yahoo.com>
Subject: Re: Obtaining the MAC address of the boot NIC for a PXE boot
To: Andrey Borzenkov <arvidjaar@gmail.com>
In-Reply-To: <20130511084702.3b23ee24@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: FreeBSD 8.x
X-Received-From: 98.138.91.188
Cc: "help-grub@gnu.org" <help-grub@gnu.org>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 15 May 2013 17:09:40 -0000

>________________________________=0A> From: Andrey Borzenkov <arvidjaar@gma=
il.com>=0A>To: Rigoberto Corujo <rcorujo@yahoo.com> =0A>Cc: "help-grub@gnu.=
org" <help-grub@gnu.org>; "grub-devel@gnu.org" <grub-devel@gnu.org> =0A>Sen=
t: Saturday, May 11, 2013 12:47 AM=0A>Subject: Re: Obtaining the MAC addres=
s of the boot NIC for a PXE boot=0A> =0A>=0A>=D0=92 Fri, 10 May 2013 09:12:=
57 -0700 (PDT)=0A>Rigoberto Corujo <rcorujo@yahoo.com> =D0=BF=D0=B8=D1=88=
=D0=B5=D1=82:=0A>=0A>> =0A>> Thank you Andrey. =C2=A0I can confirm that the=
 net_default_interface, net_default_ip, and net_default_mac variables worke=
d as expected. =C2=A0I did notice, however, then when I'm in the grub shell=
 and I type "set", these variables show up in the list, but they have no va=
lues, which makes it appear as if something is wrong. =C2=A0If I echo the v=
ariables, however, I do see their correct values.=0A>> =0A>=0A>Does it beha=
ve better with patch below?=0A>=0A>diff --git a/grub-core/kern/corecmd.c b/=
grub-core/kern/corecmd.c=0A>index cfab676..1700eb4 100644=0A>--- a/grub-cor=
e/kern/corecmd.c=0A>+++ b/grub-core/kern/corecmd.c=0A>@@ -40,7 +40,7 @@ gru=
b_core_cmd_set (struct grub_command *cmd __attribute__ ((unused)),=0A>=C2=
=A0 =C2=A0=C2=A0=C2=A0{=0A>=C2=A0 =C2=A0 =C2=A0=C2=A0=C2=A0struct grub_env_=
var *env;=0A>=C2=A0 =C2=A0 =C2=A0=C2=A0=C2=A0FOR_SORTED_ENV (env)=0A>-=C2=
=A0=C2=A0=C2=A0 grub_printf ("%s=3D%s\n", env->name, env->value);=0A>+=C2=
=A0=C2=A0=C2=A0 grub_printf ("%s=3D%s\n", env->name, grub_env_get (env->nam=
e));=0A>=C2=A0 =C2=A0 =C2=A0=C2=A0=C2=A0return 0;=0A>=C2=A0 =C2=A0=C2=A0=C2=
=A0}=0A>=0A=0A=0AYes, Andrey. =C2=A0With the patch, I can now see the value=
s of the net_default_interface, net_default_ip, and net_default_mac variabl=
es when I type "set" at the grub shell.=0A=0AThank you.=0A=0ARigoberto

