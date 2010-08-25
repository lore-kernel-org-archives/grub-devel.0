Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OoLEk-0000eZ-UG
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2010 15:02:14 -0400
Received: from [140.186.70.92] (port=41892 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OoLEg-0000dU-88
	for grub-devel@gnu.org; Wed, 25 Aug 2010 15:02:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OoLEd-0004EZ-QO
	for grub-devel@gnu.org; Wed, 25 Aug 2010 15:02:09 -0400
Received: from master.nyc.deshaw.com ([149.77.10.1]:56703)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Ian.Turner@deshaw.com>) id 1OoLEd-0004EA-Nx
	for grub-devel@gnu.org; Wed, 25 Aug 2010 15:02:07 -0400
Received: from winmail.deshaw.com ([149.77.228.32])
	by master.nyc.deshaw.com (8.13.8+Sun/8.13.7/2.0.kim.desco.357) with
	ESMTP id o7PJ24aF023020
	for <grub-devel@gnu.org>; Wed, 25 Aug 2010 15:02:06 -0400 (EDT)
Received: from NYCMBX3.winmail.deshaw.com ([149.77.72.43]) by
	maildrcas1.winmail.deshaw.com ([149.77.228.32]) with mapi;
	Wed, 25 Aug 2010 15:02:04 -0400
From: "Turner, Ian" <Ian.Turner@deshaw.com>
To: "'grub-devel@gnu.org'" <grub-devel@gnu.org>
Date: Wed, 25 Aug 2010 15:02:03 -0400
Thread-Topic: Problems booting Linux via PXE
Thread-Index: ActEiADCCXh0ih9PTkakBsN5GzX2hg==
Message-ID: <D1A3B6E525F5F943AB9D12DED819DD5F013EAF98@NYCMBX3.winmail.deshaw.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: multipart/alternative;
	boundary="_000_D1A3B6E525F5F943AB9D12DED819DD5F013EAF98NYCMBX3winmaild_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Problems booting Linux via PXE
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
X-List-Received-Date: Wed, 25 Aug 2010 19:02:12 -0000

--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EAF98NYCMBX3winmaild_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

I'm having some trouble using GRUB to boot Linux via PXE. It seems that for=
 some reason the call to the PXE BIOS fails when retrieving the third packe=
t of the Linux kernel. I don't have this problem loading multiboot kernels =
or GRUB modules. This is using GRUB 1.98.

I've seen the problem on all three servers where I've tested, which are as =
follows:
- A Sun Fire X4100
  - with four Dual Core AMD Opteron(tm) Processor 285 SE
  - Running Intel Boot Agent GE 1.2.50
            Intel Boot Agent PXE Base Code (PXE-2.1 build 086)
- A Sun Fire X4150
  - with two Intel X5440 processors
  - Running Intel Boot Agent GE 1.2.42
            Intel Boot Agent PXE Base Code (PXE-2.1 build 085)
- A Dell PowerEdge R610
  - With two Intel X5570 processors
  - Running Broadcom NetXtreme II Ethernet Boot Agent v5.0.5
            Broadcom UNDI PXE-2.1 v5.0.5
            Broadcom Base Code PXE-2.1 v1.1.1

On the Sun servers, the relevant call to grub_pxe_call(GRUB_PXENV_TFTP_READ=
) at fs/i386/pc/pxe.c:300 simply does not return. On the Dell server, some =
dots (2-200) are printed to the console at the time this call is placed, an=
d sometimes the call does return, but with a (invalid) status code of 65536=
. Other times the call hangs after printing the dots.

Looking at loader/i386/linux.c, the grub_file_read() at line 638 works, as =
does the one at line 698. It's the third read, at line 891, which creates t=
he failure.

I should emphasize that the PXE code seems to work fine for everything else=
. I am able to load dozens of GRUB modules, multiple configuration files, a=
nd multiboot and linux16 kernels with no problem. It's only the bzImage tha=
t seems to create trouble, and only the third packet of that image. It does=
n't seem to matter what kernel I use; at least, I see this problem with RHE=
L kernels from 5.2 up to 5.5.

I hypothesize that something between linux.c line 698 and linux.c line 891 =
writes to a region of memory reserved by the PXE bios. Is there a way to te=
st this theory?

Has anyone else been able to make this work? Is there something simple that=
 I am missing? I would love to hear your thoughts. Also, if I should take t=
his over to grub-help or grub-bugs, let me know.

Cheers,

--Ian Turner


--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EAF98NYCMBX3winmaild_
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
<div><font color=3D"#008000">I&#8217;m having some trouble using GRUB to bo=
ot Linux via PXE. It seems that for some reason the call to the PXE BIOS fa=
ils when retrieving the third packet of the Linux kernel. I don&#8217;t hav=
e this problem loading multiboot kernels or GRUB
modules. This is using GRUB 1.98.</font></div>
<div><font color=3D"#008000">&nbsp;</font></div>
<div><font color=3D"#008000">I&#8217;ve seen the problem on all three serve=
rs where I&#8217;ve tested, which are as follows:</font></div>
<div><font color=3D"#008000">- A Sun Fire X4100</font></div>
<div><font color=3D"#008000">&nbsp; - with four Dual Core AMD Opteron(tm) P=
rocessor 285 SE</font></div>
<div><font color=3D"#008000">&nbsp; - Running Intel Boot Agent GE 1.2.50</f=
ont></div>
<div><font color=3D"#008000">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; Intel Boot Agent PXE Base Code (PXE-2.1 build 086)</fo=
nt></div>
<div><font color=3D"#008000">- A Sun Fire X4150</font></div>
<div><font color=3D"#008000">&nbsp; - with two Intel X5440 processors</font=
></div>
<div><font color=3D"#008000">&nbsp; - Running Intel Boot Agent GE 1.2.42</f=
ont></div>
<div><font color=3D"#008000">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; Intel Boot Agent PXE Base Code (PXE-2.1 build 085)</fo=
nt></div>
<div><font color=3D"#008000">- A Dell PowerEdge R610</font></div>
<div><font color=3D"#008000">&nbsp; - With two Intel X5570 processors</font=
></div>
<div><font color=3D"#008000">&nbsp; - Running Broadcom NetXtreme II Etherne=
t Boot Agent v5.0.5</font></div>
<div><font color=3D"#008000">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; Broadcom UNDI PXE-2.1 v5.0.5</font></div>
<div><font color=3D"#008000">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; Broadcom Base Code PXE-2.1 v1.1.1</font></div>
<div><font face=3D"Calibri, sans-serif" size=3D"2" color=3D"#008000">&nbsp;=
</font></div>
<div><font color=3D"#008000">On the Sun servers, the relevant call to grub_=
pxe_call(GRUB_PXENV_TFTP_READ) at fs/i386/pc/pxe.c:300 simply does not retu=
rn. On the Dell server, some dots (2-200) are printed to the console at the=
 time this call is placed, and sometimes
the call does return, but with a (invalid) status code of 65536. Other time=
s the call hangs after printing the dots.</font></div>
<div><font face=3D"Calibri, sans-serif" size=3D"2" color=3D"#008000">&nbsp;=
</font></div>
<div><font color=3D"#008000">Looking at loader/i386/linux.c, the grub_file_=
read() at line 638 works, as does the one at line 698. It&#8217;s the third=
 read, at line 891, which creates the failure.</font></div>
<div><font face=3D"Calibri, sans-serif" size=3D"2" color=3D"#008000">&nbsp;=
</font></div>
<div><font color=3D"#008000">I should emphasize that the PXE code seems to =
work fine for everything else. I am able to load dozens of GRUB modules, mu=
ltiple configuration files, and multiboot and linux16 kernels with no probl=
em. It&#8217;s only the bzImage that seems
to create trouble, and only the third packet of that image. It doesn&#8217;=
t seem to matter what kernel I use; at least, I see this problem with RHEL =
kernels from 5.2 up to 5.5.</font></div>
<div><font face=3D"Calibri, sans-serif" size=3D"2" color=3D"#008000">&nbsp;=
</font></div>
<div><font color=3D"#008000">I hypothesize that something between linux.c l=
ine 698 and linux.c line 891 writes to a region of memory reserved by the P=
XE bios. Is there a way to test this theory?</font></div>
<div><font face=3D"Calibri, sans-serif" size=3D"2" color=3D"#008000">&nbsp;=
</font></div>
<div><font color=3D"#008000">Has anyone else been able to make this work? I=
s there something simple that I am missing? I would love to hear your thoug=
hts. Also, if I should take this over to grub-help or grub-bugs, let me kno=
w.</font></div>
<div><font color=3D"#008000">&nbsp;</font></div>
<div><font color=3D"#008000">Cheers,</font></div>
<div><font color=3D"#008000">&nbsp;</font></div>
<div><font color=3D"#008000">--Ian Turner</font></div>
<div><font face=3D"Calibri, sans-serif" size=3D"2">&nbsp;</font></div>
</font>
</body>
</html>

--_000_D1A3B6E525F5F943AB9D12DED819DD5F013EAF98NYCMBX3winmaild_--

