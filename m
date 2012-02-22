Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S01mG-0002iU-7b
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 21:17:56 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59332)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S01mE-0002iL-1H
	for grub-devel@gnu.org; Tue, 21 Feb 2012 21:17:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S01mC-0006aN-Mu
	for grub-devel@gnu.org; Tue, 21 Feb 2012 21:17:54 -0500
Received: from nm10-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.198]:45652)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S01mC-0006aE-B1
	for grub-devel@gnu.org; Tue, 21 Feb 2012 21:17:52 -0500
Received: from [98.139.91.69] by nm10.bullet.mail.sp2.yahoo.com with NNFMP;
	22 Feb 2012 02:17:51 -0000
Received: from [98.139.91.3] by tm9.bullet.mail.sp2.yahoo.com with NNFMP;
	22 Feb 2012 02:17:51 -0000
Received: from [127.0.0.1] by omp1003.mail.sp2.yahoo.com with NNFMP;
	22 Feb 2012 02:17:51 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 47474.22218.bm@omp1003.mail.sp2.yahoo.com
Received: (qmail 96578 invoked by uid 60001); 22 Feb 2012 02:17:50 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1329877070; bh=U+cbnleMPZ7+NS43T85eSY3IKaozkER4fPt04yTxtKU=;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=xeMxTg+j2hvVJahZzXK19/jG92zul05+NZ+Y7L1RqTBTTz3V10RUherRHuWv8v/4xqx3eUSi/dOVQT31nYd2qngC/YEhPuh0SN/ecBBDi59+7TDURbt5lW0B463pIGuy/dM2ih0jm++WEURvswgcmsdwyYPvDBN+qJz3L1AU8PY=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=VMyyDx2dih8r224t9sweaR3upar0D0iuazafZZfYPLAIflyvTqxVJ6vCizKArrVFLpk+fDoW4so6/8ANABYDMtVi1LujPPUuIqLYBV2RJXMg77s25QvevNG4szaW1rr0aBf6OTP0t9iYosjYhOCy6cKFdIHO6FaABhskMNCB5rw=;
X-YMail-OSG: ZX_tHGsVM1k1mDOZxfCfrwDWTapw2ZoZE9Qssy9YA57WdQA
	kKW7hNwKmVlE2FUF9Vctc9655euxP6VYUaUeledLLPS05I6Trt2K2lCO3yzm
	8zu45y04PmeiiRfSEfyZHWUeYg9.zFWxq2c2KV7n0mZeIRBRj_fwU6kfZNmX
	zMHzjVl9E2klQii2q9m5oFG0gV8LJBhZbuAt5LP2rhoQAQSah4Augzo.6vPD
	VHnYIoB6SXKHQcobyL7gEWrkaWZmpRW_v1pl.V2cku5d.azWLNUFFOF6LZ8Q
	1Xqv714xpLXg3o4IvdYQAm_7QlIHklZCqecxnrovkHnw.arkERwyTnZ1M2lJ
	.Mw4a54MkldFz6BLVWnkid8HUkI65iFjolniTvIoc.SEcs4bnJdIZLZHiNSj
	c9_BIUI8L4iRIJiK5qDnG0.fG1X0PrzhPOkXjkz87W1PIJwNgv6uJo.vg.j1 JdLfY
Received: from [190.213.201.176] by web113507.mail.gq1.yahoo.com via HTTP;
	Tue, 21 Feb 2012 18:17:50 PST
X-Mailer: YahooMailWebService/0.8.116.338427
Message-ID: <1329877070.93805.YahooMailNeo@web113507.mail.gq1.yahoo.com>
Date: Tue, 21 Feb 2012 18:17:50 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: grub-mkfont generate errors when converting truetype fonts
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.198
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
X-List-Received-Date: Wed, 22 Feb 2012 02:17:55 -0000

Whenever you grub-mkfont is used to convert truetype fonts to PFF2 fonts, i=
t generates several errors.=A0 For example:=0Agrub-mkfont -v -s 12 -r 0x0-0=
x7F -o ~/Documents/dejavu-sans-12.pf2 /usr/share/fonts/truetype/ttf-dejavu/=
DejaVuSans.ttf=0Agives the following error:=0A=A0=A0=A0=A0=A0=A0=A0 Unknown=
 gsub feature 0x63636d70 (ccmp)=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub featur=
e 0x63636d70 (ccmp)=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x63636d70=
 (ccmp)=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x63636d70 (ccmp)=0A=
=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x646c6967 (dlig)=0A=A0=A0=A0=A0=
=A0=A0=A0 Unknown gsub feature 0x646c6967 (dlig)=0A=A0=A0=A0=A0=A0=A0=A0 Un=
known gsub feature 0x646c6967 (dlig)=0A=A0=A0=A0=A0=A0=A0=A0 Unsupported su=
bstitution flag: 0x9=0A=A0=A0=A0=A0=A0=A0=A0 Unsupported substitution flag:=
 0x9=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x686c6967 (hlig)=0A=A0=
=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x686c6967 (hlig)=0A=A0=A0=A0=A0=A0=
=A0=A0 Unsupported substitution flag: 0x9=0A=A0=A0=A0=A0=A0=A0=A0 Unsupport=
ed substitution flag: 0x9=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x6c=
6f636c (locl)=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x6c6f636c (locl=
)=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x6c6f636c (locl)=0A=A0=A0=
=A0=A0=A0=A0=A0 Unsupported substitution flag: 0x9=0A=A0=A0=A0=A0=A0=A0=A0 =
Unsupported substitution flag: 0x9=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub fea=
ture 0x73616c74 (salt)=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x73616=
c74 (salt)=0A=A0=A0=A0=A0=A0=A0=A0 Unknown gsub feature 0x73616c74 (salt)=
=0A=A0=A0=A0=A0=A0=A0=A0 Font name: DejaVu Sans Regular 12=0A=A0=A0=A0=A0=
=A0=A0=A0 Max width: 11=0A=A0=A0=A0=A0=A0=A0=A0 Max height: 12=0A=A0=A0=A0=
=A0=A0=A0=A0 Font ascent: 10=0A=A0=A0=A0=A0=A0=A0=A0 Font descent: 3=0A=A0=
=A0=A0=A0=A0=A0=A0 Number of glyph: 95=0A=0A=0AThis happens with any TTF fo=
nt.=A0 Depending on the font, it, may generate more or less errors.=A0 Conv=
erting X11's .pcf.gz works just fine.=0A=0A=0AThis is a long-standing issue=
 with grub-mkfont that started somewhere in the later releases of 1.98.=A0 =
This never occurred in earlier releaes of 1.98.=A0 Will it be fixed in the =
2.00 release?

