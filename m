Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F5Vu7-0006nI-Rp
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2006 17:29:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F5Vu4-0006lp-Dw
	for grub-devel@gnu.org; Sat, 04 Feb 2006 17:29:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F5VJn-0002lO-P7
	for grub-devel@gnu.org; Sat, 04 Feb 2006 16:51:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F5UaA-0005Qa-6Y
	for grub-devel@gnu.org; Sat, 04 Feb 2006 16:04:34 -0500
Received: from [194.109.24.34] (helo=smtp-vbr14.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F5MpQ-0006ea-5W
	for grub-devel@gnu.org; Sat, 04 Feb 2006 07:47:48 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr14.xs4all.nl (8.13.3/8.13.3) with ESMTP id k14CjFZn079639
	for <grub-devel@gnu.org>; Sat, 4 Feb 2006 13:45:15 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <jbm.20060203130656.5c42a492@eps33-13>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 04 Feb 2006 13:45:15 +0100
In-Reply-To: <jbm.20060203130656.5c42a492@eps33-13> (adrian15@raulete.net's
	message of "Fri, 03 Feb 2006 13:06:56 +0100")
Message-ID: <8764nve1ic.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: booting grub, loading kernels and unloading kernels question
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
X-List-Received-Date: Sat, 04 Feb 2006 22:29:13 -0000

"adrian15" <adrian15@raulete.net> writes:

> Can we boot grub
> and boot linux
> so that
> linux don't write on grub reserved memory (let's say first 640k)
> And then make an special halt command
> that halts linux and boots again grub? (without rebooting)

GRUB depends on the BIOS to function.  I think linux changes the
hardware state too much.  So even if you can return to GRUB, I don't
think the hardware state is reliable enough for GRUB or the BIOS to
function reliably and properly, if it is possible at all.

> Currently I want an easy way of showing an image with a lot of colours in 
> grub without having to code vesa and all of that. (Talking about grub 
> legacy, as always ;) ) 

No.

> If this works... I will need to know how to patch the kernel and how to 
> strip gnu/linux distro to have only the display command or equivalent to 
> show images in framebuffer or equivalent.

Sorry, but I don't think it works like you hoped it would.

--
Marco



