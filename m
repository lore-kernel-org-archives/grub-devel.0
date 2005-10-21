Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ET2iT-0007WZ-3Y
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2005 15:38:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ET2iQ-0007WF-N2
	for grub-devel@gnu.org; Fri, 21 Oct 2005 15:38:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ET2i2-0007SX-TO
	for grub-devel@gnu.org; Fri, 21 Oct 2005 15:38:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ET2i2-0007SQ-EC
	for grub-devel@gnu.org; Fri, 21 Oct 2005 15:37:46 -0400
Received: from [82.170.12.182] (helo=compaq.thuisdomein)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ET2i0-0003nj-IM
	for grub-devel@gnu.org; Fri, 21 Oct 2005 15:37:45 -0400
Received: from compaq.thuisdomein (compaq.thuisdomein [127.0.0.1])
	by compaq.thuisdomein (8.13.4/8.13.4) with ESMTP id j9LJcEEu003035
	for <grub-devel@gnu.org>; Fri, 21 Oct 2005 21:38:14 +0200
Received: (from peb@localhost)
	by compaq.thuisdomein (8.13.4/8.13.4/Submit) id j9LJcE9Z003034
	for grub-devel@gnu.org; Fri, 21 Oct 2005 21:38:14 +0200
X-Authentication-Warning: compaq.thuisdomein: peb set sender to
	pebolle@tiscali.nl using -f
From: Paul Bolle <pebolle@tiscali.nl>
To: grub-devel@gnu.org
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
Date: Fri, 21 Oct 2005 21:38:14 +0200
Message-Id: <1129923494.2588.21.camel@compaq.thuisdomein>
Mime-Version: 1.0
X-Mailer: Evolution 2.2.3 (2.2.3-2.fc4) 
Subject: grub-setup: --no-boot option?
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
X-List-Received-Date: Fri, 21 Oct 2005 19:38:11 -0000

0) I've been playing with GRUB 1.91. Not wanting to risk my MBR I put
GRUB 1.91 into the boot sector of a partition (hd0,2 actually).

1) Both these commands (entered at the GRUB 0.95 command line) will get
me the GRUB 1.91 prompt :
 - kernel (hd0,2)/boot/grub/core.img
   boot
 - chainload (hd0,2)+1
   boot

Am I correct in thinking these commands are essentially the same now?
GRUB2 seems to launch identically with both commands. Or are there side
effects I have overlooked?

2) If there are no (serious) side effects, would it be an idea to add an
"--no-boot" option to grub-setup? This option should then ensure that no
boot sectors will be changed so the only the effect of grub-setup would
be some (small but important) changes to a (specified or default)
core.img. This should make it somewhat safer to try GRUB2 (as MBR and
boot sectors will be left unchanged) without risking your current setup,
shouldn't it?

Regards,


Paul Bolle


