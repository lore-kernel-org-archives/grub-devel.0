Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJkdx-00032I-6v
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 02:12:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJkdv-00030G-7j
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:12:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJkds-0002ui-Bc
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:12:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJkds-0002uU-78
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:12:24 -0500
Received: from kollasch.net ([168.103.54.221] helo=mail.kollasch.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jakllsch@kollasch.net>) id 1JJkdr-0006yK-Sb
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:12:24 -0500
Received: from kirkkit.kollasch.net (unknown
	[IPv6:2002:a867:36dd:1:216:3eff:fed1:27c5])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	(Authenticated sender: jakllsch@KOLLASCH.NET)
	by mail.kollasch.net (Postfix) with ESMTP id 838033C126
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 07:11:14 +0000 (UTC)
Date: Tue, 29 Jan 2008 01:11:57 -0600
From: jakllsch@kollasch.net
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129071156.GZ1341@kirkkit.kollasch.net>
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080127194135.GA7041@thorin>
	<ca0f59980801271155w1890348fr7c0ac3a0f0e7c60c@mail.gmail.com>
	<20080127200634.GA8249@thorin>
	<ca0f59980801271210o276831acs9ca4eca2badf4f8a@mail.gmail.com>
	<20080128091133.GA14058@thorin>
	<ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
	<1201531036.5105.12.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1201531036.5105.12.camel@k9.localnet>
User-Agent: Mutt/1.5.16 (2007-06-09)
X-detected-kernel: by monty-python.gnu.org: NetBSD 3.0 (DF)
Subject: Re: [PATCH] a.out kernel loader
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
X-List-Received-Date: Tue, 29 Jan 2008 07:12:27 -0000

On Mon, Jan 28, 2008 at 06:37:16AM -0800, walt wrote:
> 
> When I type 'boot' after loading the netbsd kernel with multiboot, the
> machine reboots instantly instead of starting the OS.
>
> Any ideas?
> 

I've encountered this in qemu where it tells you you are executing code
outside ram/rom at the kernel virtual entry address of 0xc0100000. The
NetBSD/i386 kernel needs to be loaded/entered at physical address
0x00100000, it's, however, linked to run at 0xc0100000.

This is trivial to fix, but the trivial fix may not be the right fix.

Now if only I was having more luck when grub2 was loaded from coreboot.
But that's another thread maybe.

	Jonathan Kollasch


