Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D9pjd-0003OD-0A
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2005 14:23:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D9pgy-00023G-4I
	for grub-devel@gnu.org; Fri, 11 Mar 2005 14:21:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D9pgl-0001wd-8v
	for grub-devel@gnu.org; Fri, 11 Mar 2005 14:20:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D9pgk-0001ro-Hk
	for grub-devel@gnu.org; Fri, 11 Mar 2005 14:20:46 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D9pCy-0007AP-WC
	for grub-devel@gnu.org; Fri, 11 Mar 2005 13:50:01 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 2A42E8DF8
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 19:46:56 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 11010-09 for <grub-devel@gnu.org>;
	Fri, 11 Mar 2005 19:46:54 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E57CE8AF7
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 19:46:53 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 76001C045
	for <grub-devel@gnu.org>; Fri, 11 Mar 2005 19:46:47 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <423173E6.2070602@auto.ucl.ac.be>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 11 Mar 2005 19:46:43 +0100
In-Reply-To: <423173E6.2070602@auto.ucl.ac.be> (Vincent Guffens's message of
	"Fri, 11 Mar 2005 11:33:10 +0100")
Message-ID: <871xamqauk.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: network support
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
X-List-Received-Date: Fri, 11 Mar 2005 19:23:44 -0000

Vincent Guffens <guffens@auto.ucl.ac.be> writes:

Hi Vincent,

> I started to integrate network support into grub2 using the code from
> etherboot 5.3.14.

Oh, neat. :)

> Although it is still very basic, I sent it now as I saw the post
> "question" about network support, so it might be time to discuss about
> it.
>
> What I've done so far is simply to add a "lspci" command as a grub
> module, which seems to work on my pc. Because it uses the pci code
> from etherboot, it should be a good starting point to start porting
> all their drivers.

Cool.  My idea of PCI support in GRUB 2 is that we need to be able to
support every kind of bus using modules.  For example PCI could have
an interface so drivers/commands could query it for PCIIDs, vendor
ids and other information about the hardware, etc.

In that case every PCI driver (also on other architectures) export the
same interface.  The lspci utility could use that interface to get the
PCIIDs and look them up in a database (when available) so it can print
nice readable output.

> I was thinking that it could be a good idea to be able to use their
> drivers with no modification at all so that future management would be
> easier. New driver in grub would also mean new drivers in etherboot
> and the other way around.

How hard would that be and what disadvantages would that approach
have?

> In grub legacy, there was this problem when compiling a lot of drivers
> in. How do we avoid it here ? I was thinking that it could be possible
> to use the lspci to find out the device id and initialize only the
> right driver, but maybe it is not practical ? Is it done anywhere else
> like that or do they probe the card by trying the iniliazation routine
> of the driver ?

The problem with GRUB Legacy has is that extra drivers would mean that
GRUB gets bigger.  All drivers would, AFAIK, mean GRUB is too big.

For GRUB 2 every driver should become a module.  Perhaps we could make
a list of drivers and PCIIDs and lookup which driver to load using
that list.  Perhaps that can be a module called pcimodprobe.mod or so.

> Also, if we add a tftp command, what should we do with the downloaded
> file. Maybe it would be convenient to have some kind of ramfs to be
> able to copy the files there ?

Why?  The loader could load the file into memory, no?

> What should I do now ? It is not practical to send a patch as they are
> many news files coming directly from etherboot. Would it be an idea to
> have a new netboot branch in the cvs so that it would be possible to
> experiment with it without breaking anything else ?

Perhaps it would be better to wait until you have things working?  I
could test rtl8029, rtl8139 and some other cards I forgot about.

Okuji, what do you think of my ideas?  Are they a bit too crazy?

For me portability and flexibility is important, so other kinds of
drivers can be implemented on any architecture.

Thanks,
Marco



