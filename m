Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIpQf-0007nZ-5K
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 15:43:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIpQd-0007mq-7M
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:43:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIpQY-0007kb-Hx
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:43:42 -0400
Received: from [199.232.76.173] (port=42252 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIpQY-0007kT-BA
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:43:38 -0400
Received: from c60.cesmail.net ([216.154.195.49]:43257)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MIpQX-0004lX-SR
	for grub-devel@gnu.org; Mon, 22 Jun 2009 15:43:38 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 22 Jun 2009 15:43:30 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id C4F9034C6A
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 15:49:39 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090622123135.GA29332@thorin>
References: <20090621181748.GA21152@thorin> <20090621185009.GB21495@thorin>
	<1245611299.4250.13.camel@mj> <20090621193333.GD21827@thorin>
	<20090622123135.GA29332@thorin>
Content-Type: text/plain
Date: Mon, 22 Jun 2009 15:43:17 -0400
Message-Id: <1245699797.2561.4.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] define GRUB_MOD_ALIGN to 0 on non-ieee1275 (Re: does
 module area require alignment? (Re: [PATCH] i386-qemu port))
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
X-List-Received-Date: Mon, 22 Jun 2009 19:43:43 -0000

On Mon, 2009-06-22 at 14:31 +0200, Robert Millan wrote:
> Well it seems that OLPC (i386-ieee1275) needs alignment, but coreboot doesn't.
> It must be some OFW-specific oddity.
> 
> This patch makes the alignment ieee1275-specific on i386.

We can define GRUB_MOD_ALIGN to 1 for such architectures and keep using
ALIGN_UP (or remove ALIGN_UP - it doesn't matter).  The value of 0 for
GRUB_MOD_ALIGN is meaningless, but the value of 1 has a meaning - align
to a byte boundary.

-- 
Regards,
Pavel Roskin


