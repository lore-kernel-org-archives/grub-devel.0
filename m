Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Som8E-0003rP-2g
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2012 21:54:22 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <anton@samba.org>) id 1Som8B-0003qq-9m
	for grub-devel@gnu.org; Tue, 10 Jul 2012 21:54:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <anton@samba.org>) id 1Som89-0004jt-NE
	for grub-devel@gnu.org; Tue, 10 Jul 2012 21:54:18 -0400
Received: from ozlabs.org ([203.10.76.45]:46387)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <anton@samba.org>) id 1Som89-0004jO-Bl
	for grub-devel@gnu.org; Tue, 10 Jul 2012 21:54:17 -0400
Received: from kryten (ppp121-44-147-25.lns20.syd7.internode.on.net
	[121.44.147.25])
	(using TLSv1.2 with cipher DHE-RSA-AES128-SHA (128/128 bits))
	(Client did not present a certificate)
	by ozlabs.org (Postfix) with ESMTPSA id C39AE2C0086
	for <grub-devel@gnu.org>; Wed, 11 Jul 2012 11:54:11 +1000 (EST)
Date: Wed, 11 Jul 2012 11:54:08 +1000
From: Anton Blanchard <anton@samba.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Build error due to missing vga_common.c
Message-ID: <20120711115408.39caf9bc@kryten>
X-Mailer: Claws Mail 3.8.0 (GTK+ 2.24.10; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 203.10.76.45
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
X-List-Received-Date: Wed, 11 Jul 2012 01:54:20 -0000


Hi,

It looks like we need to regenerate po/POTFILES.in. I see this
when building a fresh checkout on powerpc:

make[3]: Entering directory `/root/grub/po'
make[3]: *** No rule to make target `.././grub-core/term/i386/vga_common.c', needed by `grub.pot-update'.

Anton

