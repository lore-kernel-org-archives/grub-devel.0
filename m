Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fg5N3-0007aT-QX
	for mharc-grub-devel@gnu.org; Thu, 19 Jul 2018 05:37:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55328)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1fg5Mz-0007aL-3g
	for grub-devel@gnu.org; Thu, 19 Jul 2018 05:37:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1fg5Mv-0002MR-UI
	for grub-devel@gnu.org; Thu, 19 Jul 2018 05:37:09 -0400
Received: from smtp2.provo.novell.com ([137.65.250.81]:51537)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1fg5Mv-0002MB-O3
	for grub-devel@gnu.org; Thu, 19 Jul 2018 05:37:05 -0400
Received: from mazu (prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by smtp2.provo.novell.com with ESMTP (TLS encrypted);
	Thu, 19 Jul 2018 03:36:58 -0600
Date: Thu, 19 Jul 2018 17:36:54 +0800
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [PATCH] ieee1275/ofnet.c: Fix uninitialized ipv4 field
Message-ID: <20180719093654.iv73c6kqk467fsn2@mazu>
Mail-Followup-To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170421 (1.8.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 137.65.250.81
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 19 Jul 2018 09:37:10 -0000

The ipv4 address field is not initialized to zero that would make the
subsequent check to become false positive. The outcome is broken network
interface being created with garbage value which may potentially break network
connectivity.

This patch fixes the problem by initializing them to zero as needed by
subsequent checks.
---
 grub-core/net/drivers/ieee1275/ofnet.c | 3 +++
 1 file changed, 3 insertions(+)

Index: grub-2.02/grub-core/net/drivers/ieee1275/ofnet.c
===================================================================
--- grub-2.02.orig/grub-core/net/drivers/ieee1275/ofnet.c
+++ grub-2.02/grub-core/net/drivers/ieee1275/ofnet.c
@@ -160,6 +160,9 @@ grub_ieee1275_parse_bootpath (const char
   grub_uint32_t vlantag = 0;
 
   hw_addr.type = GRUB_NET_LINK_LEVEL_PROTOCOL_ETHERNET;
+  client_addr.ipv4 = 0;
+  gateway_addr.ipv4 = 0;
+  subnet_mask.ipv4 = 0;
 
   args = bootpath + grub_strlen (devpath) + 1;
   do

