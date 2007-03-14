Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HRVxs-0007Nv-II
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2007 12:04:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HRVxq-0007KO-VO
	for grub-devel@gnu.org; Wed, 14 Mar 2007 12:04:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HRVxp-0007Jp-Gk
	for grub-devel@gnu.org; Wed, 14 Mar 2007 12:04:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HRVxp-0007Jl-Cf
	for grub-devel@gnu.org; Wed, 14 Mar 2007 11:04:33 -0500
Received: from mtiwmhc11.worldnet.att.net ([204.127.131.115])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hansolofalcon@worldnet.att.net>) id 1HRVwv-0006OY-2R
	for grub-devel@gnu.org; Wed, 14 Mar 2007 12:03:37 -0400
Received: from who8 (h-67-101-192-98.nycmny83.dynamic.covad.net[67.101.192.98])
	by worldnet.att.net (mtiwmhc11) with SMTP
	id <20070314160332111009mdjoe>; Wed, 14 Mar 2007 16:03:35 +0000
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Wed, 14 Mar 2007 12:03:28 -0400
Message-ID: <000101c76652$5286dcf0$6401a8c0@who8>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6822
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3028
Thread-Index: AcdmCYLi12dqAZrRRfi8P9kJL53YvwARWhIg
In-Reply-To: <e81c31b60703140021p3096bd43oc354d9a4dffa77d@mail.gmail.com>
Importance: Normal
X-detected-kernel: NetCache Data OnTap 5.x
Subject: RE: LZO library version 1.02 or later is requiredgr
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
X-List-Received-Date: Wed, 14 Mar 2007 16:04:35 -0000

Hello!
As for the RPM, I'm not sure but it should contain much of what was
installed in your user local directories. However, I normally install =
them
into the regular user directories, so your responses may vary.=20

However they do distribute source code for their compression library so =
that
will be a big help.

However, how'd you get your earlier version of LZO installed in those
places? Also you can tell the configure scripts where to find everything =
by
specifying it on the command line, run configure --help for hints.

And yes it is indeed a constant.
--
Gregg C Levine hansolofalcon@worldnet.att.net
"The Force will be with you. Always." Obi-Wan Kenobi
=A0=20

-----Original Message-----
From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
[mailto:grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On =
Behalf
Of James Hartley
Sent: Wednesday, March 14, 2007 3:22 AM
To: grub-devel@gnu.org
Subject: LZO library version 1.02 or later is requiredgr

After searching through Google, I surmize that this error is commonly
found.=A0 Does installing lzo-devel still fix this problem as mentioned =
below?

http://www.arcknowledge.com/gmane.comp.boot-loaders.grub.devel/2006-06/ms=
g00
038.html

I do have 1.08 installed in /usr/local/lib, however, I'm compiling on
OpenBSD 3.9, so I cannot install this RPM.=A0 Can someone provide me
information as to its contents?=20

Thanks for any information that can be provided.

Jim



