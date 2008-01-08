Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCG1Q-0007en-10
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 10:05:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCG1O-0007d6-Jg
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:05:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCG1N-0007bc-1m
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:05:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCG1M-0007bV-Ss
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:05:40 -0500
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JCG1M-0005z6-73
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:05:40 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id m08F5bDB075765;
	Tue, 8 Jan 2008 16:05:37 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id 74819AC601;
	Tue,  8 Jan 2008 16:05:36 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080108100304.GD4044@thorin>
References: <1199785721.1236.38.camel@peder.flower>
	<20080108100304.GD4044@thorin>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Tue, 08 Jan 2008 16:05:35 +0100
Message-Id: <1199804735.1236.81.camel@peder.flower>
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
X-List-Received-Date: Tue, 08 Jan 2008 15:05:42 -0000

Robert Millan writes:

> > It looks as if the lvm module is defunct when it is loaded
> > from core.img: ls shows no lvm devices.

> It's a known bug, but nobody has time to fix it.

Ah, that's a pity.  Booting from lvm that's one of grub2's major
features from my point of view... 

Any hints on how I could dive into this?

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



