Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MURNs-0008ME-11
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 16:28:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MURNq-0008KB-F9
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:28:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MURNl-0008DR-N5
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:28:49 -0400
Received: from [199.232.76.173] (port=57565 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MURNl-0008D7-Fe
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:28:45 -0400
Received: from c60.cesmail.net ([216.154.195.49]:7050)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MURNk-0004zU-UD
	for grub-devel@gnu.org; Fri, 24 Jul 2009 16:28:45 -0400
Received: from unknown (HELO smtprelay1.cesmail.net) ([192.168.1.111])
	by c60.cesmail.net with ESMTP; 24 Jul 2009 16:28:42 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay1.cesmail.net (Postfix) with ESMTPSA id B790D34C6D
	for <grub-devel@gnu.org>; Fri, 24 Jul 2009 16:28:41 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1248463471.3510.77.camel@fz.local>
References: <1248454704.3510.67.camel@fz.local>
	<1248463471.3510.77.camel@fz.local>
Content-Type: text/plain
Date: Fri, 24 Jul 2009 16:28:40 -0400
Message-Id: <1248467320.6620.17.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix an infinite loop with a corrupted pc partition table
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
X-List-Received-Date: Fri, 24 Jul 2009 20:28:50 -0000

On Fri, 2009-07-24 at 21:24 +0200, Felix Zielcke wrote:

> Here's a new one after comments from Vladimir on IRC
> loop count is increased to 100'000 and partitions with a starting sector
> of 0 are ignored.

I don't see why it's better.  Do you think the links backwards should be
allowed?

-- 
Regards,
Pavel Roskin


