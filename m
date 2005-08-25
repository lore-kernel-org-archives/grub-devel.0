Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E8I3g-0000AU-J9
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2005 09:46:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E8I3e-00009z-PA
	for grub-devel@gnu.org; Thu, 25 Aug 2005 09:46:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E8I3c-00009K-Vb
	for grub-devel@gnu.org; Thu, 25 Aug 2005 09:46:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E8I1M-0007RL-4t
	for grub-devel@gnu.org; Thu, 25 Aug 2005 09:43:56 -0400
Received: from [32.97.182.141] (helo=e1.ny.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1E8Hpr-0000iK-Uo
	for grub-devel@gnu.org; Thu, 25 Aug 2005 09:32:04 -0400
Received: from d01relay04.pok.ibm.com (d01relay04.pok.ibm.com [9.56.227.236])
	by e1.ny.us.ibm.com (8.12.11/8.12.11) with ESMTP id j7PDUhhZ012038
	for <grub-devel@gnu.org>; Thu, 25 Aug 2005 09:30:43 -0400
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay04.pok.ibm.com (8.12.10/NCO/VERS6.7) with ESMTP id
	j7PDUh9u241854
	for <grub-devel@gnu.org>; Thu, 25 Aug 2005 09:30:43 -0400
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.12.11/8.13.3) with ESMTP id j7PDUhTI023329
	for <grub-devel@gnu.org>; Thu, 25 Aug 2005 09:30:43 -0400
Received: from [192.168.0.101] (sig-9-65-60-199.mts.ibm.com [9.65.60.199])
	by d01av03.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j7PDUgdW023285
	for <grub-devel@gnu.org>; Thu, 25 Aug 2005 09:30:43 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <430D9B31.7000702@yahoo.fr>
References: <430D9B31.7000702@yahoo.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <99864452645980518686efbf5ebbe0d4@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 25 Aug 2005 08:30:44 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: [PATCH] Framebuffer ieee1275 support & test commands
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
X-List-Received-Date: Thu, 25 Aug 2005 13:46:19 -0000

On Aug 25, 2005, at 5:19 AM, Vincent Pelletier wrote:
>
> Here is my patch to add support for framebuffer on IEEE1275 machines, a
> fractal drawing test program, and a mouse test program.

No time for real review at the moment, but:
- you spelled "Manldebrot" wrong in the first comment
- you have lots of commented-out code present
- what is this "GRUB_EMBED" stuff?
- mouse support should be a separate patch from framebuffer support
- the "XXX Test me!" code should either be tested or removed
- I'm unclear on your distinction between "fb" and "fbprops" in file 
names.

In general I'd say this patch is not yet ready for merging.

What is your model for framebuffer drivers in general (including across 
architectures)? For example, every fb driver will provide what API, and 
should that be used by common code?

-Hollis



