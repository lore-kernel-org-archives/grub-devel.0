Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hAHA6-0003hm-Px
	for mharc-grub-devel@gnu.org; Sat, 30 Mar 2019 12:48:54 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33258)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jame88fane@gmx.de>) id 1hAHA3-0003hP-VT
	for grub-devel@gnu.org; Sat, 30 Mar 2019 12:48:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jame88fane@gmx.de>) id 1hAH9m-0001uF-PB
	for grub-devel@gnu.org; Sat, 30 Mar 2019 12:48:42 -0400
Received: from mout.gmx.net ([212.227.15.15]:45071)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jame88fane@gmx.de>) id 1hAH9f-0000Fl-33
	for grub-devel@gnu.org; Sat, 30 Mar 2019 12:48:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1553964306;
	bh=dpH44k/vgkBDKf6hbAq/dL04ae08lGqUNnoxCjh6dP8=;
	h=X-UI-Sender-Class:From:To:Subject:Date;
	b=k/NQO9NUINZiuIx01R62+3ESwSqJlAZ+iHN3GxLwVaODpFmwhQiUjyshFDLqc143V
	pgTZhJbNZmXwpCFPfSqswoGa2+TZPzOqNeJ6R/OASeZgc/D40tGwF76JQKLr1ThISC
	YlTRbYRijPEnYOaYVE892wTm4VQjrlDhfj3WSejw=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from BlackEye ([79.209.238.94]) by mail.gmx.com (mrgmx002
	[212.227.17.190]) with ESMTPSA (Nemesis) id 0MhAAr-1hNFXn25sv-00MIIs
	for <grub-devel@gnu.org>; Sat, 30 Mar 2019 17:45:06 +0100
From: <jame88fane@gmx.de>
To: <grub-devel@gnu.org>
Subject: Detect combined bzImage and UEFI binary
Date: Sat, 30 Mar 2019 17:45:05 +0100
Message-ID: <006501d4e717$ee81e020$cb85a060$@gmx.de>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0066_01D4E720.50469640"
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AdTnFoz5xqMCYzYCQ6yz/Ue5jvZuZw==
Content-Language: de
X-Provags-ID: V03:K1:gUJE/mRX7Pybn4dsrrwF340OrujX+qOw8hFWBj/x9jlbLMt9OVu
	F4Mzr3lj1Lrn4/M+DbEKiEojNHmyLjnqQcas/931Jj1DSvgGx9WNeSG5kZhDbvioN9cCQA8
	X0ashrA20SweL+s5DL3ct4G3LBLZkVW6vlQ9hbJF2xmcniDmAtpAcK069TEK0nz2ogtw4hM
	ZxtebYxNOnMz2aOpv0B8A==
X-UI-Out-Filterresults: notjunk:1;V03:K0:UiOljTJm3hM=:Bo237tjjH6ELPzLPQGOnxD
	xW5tLWypuGlPX6mDSqFwtiOJhBdJT5WgAsp7QJcrt8ImSNNQU3mt7TzhgG+PLpX6Zm2056ygC
	1j0SLeEbK3vpyHUvS/k4ftuUzf65KzVccinqaZj8D5YYWHsBBtHcA96ILlLwcWcj/IBXGvCto
	IPQkkK4Ea/zR6ZsLBPbSUezKcescGZRc0QMvEzgod03CCV7XaMMK8O9189yTvaHjxRivthaqq
	aw5UBbfRp8KJ81P64h+0xsgaO/h0t/ekzT0vExChUr7pl5Arm95PbP0/8po1wDcm0iLEqQEzp
	ifEdXU7mVjFxFI2jIHrhIhatM7D8wlv7h8urPrsUu76PbLQvOrsqvMbBlczk78ZG6Vono8Yfv
	uBFNB5ccFht4uRwFjv+nW0mkbkLKGKJVglvT9HXPJ8xgwwx3dfZVUrdUYo4dgJzOzORaCII51
	0w9HiqzI5fE4WEIKq1Zw2nSMPI+EqnY/FwccmlPKiddKad2LwQnMKfiHVEE+degstJzQMFm9n
	oyIepu5rAeC9kD0aaEXVSCAv82OZtrVIDMgmXjh89O/2PgVuQqmNTq6lHYY190Hbt1UHQ2xE9
	sF3JGBvlUIeK2N4UrZxq8DtkiRr5/xX8N9Cr/RvfFBRi55ojUU3Ve1vIaFRbAb53J9XG/uIKg
	prXHGTbIib1DNE8Z/C+bFacBfJHOctNsRguIfUaQXtCpwtFfiExFAkxMh9YisusuS57r0LCaz
	A4pYHGdfWp13+G0sMuwJ6kDIGzMwJKi2dnPbc4DUx9ccmbQiGz5jzw2lbuDr5ORA37hmNUTb1
	5nyRjDau1gc9/5uVMC8x4Tbxu4IHLnCEQbd05x0Qzm5dr/LclaycAp8PKSDz7q0Mszs54mKK+
	2KRlIp/7Ny76ubh92wo3T53M52VDwuGaAN5v/XM90bg4ArZoPBLwoaLuk5/9SQBzjT0lETG8x
	vcbAiWWJTcg==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 30 Mar 2019 16:48:53 -0000

This is a multipart message in MIME format.

------=_NextPart_000_0066_01D4E720.50469640
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello, I do not know exactly on which mail list I should address this
problem so I post this here.



I have here a combined bzImage and UEFI binary and wanted to start it with
the linux/linuxefi command, but unfortunately GRUB2 does not recognize the
integrated UEFI binary and tries to start the bzImage.

Could someone build a check for that?



PS: With the chainloader this is not possible because I want to load extra
files into RAM with initrd/initrdefi


------=_NextPart_000_0066_01D4E720.50469640
Content-Type: text/html;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" =
xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" =
xmlns=3D"http://www.w3.org/TR/REC-html40"><head><meta =
http-equiv=3DContent-Type content=3D"text/html; =
charset=3Dus-ascii"><meta name=3DGenerator content=3D"Microsoft Word 15 =
(filtered medium)"><style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;
	mso-fareast-language:EN-US;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#0563C1;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:#954F72;
	text-decoration:underline;}
span.E-MailFormatvorlage17
	{mso-style-type:personal-compose;
	font-family:"Calibri",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri",sans-serif;
	mso-fareast-language:EN-US;}
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:70.85pt 70.85pt 2.0cm 70.85pt;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]--></head><body lang=3DDE =
link=3D"#0563C1" vlink=3D"#954F72"><div class=3DWordSection1><p =
class=3DMsoNormal>Hello, I do not know exactly on which mail list I =
should address this problem so I post this here. <o:p></o:p></p><p =
class=3DMsoNormal><o:p>&nbsp;</o:p></p><p class=3DMsoNormal>I have here =
a combined bzImage and UEFI binary and wanted to start it with the =
linux/linuxefi command, but unfortunately GRUB2 does not recognize the =
integrated UEFI binary and tries to start the bzImage.<o:p></o:p></p><p =
class=3DMsoNormal>Could someone build a check for that?<o:p></o:p></p><p =
class=3DMsoNormal><o:p>&nbsp;</o:p></p><p class=3DMsoNormal>PS: With the =
chainloader this is not possible because I want to load extra files into =
RAM with initrd/initrdefi<o:p></o:p></p></div></body></html>
------=_NextPart_000_0066_01D4E720.50469640--


