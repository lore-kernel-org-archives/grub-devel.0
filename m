Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCGKc-0005Fp-UY
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 10:25:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCGKb-0005FS-Bb
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:25:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCGKZ-0005Ek-7d
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:25:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCGKZ-0005Eh-48
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:25:31 -0500
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JCGKY-0002OQ-NS
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:25:30 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id m08FPUbH002016;
	Tue, 8 Jan 2008 16:25:30 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id 86391AC7D8;
	Tue,  8 Jan 2008 16:25:29 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080108150140.GA470@thorin>
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Tue, 08 Jan 2008 16:25:28 +0100
Message-Id: <1199805928.1236.84.camel@peder.flower>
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
X-List-Received-Date: Tue, 08 Jan 2008 15:25:33 -0000

Robert Millan writes:

> It's a bit funny.  I tried to fix your problem, and at some point I realized
> I was fixing something else.  Then got back at your problem, and turned out
> we just need to force load of "lvm" and "raid" before entering normal mode.

Ah, but this looks promising form my lvm in core bug too, I'll give it a
test.

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



