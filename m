Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxIkM-0006sv-QV
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 07:07:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxIkL-0006sa-7M
	for grub-devel@gnu.org; Mon, 12 Oct 2009 07:07:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxIkK-0006sA-2w
	for grub-devel@gnu.org; Mon, 12 Oct 2009 07:07:20 -0400
Received: from [199.232.76.173] (port=50213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxIkJ-0006s6-QC
	for grub-devel@gnu.org; Mon, 12 Oct 2009 07:07:19 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:52337 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1MxIkJ-00079l-6v
	for grub-devel@gnu.org; Mon, 12 Oct 2009 07:07:19 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 3FC07C8C2A3;
	Mon, 12 Oct 2009 04:07:35 -0700 (PDT)
Date: Mon, 12 Oct 2009 04:07:35 -0700 (PDT)
Message-Id: <20091012.040735.69101007.davem@davemloft.net>
To: grub-devel@gnu.org, bean123ch@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <ca0f59980910120331web05451oa27a8a457ce16845@mail.gmail.com>
References: <ca0f59980910120258x50007a88g8ae9623a94111c37@mail.gmail.com>
	<20091012.031430.106385568.davem@davemloft.net>
	<ca0f59980910120331web05451oa27a8a457ce16845@mail.gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Mon, 12 Oct 2009 11:07:21 -0000

From: Bean <bean123ch@gmail.com>
Date: Mon, 12 Oct 2009 18:31:12 +0800

> To use the libgcc, we need to link the object file, this doesn't work
> in system that use non ELF format like mach-o.

How can one even build programs in the mach-o format if linking
object files is not allowed? :-)

If this is just for embedded cross compile situations, just forget it.

We just require that you have a fully functioning cross build
environment and that means you need to have a C library around.



