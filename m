Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrJR2-0007WN-6R
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 18:06:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrJR0-0007Vp-Rl
	for grub-devel@gnu.org; Tue, 07 Apr 2009 18:06:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrJQw-0007TS-RZ
	for grub-devel@gnu.org; Tue, 07 Apr 2009 18:06:22 -0400
Received: from [199.232.76.173] (port=40798 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrJQw-0007TN-Np
	for grub-devel@gnu.org; Tue, 07 Apr 2009 18:06:18 -0400
Received: from c60.cesmail.net ([216.154.195.49]:2703)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LrJQw-0005DL-9N
	for grub-devel@gnu.org; Tue, 07 Apr 2009 18:06:18 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 07 Apr 2009 18:06:18 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 2333A34C6D
	for <grub-devel@gnu.org>; Tue,  7 Apr 2009 18:07:30 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090407.145906.03432730.davem@davemloft.net>
References: <20090401.171608.74763699.davem@davemloft.net>
	<20090407.145906.03432730.davem@davemloft.net>
Content-Type: text/plain
Date: Tue, 07 Apr 2009 18:06:15 -0400
Message-Id: <1239141975.6810.17.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH]: Add R_SPARC_OLO10 relocation support.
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
X-List-Received-Date: Tue, 07 Apr 2009 22:06:23 -0000

On Tue, 2009-04-07 at 14:59 -0700, David Miller wrote:
> From: David Miller <davem@davemloft.net>
> Date: Wed, 01 Apr 2009 17:16:08 -0700 (PDT)
> 
> > 2009-04-01  David S. Miller  <davem@davemloft.net>
> > 
> > 	* kern/sparc64/dl.c (grub_arch_dl_relocate_symbols): Add
> > 	support for R_SPARC_OLO10 relocations.  Fix compile warning for
> > 	R_SPARC_WDISP30 case.
> 
> Ping?

I don't think there is anyone to review your SPARC fixes.  I tend to
trust you without looking as long as other code is not affected.

-- 
Regards,
Pavel Roskin


