Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWkHM-0002KY-Nt
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2006 21:17:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWkHL-0002K6-B5
	for grub-devel@gnu.org; Thu, 20 Apr 2006 21:17:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWkHJ-0002JX-Cn
	for grub-devel@gnu.org; Thu, 20 Apr 2006 21:17:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWkHJ-0002JT-6h
	for grub-devel@gnu.org; Thu, 20 Apr 2006 21:17:45 -0400
Received: from [209.86.89.66] (helo=elasmtp-spurfowl.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1FWkIk-0007lF-6x; Thu, 20 Apr 2006 21:19:14 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by elasmtp-spurfowl.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1FWkHH-0003Ay-ET; Thu, 20 Apr 2006 21:17:43 -0400
In-Reply-To: <20060419175310.GA19052@nubol.oskuro.net>
References: <20060419175310.GA19052@nubol.oskuro.net>
Mime-Version: 1.0 (Apple Message framework v623)
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <15bb419c8982646ff2f1e0ad2fd3072a@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 20 Apr 2006 20:18:01 -0500
To: Jordi Mallach <jordi@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7961fd17c76ae94d9740f53743e1c9b865350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Problems with GRUB2 on PPC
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
X-List-Received-Date: Fri, 21 Apr 2006 01:17:47 -0000

On Apr 19, 2006, at 12:53 PM, Jordi Mallach wrote:
>
> Hardware:
> Apple PowerBook G4 15" 750Mhz, purchased on January 2005.

This can't be right. Anyways, the most important question: what sort of 
video card is it?

> OS: Debian unstable and Ubuntu dapper installed.
>
> 1st problem: when creating grub.cfg, I accidentally leftout the ".img"
> suffix from the initrd line. When grub whined about a file not found, I
> tab-completed it, but the changes wouldn't take effect until I manually
> corrected it in grub.cfg after booting with yaboot.

Marco, do you know if this would have been something broken recently 
with the scripting changes?

> 2nd: after the tests were successful, I changed my OpenFirmware
> configuration and switched to grubof.modules. After reboot, I got a
> black screen. What happens is that grub does boot, but it shows black 
> on
> black text, so you can't see anything. Pressing enter to boot your
> default entry works as expected, and Linux boots.

Hmmm. It looks like we're using "call-method color!" to set colors. 
BootX is using "call-method set-colors" instead, and ybin does the same 
(but from Forth). I'm guessing the "color!" method doesn't exist in 
your card's firmware, and we should move to "set-colors" instead.

Vincent, do you know how/if this will affect Sparc? If OpenBoot doesn't 
have "set-colors", we can abstract it into an arch-specific function, 
but it would be nice if it does.

-Hollis



