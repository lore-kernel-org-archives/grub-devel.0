Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmmYG-0003dW-KO
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 05:06:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmmYD-0003cG-W2
	for grub-devel@gnu.org; Fri, 18 Apr 2008 05:06:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmmYB-0003aI-Rl
	for grub-devel@gnu.org; Fri, 18 Apr 2008 05:06:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmmYB-0003a5-Np
	for grub-devel@gnu.org; Fri, 18 Apr 2008 05:06:31 -0400
Received: from fg-out-1718.google.com ([72.14.220.159])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <laurent.dufrechou@gmail.com>) id 1JmmYB-0003rR-8L
	for grub-devel@gnu.org; Fri, 18 Apr 2008 05:06:31 -0400
Received: by fg-out-1718.google.com with SMTP id d23so619990fga.30
	for <grub-devel@gnu.org>; Fri, 18 Apr 2008 02:06:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:subject:date:mime-version:content-type:x-mailer:thread-index:content-language:message-id;
	bh=MpLhmVDfHAPpWFCzEZuyKDGBNuuMh5XkiaiaKDtwN88=;
	b=J0BVN5YNdr+6zX8Tg1SaGMCWFmcghhU7w59tVmhRkwdpQMIJhXz75gSFOCH2Z9siNlknX8KxeT8x0z1sLQ1WRGXHq4DZ3+CFwthBJKeCULDnHiqN3oKnwXWno2AJldWIBvdnxeB3r0d6ULvNVrzAuSyyICbEHPri/snTJqA43Qg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:subject:date:mime-version:content-type:x-mailer:thread-index:content-language:message-id;
	b=WZ9jIKjPCz4z6/+Sf4xZ+OF+v6KFvullZ3W+g8X30hEMSKnZb7zfQKyQgjtOE54DQmMo5fWCQXLmH/gvg52RPu+kQAcx6FDpUBHtcG9EMqpKDyIbEjfnZ1ZeEcXZdS2O/S4SzpoljDRdPP7kqUpNEKt6Ti8t/BIk6Q5z9D8qG5I=
Received: by 10.86.82.16 with SMTP id f16mr4840365fgb.60.1208509590113;
	Fri, 18 Apr 2008 02:06:30 -0700 (PDT)
Received: from Pep ( [82.246.59.43])
	by mx.google.com with ESMTPS id c28sm18428167fka.0.2008.04.18.02.06.28
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 18 Apr 2008 02:06:29 -0700 (PDT)
From: =?iso-8859-1?Q?Laurent_Dufr=E9chou?= <laurent.dufrechou@gmail.com>
To: <grub-devel@gnu.org>
Date: Fri, 18 Apr 2008 11:06:19 +0200
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_00D5_01C8A144.3B9A38B0"
X-Mailer: Microsoft Office Outlook 12.0
Thread-Index: AcihM3ajLEvzObkfROm/2Gc5cPO9QQ==
Content-Language: fr
Message-ID: <48086495.1c365e0a.2f2f.107f@mx.google.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: TPM support with SATA drives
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
X-List-Received-Date: Fri, 18 Apr 2008 09:06:34 -0000

Il s'agit d'un message à parties multiples au format MIME.

------=_NextPart_000_00D5_01C8A144.3B9A38B0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hello,

I=92m trying to use a TPM chip on a motherboard. I=92ve seen =
trusted-grub
project but the problem is that it can=92t work because my motherboard
supports only SATA drive.

=3D=3D=3D 2.6 Known Bugs =3D=3D=3D

* SATA and Floppy support is currently not included due to the =
limitation of
stage1.

=20

Now, I=92ve just discovered Grub2.

I=92m wondering if there is some patch to add support for TPM chip and
measurement of files on system, thus on sata drive.

If you=92ve got any other idea to help me on using measurement with sata =
on
grub, I will be really happy too.

=20

Regards,

=20

Laurent Dufr=E9chou

=20


------=_NextPart_000_00D5_01C8A144.3B9A38B0
Content-Type: text/html;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" =
xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" =
xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; =
charset=3Diso-8859-1">
<meta name=3DGenerator content=3D"Microsoft Word 12 (filtered medium)">
<style>
<!--
 /* Font Definitions */
 @font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Tahoma;
	panose-1:2 11 6 4 3 5 4 4 2 4;}
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri","sans-serif";}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:purple;
	text-decoration:underline;}
p.MsoAcetate, li.MsoAcetate, div.MsoAcetate
	{mso-style-priority:99;
	mso-style-link:"Texte de bulles Car";
	margin:0cm;
	margin-bottom:.0001pt;
	font-size:8.0pt;
	font-family:"Tahoma","sans-serif";}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri","sans-serif";
	color:windowtext;}
span.TextedebullesCar
	{mso-style-name:"Texte de bulles Car";
	mso-style-priority:99;
	mso-style-link:"Texte de bulles";
	font-family:"Tahoma","sans-serif";}
.MsoChpDefault
	{mso-style-type:export-only;}
@page Section1
	{size:612.0pt 792.0pt;
	margin:70.85pt 70.85pt 70.85pt 70.85pt;}
div.Section1
	{page:Section1;}
-->
</style>
<!--[if gte mso 9]><xml>
 <o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
 <o:shapelayout v:ext=3D"edit">
  <o:idmap v:ext=3D"edit" data=3D"1" />
 </o:shapelayout></xml><![endif]-->
</head>

<body lang=3DFR link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><span lang=3DEN-US>Hello,<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US>I&#8217;m trying to use a TPM =
chip on a
motherboard. I&#8217;ve seen trusted-grub project but the problem is =
that it
can&#8217;t work because my motherboard supports only SATA =
drive.<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Courier New"'>=3D=3D=3D
2.6 Known Bugs =3D=3D=3D<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US =
style=3D'font-size:10.0pt;font-family:"Courier New"'>*
SATA and Floppy support is currently not included due to the limitation =
of
stage1.<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US>Now, I&#8217;ve just discovered =
Grub2.<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US>I&#8217;m wondering if there is =
some patch
to add support for TPM chip and measurement of files on system, thus on =
sata
drive.<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US>If you&#8217;ve got any other =
idea to help
me on using measurement with sata on grub, I will be really happy =
too.<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US>Regards,<o:p></o:p></span></p>

<p class=3DMsoNormal><span lang=3DEN-US><o:p>&nbsp;</o:p></span></p>

<p class=3DMsoNormal>Laurent Dufr=E9chou<o:p></o:p></p>

<p class=3DMsoNormal><o:p>&nbsp;</o:p></p>

</div>

</body>

</html>

------=_NextPart_000_00D5_01C8A144.3B9A38B0--



