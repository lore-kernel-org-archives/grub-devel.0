Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I1xNY-0001Ju-Do
	for mharc-grub-devel@gnu.org; Sat, 23 Jun 2007 00:37:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I1xNW-0001IA-2R
	for grub-devel@gnu.org; Sat, 23 Jun 2007 00:37:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I1xNV-0001Gp-9h
	for grub-devel@gnu.org; Sat, 23 Jun 2007 00:37:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I1xNV-0001GU-2N
	for grub-devel@gnu.org; Sat, 23 Jun 2007 00:37:41 -0400
Received: from eppat.qlogic.com ([63.170.40.2] helo=EPEXCH1.qlogic.org)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <christopher.barry@qlogic.com>) id 1I1xNU-0001ul-FH
	for grub-devel@gnu.org; Sat, 23 Jun 2007 00:37:40 -0400
Received: from 10.32.4.57 ([10.32.4.57]) by EPEXCH1.qlogic.org
	([10.20.33.121]) via Exchange Front-End Server qlm.qlogic.com
	([192.168.215.10]) with Microsoft Exchange Server HTTP-DAV ;
	Fri, 22 Jun 2007 17:09:34 +0000
Received: from cbarry-d810 by qlm.qlogic.com; 22 Jun 2007 13:10:15 -0400
X-Mailer: Evolution 2.6.1 
Content-class: urn:content-classes:message
Date: Fri, 22 Jun 2007 12:10:15 -0500
Message-ID: <1182532215.5287.12.camel@localhost>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C7B4F0.1B049B50"
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: GRUB2 configuration problem
Thread-Index: Ace08BsEqAxTbCHYTrKVlCeQP1/jpg==
From: "Christopher Barry" <christopher.barry@qlogic.com>
To: <grub-devel@gnu.org>
X-MimeOLE: Produced By Microsoft Exchange V6.5
X-detected-kernel: Windows 2000 SP4, XP SP1+
X-Greylist: delayed 41238 seconds by postgrey-1.27 at monty-python;
	Sat, 23 Jun 2007 00:37:34 EDT
Subject: GRUB2 configuration problem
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
X-List-Received-Date: Sat, 23 Jun 2007 04:37:42 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01C7B4F0.1B049B50
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


Hi folks,

	I just NetInstalled Debian Lenny, and had to try grub2. I used LVM when
partitioning, and when it rebooted, the menu came up blank.

	I bounced it into KNOPPIX, saw that the mounted partitions were sda1
and sda5. sda1 (/boot) mounted, sda5 could not, as it was an LVM
container.

	I poked around in the grub directory on sda1 and found grub.cfg.
Examining this, I could see it was not doing an insmod on the LVM
module, so I added this in and rebooted. It came up, still with no menu
item listed, and when I just waited to see what it would do, it
displayed:

Booting `

for about a minute and then spewed a zillion question marks across the
screen continuously ;)

Any ideas about how to correct?


--=20
Regards,
-C

Christopher Barry
Systems Engineer, Principal
Qlogic Corporation

------_=_NextPart_001_01C7B4F0.1B049B50
Content-Type: text/html;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<HTML>
<HEAD>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; =
charset=3Diso-8859-1">
<META NAME=3D"Generator" CONTENT=3D"MS Exchange Server version =
6.5.7651.59">
<TITLE>GRUB2 configuration problem</TITLE>
</HEAD>
<BODY>
<!-- Converted from text/plain format -->
<BR>

<P><FONT SIZE=3D2>Hi folks,<BR>
<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I just NetInstalled Debian =
Lenny, and had to try grub2. I used LVM when<BR>
partitioning, and when it rebooted, the menu came up blank.<BR>
<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I bounced it into KNOPPIX, =
saw that the mounted partitions were sda1<BR>
and sda5. sda1 (/boot) mounted, sda5 could not, as it was an LVM<BR>
container.<BR>
<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I poked around in the grub =
directory on sda1 and found grub.cfg.<BR>
Examining this, I could see it was not doing an insmod on the LVM<BR>
module, so I added this in and rebooted. It came up, still with no =
menu<BR>
item listed, and when I just waited to see what it would do, it<BR>
displayed:<BR>
<BR>
Booting `<BR>
<BR>
for about a minute and then spewed a zillion question marks across =
the<BR>
screen continuously ;)<BR>
<BR>
Any ideas about how to correct?<BR>
<BR>
<BR>
--<BR>
Regards,<BR>
-C<BR>
<BR>
Christopher Barry<BR>
Systems Engineer, Principal<BR>
Qlogic Corporation<BR>
</FONT>
</P>

</BODY>
</HTML>
------_=_NextPart_001_01C7B4F0.1B049B50--


