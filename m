Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JhF4n-0000mH-9d
	for mharc-grub-devel@gnu.org; Wed, 02 Apr 2008 22:21:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JhF4l-0000mC-9p
	for grub-devel@gnu.org; Wed, 02 Apr 2008 22:21:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JhF4i-0000lY-Na
	for grub-devel@gnu.org; Wed, 02 Apr 2008 22:21:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JhF4i-0000lV-KL
	for grub-devel@gnu.org; Wed, 02 Apr 2008 22:21:12 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JhF4i-0001yH-8Y
	for grub-devel@gnu.org; Wed, 02 Apr 2008 22:21:12 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 02 Apr 2008 22:21:10 -0400
Received: from [192.168.1.28] (pool-96-227-100-231.phlapa.east.verizon.net
	[96.227.100.231])
	by relay.cesmail.net (Postfix) with ESMTP id 74CBA619058
	for <grub-devel@gnu.org>; Wed,  2 Apr 2008 22:21:07 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <47F438D5.4030401@gibibit.com>
References: <47F42817.6040303@gibibit.com> <1207184704.3063.1.camel@rd>
	<47F438D5.4030401@gibibit.com>
Content-Type: text/plain
Date: Wed, 02 Apr 2008 22:20:49 -0400
Message-Id: <1207189249.3063.6.camel@rd>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Google SoC, Fancy Menus or USB keyboard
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
X-List-Received-Date: Thu, 03 Apr 2008 02:21:15 -0000

On Wed, 2008-04-02 at 18:54 -0700, Colin D Bennett wrote:

> Thanks for the info. Of course I also agree that the menu should be 
> portable; my mention of real mode was, I guess, a question of whether we 
> have a 32-bit linear address space, rather than specifics about the 
> processor mode.

I was debugging the code to switch to the protected mode lately, so I
can assure you that the address space is linear :)

-- 
Regards,
Pavel Roskin


