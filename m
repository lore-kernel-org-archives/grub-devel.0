Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lpv0O-0004pD-Fd
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 21:49:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lpv0L-0004o3-Sm
	for grub-devel@gnu.org; Fri, 03 Apr 2009 21:49:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lpv0H-0004nc-LD
	for grub-devel@gnu.org; Fri, 03 Apr 2009 21:49:05 -0400
Received: from [199.232.76.173] (port=47800 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lpv0H-0004nZ-H9
	for grub-devel@gnu.org; Fri, 03 Apr 2009 21:49:01 -0400
Received: from c60.cesmail.net ([216.154.195.49]:18465)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Lpv0H-00026r-0z
	for grub-devel@gnu.org; Fri, 03 Apr 2009 21:49:01 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 03 Apr 2009 21:49:00 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id C274334C6D
	for <grub-devel@gnu.org>; Fri,  3 Apr 2009 21:49:59 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Fri, 03 Apr 2009 21:48:58 -0400
Message-Id: <1238809738.30480.68.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: New linux loader doesn't like vga=1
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
X-List-Received-Date: Sat, 04 Apr 2009 01:49:06 -0000

Hello!

One of my test systems uses "vga=1" on the command line, which enables
80x50 text mode.  After updating GRUB, I don't have that option anymore.
I'm using text mode GRUB, and I would prefer not to be forced to use
gfxterm.

If I add vga=1 to the kernel command line, I get:

Unable to initialize requested video mode (vga=0x1)
error: Can't locate valid adapter for mode

If I use "vga=ask", I get:

error: You need to load the kernel first.

Totally unhelpful.  But if I even the entry to remove "vga=1" after
having tried to boot with it, I get the same message as with it!  I
believe grub_cmd_linux() should initialize the vid_mode variable every
time, whether "vga=" is found or not.

And if I try "vga=ask" and remove it, the system reboots.  No idea why.
I add those options at the end of the Linux command line.

In my opinion, GRUB should keep kernel options alone unless

1) GRUB knows exactly what is requested
2) GRUB can actually do something useful

In case of "vga=ask", GRUB doesn't know the option and it cannot help
because it's in the text mode.

-- 
Regards,
Pavel Roskin


