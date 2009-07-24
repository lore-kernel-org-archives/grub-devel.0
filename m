Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUMH3-00010G-7b
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 11:01:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUMH1-0000zq-9h
	for grub-devel@gnu.org; Fri, 24 Jul 2009 11:01:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUMGw-0000zb-TQ
	for grub-devel@gnu.org; Fri, 24 Jul 2009 11:01:27 -0400
Received: from [199.232.76.173] (port=60387 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUMGw-0000zY-OA
	for grub-devel@gnu.org; Fri, 24 Jul 2009 11:01:22 -0400
Received: from c60.cesmail.net ([216.154.195.49]:5633)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MUMGw-0003F1-3E
	for grub-devel@gnu.org; Fri, 24 Jul 2009 11:01:22 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 24 Jul 2009 11:01:20 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 0FCFB34C6D
	for <grub-devel@gnu.org>; Fri, 24 Jul 2009 11:12:09 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090724135312.GA12558@nubol.oskuro.net>
References: <1248440101.3510.32.camel@fz.local>
	<20090724135312.GA12558@nubol.oskuro.net>
Content-Type: text/plain
Date: Fri, 24 Jul 2009 11:01:18 -0400
Message-Id: <1248447678.21715.2.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Fwd: Bug#536846: grub-pc: /boot/vmlinux entry cannot be booted]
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
X-List-Received-Date: Fri, 24 Jul 2009 15:01:27 -0000

On Fri, 2009-07-24 at 15:53 +0200, Jordi Mallach wrote:

> In short, I *need* vmlinux to boot my PPC, but need to hide the vmlinuz
> entries as they fail and are suppossed to be useful only to boot directly
> from OF. Ie, just the contrary that this user is asking for.

OK, I'm ready to apply a patch to 10_linux.in that is based on research
for all platforms supported by GRUB.  I'm sorry, I have no time to
research it myself at the moment.

-- 
Regards,
Pavel Roskin


