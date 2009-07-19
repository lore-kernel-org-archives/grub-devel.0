Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSdIR-0003X0-4t
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2009 16:47:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSdIP-0003Wi-3o
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:47:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSdIK-0003WK-MK
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:47:44 -0400
Received: from [199.232.76.173] (port=59093 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSdIK-0003W9-HK
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:47:40 -0400
Received: from c60.cesmail.net ([216.154.195.49]:21392)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MSdIK-0007S7-0C
	for grub-devel@gnu.org; Sun, 19 Jul 2009 16:47:40 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 19 Jul 2009 16:47:38 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 1993F34C6A
	for <grub-devel@gnu.org>; Sun, 19 Jul 2009 16:57:45 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0907191340x2415c1cbi9c1e27522067c298@mail.gmail.com>
References: <d7ead6de0907171230m2c196f1bh6d28013547d1f974@mail.gmail.com>
	<d7ead6de0907171535q12e3e542m47ac33ea59dadf67@mail.gmail.com>
	<20090719011129.nnkkuesb4cwwwoos-cebfxv@webmail.spamcop.net>
	<d7ead6de0907190620ia3933c7mcf23418ee776a3fd@mail.gmail.com>
	<d7ead6de0907190834o6a4ede59m3d1eae6ba490b688@mail.gmail.com>
	<1248033367.2519.11.camel@mj>
	<d7ead6de0907191323o7d2e8c0aidd75cad779d9af2a@mail.gmail.com>
	<1248035572.2519.34.camel@mj>
	<d7ead6de0907191340x2415c1cbi9c1e27522067c298@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 19 Jul 2009 16:47:36 -0400
Message-Id: <1248036456.2519.48.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] AFS fixes and improvements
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
X-List-Received-Date: Sun, 19 Jul 2009 20:47:45 -0000

On Sun, 2009-07-19 at 22:40 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > I prefer not to fix minor memory leaks by huge patches.  I have a patch,
> > I just wanted to look at the possibility to use grub_kzalloc() and
> > allocating data as part of the partition.
> Well nested partition patch changes the way how partitions are handled
> and fix for memory leak probably wouldn't stay long and will just
> cause an unnecessary rediffing. I prefer to commit a big patch and
> then look if memory leak remains and if it's the case fix the memory
> leak

I think we should release 1.97 first.  Sorry, I know that it's bad to
sit on a pile of code, but in my opinion, the nested partition patch is
too intrusive at this point.

I was planning a detailed review of that patch, but I didn't have a
chance.

-- 
Regards,
Pavel Roskin


