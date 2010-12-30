Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PYDPQ-0003Vn-9t
	for mharc-grub-devel@gnu.org; Thu, 30 Dec 2010 02:58:52 -0500
Received: from [140.186.70.92] (port=59558 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PYDPO-0003TD-2J
	for grub-devel@gnu.org; Thu, 30 Dec 2010 02:58:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ehem@m5p.com>) id 1PYDPL-0006nf-IV
	for grub-devel@gnu.org; Thu, 30 Dec 2010 02:58:49 -0500
Received: from 207-172-210-101.c3-0.hdp-ubr1.sbo-hdp.ma.static.cable.rcn.com
	([207.172.210.101]:60136 helo=mailhost.m5p.com)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <ehem@m5p.com>)
	id 1PYDPL-0006kP-CK
	for grub-devel@gnu.org; Thu, 30 Dec 2010 02:58:47 -0500
Received: from m5p.com (ssh.m5p.com [IPv6:2001:418:3fd::fb])
	by mailhost.m5p.com (8.14.3/8.14.3) with ESMTP id oBU7BKN2021348
	for <grub-devel@gnu.org>; Thu, 30 Dec 2010 02:11:25 -0500 (EST)
	(envelope-from ehem@m5p.com)
Received: (from ehem@localhost)
	by m5p.com (8.14.4/8.13.7/Submit) id oBU7BKD5022485
	for grub-devel@gnu.org; Wed, 29 Dec 2010 23:11:20 -0800 (PST)
Message-Id: <201012300711.oBU7BKD5022485@m5p.com>
In-Reply-To: <4D1AEF7E.5090901@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Wed, 29 Dec 2010 23:11:20 -0800 (PST)
Sender: ehem@m5p.com
From: ehem+grub@m5p.com
X-Mailer: ELM [version 2.4ME+ PL124d (25)]
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="US-ASCII"
X-Scanned-By: MIMEDefang 2.67 on IPv6:2001:418:3fd::f7
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.0
	(mailhost.m5p.com [IPv6:2001:418:3fd::f7]);
	Thu, 30 Dec 2010 02:11:26 -0500 (EST)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Two Small Patches (x86 VolId & Sun Label Checking)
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
X-List-Received-Date: Thu, 30 Dec 2010 07:58:51 -0000

>From: Vladimir '?-coder/phcoder' Serbinenko <phcoder@gmail.com>
> On 12/29/2010 07:25 AM, ehem+grub@m5p.com wrote:
> >> From: Vladimir '?-coder/phcoder' Serbinenko <phcoder@gmail.com>
> >> On 12/26/2010 10:15 PM, ehem+grub@m5p.com wrote:
> >>     
> >>> Quite simple, the disk slice scheme detection routines vary in the
> >>> quality of their detection. In particular, the MSDOS-style detection is
> >>> *extremely* brittle. The only even mildly distinguishing characteristic
> >>> it finds is ensuring only the msb of the boot-flag byte is set. The other
> >>> thing it looks for is the 0xAA55 signature, but that is merely a signal
> >>> to PC-BIOSes that the disk is bootable; as such *any* bootable disk for a
> >>> IBM-PC will have that signature, whether or not it is actually using the
> >>> MSDOS-style header. A 1 in 65536 chance of a false positive is bad.
> >>>       
> >   
> >> Actually 1 in 2^(7*4+16) =2^44 in you take into account the both checks
> >> and consider every possible sector equiprobable. While this is a
> >> problem, it's design problem of this partitioning label. More sanity
> >> checks are possible but they would be heuristics and increase the
> >> possibility of false negative. So every additional sanity check is to be
> >> considered on case-by-case basis.
> >>     
> > Alas, seeing how every possible sector is very much *not* equiprobable,
> >   
> Then you need to havethe information about distribution before even
> speaking about any probabilities. Otherwise these "probabilities" are
> good only for fortune-telling.

Brendan Trotter did some additional demolition. The real problem is those
extra bits are all set to *zero*. Unused space in most schemes will
likely be cleared to zero, so those are fairly likely to fall by default.
If they overlap structures, then the odds will vary.

Using the SunOS-style for comparison, since I've got samples handy. The
overlaps are on the start cylinders for slices #0, #2, #4, and #6. Of
those, #2 will almost certainly be zero (overlap slice, covering the
whole disk) and #0 will very likely be zero as often being the root FS.
#4 and #6 are more interesting, that is the 2nd least significant byte,
so they're fairly likely to have data there. Though not too many systems
will have six or more genuine slices, so #6 is pretty likely to go unused
and it will be left as zeros. So, only seven bits are semi-likely to be
notable.

Jumping to the real world. My fast example passed, though it reads as
completely empty to MS-DOS. Two other samples got lucky, both had lots of
slices and so hit both of the magic bytes. On the flip side, one only had
two bits set so it was pretty close...


> > Organizational item here. Is the existing layout of <task>/<arch> for the
> > best? (task would be boot/partmap/parttool, arch is pretty much every .c
> > file in grub-core/partmap) I wonder if perhaps a structure like
> > <arch>/<task> would work better?
> >
> >   
> Shuffling the files around without anything more than "it looks slightly
> better for me" is usually useless. We, the current developpers, find the
> current layout convenient. If do-o-cratically the consensus on changing
> of layout would be established it can be done, however I don't see it happen

It keeps associated structures closer together. Specifically, it means
things like the boot blocks for MS-DOS-style partitions
(grub-core/boot/i386) would be closer to the code for handling
MS-DOS-style partitions (grub-core/partmap/msdos.c,
grub-core/parttool/msdos.c). Seeing how all of those share some internal
portions that no other code cares about, it would seem keeping them
closer together would be a good thing.

Anyway, it isn't crucial for my purposes, I thought I'd suggest it, but
I can readily deal with it either way.


> While the sensible checks would be accepted, pushing tolerances of
> heuristics is of little use. Tell the real stuff if you want to convince me

Have I mentioned heuristics in any of my messages? I've merely been
writing that the existing methods are rather sub-optimal. The checks for
MS-DOS-style partitions will pretty much accept any old garbage, while
most of the other schemes have got pretty good exclusion checks.


-- 
(\___(\___(\______          --=> 8-) EHM <=--          ______/)___/)___/)
 \BS (    |         EHeM@gremlin.m5p.com PGP F6B23DE0         |    )   /
  \_CS\   |  _____  -O #include <stddisclaimer.h> O-   _____  |   /  _/
2477\___\_|_/DC21 03A0 5D61 985B <-PGP-> F2BE 6526 ABD2 F6B2\_|_/___/3DE0



