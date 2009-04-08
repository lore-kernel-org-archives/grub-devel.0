Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrObH-00042d-Je
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 23:37:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrObF-00042W-9K
	for grub-devel@gnu.org; Tue, 07 Apr 2009 23:37:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrOb9-00042G-2L
	for grub-devel@gnu.org; Tue, 07 Apr 2009 23:37:15 -0400
Received: from [199.232.76.173] (port=41523 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrOb8-00042D-Rz
	for grub-devel@gnu.org; Tue, 07 Apr 2009 23:37:10 -0400
Received: from c60.cesmail.net ([216.154.195.49]:23844)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LrOb8-0008DD-If
	for grub-devel@gnu.org; Tue, 07 Apr 2009 23:37:10 -0400
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 07 Apr 2009 23:37:10 -0400
Received: from pool-141-151-93-148.phlapa.east.verizon.net
	(pool-141-151-93-148.phlapa.east.verizon.net [141.151.93.148]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Tue, 07 Apr 2009
	23:37:08 -0400
Message-ID: <20090407233708.eizyr4sy4ko8sogs-cebfxv@webmail.spamcop.net>
Date: Tue, 07 Apr 2009 23:37:08 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090407225959.GA15206@localdomain>
	<20090408024445.GA24748@localdomain>
In-Reply-To: <20090408024445.GA24748@localdomain>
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
Subject: Re: grub2 can't boot Xen anymore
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
X-List-Received-Date: Wed, 08 Apr 2009 03:37:17 -0000

Quoting Ward Vandewege <ward@gnu.org>:

> On Tue, Apr 07, 2009 at 06:59:59PM -0400, Ward Vandewege wrote:
>> I'm trying to boot Xen from grub2, and it's failing badly. This is   
>> the latest
>> grub2 tree (r2070).

Please tell us which revision was working.

> (XEN) Early fatal page fault at e008:ffff828c801f246b (cr2=ffff83003faa0744,
> ec=0000)

Are you using the i386-pc target?  In other words, did you run  
configure without arguments?

If so, please replace "linux" with "linux16" and "initrd" with  
"initrd16" in grub.cfg or in the grub commands you are using to load  
the kernel and the initrd image (if any).

-- 
Regards,
Pavel Roskin


