Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L87Qj-0000x1-DF
	for mharc-grub-devel@gnu.org; Thu, 04 Dec 2008 01:11:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L87Qg-0000wQ-C3
	for grub-devel@gnu.org; Thu, 04 Dec 2008 01:11:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L87Qe-0000vp-AX
	for grub-devel@gnu.org; Thu, 04 Dec 2008 01:11:13 -0500
Received: from [199.232.76.173] (port=37850 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L87Qd-0000vj-Ia
	for grub-devel@gnu.org; Thu, 04 Dec 2008 01:11:11 -0500
Received: from c60.cesmail.net ([216.154.195.49]:60033)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1L87Qd-0000uI-9m
	for grub-devel@gnu.org; Thu, 04 Dec 2008 01:11:11 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 04 Dec 2008 01:11:09 -0500
Received: from ool-457ab3ba.dyn.optonline.net
	(ool-457ab3ba.dyn.optonline.net [69.122.179.186]) by
	webmail.spamcop.net
	(Horde MIME library) with HTTP; Thu, 04 Dec 2008 01:11:04 -0500
Message-ID: <20081204011104.im93wuvjksoc0owg-cebfxv@webmail.spamcop.net>
Date: Thu, 04 Dec 2008 01:11:04 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Manoel Rebelo Abranches
	<mrabran@linux.vnet.ibm.com>
References: <1227556704.7585.2.camel@manoel-laptop>
	<1227562245.28878.12.camel@dv> <20081128194041.GC7980@thorin>
	<1228321247.4049.0.camel@dv> <1228325384.4049.22.camel@dv>
	<1228326606.7038.20.camel@manoel-laptop>
In-Reply-To: <1228326606.7038.20.camel@manoel-laptop>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] Compilation PowerPC64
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
X-List-Received-Date: Thu, 04 Dec 2008 06:11:15 -0000

Quoting Manoel Rebelo Abranches <mrabran@linux.vnet.ibm.com>:

> Hi Pavel. The patch which changes the link address from 0x10000 to
> 0x200000 was sent by me.
> there was a overlapping of the load-base used in CHRP/PAPR machines
> 0x4000 and the link address of the ELF segments. The address used is the
> same that Yaboot uses but theoretically any address that don't causes
> overlap should work (provide that it also doesn't overlap real-base and
> that there is space to load the kernel).

I don't have any strong preference, but I think it would be better to  
fix the workaround for dumb firmware rather than tweak the link  
address once again.

-- 
Regards,
Pavel Roskin


