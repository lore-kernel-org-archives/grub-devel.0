Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNSNS-0001jI-2N
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2009 09:39:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNSNN-0001dz-Ms
	for grub-devel@gnu.org; Wed, 23 Dec 2009 09:39:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNSNI-0001YX-Vw
	for grub-devel@gnu.org; Wed, 23 Dec 2009 09:39:45 -0500
Received: from [199.232.76.173] (port=52073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNSNI-0001YG-Ni
	for grub-devel@gnu.org; Wed, 23 Dec 2009 09:39:40 -0500
Received: from web94108.mail.in2.yahoo.com ([203.104.16.62]:42262)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <mandarn25@yahoo.co.in>) id 1NNSNH-0003o2-ER
	for grub-devel@gnu.org; Wed, 23 Dec 2009 09:39:40 -0500
Received: (qmail 43291 invoked by uid 60001); 23 Dec 2009 14:39:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.in; s=s1024;
	t=1261579175; bh=gWVui0pqDAn/17tdkjhsHVqiGCYZcSRulUURQzoPTjU=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=QPJeGYN7RSRk6fV86yClkCzHjM4WVDbZ5BZhbxSZuG0u/LO1M5Kr5GpjnKHjo4UOZ4UFpB4OMZEGGRELkoM59FgsLpz2Swm/4D1h/ob4DnSapkQLJCbc+tpKm7Kuhfpa5x45RS08dEZ3kd9M64w136QM4kj6SOBQFJBoVsy1vLQ=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.co.in;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=RgOe9HUdzBdPp4DPl8mixi8D4uPqawIUVw3Z7vB8AanggJO86CL377S6AWwXCeytqgbTIhXDLhKbG9nwq0Ph5Fy5hN7zsSNJw6ZJTFmR5TD7BU6iU0T/gEkEQO6f04PtU8YVWXZ3CYlTQ1lYY4CIbgFZpUxFB+k5hUuuFshMUFA=;
Message-ID: <585705.43081.qm@web94108.mail.in2.yahoo.com>
X-YMail-OSG: WjcF1fEVM1lIdBLmUP4f96SMiV.tkaXJBu0eL7eW5ZCkZKEJT1DPEqQFxxS8It8mdXy05rlMZgeoTpm6Airz_2pcvGPw_L8rrPOhzctM5z.MthkKW6pQnyPh.e1jMzGGpXvjJ9QjOsCqPb3SFA0ujZBPovH_cSKTjBzRgoahqMo5FACWGTjHjOXwHXjW66IgIYJq1blIkfKMsFPQRwfstHwoNGSS9wM.soT.wCFDssOUJ6ERmwYD9_9XN34pPmMNAezzQNV6ToPFaR_akw6oUQh4n_M-
Received: from [117.195.4.61] by web94108.mail.in2.yahoo.com via HTTP;
	Wed, 23 Dec 2009 20:09:35 IST
X-Mailer: YahooMailRC/240.3 YahooMailWebService/0.8.100.260964
Date: Wed, 23 Dec 2009 20:09:35 +0530 (IST)
From: mandar naik <mandarn25@yahoo.co.in>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1669931855-1261579175=:43081"
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: help ragarding Multiprocessor(MP) Configuration Table
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Dec 2009 14:39:46 -0000

--0-1669931855-1261579175=:43081
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi All,=0AWe are doing an academic project in which we are working on Intel=
 core2duo architecture and grub-0.97.=0A=0A When we call impsprobe command =
on grub command line interface it displays message  "No MPS information fou=
nd or probe failed..". =0A=0ASo we wanted to know how & what MP information=
 is made available to grub on Intel core2duo architecture if MP Floating Po=
int structure & MP configuration table are not present.=0A=0AIf Intel core2=
duo architecture is one of default configuration type then is it possible t=
o modify smp-imps.c file to use default configuration settings.=0A=0AAlso w=
e would like to know if there is similar SMP support provided in GRUB 1.97.=
=0A=0AThanking in anticipation,=0A Best Regards,=0AMandar Naik=0A=0A=0A=0A =
     The INTERNET now has a personality. YOURS! See your Yahoo! Homepage. h=
ttp://in.yahoo.com/
--0-1669931855-1261579175=:43081
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:'times new roman', 'new york', times, se=
rif;font-size:12pt"><div></div><div><font class=3D"Apple-style-span" color=
=3D"#777777" face=3D"arial, sans-serif" size=3D"3"><span class=3D"Apple-sty=
le-span" style=3D"font-size: 11px; line-height: 13px; -webkit-border-horizo=
ntal-spacing: 2px; -webkit-border-vertical-spacing: 2px;"><div><b><span cla=
ss=3D"Apple-style-span" style=3D"font-size: small;"><font class=3D"Apple-st=
yle-span" face=3D"arial, helvetica, sans-serif">Hi All,</font></span></b></=
div><div><b><span class=3D"Apple-style-span" style=3D"font-size: small;"><f=
ont class=3D"Apple-style-span" face=3D"arial, helvetica, sans-serif">We are=
 doing an academic project in which we are working on Intel core2duo archit=
ecture and grub-0.97.</font></span></b></div><div><b><span class=3D"Apple-s=
tyle-span" style=3D"font-size: small;"><font class=3D"Apple-style-span" fac=
e=3D"arial, helvetica,
 sans-serif"><br></font></span></b></div><div><b><span class=3D"Apple-style=
-span" style=3D"font-size: small;"><font class=3D"Apple-style-span" face=3D=
"arial, helvetica, sans-serif">&nbsp;When we call impsprobe command on grub=
 command line interface it displays message &nbsp;"No MPS information found=
 or probe&nbsp;failed..".&nbsp;</font></span></b></div><div><b><span class=
=3D"Apple-style-span" style=3D"font-size: small;"><font class=3D"Apple-styl=
e-span" face=3D"arial, helvetica, sans-serif"><br></font></span></b></div><=
div><b><span class=3D"Apple-style-span" style=3D"font-size: small;"><font c=
lass=3D"Apple-style-span" face=3D"arial, helvetica, sans-serif">So we wante=
d to know how &amp; what MP information is made available to grub on Intel =
core2duo architecture if MP Floating Point&nbsp;structure &amp; MP configur=
ation table are not present.</font></span></b></div><div><b><span class=3D"=
Apple-style-span" style=3D"font-size: small;"><font class=3D"Apple-style-sp=
an" face=3D"arial,
 helvetica, sans-serif"><br></font></span></b></div><div><b><span class=3D"=
Apple-style-span" style=3D"font-size: small;"><font class=3D"Apple-style-sp=
an" face=3D"arial, helvetica, sans-serif">If Intel core2duo architecture is=
 one of default configuration type then is it possible to modify smp-imps.c=
 file to&nbsp;use default configuration settings.</font></span></b></div><d=
iv><b><span class=3D"Apple-style-span" style=3D"font-size: small;"><font cl=
ass=3D"Apple-style-span" face=3D"arial, helvetica, sans-serif"><br></font><=
/span></b></div><div><font class=3D"Apple-style-span" face=3D"arial, helvet=
ica, sans-serif"><span class=3D"Apple-style-span" style=3D"font-size: small=
;"><b>Also we would like to know if there is similar SMP support provided i=
n GRUB 1.97.</b></span></font></div><div><font class=3D"Apple-style-span" f=
ace=3D"arial, helvetica, sans-serif"><span class=3D"Apple-style-span" style=
=3D"font-size: small;"><b><br></b></span></font></div><div><b><span class=
=3D"Apple-style-span"
 style=3D"font-size: small;"><font class=3D"Apple-style-span" face=3D"arial=
, helvetica, sans-serif">Thanking in anticipation,</font></span></b></div><=
div><b><span class=3D"Apple-style-span" style=3D"font-size: small;"><font c=
lass=3D"Apple-style-span" face=3D"arial, helvetica, sans-serif">&nbsp;</fon=
t></span></b></div></span></font></div><b><span class=3D"Apple-style-span" =
style=3D"font-size: small;"><font class=3D"Apple-style-span" face=3D"arial,=
 helvetica, sans-serif">Best Regards,<br>Mandar Naik</font></span></b><div>=
<br></div><div style=3D"position:fixed"></div>=0A=0A=0A<!-- cg2.c950.mail.i=
n.yahoo.com compressed/chunked Thu Dec 10 07:06:37 PST 2009 -->=0A</div><br=
>=0A=0A=0A=0A      <!--1--><hr size=3D1></hr> =0AThe INTERNET now has a per=
sonality. YOURS! <a href=3D"http://in.rd.yahoo.com/tagline_yyi_1/*http://in=
.yahoo.com/" target=3D"_blank">See your Yahoo! Homepage</a>.</body></html>
--0-1669931855-1261579175=:43081--


