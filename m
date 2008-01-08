Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCFzC-0004u1-8A
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 10:03:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCFzA-0004rO-Hi
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:03:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCFz7-0004mg-NG
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:03:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCFz7-0004mS-HH
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:03:21 -0500
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JCFz7-0005RW-1g
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:03:21 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id m08F3Jnf072668;
	Tue, 8 Jan 2008 16:03:19 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id 09E1DAC601;
	Tue,  8 Jan 2008 16:03:18 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080108100525.GE4044@thorin>
References: <1199785721.1236.38.camel@peder.flower>
	<20080108100525.GE4044@thorin>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Tue, 08 Jan 2008 16:03:18 +0100
Message-Id: <1199804598.1236.77.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: lvm does not work when included in core.img [resend]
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
X-List-Received-Date: Tue, 08 Jan 2008 15:03:25 -0000

Robert Millan writes:

> >     grub-mkimage --output=/boot/grub/core.img lvm ext2 pc gpt biosdisk
> 
> To be more specific, grub-install already knows how to figure out that
> you need `ext2', and whether you need `pc' or `gpt' (you don't need both),
> but it needs to learn how to detect that lvm is needed.

Yes, I found that too, but that's of little use if lvm does not work
when it's included in core.img.  I figured: first report a bug on grub,
only once that works go for grub-install?

> There are other problems, I think, but this is the one that comes to mind
> right now.

I don't care so much for grub-install.

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



