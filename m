Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1gqR-0004QA-Vg
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 11:21:07 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33563)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1gqN-0004Nd-Ei
	for grub-devel@gnu.org; Sun, 26 Feb 2012 11:21:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1gqM-0001gt-11
	for grub-devel@gnu.org; Sun, 26 Feb 2012 11:21:03 -0500
Received: from nm29-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.236]:44540)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1gqL-0001gb-Jh
	for grub-devel@gnu.org; Sun, 26 Feb 2012 11:21:01 -0500
Received: from [98.139.91.62] by nm29.bullet.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 16:21:00 -0000
Received: from [98.139.91.28] by tm2.bullet.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 16:21:00 -0000
Received: from [127.0.0.1] by omp1028.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 16:21:00 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 367941.96330.bm@omp1028.mail.sp2.yahoo.com
Received: (qmail 59222 invoked by uid 60001); 26 Feb 2012 16:20:59 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1330273259; bh=k+L96AYyOSKdh0vRxLaM0+Mk7VlD4B4TXTUWsf1bW6o=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=0Z8T3WRDXGvUH+fGeoG6NmV0+9C6PxBhydhDASxWQRAZC7LCwhZnQwoDovfKOqufhC5xi0pp+SFhFg3GrQzAhM3S3MN2IGTLpjS8p8R7Ro6bL5V+pLBAhvoFKEiUwtImpatLNnCBP6nsaX48tNw3cOSBF/0V/JIpDRPsegj4sLQ=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=b7gvxdyBr5Oui5K1xpZ1K3sVXf+28e+tyRk1S3b/sBgkDxVXMf3uTn3Oy73OvIf7Bm8KECVL//CpUim9XSaCquF2eWOdkZQN7VrPlCOqU4gBj9den3a19pqhd1/3O9EqqzEtxSl13EpzUmEt5pV+yiohIPCd2aXrZ3QCRTFoK+4=;
X-YMail-OSG: eNoW3lkVM1kmJIIaQ9IPbz7sN5zsG1OnSIj6VGRB.2VOFeQ
	APpgqGwF46LDHdAU9uD10UgCtZyJC.zARGuAKUjMVLsJGQb1TFBNl1kQdzeq
	WUguDtUNahIoKagHq35Mk.gKoAAB0QYvxI3WfufsYWvzhoziLEluTc1l8iqW
	SIEqHOLEsbGvw7qegQq87s7JsSgspov138gF7mqTZQs6Cs7td5.zBI5Bj9M.
	bH.XWsBgezr5Z7d6bR131GClXcXZ_hpBh_o2jTtwP3azouCtO64n3UCSXP28
	4s_qJDzxWnb4wbsX8a7Vg77.xDydhJbUQY.JZABoewPRxd5.OeLSoYQzKA8w
	6NPxgBvD.4Efkr3UI_160PXiqHk9rYeo9KDJpesQm6KdhJjAG1au1O44iObo
	fIZsUqIOLLSOhAeN8g_qwxgHCGo4yr6RCItp.W2eOx3IZvG9JpZJrA4jyAKM agnXs
Received: from [190.213.201.176] by web113512.mail.gq1.yahoo.com via HTTP;
	Sun, 26 Feb 2012 08:20:59 PST
X-Mailer: YahooMailWebService/0.8.116.338427
References: <1329961829.75149.YahooMailNeo@web113502.mail.gq1.yahoo.com>
	<4F45CD9F.7020408@gmail.com>
	<1330046651.95459.YahooMailNeo@web113503.mail.gq1.yahoo.com>
	<4F473FE2.7050301@gmail.com>
	<1330123849.11966.YahooMailNeo@web113501.mail.gq1.yahoo.com>
	<4F48174D.90800@gmail.com>
	<1330222728.2745.YahooMailNeo@web113509.mail.gq1.yahoo.com>
	<4F49FAF2.3030303@gmail.com>
Message-ID: <1330273259.58740.YahooMailNeo@web113512.mail.gq1.yahoo.com>
Date: Sun, 26 Feb 2012 08:20:59 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Re: The submenu command shows a text-based menu when using a GFX
	theme.
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4F49FAF2.3030303@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.236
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
X-List-Received-Date: Sun, 26 Feb 2012 16:21:05 -0000

I have tested this on separate distros, including but not limited to: ArchL=
inux, Debian (and Debian-based distros), Slackware, Fedora, VectorLinux and=
 openSUSE (some others I can't recall ATM), all with and without separate /=
boot partitions and all with GRUB 1.99 installed..=C2=A0 Actually, my demo =
theme is located in /usr/share/grub and not in /boot/grub.=C2=A0 As it is, =
the fully qualified filename works as intended.=C2=A0 Placing the themes in=
 /usr/share/grub removes the incompatibility of having a separate /boot par=
tition and also removes any incompatibility from=C2=A0 some distro that use=
 /boot/grub2 instead of /boot/grub.=0A=0AIf the unreliability is because of=
 separate /boot partitions and/or other distros using /boot/grub2 instead o=
f /boot/grub then please consider placing themes in /usr/share/grub instead=
 of /boot/grub.=C2=A0 This removes the unreliability and ensures the theme =
will display properly across all distros and all partitioning schemes.=0A=
=0AI don't think users should place files in /boot/grub.=C2=A0 Files there =
should only be those necessary for the bootloader to function properly.=C2=
=A0 Although it's a protected directory, it's all to easy for 'inexperience=
d' users to simply 'su' and delete critical files (unintentionally while wo=
rking on themes) thus preventing their system from booting.=0A=0APlease kee=
p this feature and consider placing themes in /usr/share/grub.=0A=0AThanks.=
=0A=0ATowheed Mohammed=0A=0A=0A----- Original Message -----=0AFrom: Vladimi=
r '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=0ATo: grub-devel@gn=
u.org=0ACc: =0ASent: Sunday, February 26, 2012 5:27 AM=0ASubject: Re: The s=
ubmenu command shows a text-based menu when using a GFX theme.=0A=0AOn 26.0=
2.2012 03:18, Towheed Mohammed wrote:=0A> Also consider this.=C2=A0 As in t=
he case of the image component, it's file property allows for a fully quali=
fied filename:=0A> + image {=0A>=C2=A0 =C2=A0 file =3D "/usr/share/grub/the=
mes/demo/images/gnu.jpg"=0AThis possibility is kept for backward compatibil=
ity but shouldn't be used in new themes and is unreliable. Consider e.g. a =
case of separate /boot. Perhaps we should remove this possibility altogethe=
r.=0A=0A-- Regards=0AVladimir '=CF=86-coder/phcoder' Serbinenko=0A=0A=0A___=
____________________________________________=0AGrub-devel mailing list=0AGr=
ub-devel@gnu.org=0Ahttps://lists.gnu.org/mailman/listinfo/grub-devel=0A

