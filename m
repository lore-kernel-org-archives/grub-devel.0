Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4aBP-0003Dc-J5
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 08:37:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4aBJ-0003C2-Lg
	for grub-devel@gnu.org; Thu, 14 May 2009 08:37:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4aBD-00039c-D5
	for grub-devel@gnu.org; Thu, 14 May 2009 08:37:00 -0400
Received: from [199.232.76.173] (port=50214 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4aBC-00039D-B9
	for grub-devel@gnu.org; Thu, 14 May 2009 08:36:54 -0400
Received: from odin2.bull.net ([129.184.85.11]:38472)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <serge.noiraud@bull.net>) id 1M4aBC-0007dF-16
	for grub-devel@gnu.org; Thu, 14 May 2009 08:36:54 -0400
Received: from clbull.frcl.bull.fr (clbull [129.184.87.28])
	by odin2.bull.net (Bull S.A.) with ESMTP id 6E88C182B3
	for <grub-devel@gnu.org>; Thu, 14 May 2009 14:34:10 +0200 (CEST)
Received: from brehat.frna.bull.fr (brehat.frna.bull.fr [129.181.49.81])
	by clbull.frcl.bull.fr (Bull S.A.) with ESMTP id 3AACC1866
	for <grub-devel@gnu.org>; Thu, 14 May 2009 14:36:47 +0200 (CEST)
Received: from [172.23.58.1] ([129.181.49.96]) by brehat.frna.bull.fr
	(Netscape Messaging Server 3.01)  with ESMTP id AAA4AE8
	for <grub-devel@gnu.org>; Thu, 14 May 2009 14:36:42 +0200
Message-ID: <4A0C1058.3090009@bull.net>
Date: Thu, 14 May 2009 14:36:40 +0200
From: "Serge Noiraud" <serge.noiraud@bull.net>
User-Agent: Thunderbird 2.0.0.21 (X11/20090318)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: How to boot a USB drive from a CD ?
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
X-List-Received-Date: Thu, 14 May 2009 12:37:03 -0000

Hi,

My problem is exactly like below :

I plug a usb device on a bootable usb machine.
The BIOS see 4 disks on the usb drive ( LUNs )
The first one is a linux distribution.
The second one is another linux distribution.
The third is a XP and the fourth is Vista.

When I select one of them with the F8 key at boot, it works.

When I am on a machine without usb boot possibility, I would like to boot=
 from a CD.

I tried many things, but impossible to do that.

For example, if I have :

LUN 1 : 2008
rootnoverify (hd1,1)
configfile (hd1,1)/grub/menu.lst

This doesn't work.
I load menu.lst but all references in menu.lst are from hd0.
I am on hd1, so I can't boot.

If I use ( I would like to use this ) :

LUN 1 : 2008 with mapping
rootnoverify (hd1,1)
map (hd0) (hd1)
map (hd1) (hd0)
chainloader +1

In this case, I get : GRUB Loading stage2...
I'm always waiting for my menu.lst

So I'm looking for one solution which could be :
really map hdx to hd0 for grub to works correctly.
or a method to really hide hd0.

Is this possible ? with grub ? with grub2 ?
Do you have one solution ?

I never saw one solution for this on google.

--=20
Serge Noiraud

Linux, c'est mieux. Firefox, c'est mieux. OpenOffice, c'est mieux.

D=E9veloppeur projet : http://www.gramps-project.org/




