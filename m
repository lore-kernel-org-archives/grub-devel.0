Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cy86U-0003iq-S7
	for mharc-grub-devel@gnu.org; Mon, 07 Feb 2005 07:34:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cy86N-0003gR-B2
	for grub-devel@gnu.org; Mon, 07 Feb 2005 07:34:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cy86I-0003cj-Qm
	for grub-devel@gnu.org; Mon, 07 Feb 2005 07:34:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cy86G-0003Vm-Fj
	for grub-devel@gnu.org; Mon, 07 Feb 2005 07:34:44 -0500
Received: from [213.165.64.20] (helo=mail.gmx.net)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Cy7if-0004kP-Kb
	for grub-devel@gnu.org; Mon, 07 Feb 2005 07:10:22 -0500
Received: (qmail invoked by alias); 07 Feb 2005 12:10:20 -0000
Received: from p3EE0E788.dip.t-dialin.net (EHLO pc1.trash.bin) (62.224.231.136)
	by mail.gmx.net (mp013) with SMTP; 07 Feb 2005 13:10:20 +0100
X-Authenticated: #19855039
Received: from pc8.trash.bin (pc8.trash.bin [192.168.4.8])
	by pc1.trash.bin (Postfix) with ESMTP id DEC104B99
	for <grub-devel@gnu.org>; Mon,  7 Feb 2005 13:10:11 +0100 (CET)
Received: by pc8.trash.bin (Postfix, from userid 500)
	id 9915A45804D; Mon,  7 Feb 2005 13:10:11 +0100 (CET)
Date: Mon, 7 Feb 2005 13:10:11 +0100
From: Marc-Jano Knopp <pub_ml_grub-devel@marc-jano.de>
To: grub-devel@gnu.org
Message-ID: <20050207121011.GC1380@mjk.myfqdn.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.1i
X-Y-GMX-Trusted: 0
Subject: [Suggestion] LILO-like direct menu item access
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
X-List-Received-Date: Mon, 07 Feb 2005 12:34:53 -0000

Hi all!

I'm only an end user, but didn't find another way to suggest something
for GRUB 2 except for this mailing list, so here we go:

There is one reason I do not employ GRUB everywhere: With LILO, you
can blindly select a specific menu item, which you cannot with GRUB
(at least with GRUB 0.92).

I can assign numbers or different letters to the LILO menu items and so
directly and blindly access them, independently from the current
selection bar position, not having to switch on a monitor (or even
actually have one attached). And at least a year ago or so, I could not
find anything in the GRUB documentation to make this work.

Now, while you're at it, could you add such a feature to GRUB 2?
Especially having letters to select menu items would be very helpful
(l = Linux, f = FreeBSD, n = NetBSD, d = DOS, ...).

Maybe this could be done by introducing a LILO-menu-mode acting
the way I described, with e.g. special escape- or control-key-
sequences to directly select LILO-menu- and GRUB-mode (ESC-g/l or
whatever), with the default mode being definable in /etc/grub.conf,
errrr, /boot/grub/menu.lst or whatever.

Oh, and... while this might be possible using some kind of script
(just read shortly about a pre-alpha scripting engine), a touch of
user-friendliness like a simple grub.conf entry like "key", e.g.

  title SuSE 7.3 (2.4.29)
  root (hd0,2)
  kernel /boot/vmlinuz root=/dev/sda1 vga=extended rootflags=data=journal
  key l

would be nice. :-)


Best regards

  Marc-Jano

P.S.: If this behavior is already possible with GRUB legacy, please let
      me know how!


