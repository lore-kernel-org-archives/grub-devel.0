Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ls1RF-0000HT-Np
	for mharc-grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ls1RC-0000Fm-QH
	for grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ls1RC-0000FE-6v
	for grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:30 -0400
Received: from [199.232.76.173] (port=59976 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ls1RB-0000F6-Ty
	for grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:29 -0400
Received: from [74.93.104.97] (port=37693 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Ls1RB-0005iZ-C3
	for grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:29 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id B7CDC35C4AC
	for <grub-devel@gnu.org>; Thu,  9 Apr 2009 14:05:18 -0700 (PDT)
Date: Thu, 09 Apr 2009 14:05:18 -0700 (PDT)
Message-Id: <20090409.140518.193806903.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090407.170326.53300776.davem@davemloft.net>
References: <20090407.170326.53300776.davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: grub: Fix ieee1275 call block typing.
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
X-List-Received-Date: Thu, 09 Apr 2009 21:05:31 -0000

From: David Miller <davem@davemloft.net>
Date: Tue, 07 Apr 2009 17:03:26 -0700 (PDT)

> 2009-04-07  David S. Miller  <davem@davemloft.net>
> 
> 	* disk/ieee1275/nand.c (grub_nand_open): All ieee1275 call arg
> 	slots are of type grub_ieee1275_cell_t.
> 	(grub_nand_read): Likewise.
> 	* kern/ieee1275/ieee1275.c (IEEE1275_PHANDLE_INVALID,
> 	IEEE1275_IHANDLE_INVALID): Use grub_ieee1275_cell_t since these
> 	macros are used to compare values in arg/ret block of the call.
> 	(grub_ieee1275_finddevice, grub_ieee1275_get_property,
> 	grub_ieee1275_next_property, grub_ieee1275_get_property_length,
> 	grub_ieee1275_instance_to_package, grub_ieee1275_package_to_path,
> 	grub_ieee1275_instance_to_path, grub_ieee1275_write,
> 	grub_ieee1275_read, grub_ieee1275_seek, grub_ieee1275_peer,
> 	grub_ieee1275_child, grub_ieee1275_parent, grub_ieee1275_open,
> 	grub_ieee1275_close, grub_ieee1275_set_property,
> 	grub_ieee1275_set_color): All ieee1275 call arg slots are of type
> 	grub_ieee1275_cell_t.
> 	* kern/ieee1275/openfw.c (grub_map): Likewise.
> 	* include/grub/ieee1275/ieee1275.h (grub_ieee1275_ihandle_t,
> 	grub_ieee1275_phandle_t): Define as grub_unit32_t type.

Ping?  I'm touching non-sparc code so at least one review would
be appreciated before I check this in.


