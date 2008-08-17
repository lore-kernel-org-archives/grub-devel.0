Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUnT0-0007YG-0R
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 14:59:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUnSy-0007XN-My
	for grub-devel@gnu.org; Sun, 17 Aug 2008 14:59:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUnSw-0007VW-CJ
	for grub-devel@gnu.org; Sun, 17 Aug 2008 14:59:03 -0400
Received: from [199.232.76.173] (port=41074 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUnSw-0007VQ-7r
	for grub-devel@gnu.org; Sun, 17 Aug 2008 14:59:02 -0400
Received: from smtp-vbr13.xs4all.nl ([194.109.24.33]:4904)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KUnSv-00054h-OD
	for grub-devel@gnu.org; Sun, 17 Aug 2008 14:59:01 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr13.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7HIwxTU070484
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 20:59:00 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB <grub-devel@gnu.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 17 Aug 2008 21:03:07 +0200
Message-ID: <87y72vzcpg.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: USB Support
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
X-List-Received-Date: Sun, 17 Aug 2008 18:59:05 -0000

Hi,

Lately I have been working on USB support for GRUB 2.  It's not
completely ready yet.  The code was only tested on QEMu and supports
UHCI, OHCI, USB Mass Storage and HID.  Most likely it will not
immediately work on real hardware.  But please test and report if you
want to be sure ;-)

You can download a tarball of GRUB 2 with USB included or a patch
here:

http://mgerards.net/grub/

You can read more about this here:

http://grub.enbug.org/USBSupport

Stuff I will yet have to do:

- Implement EHCI support
- Cleanup
- Improve error handling
- Test on real hardware :-)
- Make it possible to add and remove devices on the fly

--
Marco



