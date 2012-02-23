Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0Q5L-000226-SP
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 23:15:15 -0500
Received: from eggs.gnu.org ([140.186.70.92]:42451)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ryuo@frugalware.org>) id 1S0Q5J-00020k-EN
	for grub-devel@gnu.org; Wed, 22 Feb 2012 23:15:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ryuo@frugalware.org>) id 1S0Q5H-0008Jd-Mm
	for grub-devel@gnu.org; Wed, 22 Feb 2012 23:15:13 -0500
Received: from virgo.iok.hu ([212.40.97.103]:40180)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ryuo@frugalware.org>) id 1S0Q5H-0008Fr-Hi
	for grub-devel@gnu.org; Wed, 22 Feb 2012 23:15:11 -0500
Received: from kag.elte.hu (kag.elte.hu [157.181.177.1])
	by virgo.iok.hu (Postfix) with ESMTP id 3F1195809E
	for <grub-devel@gnu.org>; Thu, 23 Feb 2012 05:15:04 +0100 (CET)
Received: from genesis.frugalware.org (frugalware.elte.hu [157.181.177.34])
	by kag.elte.hu (Postfix) with ESMTP id 2C47C44945
	for <grub-devel@gnu.org>; Thu, 23 Feb 2012 05:15:04 +0100 (CET)
Received: from webmail.frugalware.org (frugalware.elte.hu [157.181.177.34])
	by genesis.frugalware.org (Postfix) with ESMTP id 5F256224CBE5
	for <grub-devel@gnu.org>; Thu, 23 Feb 2012 05:14:38 +0100 (CET)
Received: from 70.94.80.251 (SquirrelMail authenticated user ryuo)
	by webmail.frugalware.org with HTTP; Thu, 23 Feb 2012 05:14:38 +0100
Message-ID: <fc00e67ec8f0e787bdad4d23f9a1e0bb.squirrel@webmail.frugalware.org>
Date: Thu, 23 Feb 2012 05:14:38 +0100
Subject: grub legacy to grub2 upgrade path
From: ryuo@frugalware.org
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.22
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.40.97.103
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
X-List-Received-Date: Thu, 23 Feb 2012 04:15:14 -0000

I am a senior developer for the Frugalware Linux distribution, and I am
trying to find an upgrade path so we can leave grub legacy behind. Normal
disk installations work perfectly under testing, however I have found a
snag with RAID installations we have to support that were setup under gru=
b
legacy, which we installed under metadata 0.90 because of the limitations
of grub legacy.

The problem appears to be this bug: http://savannah.gnu.org/bugs/?34250

It effects RAID setups that only use a single partition per disk, and in
my tests I got errors from grub-install of this kind:
http://frugalware.org/paste/13418

The problem seems to be that grub2 is unable to deduce *where* the RAID
really is.

I tried installing to the MBR of both disks and RAID device, using a
simple grub-install command. (grub-install /dev/md0, etc.) I did my
testing with a mostly vanilla 1.99 grub2.

If any of our users happen to run into this issue, what are we to tell
them to do? I'd like another option than forcing them to have to redo
their RAID setup.

Any insights would be appreciated.


