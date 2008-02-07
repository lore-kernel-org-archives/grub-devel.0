Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNDTA-0007By-A3
	for mharc-grub-devel@gnu.org; Thu, 07 Feb 2008 15:35:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNDT8-00077j-2i
	for grub-devel@gnu.org; Thu, 07 Feb 2008 15:35:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNDT6-00074V-M9
	for grub-devel@gnu.org; Thu, 07 Feb 2008 15:35:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNDT6-00074H-Hl
	for grub-devel@gnu.org; Thu, 07 Feb 2008 15:35:36 -0500
Received: from edu-smtp-02.edutel.nl ([88.159.1.222])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JNDT6-00040Y-3t
	for grub-devel@gnu.org; Thu, 07 Feb 2008 15:35:36 -0500
Received: from peder.flower (100-195-ftth.onsbrabantnet.nl [88.159.195.100])
	by edu-smtp-02.edutel.nl (Postfix) with ESMTP id 4A14C11E5FB;
	Thu,  7 Feb 2008 21:40:10 +0100 (CET)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id EBB92AC5E1;
	Thu,  7 Feb 2008 21:35:32 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080205093850.GB30578@thorin>
References: <1202161005.7223.38.camel@xerces>
	<20080204224338.GC28299@thorin> <pan.2008.02.05.00.44.36@robots.org.uk>
	<20080205093850.GB30578@thorin>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Thu, 07 Feb 2008 21:35:32 +0100
Message-Id: <1202416532.5048.59.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: grub2 and Linux software RAID devices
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
X-List-Received-Date: Thu, 07 Feb 2008 20:35:38 -0000

Robert Millan:

> Ah, I see.  What remains puzzling is how do other people manage to boot from
> /boot on LVM (we had reports about that).

Ah, that's possibly what your request is about that I still have
standing out.  I don't think I've ever installed Debian using d-i,
you've got much more uptime when doing it from a running system.

In this case I simply started from my plain Debian install (actually
Ubuntu).  Add another disk, create lvm on that, copy whole system over
to lvm.  Boot new system with / on lvm using old /boot on plain disk.
Some playing with lvm, mkinitrd and grub2 is required here.  

Then play with grub2's /boot device and ordering of modules until it
will also boot from the new copied /boot on lvm.  Trash old plain disk.

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



