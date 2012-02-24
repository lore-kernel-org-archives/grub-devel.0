Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0jtc-0005Rm-Dr
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2012 20:24:28 -0500
Received: from eggs.gnu.org ([140.186.70.92]:56823)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0jtW-0005Mm-2W
	for grub-devel@gnu.org; Thu, 23 Feb 2012 20:24:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0jtO-0006G4-53
	for grub-devel@gnu.org; Thu, 23 Feb 2012 20:24:20 -0500
Received: from nm18.bullet.mail.sp2.yahoo.com ([98.139.91.88]:39032)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0jtN-0006Fi-Od
	for grub-devel@gnu.org; Thu, 23 Feb 2012 20:24:14 -0500
Received: from [98.139.91.62] by nm18.bullet.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 01:24:12 -0000
Received: from [98.139.91.17] by tm2.bullet.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 01:24:12 -0000
Received: from [127.0.0.1] by omp1017.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 01:24:12 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 382129.94287.bm@omp1017.mail.sp2.yahoo.com
Received: (qmail 99199 invoked by uid 60001); 24 Feb 2012 01:24:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1330046651; bh=msuD0Md4KYc+oVC9/+5J1d1d3+jl/nDnqok6Nx/oMac=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=rpKbnFKzyUm/aEr87OoaIJuq3Tqyy//DSM/yDUY6/K+YC9SVfjDNnHiP9E7wOfEKSKsALYGylDY987GBAP7sf4y0ZWP/Vf3eb7NZCQv/eKNwMrDpP49GJLEO//0JA8P0bRgdjoeJYnYDS41zeborVmYldpPDm4nI+u79Z9aNC3w=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=rEkB+abxaSNdHPIj6cdFFhsedqoqtqymo/PsXgcgL3+8AqTmZ0QHbL2TvaE8yKz9Vfpnvk4tBsvKBSTZJ5xNB4CULob6v3U+AfIvwZpLtiJ5HW8percywDf1xibxVQgs2hgOOdvHInXpW0zkdfDy+sCDpDgMmK0vDI5iWHJkvks=;
X-YMail-OSG: I8srxp0VM1le6A.fW.GocUxHl_fE6hOmtaUVBeUH8ME76IF
	1ey13K.EyiTDMhCrKilf3D.6rnouicnxxmt_H54mSAD1NsPa2.6UrdZaHubi
	f9AVH4ceP9Mj_hCtKKZ91.6_xEOlkA63.1nkxQqS3TIk9xUf_eAr6SGBElpk
	S5nXZp_6LSq5k3mop38yFA2QcjsJEyyCT0J7I8Z53wg8G..qp4g1H4pkpVMA
	P3LZ7mLa_3ku1zGjj_NfyKWuqwr40.ieTM2194OY.uZDjvAcZs2qnWiakIfl
	fU6uU5ZdNswf7.FQ_Xo0mxmMK6UrkCGWKl97we1UmyWM4U2bQ.PZJ.Z44hwc
	fOCbS5vtkqguNyC_ef1JcVq2USHPQc6A3T9eIY5LM8BupcGmaKNcXlv0Alcb
	cak9hg.GBo7kxbsJZk3Kyp9YPebuL2UKD6hRIGqX6wz1Tc1aTnY.bPluAsYB yHOiw
Received: from [190.213.201.176] by web113503.mail.gq1.yahoo.com via HTTP;
	Thu, 23 Feb 2012 17:24:11 PST
X-Mailer: YahooMailWebService/0.8.116.338427
References: <1329961829.75149.YahooMailNeo@web113502.mail.gq1.yahoo.com>
	<4F45CD9F.7020408@gmail.com>
Message-ID: <1330046651.95459.YahooMailNeo@web113503.mail.gq1.yahoo.com>
Date: Thu, 23 Feb 2012 17:24:11 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Re: The submenu command shows a text-based menu when using a GFX
	theme.
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4F45CD9F.7020408@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.88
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
X-List-Received-Date: Fri, 24 Feb 2012 01:24:25 -0000

While 'export theme' fixes the issue more elegantly than what I had, it sti=
ll results in the theme reloading when the submenu menuentry is selected.  =
Reloading of the theme results in a screen flicker as the terminal window i=
s shown before the theme reloads.=0A=0AI cannot code in C nor do I profess =
to be anywhere close to scripting as you guys, but I think a better solutio=
n to fixing the submenu issue would be from source code.=0A=0AIs it at all =
possible to simply load the menuentry items under the submenu command witho=
ut having to reload the entire theme?  If it can be done, wouldn't it preve=
nt the flicker seen as the theme reloads?=0A=0AWhile at it, could you also =
please fix the keyboard lag that results when a gfx theme is used.  This is=
 an issue with many users of gfx themes .=0A=0AThank you.=0A=0ATowheed Moha=
mmed=0A=0A----- Original Message -----=0AFrom: Vladimir '=CF=86-coder/phcod=
er' Serbinenko <phcoder@gmail.com>=0ATo: grub-devel@gnu.org=0ACc: =0ASent: =
Thursday, February 23, 2012 1:24 AM=0ASubject: Re: The submenu command show=
s a text-based menu when using a GFX theme.=0A=0AOn 23.02.2012 02:50, Towhe=
ed Mohammed wrote:=0A> If a gfx theme is being used and the submenu command=
 is used to show a submenu, the submenu does not use the gfx theme.=C2=A0 I=
nstead a text-based menu is shown.=C2=A0 The only way a regular user can wo=
rkaround this at the moment is to reload the theme after the submenu menuen=
try item is selected.=0A>=0A> In Ubuntu's (about the only distro that uses =
the submenu command at this time) use of the submenu in 10_linux:=0A>=0A>=
=C2=A0 =C2=A0 if [ "$list" ]&&=C2=A0 ! $in_submenu; then=0A>=C2=A0 =C2=A0 =
=C2=A0 in_submenu=3D:=0A>=C2=A0 =C2=A0 fi=0A>=0A> A regular user must patch=
 10_linux thus:=0A>=0A>=C2=A0 =C2=A0 if [ "$list" ]&&=C2=A0 ! $in_submenu; =
then=0A>=C2=A0 =C2=A0 =C2=A0 echo "submenu \"Previous Linux versions\" --cl=
ass submenu {"=0A>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ "x$GRUB_THEME" !=
=3D x ]&&=C2=A0 [ -f "$GRUB_THEME" ] \=0A>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &&=C2=A0 is_path_readable_by_grub "$GRUB_THEME"; then=0A>=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prepare_grub_to_access_dev=
ice `${grub_probe} --target=3Ddevice "$GRUB_THEME"`=0A>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cat<<=C2=A0 EOF=0A> set theme=3D(\$root)`make_=
system_path_relative_to_its_root $GRUB_THEME`=0A> EOF=0A>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 fi=0A>=C2=A0 =C2=A0 =C2=A0 in_submenu=3D:=0A>=C2=A0 =C2=
=A0 fi=0AWhat a perfect example of overengineering just to compensate for m=
issing =0A"export theme". I've fixed it in trunk=0A>=0A> to reload the them=
e and have a themed submenu.=0A>=0A> Will this be fixed in the 2.00 release=
?=0A>=0A>=0A> _______________________________________________=0A> Grub-deve=
l mailing list=0A> Grub-devel@gnu.org=0A> https://lists.gnu.org/mailman/lis=
tinfo/grub-devel=0A>=0A=0A=0A-- =0ARegards=0AVladimir '=CF=86-coder/phcoder=
' Serbinenko=0A=0A=0A_______________________________________________=0AGrub=
-devel mailing list=0AGrub-devel@gnu.org=0Ahttps://lists.gnu.org/mailman/li=
stinfo/grub-devel=0A

