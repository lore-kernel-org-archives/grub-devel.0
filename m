Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxI8h-00054I-Nd
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 06:28:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxI8g-00053D-54
	for grub-devel@gnu.org; Mon, 12 Oct 2009 06:28:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxI8e-000520-Na
	for grub-devel@gnu.org; Mon, 12 Oct 2009 06:28:25 -0400
Received: from [199.232.76.173] (port=48761 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxI8e-00051q-FV
	for grub-devel@gnu.org; Mon, 12 Oct 2009 06:28:24 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:51083 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1MxI8d-0000Yb-DU
	for grub-devel@gnu.org; Mon, 12 Oct 2009 06:28:23 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id E9FB0C8C2A3;
	Mon, 12 Oct 2009 03:28:38 -0700 (PDT)
Date: Mon, 12 Oct 2009 03:28:38 -0700 (PDT)
Message-Id: <20091012.032838.82254107.davem@davemloft.net>
To: phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <4AD3043C.10204@gmail.com>
References: <ca0f59980910120258x50007a88g8ae9623a94111c37@mail.gmail.com>
	<20091012.031430.106385568.davem@davemloft.net>
	<4AD3043C.10204@gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org, proski@gnu.org, bean123ch@gmail.com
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
X-List-Received-Date: Mon, 12 Oct 2009 10:28:26 -0000

From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Mon, 12 Oct 2009 12:26:04 +0200

> It was removed as a part of following commit
> 2009-06-10  Pavel Roskin  <proski@gnu.org>
> 
>         * configure.ac: Use -nostdlib when probing for the target.  It
>         should not be required to have libc for the target.
> 
>         * configure.ac: Remove checks for __bswapsi2 and __bswapdi2,
>         they fail without libc headers for the target.
>         * include/grub/powerpc/libgcc.h: Use weak attribute for all
>         exports.
>         * include/grub/sparc64/libgcc.h: Likewise.  Don't use
>         preprocessor conditionals.
> 
> Do you think we should just revert it?

Probably.


