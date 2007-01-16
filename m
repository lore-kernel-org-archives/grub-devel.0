Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H6p8q-00077r-MH
	for mharc-grub-devel@gnu.org; Tue, 16 Jan 2007 09:18:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H6p8p-00076D-8O
	for grub-devel@gnu.org; Tue, 16 Jan 2007 09:18:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H6p8m-00073n-Ts
	for grub-devel@gnu.org; Tue, 16 Jan 2007 09:18:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H6p8m-00072b-Mg
	for grub-devel@gnu.org; Tue, 16 Jan 2007 09:18:20 -0500
Received: from [66.111.4.28] (helo=out4.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1H6p8l-0003nH-FE
	for grub-devel@gnu.org; Tue, 16 Jan 2007 09:18:19 -0500
Received: from out1.internal (unknown [10.202.2.149])
	by out1.messagingengine.com (Postfix) with ESMTP id C6BB67D160
	for <grub-devel@gnu.org>; Tue, 16 Jan 2007 09:18:18 -0500 (EST)
Received: from heartbeat2.messagingengine.com ([10.202.2.161])
	by out1.internal (MEProxy); Tue, 16 Jan 2007 09:18:18 -0500
X-Sasl-enc: mXUoCq//z5B9N+G/N/4pnAedWjM/a+LyzV/1zBC5NWEc 1168957098
Received: from necz1 (dialup-4.155.60.84.Dial1.Baltimore1.Level3.net
	[4.155.60.84])
	by mail.messagingengine.com (Postfix) with ESMTP id 01666FA81
	for <grub-devel@gnu.org>; Tue, 16 Jan 2007 09:18:17 -0500 (EST)
Received: from localhost ([127.0.0.1] helo=necz1)
	by necz1 with esmtp (Exim 4.50) id 1H6p8f-0006k0-V9
	for grub-devel@gnu.org; Tue, 16 Jan 2007 09:18:13 -0500
X-Mailer: exmh version 2.7.2 01/07/2005 (debian 1:2.7.2-4) with nmh-1.1
From: Brian Sammon <grub-devel@brisammon.fastmail.fm>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <45AC1401.2050503@flexible-solutions.de> 
References: <45AC1401.2050503@flexible-solutions.de>
Comments: In-reply-to Volker Jung <volker.jung@flexible-solutions.de>
	message dated "Tue, 16 Jan 2007 00:53:37 +0100."
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Date: Tue, 16 Jan 2007 09:18:13 -0500
Message-Id: <E1H6p8f-0006k0-V9@necz1>
Subject: Re: Starting a kernel out of a running kernel... 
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
X-List-Received-Date: Tue, 16 Jan 2007 14:18:23 -0000

> is there a solution for starting a new Linux kernel out of a running Linux 
> kernel using GRUB or a changed GRUB? First I thought I could use LILO. But LILO 

It's not based on grub, but "kexec"/"kboot" does that sort of thing:
  http://www.xmission.com/~ebiederm/files/kexec/README
  http://lists.osdl.org/mailman/listinfo/fastboot/
  http://kboot.sourceforge.net/




