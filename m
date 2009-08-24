Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfcqr-0007QO-Od
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 12:57:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mfcqq-0007PL-39
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:57:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mfcql-0007M8-Gs
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:56:59 -0400
Received: from [199.232.76.173] (port=45668 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mfcql-0007Ls-6n
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:56:55 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:47951)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mfcqk-0005Gx-Q4
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:56:54 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mfcqj-0002Zp-Ud
	for grub-devel@gnu.org; Mon, 24 Aug 2009 16:56:54 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Mfcqj-00083q-00; Mon, 24 Aug 2009 17:56:53 +0100
Date: Mon, 24 Aug 2009 17:56:53 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090824165653.GJ11691@riva.ucam.org>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
	<d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
	<20090824092406.GE11691@riva.ucam.org>
	<20090824122352.GB18956@thorin>
	<20090824132705.GG11691@riva.ucam.org>
	<20090824142800.GA21147@thorin>
	<20090824162300.GH11691@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090824162300.GH11691@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Mon, 24 Aug 2009 16:57:00 -0000

On Mon, Aug 24, 2009 at 05:23:00PM +0100, Colin Watson wrote:
> On Mon, Aug 24, 2009 at 04:28:00PM +0200, Robert Millan wrote:
> > Please go ahead (I assume you've tested it, at least with QEMU's USB
> > keyboard).
> 
> Hmm. Does GRUB actually work with that right now? Even without my patch
> applied, this just gives me a prompt I can't type at:
> 
>   ./grub-mkrescue --modules='uhci usb_keyboard' --pkglibdir=. --grub-mkimage=./grub-mkimage ../t/disk
>   qemu -boot d -cdrom ../t/disk -usb -usbdevice keyboard

Ah, Felix pointed me at adding 'terminal_input.usb_keyboard' to
grub.cfg. I'm working on testing this now.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


