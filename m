Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MM1DJ-0004IZ-Jk
	for mharc-grub-devel@gnu.org; Wed, 01 Jul 2009 10:55:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MM1DI-0004HS-1O
	for grub-devel@gnu.org; Wed, 01 Jul 2009 10:55:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MM1DD-0004AV-LY
	for grub-devel@gnu.org; Wed, 01 Jul 2009 10:55:07 -0400
Received: from [199.232.76.173] (port=33432 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MM1DD-0004AC-7S
	for grub-devel@gnu.org; Wed, 01 Jul 2009 10:55:03 -0400
Received: from c60.cesmail.net ([216.154.195.49]:41487)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MM1DC-0001Di-0h
	for grub-devel@gnu.org; Wed, 01 Jul 2009 10:55:02 -0400
Received: from unknown (HELO smtprelay1.cesmail.net) ([192.168.1.111])
	by c60.cesmail.net with ESMTP; 01 Jul 2009 10:55:00 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay1.cesmail.net (Postfix) with ESMTPSA id CC07134C6D
	for <grub-devel@gnu.org>; Wed,  1 Jul 2009 10:54:58 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090701130002.GB17770@thorin>
References: <20090629130840.GA11687@thorin>
	<20090629210512.clgmx15fggsc40sw-cebfxv@webmail.spamcop.net>
	<20090701130002.GB17770@thorin>
Content-Type: text/plain
Date: Wed, 01 Jul 2009 10:54:57 -0400
Message-Id: <1246460097.5678.0.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use $(target_cpu) in conf/*.rmk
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
X-List-Received-Date: Wed, 01 Jul 2009 14:55:08 -0000

On Wed, 2009-07-01 at 15:00 +0200, Robert Millan wrote:

> > I'm actually thinking of making dl.c similar to each other by using the 
> > notation without "32" and "64".  At least it would be easier to compare 
> > them.
> 
> Yeah, I was thinking that too.

Committed :-)

-- 
Regards,
Pavel Roskin


