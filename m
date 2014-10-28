Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xiul3-0000Qi-JP
	for mharc-grub-devel@gnu.org; Mon, 27 Oct 2014 20:35:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52766)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1Xiukw-0000PB-2J
	for Grub-devel@gnu.org; Mon, 27 Oct 2014 20:35:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1Xiukp-0008Pn-SK
	for Grub-devel@gnu.org; Mon, 27 Oct 2014 20:35:25 -0400
Received: from mga11.intel.com ([192.55.52.93]:26155)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ning.sun@intel.com>) id 1Xiukp-0008Ph-Nd
	for Grub-devel@gnu.org; Mon, 27 Oct 2014 20:35:19 -0400
Received: from fmsmga003.fm.intel.com ([10.253.24.29])
	by fmsmga102.fm.intel.com with ESMTP; 27 Oct 2014 17:35:11 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,862,1389772800"; 
	d="scan'208,217";a="406983548"
Received: from pgsmsx101.gar.corp.intel.com ([10.221.44.78])
	by FMSMGA003.fm.intel.com with ESMTP; 27 Oct 2014 17:27:10 -0700
Received: from pgsmsx105.gar.corp.intel.com (10.221.44.96) by
	PGSMSX101.gar.corp.intel.com (10.221.44.78) with Microsoft SMTP Server
	(TLS) id 14.3.195.1; Tue, 28 Oct 2014 08:34:46 +0800
Received: from shsmsx103.ccr.corp.intel.com (10.239.4.69) by
	pgsmsx105.gar.corp.intel.com (10.221.44.96) with Microsoft SMTP Server
	(TLS) id 14.3.195.1; Tue, 28 Oct 2014 08:34:46 +0800
Received: from shsmsx104.ccr.corp.intel.com ([169.254.5.174]) by
	SHSMSX103.ccr.corp.intel.com ([169.254.4.207]) with mapi id
	14.03.0195.001; Tue, 28 Oct 2014 08:34:45 +0800
From: "Sun, Ning" <ning.sun@intel.com>
To: "Grub-devel@gnu.org" <Grub-devel@gnu.org>
Subject: about an grub 2.00 installation error
Thread-Topic: about an grub 2.00 installation error
Thread-Index: Ac/yRi/GkbRlo0AiTIOerFwO6oWcLw==
Importance: high
X-Priority: 1
Date: Tue, 28 Oct 2014 00:34:44 +0000
Message-ID: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.239.127.40]
Content-Type: multipart/alternative;
	boundary="_000_83BE7A8C0111FD48951B68B36BEFDFD40AA05780SHSMSX104ccrcor_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.93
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
X-List-Received-Date: Tue, 28 Oct 2014 00:35:32 -0000

--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA05780SHSMSX104ccrcor_
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

Hi,
I encountered an error when installing grub 2.00 on my Linux system(boot fr=
om EFI BIOS), the error showed =1B$B!H=1B(Bsource_dir doesn't exist. Please=
 specify --target or -directory=1B$B!I=1B(B
The error occurred after I run this command:
#grub-install -boot-directory=3D/boot /dev/sda

Is there anyone encountered the similar error and have a solution to it?

Regards=1B$B!$=1B(B
Sun Ning




--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA05780SHSMSX104ccrcor_
Content-Type: text/html; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-2022-=
jp">
<meta name=3D"Generator" content=3D"Microsoft Exchange Server">
<!-- converted from rtf -->
<style><!-- .EmailQuote { margin-left: 1pt; padding-left: 4pt; border-left:=
 #800000 2px solid; } --></style>
</head>
<body>
<font face=3D"Calibri" size=3D"2"><span style=3D"font-size:10.5pt;">
<div>Hi,</div>
<div>I encountered an error when installing grub 2.00 on my Linux system(bo=
ot from EFI BIOS), the error showed =1B$B!H=1B(Bsource_dir doesn't exist. P=
lease specify --target or &#8211;directory=1B$B!I=1B(B</div>
<div>The error occurred after I run this command: </div>
<div><b>#grub-install </b><b>&#8211;boot-directory=3D/boot /dev/sda</b></di=
v>
<div><font face=3D"Times New Roman" size=3D"2"><span style=3D"font-size:11p=
t;">&nbsp;</span></font></div>
<div>Is there anyone encountered the similar error and have a solution to i=
t?</div>
<div><font face=3D"Times New Roman" size=3D"2"><span style=3D"font-size:11p=
t;">&nbsp;</span></font></div>
<div align=3D"left" style=3D"text-align:justify;">Regards<font face=3D"SimS=
un">=1B$B!$=1B(B</font></div>
<div align=3D"left" style=3D"text-align:justify;">Sun Ning</div>
<div align=3D"left" style=3D"text-align:justify;">&nbsp;</div>
<div><font face=3D"Times New Roman" size=3D"2"><span style=3D"font-size:11p=
t;">&nbsp;</span></font></div>
<div><font face=3D"Times New Roman" size=3D"2"><span style=3D"font-size:11p=
t;">&nbsp;</span></font></div>
</span></font>
</body>
</html>

--_000_83BE7A8C0111FD48951B68B36BEFDFD40AA05780SHSMSX104ccrcor_--

