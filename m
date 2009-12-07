Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHja8-0003ZJ-2e
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 14:49:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHja6-0003X2-F7
	for grub-devel@gnu.org; Mon, 07 Dec 2009 14:49:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHja4-0003VD-Je
	for grub-devel@gnu.org; Mon, 07 Dec 2009 14:49:13 -0500
Received: from [199.232.76.173] (port=45722 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHja4-0003Uy-C8
	for grub-devel@gnu.org; Mon, 07 Dec 2009 14:49:12 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:35487 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NHja4-00047i-1t
	for grub-devel@gnu.org; Mon, 07 Dec 2009 14:49:12 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 845D524C6E2;
	Mon,  7 Dec 2009 11:49:10 -0800 (PST)
Date: Mon, 07 Dec 2009 11:49:10 -0800 (PST)
Message-Id: <20091207.114910.124010197.davem@davemloft.net>
To: phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <4B1CEC61.8040306@gmail.com>
References: <4B1CE174.30006@gmail.com>
	<20091207.032118.35546400.davem@davemloft.net>
	<4B1CEC61.8040306@gmail.com>
X-Mailer: Mew version 6.2 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=iso-2022-jp-2
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: [PATCH]: Fix CDROM skipping in ieee1275 ofdisk iterator.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Dec 2009 19:49:14 -0000

From: Vladimir 'φ-coder/phcoder' Serbinenko <phcoder@gmail.com>
Date: Mon, 07 Dec 2009 12:52:01 +0100

> It already works on MIPS and AFAICT only thing it needs to work is PCI.
> Do you mean that accessing PCI on sparc is a lot of work?

Even just calculating the register addresses is a lot of work.

You can't just take the property values for the device as-is, you have
to walk up to the root applying 'range' property translations to the
register addresses.

And there are special cases and quirks all over the place.

The code to do this in the Linux kernel is several thousand lines of
code.


