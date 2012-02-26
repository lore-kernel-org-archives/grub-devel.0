Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1hwh-0000d5-Hd
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 12:31:39 -0500
Received: from eggs.gnu.org ([208.118.235.92]:45104)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1hwc-0000Wf-Hi
	for grub-devel@gnu.org; Sun, 26 Feb 2012 12:31:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1hwb-0003IS-8a
	for grub-devel@gnu.org; Sun, 26 Feb 2012 12:31:34 -0500
Received: from nm24-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.226]:47752)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1hwa-0003IN-Ug
	for grub-devel@gnu.org; Sun, 26 Feb 2012 12:31:33 -0500
Received: from [98.139.91.65] by nm24.bullet.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 17:31:31 -0000
Received: from [98.139.91.39] by tm5.bullet.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 17:31:31 -0000
Received: from [127.0.0.1] by omp1039.mail.sp2.yahoo.com with NNFMP;
	26 Feb 2012 17:31:31 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 926506.63918.bm@omp1039.mail.sp2.yahoo.com
Received: (qmail 23511 invoked by uid 60001); 26 Feb 2012 17:31:31 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1330277491; bh=oikmGcKPRdbHEMu2ewNLnZbCyXerO8aAooWdHF3ny8Q=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=19P5kuk/VWXaByVRZRChk1E+9a8BAfrjpx1YO1nEoURz8j4ApzG+6skuqSvmqYui8RzFXjZiKhLKYeYslehXos8CzJ7ApIiq/tyHbr3Ke+0+/LO8d6aZrXiucSQ3CgooFoyrfUTLO+k1NvH6RDbr4If6JWFLjKUFma0Kk8ySzWg=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=ITsW6EobrOHS6lSuhGUoml2Rh1nZ1iNpiki75PjsJ6ceFc6fAr3VVJ4cMh8sQshxRiWFcLfweXvmEFc1Dc80v3r3gp6G912KFtZnuBnkhus+rgCVUv7MZYe3zTWwNULDzZO1IlrNToNLjWYDv2m+fUef9WNS0fYfb4LPkl+8oSY=;
X-YMail-OSG: rZouLzoVM1ky7UhJaYBw3Xc2bBC7E.n68sY_0PXH1HBwtLF
	ujrUKa1P1Yp7IzPeoG_k.k1sySM0fY8.pRxJDAPJUg3n3xHZrCPw3OfsNbnC
	eEi5Msw2jeduTNEDgoRn8cIPODlxQkCspVJoiimyaXZ_duvzMI76_6H.GJs9
	oClshm4sD3HGFq7fVWDv4By7qIvL8p_IqflLunQTvOHqlHZjAWA9LKOkzddA
	pXwo0MVWHHawyigj3rBXiMR1kyqn.dXjpZYf7PPtIgb6BZOJxiwZRuMxwdHo
	uxKLDE39RL2O8uCsmYuQ0nPXPtxqOzlfrYkNT6nYjaQBJsxXWp5VhF2V460d
	dHdsudoM71iDYMGBahyy7ws.KHjrTK4KXeTPq.wUae8XsBa6P3EcZeg3HkiU
	MBXkD5ituLO3HN5Nr7PcDva2voLiV3RUIDjF6SyDJkF51MOU3xoh7g0oekWP ofodR
Received: from [190.213.201.176] by web113517.mail.gq1.yahoo.com via HTTP;
	Sun, 26 Feb 2012 09:31:31 PST
X-Mailer: YahooMailWebService/0.8.116.338427
References: <1329961829.75149.YahooMailNeo@web113502.mail.gq1.yahoo.com>
	<4F45CD9F.7020408@gmail.com>
	<1330046651.95459.YahooMailNeo@web113503.mail.gq1.yahoo.com>
	<4F473FE2.7050301@gmail.com>
	<1330123849.11966.YahooMailNeo@web113501.mail.gq1.yahoo.com>
	<4F48174D.90800@gmail.com>
	<1330222728.2745.YahooMailNeo@web113509.mail.gq1.yahoo.com>
	<4F49FAF2.3030303@gmail.com>
	<1330273259.58740.YahooMailNeo@web113512.mail.gq1.yahoo.com>
	<4F4A6596.9040600@gmail.com>
Message-ID: <1330277491.22711.YahooMailNeo@web113517.mail.gq1.yahoo.com>
Date: Sun, 26 Feb 2012 09:31:31 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Re: The submenu command shows a text-based menu when using a GFX
	theme.
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4F4A6596.9040600@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.226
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
X-List-Received-Date: Sun, 26 Feb 2012 17:31:35 -0000

Makes much sense, thanks for the clarification.=0A=0ATowheed Mohammed=0A=0A=
=0A=0A----- Original Message -----=0AFrom: Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com>=0ATo: The development of GNU GRUB <grub-deve=
l@gnu.org>=0ACc: =0ASent: Sunday, February 26, 2012 1:02 PM=0ASubject: Re: =
The submenu command shows a text-based menu when using a GFX theme.=0A=0AOn=
 26.02.2012 17:20, Towheed Mohammed wrote:=0A> I have tested this on separa=
te distros, including but not limited to: ArchLinux, Debian (and Debian-bas=
ed distros), Slackware, Fedora, VectorLinux and openSUSE (some others I can=
't recall ATM), all with and without separate /boot partitions and all with=
 GRUB 1.99 installed..=C2=A0 Actually, my demo theme is located in /usr/sha=
re/grub and not in /boot/grub.=C2=A0 As it is, the fully qualified filename=
 works as intended.=C2=A0 Placing the themes in /usr/share/grub removes the=
 incompatibility of having a separate /boot partition and also removes any =
incompatibility from=C2=A0 some distro that use /boot/grub2 instead of /boo=
t/grub.=0AThen think about a separate /usr. theme files are static and have=
 no way of knowing about adjusted for some reason directories.=0AMoreover /=
 and /usr may be unavailable to GRUB, e.g. it may be on NFS or encrypted. W=
e can assume only that the $prefix with subdirectories and files needed to =
boot OS (in case of GNU/Linux it's Linux and initrd in /boot, other OS may =
have files outside /boot which may assume readable e.g. /mach_kernel for xn=
u).=0AThat's the reason I've adjusted grub-install to copy theme and fonts =
to $prefix/themes resp $prefix/fonts.=0A=0A-- Regards=0AVladimir '=CF=86-co=
der/phcoder' Serbinenko=0A=0A=0A___________________________________________=
____=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Ahttps://lists.gnu.org=
/mailman/listinfo/grub-devel=0A

