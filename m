Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RBc80-0004kP-Tx
	for mharc-grub-devel@gnu.org; Wed, 05 Oct 2011 20:48:00 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58619)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel@SynchroDesign.COM>) id 1RBc7w-0004hC-Jz
	for grub-devel@gnu.org; Wed, 05 Oct 2011 20:47:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel@SynchroDesign.COM>) id 1RBc7v-0007A0-Qs
	for grub-devel@gnu.org; Wed, 05 Oct 2011 20:47:56 -0400
Received: from bebita.swaddleez.com ([198.144.208.177]:42347
	helo=bicho.SynchroDesign.COM) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel@SynchroDesign.COM>) id 1RBc7v-00079u-BD
	for grub-devel@gnu.org; Wed, 05 Oct 2011 20:47:55 -0400
Received: from bicho.SynchroDesign.COM (bicho [127.0.0.1])
	by bicho.SynchroDesign.COM (8.14.1/8.13.8) with ESMTP id p960lmAW020090;
	Wed, 5 Oct 2011 17:47:49 -0700
Received: (from daniel@localhost)
	by bicho.SynchroDesign.COM (8.14.1/8.14.1/Submit) id p960lmEn020089;
	Wed, 5 Oct 2011 17:47:48 -0700
X-Authentication-Warning: bicho.SynchroDesign.COM: daniel set sender to
	daniel@SynchroDesign.COM using -f
Subject: problem with SIL3114 sata card
From: Daniel Senderowicz <daniel@SynchroDesign.COM>
To: grub-devel@gnu.org
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
Date: Wed, 05 Oct 2011 17:47:48 -0700
Message-Id: <1317862068.791.115.camel@bicho>
Mime-Version: 1.0
X-Mailer: Evolution 2.8.3 (2.8.3-2.fc6) 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 198.144.208.177
Cc: daniel@bicho.SynchroDesign.COM
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 06 Oct 2011 00:47:58 -0000

Hi,

I just installed ubuntu 11.04 on a Dell Dimension 8200 that has a 80G
sata disk with a pci sata card. The installation went fine, but when I
rebooted I got something like "error: file not found" and the grub
rescue prompt. Is this problem related to the SIL 3114 sata card?

Thanks,

Daniel

