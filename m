Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jf89k-0002jg-JN
	for mharc-grub-devel@gnu.org; Fri, 28 Mar 2008 02:33:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jf89i-0002jN-HX
	for grub-devel@gnu.org; Fri, 28 Mar 2008 02:33:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jf89g-0002is-Mm
	for grub-devel@gnu.org; Fri, 28 Mar 2008 02:33:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jf89g-0002im-Gi
	for grub-devel@gnu.org; Fri, 28 Mar 2008 02:33:36 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Jf89g-00018M-8C
	for grub-devel@gnu.org; Fri, 28 Mar 2008 02:33:36 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 28 Mar 2008 02:33:34 -0400
Received: from pool-96-227-100-231.phlapa.east.verizon.net
	(pool-96-227-100-231.phlapa.east.verizon.net [96.227.100.231]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 28 Mar 2008
	02:33:34 -0400
Message-ID: <20080328023334.0wubz7sasksw404w@webmail.spamcop.net>
Date: Fri, 28 Mar 2008 02:33:34 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <512600.60355.qm@web52306.mail.re2.yahoo.com>
	<ca0f59980803272244p44d8a8a8t39a7b1791ad8c5f9@mail.gmail.com>
In-Reply-To: <ca0f59980803272244p44d8a8a8t39a7b1791ad8c5f9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Testing Grub 1.96 on RS/6000 7025-F50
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
X-List-Received-Date: Fri, 28 Mar 2008 06:33:38 -0000

Quoting Bean <bean123ch@gmail.com>:

> You can add the command you need to use with grub-mkimage, so that
> they'll be built into the kernel. After grub2 starts, use ls to find
> out if the disk has been detected.

The ls command is available in the rescue mode, but its result is very  
likely to be "out of memory".  The memory is the real problem here,  
not disks.

I've seen a similar problem in qemu-system-ppc, where is was caused by  
the limitations of the open firmware that comes with qemu.  But it  
would not print "attempt to claim over our own code".

-- 
Regards,
Pavel Roskin


