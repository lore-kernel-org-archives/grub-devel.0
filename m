Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCaes-0004pv-Ec
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 08:07:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCaer-0004pg-C0
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:07:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCaen-0004o2-Rw
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:07:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCaen-0004nz-On
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:07:45 -0500
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JCaem-000215-LE
	for grub-devel@gnu.org; Wed, 09 Jan 2008 08:07:45 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id m09D7L6f035467;
	Wed, 9 Jan 2008 14:07:21 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id BB053AC7BA;
	Wed,  9 Jan 2008 14:07:20 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080109114812.GC11819@thorin>
References: <1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower> <20080108214449.GA630@thorin>
	<1199830708.6104.36.camel@peder.flower> <20080108233326.GC10215@thorin>
	<1199869730.6137.8.camel@peder.flower> <20080109103523.GA11819@thorin>
	<1199876033.12433.2.camel@peder.flower> <20080109114812.GC11819@thorin>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Wed, 09 Jan 2008 14:07:20 +0100
Message-Id: <1199884040.12433.45.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] force load of lvm and raid before entering normal mode
	(Re: LVM on debian)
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
X-List-Received-Date: Wed, 09 Jan 2008 13:07:49 -0000

Robert Millan writes:

> The problem with that is it can't really solve the problem, only provide a
> half-baked solution.  If you include pc and gpt, you're misusing space in
> a component where it's really critical, and you still don't support all
> partitions GRUB might be installed on.  For that, you'd have to load _all_
> partition maps, which means even more space.

I understand, and I've been wondering about this.  As I do not have much
if any knowledge for the sizing constraints of a bootloader, so I cannot
appreciate the efforts of reducing space.

As a (blonde) user, I would think that you'd want to use *as much*
rather than as little space you can.  Why not (from a sizing pov,
stability could be another issue), after core.img contains
all necessary modules, fill up any `remaining' space (if that is how it
works) with extra non-essential modules?  Little harm in the ability
to read more devices, I would say?

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



