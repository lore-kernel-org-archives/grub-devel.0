Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtPaN-0000bW-8U
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 14:41:31 -0400
Received: from [140.186.70.92] (port=51933 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtPaK-0000Zu-Ii
	for grub-devel@gnu.org; Wed, 08 Sep 2010 14:41:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OtPaJ-0004SB-4N
	for grub-devel@gnu.org; Wed, 08 Sep 2010 14:41:28 -0400
Received: from master.nyc.deshaw.com ([149.77.10.1]:38980)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OtPaI-0004S6-Te
	for grub-devel@gnu.org; Wed, 08 Sep 2010 14:41:27 -0400
Received: from winmail.deshaw.com ([149.77.228.32])
	by master.nyc.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o88IfP33003713
	for <grub-devel@gnu.org>; Wed, 8 Sep 2010 14:41:26 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	maildrcas1.winmail.deshaw.com ([149.77.228.32]) with mapi;
	Wed, 8 Sep 2010 14:41:25 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "'grub-devel@gnu.org'" <grub-devel@gnu.org>
Date: Wed, 8 Sep 2010 14:41:25 -0400
Thread-Topic: 'make dist' still broken in experimental
Thread-Index: ActPg+UXuGLi7MynQ7epkzWfWuD9RgAAYRgA
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EB054@NYCMBX3.winmail.deshaw.com>
References: <D1A3B6E525F5F943AB9D12DED819DD5F013EB053@NYCMBX3.winmail.deshaw.com>
In-Reply-To: <D1A3B6E525F5F943AB9D12DED819DD5F013EB053@NYCMBX3.winmail.deshaw.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: multipart/alternative;
	boundary="_000_D1A3B6E525F5F943AB9D12DED819DD5F013EB054NYCMBX3winmaild_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: RE: 'make dist' still broken in experimental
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
X-List-Received-Date: Wed, 08 Sep 2010 18:41:29 -0000

--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EB054NYCMBX3winmaild_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Never mind, this is my fault for not using a sufficiently recent flex.

--Ian

_____________________________________________
From: Turner, Ian
Sent: Wednesday, September 08, 2010 2:30 PM
To: grub-devel@gnu.org
Subject: 'make dist' still broken in experimental


It looks like it omits grub_script.yy. Maybe other things are missing too, =
but compilation stops there.

Cheers,

--Ian


--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EB054NYCMBX3winmaild_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Exchange Server">
<!-- converted from rtf -->
<style><!-- .EmailQuote { margin-left: 1pt; padding-left: 4pt; border-left:=
 #800000 2px solid; } --></style>
</head>
<body>
<font face=3D"Lucida Sans Typewriter, sans-serif" size=3D"2">
<div><font color=3D"#008000">Never mind, this is my fault for not using a s=
ufficiently recent flex.</font></div>
<div><font color=3D"#008000">&nbsp;</font></div>
<div><font color=3D"#008000">--Ian</font></div>
<div><font face=3D"Calibri, sans-serif" size=3D"2" color=3D"#008000">&nbsp;=
</font></div>
<div style=3D"padding-left: 36pt; "><font face=3D"Tahoma, sans-serif">_____=
________________________________________<br>

<b>From:</b> Turner, Ian <br>

<b>Sent:</b> Wednesday, September 08, 2010 2:30 PM<br>

<b>To:</b> grub-devel@gnu.org<br>

<b>Subject:</b> 'make dist' still broken in experimental</font></div>
<div style=3D"padding-left: 36pt; "><font face=3D"Calibri, sans-serif" size=
=3D"2">&nbsp;</font></div>
<div style=3D"padding-left: 36pt; "><font face=3D"Calibri, sans-serif" size=
=3D"2">&nbsp;</font></div>
<div style=3D"padding-left: 36pt; "><font color=3D"#008000">It looks like i=
t omits grub_script.yy. Maybe other things are missing too, but compilation=
 stops there.</font></div>
<div style=3D"padding-left: 36pt; "><font color=3D"#008000">&nbsp;</font></=
div>
<div style=3D"padding-left: 36pt; "><font color=3D"#008000">Cheers,</font><=
/div>
<div style=3D"padding-left: 36pt; "><font color=3D"#008000">&nbsp;</font></=
div>
<div style=3D"padding-left: 36pt; "><font color=3D"#008000">--Ian</font></d=
iv>
<div style=3D"padding-left: 36pt; "><font face=3D"Calibri, sans-serif" size=
=3D"2">&nbsp;</font></div>
</font>
</body>
</html>

--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EB054NYCMBX3winmaild_--

