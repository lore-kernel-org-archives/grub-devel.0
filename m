Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PQmpy-0006rW-9b
	for mharc-grub-devel@gnu.org; Thu, 09 Dec 2010 15:11:34 -0500
Received: from [140.186.70.92] (port=36003 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PQmpr-00068E-Mx
	for grub-devel@gnu.org; Thu, 09 Dec 2010 15:11:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan@tystent.net>) id 1PQmil-0000qG-8x
	for grub-devel@gnu.org; Thu, 09 Dec 2010 15:04:08 -0500
Received: from mail03.websecurestores.com ([209.147.121.136]:2756)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan@tystent.net>) id 1PQmil-0000pr-0U
	for grub-devel@gnu.org; Thu, 09 Dec 2010 15:04:07 -0500
Received: from c-75-70-110-173.hsd1.co.comcast.net [75.70.110.173] by
	mail03.websecurestores.com with SMTP; Thu, 9 Dec 2010 12:03:11 -0800
From: "Jordan" <jordan@tystent.net>
To: <grub-devel@gnu.org>
Date: Thu, 9 Dec 2010 13:02:40 -0700
Message-ID: <000a01cb97dc$0900d580$9902a8c0@tystent3>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_000B_01CB97A1.5CA1FD80"
X-Mailer: Microsoft Office Outlook 11
Thread-Index: AcuX3Ahs+KmELRGIQP+YDBNMqNKf7g==
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3664
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
Subject: why is crypt package missing dsa, rsa, elgamal, etc?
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
X-List-Received-Date: Thu, 09 Dec 2010 20:11:31 -0000

This is a multi-part message in MIME format.

------=_NextPart_000_000B_01CB97A1.5CA1FD80
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

This is my first-ever query in this forum - please be kind !

 

I've been poking around in the GRUB2 code lately, and noticed that part of
the libgcrypt package doesn't get included in the built modules.  I see how
the Python script translates the standard libgcrypt source files into new
ones that can compile in the GRUB build environment, but I also notice that
DSA, RSA, ElGamal, ECC, PrimeGen(?) do not actually get compiled.  Perhaps
this is because they rely on some other functionality that isn't present,
such as MPI (multiple-precision integers) ?  (a side effect is that several
source files are translated and then not used.)

 

What would it take to get them working?  Has anyone looked at this before to
size it up?

 

I have an application to verify a DSA signature during the bootloader, and
without it I'll have to propose a different approach to my customer.

 

Thanks,

Jordan

 


------=_NextPart_000_000B_01CB97A1.5CA1FD80
Content-Type: text/html;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" =
xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:st1=3D"urn:schemas-microsoft-com:office:smarttags" =
xmlns=3D"http://www.w3.org/TR/REC-html40">

<head>
<meta http-equiv=3DContent-Type content=3D"text/html; =
charset=3Dus-ascii">
<meta name=3DGenerator content=3D"Microsoft Word 11 (filtered medium)">
<o:SmartTagType =
namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"place"/>
<o:SmartTagType =
namespaceuri=3D"urn:schemas-microsoft-com:office:smarttags"
 name=3D"country-region"/>
<!--[if !mso]>
<style>
st1\:*{behavior:url(#default#ieooui) }
</style>
<![endif]-->
<style>
<!--
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:12.0pt;
	font-family:"Times New Roman";}
a:link, span.MsoHyperlink
	{color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{color:purple;
	text-decoration:underline;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:Arial;
	color:windowtext;}
@page Section1
	{size:8.5in 11.0in;
	margin:1.0in 1.25in 1.0in 1.25in;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=3DEN-US link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>This is my first-ever query in this forum &#8211; =
please be
kind !<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>I&#8217;ve been poking around in the GRUB2 code =
lately, and
noticed that part of the libgcrypt package doesn&#8217;t get included in =
the
built modules.&nbsp; I see how the Python script translates the standard
libgcrypt source files into new ones that can compile in the GRUB build
environment, but I also notice that DSA, RSA, ElGamal, ECC, PrimeGen(?) =
do not
actually get compiled.&nbsp; Perhaps this is because they rely on some =
other
functionality that isn&#8217;t present, such as MPI (multiple-precision
integers) ?&nbsp; (a side effect is that several source files are =
translated
and then not used.)<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>What would it take to get them working?&nbsp; Has =
anyone
looked at this before to size it up?<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>I have an application to verify a DSA signature =
during the
bootloader, and without it I&#8217;ll have to propose a different =
approach to
my customer.<o:p></o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'><o:p>&nbsp;</o:p></span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;
font-family:Arial'>Thanks,<o:p></o:p></span></font></p>

<p class=3DMsoNormal><st1:place w:st=3D"on"><st1:country-region =
w:st=3D"on"><font
  size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;font-family:Arial'>Jordan</span></font></st1:co=
untry-region></st1:place><font
size=3D2 face=3DArial><span =
style=3D'font-size:10.0pt;font-family:Arial'><o:p></o:p></span></font></p=
>

<p class=3DMsoNormal><font size=3D3 face=3D"Times New Roman"><span =
style=3D'font-size:
12.0pt'><o:p>&nbsp;</o:p></span></font></p>

</div>

</body>

</html>

------=_NextPart_000_000B_01CB97A1.5CA1FD80--



