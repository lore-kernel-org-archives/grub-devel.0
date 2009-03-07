Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LfpWn-0001Ks-Dj
	for mharc-grub-devel@gnu.org; Sat, 07 Mar 2009 00:56:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LfpWj-0001I3-8p
	for grub-devel@gnu.org; Sat, 07 Mar 2009 00:56:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LfpWh-0001Fc-FT
	for grub-devel@gnu.org; Sat, 07 Mar 2009 00:56:48 -0500
Received: from [199.232.76.173] (port=40624 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LfpWg-0001FB-Pa
	for grub-devel@gnu.org; Sat, 07 Mar 2009 00:56:46 -0500
Received: from c60.cesmail.net ([216.154.195.49]:39402)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LfpWg-0005N2-B1
	for grub-devel@gnu.org; Sat, 07 Mar 2009 00:56:46 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 07 Mar 2009 00:56:43 -0500
Received: from pool-141-152-252-28.phlapa.east.verizon.net
	(pool-141-152-252-28.phlapa.east.verizon.net [141.152.252.28]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 07 Mar 2009
	00:56:43 -0500
Message-ID: <20090307005643.u3urxp4beo4k8o84-cebfxv@webmail.spamcop.net>
Date: Sat, 07 Mar 2009 00:56:43 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200903050804.07474.ml@isaac.cedarswampstudios.org>
	<20090306185553.GA28703@thorin> <1236366237.7680.2.camel@mj>
	<20090306.163953.27529500.davem@davemloft.net>
In-Reply-To: <20090306.163953.27529500.davem@davemloft.net>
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
Subject: Re: [PATCH 1/7]: Fix sparc64 setjmp implementation.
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
X-List-Received-Date: Sat, 07 Mar 2009 05:56:49 -0000

Quoting David Miller <davem@davemloft.net>:

>> I was considering making grub_size_t long and grub_ssize_t unsigned
>> long.  I remember that it required many changes in string formats, so I
>> didn't feel it would be justified.  But we could try it again.
>
> You should use whatever is the appropriate size_t/ssize_t type on
> the given platform+ABI, and that way GRUB could use "%Zd" and/or
> "%zd" throughout.  Was that the plan?

No, the plan was to use long.  We don't support architectures where  
long and size_t have different sizes.  I'm not aware of such  
architectures.  I don't care about win64, as it would need some very  
special handling (perhaps redefinition of long).

I was trying to fix an inconsistency of the userspace, where size_t  
can be unsigned int or unsigned long.  Perhaps the plan was too  
ambitious.

-- 
Regards,
Pavel Roskin


