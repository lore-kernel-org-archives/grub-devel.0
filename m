Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YImQa-00057Y-I0
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 17:58:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35123)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1YImQU-000578-Pj
	for grub-devel@gnu.org; Tue, 03 Feb 2015 17:58:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1YImQQ-0001SR-5i
	for grub-devel@gnu.org; Tue, 03 Feb 2015 17:58:34 -0500
Received: from dgate20.ts.fujitsu.com ([80.70.172.51]:51556)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1YImQP-0001SI-R4
	for grub-devel@gnu.org; Tue, 03 Feb 2015 17:58:30 -0500
DomainKey-Signature: s=s1536a; d=ts.fujitsu.com; c=nofws; q=dns;
	h=X-SBRSScore:X-IronPort-AV:Received:X-IronPort-AV:
	Received:Received:Received:From:To:Cc:Subject:Date:
	Message-Id:X-Mailer;
	b=VKIx0XTfr5OwsXtNYY3z4Me53tEZYAr3j/0d+kHEYLS7JU7hAfQ4Cto3
	ObrTt/BKUK5USs0sCX1NI7xKN9OxNq/9euRCrwZraFCA2SXJpezFmBbMv
	PIQH9JGQPf+ppl6Sll01kS29/1uL7ldb1T5eGwmXNs6v7adUB132GpIaO
	bIIrgWpheEop9dUzSGbW3ImJf75AIAkk8GTGCfPKZJ7PnuYiDPj/JIt+K
	2REZ9Ac85Zh5sGWeZOcfsYFuMB+WG;
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=ts.fujitsu.com; i=@ts.fujitsu.com; q=dns/txt;
	s=s1536b; t=1423004308; x=1454540308;
	h=from:to:cc:subject:date:message-id;
	bh=619XyuuaE1zT4l93vvr/lo9YQ9kkI+kuzUjfUkSqiTw=;
	b=PjjYlCSFO62Oj6EqABx/i3Sfeok/ti/3+OEY+8NjqrCymR+epX65aJaM
	ENDm5QupYIOB8zxYSC4tNrpnVRHXdpNMbf4xftpUWjLU5uzflAMRHOMXP
	8NKM8I8irdQT+67I9EU7l0GPEqFdoOAk4FVlwwzFgcOCkwYQJ6+FjZmNf
	Ar7yifOgHwM53W3g0QNKua0KyGSO+Marx9ndeoQrnPPlpUjqiIKF1Rz/v
	cMtNfc8VshB3yzv0ifNCSkb6BwvvT;
X-SBRSScore: None
X-IronPort-AV: E=Sophos;i="5.09,515,1418079600"; d="scan'208";a="192437148"
Received: from unknown (HELO abgdate50u.abg.fsc.net) ([172.25.138.66])
	by dgate20u.abg.fsc.net with ESMTP; 03 Feb 2015 23:58:24 +0100
X-IronPort-AV: E=Sophos;i="5.09,515,1418079600"; d="scan'208";a="59442493"
Received: from pdbvpn071v.pdb.fsc.net (HELO pdbcooper.pdb.fsc.net)
	([172.26.156.71])
	by abgdate50u.abg.fsc.net with ESMTP; 03 Feb 2015 23:58:25 +0100
Received: from pdbcooper.pdb.fsc.net (localhost [127.0.0.1])
	by pdbcooper.pdb.fsc.net (8.14.8/8.14.8) with ESMTP id t13MwOB5013130; 
	Tue, 3 Feb 2015 23:58:24 +0100
Received: (from martin@localhost)
	by pdbcooper.pdb.fsc.net (8.14.8/8.14.8/Submit) id t13MwOgJ013129;
	Tue, 3 Feb 2015 23:58:24 +0100
From: Martin Wilck <martin.wilck@ts.fujitsu.com>
To: grub-devel@gnu.org
Subject: [PATCH] efinet: send_card_buffer: check for immediate TX completion
Date: Tue,  3 Feb 2015 23:58:18 +0100
Message-Id: <1423004298-13092-1-git-send-email-martin.wilck@ts.fujitsu.com>
X-Mailer: git-send-email 1.9.3
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 80.70.172.51
Cc: Martin Wilck <martin.wilck@ts.fujitsu.com>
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
X-List-Received-Date: Tue, 03 Feb 2015 22:58:39 -0000

We are seeing grub network errors ("couldn't send network packet")
with UEFI PXE over an Emulex CNA. Debugging turned out that the
TX code path was running in a timeout waiting for the "recycle
buffer" to be returned. Time had an influence on this effect:
the menu and all required modules loaded usually fine, but kernel
and initrd (after waiting a few seconds for user input) never did.
We also observed that adding a lot of debug messages to the code
and emitting them over the serial line would aggravate the problem
- the timeouts would now occur earlier in the boot sequence; often
the menu would't be displayed any more.

This made me think that some kind of timeout might have discarded our
"recycle buffers" in this card. Maybe the card would "forget"
the buffers after a while, or the get_status() method was called
by some timer interrupt or what not.

I tried this patch and it actually fixes the problem on this system.
The idea is to check for completion immediately after sending, thereby
avoiding the packet to be discarded.

Please review.
---
 grub-core/net/drivers/efi/efinet.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/efi/efinet.c
index 2b344d6..8a2b2b8 100644
--- a/grub-core/net/drivers/efi/efinet.c
+++ b/grub-core/net/drivers/efi/efinet.c
@@ -37,11 +37,12 @@ send_card_buffer (struct grub_net_card *dev,
   grub_efi_status_t st;
   grub_efi_simple_network_t *net = dev->efi_net;
   grub_uint64_t limit_time = grub_get_time_ms () + 4000;
+  void *txbuf;
 
   if (dev->txbusy)
     while (1)
       {
-	void *txbuf = NULL;
+	txbuf = NULL;
 	st = efi_call_3 (net->get_status, net, 0, &txbuf);
 	if (st != GRUB_EFI_SUCCESS)
 	  return grub_error (GRUB_ERR_IO,
@@ -74,7 +75,18 @@ send_card_buffer (struct grub_net_card *dev,
 		   dev->txbuf, NULL, NULL, NULL);
   if (st != GRUB_EFI_SUCCESS)
     return grub_error (GRUB_ERR_IO, N_("couldn't send network packet"));
-  dev->txbusy = 1;
+
+  /* 
+     The card may have sent out the packet immediately - set txbusy
+     to 0 in this case.
+     Cases were observed where checking txbuf at the next call
+     of send_card_buffer() is too late: 0 is returned in txbuf and
+     we run in the GRUB_ERR_TIMEOUT case above.
+     Perhaps a timeout in the FW has discarded the recycle buffer.
+   */
+  st = efi_call_3 (net->get_status, net, 0, &txbuf);
+  dev->txbusy = !(st == GRUB_EFI_SUCCESS && txbuf == dev->txbuf);
+
   return GRUB_ERR_NONE;
 }
 
-- 
1.9.3


