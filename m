Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I8Ca1-00020f-JI
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2007 06:04:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I8Ca0-00020A-9p
	for grub-devel@gnu.org; Tue, 10 Jul 2007 06:04:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I8CZz-0001zd-2y
	for grub-devel@gnu.org; Tue, 10 Jul 2007 06:04:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I8CZy-0001zX-Tb
	for grub-devel@gnu.org; Tue, 10 Jul 2007 06:04:22 -0400
Received: from marfik.cc.upv.es ([158.42.249.14] helo=smtpsal.upv.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1I8CZx-0004vY-Ap
	for grub-devel@gnu.org; Tue, 10 Jul 2007 06:04:21 -0400
Received: from pop.upv.es (deneb.cc.upv.es [158.42.3.51])
	by smtpsal.upv.es (8.13.6/8.13.6) with ESMTP id l6AA4JOQ018235
	for <grub-devel@gnu.org>; Tue, 10 Jul 2007 12:04:19 +0200
Received: from smtp.upv.es (celaeno.cc.upv.es [158.42.249.55])
	by pop.upv.es (8.11.3/8.11.3) with ESMTP id l6AA4JD18962
	for <grub-devel@gnu.org>; Tue, 10 Jul 2007 12:04:19 +0200 (METDST)
Received: from tormenta.iti.upv.es (grumete.iti.upv.es [158.42.165.251])
	by smtp.upv.es (8.13.6/8.13.6) with ESMTP id l6AA4Gpx004406
	for <grub-devel@gnu.org>; Tue, 10 Jul 2007 12:04:19 +0200
Received: from sahara.iti.upv.es (sahara.iti.upv.es [192.168.1.118])
	by tormenta.iti.upv.es (Postfix) with ESMTP id 95E1EEABE7
	for <grub-devel@gnu.org>; Tue, 10 Jul 2007 12:04:16 +0200 (CEST)
Received: by sahara.iti.upv.es (Postfix, from userid 1000)
	id 185B71862D; Tue, 10 Jul 2007 12:04:44 +0200 (CEST)
Date: Tue, 10 Jul 2007 12:04:44 +0200
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20070710100444.GA5222@sahara.iti.upv.es>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1183565937.7721.41.camel@diesel>
User-Agent: Mutt/1.5.16 (2007-06-11)
X-detected-kernel: Linux 2.4-2.6
Subject: Re: another regression on Efika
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
X-List-Received-Date: Tue, 10 Jul 2007 10:04:24 -0000

Hey,

On Wed, Jul 04, 2007, Hollis said:
> This problem could be caused by firmware presenting an
> incorrect /memory/available property. I would instrument
> grub_available_iterate() and heap_init() to confirm.
> 
> That property lists unclaimed areas of memory, which are free for us to
> use as heap. The memory used for firmware itself (including exception
> handlers at 0), and the memory used by the loaded ELF file (GRUB), are
> missing from /memory/available, so we know not to try to use those
> regions for the heap.
> 
> If that is in fact the problem (which wouldn't surprise me given this
> particular firmware's track record), then we'll have to add some
> hardcoded hack particularly for Efika in grub_machine_init(), bypassing
> the more general code we have now.

I'm afraid there must be more to this.

The last version of GRUB which worked for me was Debian's 1.95-5, albeit
it wouldn't show a valid menu (but that was caused by another bug, more
or less fixed now). At that time, I could at least type in my
linux+initrd commands to make the laptop boot.

When the package was later on updated to a CVS snapshot of 20070505,
GRUB started dropping me to OF at boot time. On Saturday, Robert helped
me track this regression down to this same commit. After reverting and
regenerating grub, I'm happy to report that for the first time my
Powerbook G4 laptop was able to boot with me pressing no keys at all,
using GRUB.

In short, whatever is causing these crashes is not only an Efika issue.
I suspect Apple, or Apple powerbooks at least, are also affected. I got
Sjoerd to try this on his powerbook, and he confirms this fixes for him.
Paul also tried, with the same results. Not all the powerbooks are the
very same model, there are different model revisions involved.

The biggest issue now is that we all had to fix our generated
configurations, as grub-probe and update-grub won't cope with a
device.map that looks like this:

(hd)	/dev/hda

This is a minor issue that I can fix by hand, luckily.

Thanks,
Jordi
-- 
Jordi Mallach <jordi@gnu.org>


