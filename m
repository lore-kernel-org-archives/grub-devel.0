Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfcK9-0000gb-LG
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 12:23:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfcK8-0000ek-5O
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:23:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfcK1-0000bo-S0
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:23:09 -0400
Received: from [199.232.76.173] (port=48826 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfcK1-0000bb-MW
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:23:05 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:42436)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MfcK0-0007Gz-PJ
	for grub-devel@gnu.org; Mon, 24 Aug 2009 12:23:05 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MfcJx-0008UL-J9
	for grub-devel@gnu.org; Mon, 24 Aug 2009 16:23:01 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MfcJw-0007qb-00; Mon, 24 Aug 2009 17:23:00 +0100
Date: Mon, 24 Aug 2009 17:23:00 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090824162300.GH11691@riva.ucam.org>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
	<d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
	<20090824092406.GE11691@riva.ucam.org>
	<20090824122352.GB18956@thorin>
	<20090824132705.GG11691@riva.ucam.org>
	<20090824142800.GA21147@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090824142800.GA21147@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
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
X-List-Received-Date: Mon, 24 Aug 2009 16:23:12 -0000

On Mon, Aug 24, 2009 at 04:28:00PM +0200, Robert Millan wrote:
> Please go ahead (I assume you've tested it, at least with QEMU's USB
> keyboard).

Hmm. Does GRUB actually work with that right now? Even without my patch
applied, this just gives me a prompt I can't type at:

  ./grub-mkrescue --modules='uhci usb_keyboard' --pkglibdir=. --grub-mkimage=./grub-mkimage ../t/disk
  qemu -boot d -cdrom ../t/disk -usb -usbdevice keyboard

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


