Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrOgE-0005D3-Ep
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 23:42:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrOgD-0005Cu-U1
	for grub-devel@gnu.org; Tue, 07 Apr 2009 23:42:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrOg9-0005CO-Ej
	for grub-devel@gnu.org; Tue, 07 Apr 2009 23:42:25 -0400
Received: from [199.232.76.173] (port=47157 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrOg9-0005CL-BD
	for grub-devel@gnu.org; Tue, 07 Apr 2009 23:42:21 -0400
Received: from c60.cesmail.net ([216.154.195.49]:55311)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LrOg8-00007K-U4
	for grub-devel@gnu.org; Tue, 07 Apr 2009 23:42:21 -0400
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 07 Apr 2009 23:42:21 -0400
Received: from pool-141-151-93-148.phlapa.east.verizon.net
	(pool-141-151-93-148.phlapa.east.verizon.net [141.151.93.148]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Tue, 07 Apr 2009
	23:42:19 -0400
Message-ID: <20090407234219.t3wjl6buhsggsksk-cebfxv@webmail.spamcop.net>
Date: Tue, 07 Apr 2009 23:42:19 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090407225959.GA15206@localdomain>
	<20090408024445.GA24748@localdomain>
	<20090407233708.eizyr4sy4ko8sogs-cebfxv@webmail.spamcop.net>
In-Reply-To: <20090407233708.eizyr4sy4ko8sogs-cebfxv@webmail.spamcop.net>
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
X-List-Received-Date: Wed, 08 Apr 2009 03:42:26 -0000

Quoting Pavel Roskin <proski@gnu.org>:

> If so, please replace "linux" with "linux16" and "initrd" with
> "initrd16" in grub.cfg or in the grub commands you are using to load
> the kernel and the initrd image (if any).

Never mind, sorry.  I should have read the whole thread before  
replying.  I don't know anything about multiboot.

Still, it would be great if you find (perhaps using bisection) which  
revision introduced the problem.

-- 
Regards,
Pavel Roskin


