Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYU3q-0007JB-QW
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2006 16:55:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYU3p-0007Hj-Kx
	for grub-devel@gnu.org; Fri, 13 Oct 2006 16:55:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYU3o-0007GK-9B
	for grub-devel@gnu.org; Fri, 13 Oct 2006 16:55:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYU3n-0007Fz-UC
	for grub-devel@gnu.org; Fri, 13 Oct 2006 16:55:15 -0400
Received: from [66.111.4.25] (helo=out1.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYUCK-0007sV-9m
	for grub-devel@gnu.org; Fri, 13 Oct 2006 17:04:04 -0400
Received: from db2.internal (db2.internal [10.202.2.12])
	by frontend1.messagingengine.com (Postfix) with ESMTP id 1E6BDDB2948
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 16:55:12 -0400 (EDT)
Received: from heartbeat2.messagingengine.com ([10.202.2.161])
	by db2.internal (MEProxy); Fri, 13 Oct 2006 16:55:14 -0400
X-Sasl-enc: RxiP8P9vM5gce2fKxbrzW0Q0TNY3B7c3fGPCuSJwDlEL 1160772914
Received: from basalt.austin.ibm.com (bi01p1.co.us.ibm.com [32.97.110.142])
	by mail.messagingengine.com (Postfix) with ESMTP id 6096C29EF
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 16:55:14 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <5CF1F36C-E30B-4950-AF47-9C8CB5274863@gmail.com>
References: <1160768651.21017.39.camel@basalt.austin.ibm.com>
	<5CF1F36C-E30B-4950-AF47-9C8CB5274863@gmail.com>
Content-Type: text/plain
Date: Fri, 13 Oct 2006 15:55:09 -0500
Message-Id: <1160772909.21017.48.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: multiboot for PowerPC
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
X-List-Received-Date: Fri, 13 Oct 2006 20:55:18 -0000

On Fri, 2006-10-13 at 15:06 -0500, Andrei E. Warkentin wrote:
> I just stalk this mailing list, but I think it'd be great to turn the
> Multiboot specification less PC BIOS-centric. The Multiboot spec
> exposes various legacy structures for the x86 PC. How do you intend to
> work in platform specifics? Just expose the OF interface, or clone the
> device tree? What about non-OF systems?

Have you read the wiki page? http://grub.enbug.org/MultibootDraft

I don't intend to put any Open Firmware information into the multiboot
structure, since OF will still be live when the OS is executed.

> Slightly OT, but has any work been done to make Multiboot ia32/x64
> EFI-friendly?

Should be the same situation I guess.

-Hollis



