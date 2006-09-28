Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSvtD-00013P-Cm
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2006 09:25:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSvtB-00012m-Ko
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:25:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSvt8-00010g-PB
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:25:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSvt8-00010N-IL
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:25:18 -0400
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GSvyD-0003dv-W2
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:30:34 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id k8SDPGQJ098175
	for <grub-devel@gnu.org>; Thu, 28 Sep 2006 15:25:17 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 28 Sep 2006 15:33:10 +0200
In-Reply-To: <1159443706.451bb4fad4e1a@imp6-g19.free.fr> (tgingold@free.fr's
	message of "Thu, 28 Sep 2006 13:41:46 +0200")
Message-ID: <87zmck15gp.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Grub for ia64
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
X-List-Received-Date: Thu, 28 Sep 2006 13:25:21 -0000

tgingold@free.fr writes:

Hi,

> this is a port of grub2 to ia64.  ia64 systems (itanium) are EFI based so this
> port reuse existing EFI infrastructure.

This is truly great, thanks a lot for doing this! :-)

First of all, the same comment as for your other emails.  Please use
diff -up and inline the patches and write changelog entries.  I like
that you split up the patches so they can be reviewed and separately.

Next week or weeks I will be quite busy and won't have time for GRUB
hacking or to review patches.  But I will try to do so ASAP, or
hopefully Okuji will have the time to do so.  I hope you will be
patient, I want this in ASAP. :)

> fat.diffs: fix 64bits issues and make filename match case insensitive.

Can you please explain why you want this in detail?  I know there are
issues with EFI to determine the prefix.  My guess is that is why you
want to change this.  But I am afraid this might not be a generic
solution so I hope we can discuss the problem first.
>
> [I think most 64 bits issues have already been reported recently and
> independently by the mail grub2 64bit system compatible]

Cool.  I assume these patches are in CVS now?

> modules.diffs:
> currently the ia64 port cannot load modules.  This patch makes slight changes
> so that grub can be completly prelinked without removing the dynamic loading
> feature.
> I think it is worth for three reasons:
> * it makes initial port easier.

Right, we had that with the PPC port too.  I will have a look if it
doesn't break anything for other archs.

I hope you are willing to implement whatever is required for module
loading for IA64.  Module loading is an essential part of the GRUB 2
design and I prefer having the same behavior for every port.  

> * the current common code can't work on ia64 (on ia64 a function pointer is a
> descriptor and not the address of the first function instruction).

Can you give some examples by using code?  Certainly we would have to
aim for module loading at some point in time. :)

> * grub-emu doesn't have dynamic modules and could reuse this work to remove
> most of #ifdef/#endif GRUB_UTIL

*Please* do not mess around too much with grub-emu.  I can perfectly
understand why people want all kind of things changed in grub-emu and
I would certainly like to have module support there (IIRC there were
patches sent in, some of which I still have to review, etc :-/).

It's important to know why I wrote grub-emu.  It is mainly a debugging
tool.  For example you don't want to implement a filesystem or work on
the commandline interface without such tool.  Having module loading
only is just annoying so GRUB_UTIL can't and won't be removed.

Actually, it is technically almost impossible to do modules loading in
every case on every processor.  For example take the PPC, some
relocations are almost impossible or very hard to implement in
userspace.

> I have also written a few additionnal EFI specific commands I will post later.

I am looking forwards to your patches.

Thanks,
Marco




