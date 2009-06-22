Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIrL2-0006nw-Cw
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 17:46:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIrL0-0006nh-WC
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:46:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIrKw-0006lF-Nz
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:46:02 -0400
Received: from [199.232.76.173] (port=48131 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIrKw-0006lC-Jj
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:45:58 -0400
Received: from c60.cesmail.net ([216.154.195.49]:56841)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MIrKw-0005do-0n
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:45:58 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 22 Jun 2009 17:45:56 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 9BD2434C6A
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 17:52:06 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090622212242.GA10027@thorin>
References: <20090621181748.GA21152@thorin> <20090621185009.GB21495@thorin>
	<1245611299.4250.13.camel@mj> <20090621193333.GD21827@thorin>
	<20090622123135.GA29332@thorin> <1245699797.2561.4.camel@mj>
	<20090622204111.GA7871@thorin> <1245703903.9815.18.camel@mj>
	<20090622212242.GA10027@thorin>
Content-Type: text/plain
Date: Mon, 22 Jun 2009 17:45:54 -0400
Message-Id: <1245707154.5069.3.camel@mj>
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
X-List-Received-Date: Mon, 22 Jun 2009 21:46:03 -0000

On Mon, 2009-06-22 at 23:22 +0200, Robert Millan wrote:
> On Mon, Jun 22, 2009 at 04:51:43PM -0400, Pavel Roskin wrote:
> > 
> > You may want to use 4 byte alignment too.  It's a good thing to align
> > 32-bit addresses in the ELF headers.
> 
> Ok, but we aren't doing it on i386-pc, and this never caused trouble.  The
> ELF headers in our modules are only loaded by GRUB itself, and if our
> loader can cope with unaligned addresses, why bother trying to align
> them?

Maybe to speed up things.  But I don't really care.

-- 
Regards,
Pavel Roskin


