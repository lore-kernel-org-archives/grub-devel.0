Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EQQfG-0002sk-D2
	for mharc-grub-devel@gnu.org; Fri, 14 Oct 2005 10:36:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EQQfE-0002sb-9j
	for grub-devel@gnu.org; Fri, 14 Oct 2005 10:36:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EQQfD-0002sP-QM
	for grub-devel@gnu.org; Fri, 14 Oct 2005 10:36:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EQQfD-0002sM-Mv
	for grub-devel@gnu.org; Fri, 14 Oct 2005 10:36:03 -0400
Received: from [63.237.90.12] (helo=mailgate.witsusa.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EQQfD-0000tI-Ps
	for grub-devel@gnu.org; Fri, 14 Oct 2005 10:36:03 -0400
Received: from annapolis-dc2.witsusa.com ([192.168.70.4])
	by mailgate.witsusa.com (SMSSMTP 4.0.0.59) with SMTP id
	M2005101410201122356
	for <grub-devel@gnu.org>; Fri, 14 Oct 2005 10:20:11 -0400
Received: from SAVAGE-DC1.witsusa.com ([10.207.10.4]) by
	annapolis-dc2.witsusa.com with Microsoft SMTPSVC(6.0.3790.211); 
	Fri, 14 Oct 2005 10:36:12 -0400
X-MimeOLE: Produced By Microsoft Exchange V6.5.6944.0
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C5D0CC.9A743419"
Date: Fri, 14 Oct 2005 10:36:24 -0400
Message-ID: <BBD490245DA1DD49BB8CF95CBF4872FE0C11BB@SAVAGE-DC1.witsusa.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Grub didn't register 4 gigs of RAM
Thread-Index: AcXQzKcpYovY8GAyRuipwNeSS5uFtA==
From: "Jacobs, Brendan D." <bjacobs@witsusa.com>
To: <grub-devel@gnu.org>
X-OriginalArrivalTime: 14 Oct 2005 14:36:12.0718 (UTC)
	FILETIME=[A00F24E0:01C5D0CC]
Subject: Grub didn't register 4 gigs of RAM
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
X-List-Received-Date: Fri, 14 Oct 2005 14:36:04 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01C5D0CC.9A743419
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

I'm using a RedHat WS v4, and I just upgraded from 3 gigs of RAM to 4
gigs.  The BIOS recognizes all 4 gigs, but the grub load doesn't seem
to.  It still thinks there is only 3 gigs in the system.  My Linux and
Grub versions are:=20
=20
Linux dogfish 2.6.9-5.0.3.ELsmp #1 SMP Mon Feb 14 10:03:50 EST 2005 i686
i686 i386 GNU/Linux
[root@dogfish ~]# grub --version
grub (GNU GRUB 0.95)
[root@dogfish ~]#

I understand that there are some "mem=3D" command line arguments, but =
I've
seen that sometimes RedHat Linux needs to subtract 576K from the memory
count for the kernel.  Can someone please tell me the definitive memory
command line for grub in order for Linux to recognize all 4 gigs?
Thanks in advance.=20
=20
---
Best Regards,
Brendan Jacobs
Senior Software Engineer (HAS-CAB)
(301) 543-3968
bjacobs@witsusa.com <blocked::mailto:bjacobs@witsusa.com>=20
=20
=20

------_=_NextPart_001_01C5D0CC.9A743419
Content-Type: text/html;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; =
charset=3Dus-ascii">
<META content=3D"MSHTML 6.00.2900.2668" name=3DGENERATOR></HEAD>
<BODY>
<DIV><FONT face=3DArial size=3D2><SPAN class=3D734062214-14102005>I'm =
using a RedHat=20
WS v4, and I just upgraded from 3 gigs of RAM to 4 gigs.&nbsp; The BIOS=20
recognizes all 4 gigs, but the grub load doesn't seem to.&nbsp; It still =
thinks=20
there is only 3 gigs in the system.&nbsp; My Linux and Grub versions =
are:=20
</SPAN></FONT></DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2>Linux dogfish 2.6.9-5.0.3.ELsmp #1 SMP =
Mon Feb 14=20
10:03:50 EST 2005 i686 i686 i386 GNU/Linux<BR>[root@dogfish ~]# grub=20
--version<BR>grub (GNU GRUB 0.95)<BR>[root@dogfish ~]#<BR></FONT></DIV>
<DIV><FONT face=3DArial size=3D2><SPAN class=3D734062214-14102005>I =
understand that=20
there are some "mem=3D" command line arguments, but I've seen that =
sometimes=20
RedHat Linux needs to subtract 576K from the memory count for the =
kernel.&nbsp;=20
Can someone please tell me the definitive memory command line for grub =
in order=20
for Linux to recognize all 4 gigs?&nbsp; Thanks in advance. =
</SPAN></FONT></DIV>
<DIV>&nbsp;</DIV>
<DIV align=3Dleft>
<DIV align=3Dleft><FONT face=3DArial size=3D2>---</FONT></DIV>
<DIV align=3Dleft><FONT face=3DArial size=3D2>Best Regards,</FONT></DIV>
<DIV align=3Dleft><FONT face=3DArial size=3D2>Brendan =
Jacobs</FONT></DIV>
<DIV align=3Dleft><FONT face=3DArial><FONT size=3D2><SPAN=20
class=3D460242812-29082005>Senior </SPAN>Software Engineer=20
(HAS-CAB)</FONT></FONT></DIV>
<DIV align=3Dleft><FONT face=3DArial><FONT size=3D2>(<SPAN=20
class=3D460242812-29082005>301</SPAN>)&nbsp;<SPAN=20
class=3D460242812-29082005>543-3968</SPAN></FONT></FONT></DIV>
<DIV align=3Dleft><A=20
href=3D"blocked::mailto:bjacobs@witsusa.com">bjacobs@witsusa.com</A></DIV=
>
<DIV align=3Dleft><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV></DIV>
<DIV>&nbsp;</DIV></BODY></HTML>

------_=_NextPart_001_01C5D0CC.9A743419--


