Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zx0MV-00070X-M2
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2015 17:28:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50066)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jbacik@devbig041.ash4.facebook.com>)
	id 1Zx0MO-0006y2-Nw
	for grub-devel@gnu.org; Thu, 12 Nov 2015 17:28:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jbacik@devbig041.ash4.facebook.com>)
	id 1Zx0MJ-0007x7-JS
	for grub-devel@gnu.org; Thu, 12 Nov 2015 17:28:52 -0500
Received: from 66-220-144-178.intmgw.facebook.com ([66.220.144.178]:16488
	helo=mx-out.facebook.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jbacik@devbig041.ash4.facebook.com>)
	id 1Zx0MJ-0007x2-9r
	for grub-devel@gnu.org; Thu, 12 Nov 2015 17:28:47 -0500
Received: from facebook.com (2401:db00:2040:5012:face:0:9:0)
	by mx-out.facebook.com (10.103.99.97) with ESMTP
	id c911a936898911e581330002c9931860-89bee230 for <grub-devel@gnu.org>; 
	Thu, 12 Nov 2015 14:07:38 -0800
Received: by devbig041.ash4.facebook.com (Postfix, from userid 8730)
	id 1094845423E3; Thu, 12 Nov 2015 14:07:38 -0800 (PST)
From: Josef Bacik <jbacik@fb.com>
To: kernel-team@fb.com,
	grub-devel@gnu.org
Subject: [PATCH] efinet: check for broken firmware
Date: Thu, 12 Nov 2015 14:07:36 -0800
Message-Id: <1447366056-3328165-1-git-send-email-jbacik@fb.com>
X-Mailer: git-send-email 1.8.1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 66.220.144.178
Cc: Josef Bacik <jbacik@fb.com>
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
X-List-Received-Date: Thu, 12 Nov 2015 22:28:58 -0000

The firmware bug I've been tracking down has been too extensive to work around
effectively.  Basically once we switch to EXCLUSIVE everything is completely
horked.  I can add a multicast filter but it's timing sensitive, so it has to be
done at least 10 seconds after initialization for it to take place, and we have
to continue to enable PROMISCUOUS_MULTICAST because otherwise we no longer get
unicast traffic.  I discovered however that if we do not make the EXCLUSIVE
switch over everything works fine.  So instead add a function that checks for
this broken firmware and uses GET_PROTOCOL instead of EXCLUSIVE.  This also
keeps the original protocol we use when scanning the cards and leaves the
initialization stuff for ->open.  Thanks,

Signed-off-by: Josef Bacik <jbacik@fb.com>
---
 grub-core/net/drivers/efi/efinet.c | 99 ++++++++++++++++++--------------------
 1 file changed, 46 insertions(+), 53 deletions(-)

diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/efi/efinet.c
index c8f80a1..5a207fd 100644
--- a/grub-core/net/drivers/efi/efinet.c
+++ b/grub-core/net/drivers/efi/efinet.c
@@ -156,59 +156,40 @@ get_card_packet (struct grub_net_card *dev)
 static grub_err_t
 open_card (struct grub_net_card *dev)
 {
-  grub_efi_simple_network_t *net;
+  grub_efi_simple_network_t *net = dev->efi_net;
 
-  /* Try to reopen SNP exlusively to close any active MNP protocol instance
-     that may compete for packet polling
-   */
-  net = grub_efi_open_protocol (dev->efi_handle, &net_io_guid,
-				GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE);
-  if (net)
+  if (net->mode->state == GRUB_EFI_NETWORK_STOPPED)
+    return grub_error (GRUB_ERR_NET_NO_CARD, "%s: card stopped",
+		       dev->name);
+
+  if (net->mode->state == GRUB_EFI_NETWORK_STARTED
+      && efi_call_3 (net->initialize, net, 0, 0) != GRUB_EFI_SUCCESS)
+	  return grub_error (GRUB_ERR_NET_NO_CARD, "%s: net initialize failed",
+			     dev->name);
+
+  /* Enable hardware receive filters if driver declares support for it.
+     We need unicast and broadcast and additionaly all nodes and
+     solicited multicast for IPv6. Solicited multicast is per-IPv6
+     address and we currently do not have API to do it so simply
+     try to enable receive of all multicast packets or evertyhing in
+     the worst case (i386 PXE driver always enables promiscuous too).
+
+     This does trust firmware to do what it claims to do.
+    */
+  if (net->mode->receive_filter_mask)
     {
-      if (net->mode->state == GRUB_EFI_NETWORK_STOPPED
-	  && efi_call_1 (net->start, net) != GRUB_EFI_SUCCESS)
-	return grub_error (GRUB_ERR_NET_NO_CARD, "%s: net start failed",
-			   dev->name);
-
-      if (net->mode->state == GRUB_EFI_NETWORK_STOPPED)
-	return grub_error (GRUB_ERR_NET_NO_CARD, "%s: card stopped",
-			   dev->name);
-
-      if (net->mode->state == GRUB_EFI_NETWORK_STARTED
-	  && efi_call_3 (net->initialize, net, 0, 0) != GRUB_EFI_SUCCESS)
-	return grub_error (GRUB_ERR_NET_NO_CARD, "%s: net initialize failed",
-			   dev->name);
-
-      /* Enable hardware receive filters if driver declares support for it.
-	 We need unicast and broadcast and additionaly all nodes and
-	 solicited multicast for IPv6. Solicited multicast is per-IPv6
-	 address and we currently do not have API to do it so simply
-	 try to enable receive of all multicast packets or evertyhing in
-	 the worst case (i386 PXE driver always enables promiscuous too).
-
-	 This does trust firmware to do what it claims to do.
-       */
-      if (net->mode->receive_filter_mask)
-	{
-	  grub_uint32_t filters = GRUB_EFI_SIMPLE_NETWORK_RECEIVE_UNICAST   |
-				  GRUB_EFI_SIMPLE_NETWORK_RECEIVE_BROADCAST |
-				  GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST;
-
-	  filters &= net->mode->receive_filter_mask;
-	  if (!(filters & GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST))
-	    filters |= (net->mode->receive_filter_mask &
-			GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS);
+      grub_uint32_t filters = GRUB_EFI_SIMPLE_NETWORK_RECEIVE_UNICAST   |
+	      GRUB_EFI_SIMPLE_NETWORK_RECEIVE_BROADCAST |
+	      GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST;
 
-	  efi_call_6 (net->receive_filters, net, filters, 0, 0, 0, NULL);
-	}
+      filters &= net->mode->receive_filter_mask;
+      if (!(filters & GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS_MULTICAST))
+	filters |= (net->mode->receive_filter_mask &
+		    GRUB_EFI_SIMPLE_NETWORK_RECEIVE_PROMISCUOUS);
 
-      efi_call_4 (grub_efi_system_table->boot_services->close_protocol,
-		  dev->efi_net, &net_io_guid,
-		  grub_efi_image_handle, dev->efi_handle);
-      dev->efi_net = net;
+      efi_call_6 (net->receive_filters, net, filters, 0, 0, 0, NULL);
     }
 
-  /* If it failed we just try to run as best as we can */
   return GRUB_ERR_NONE;
 }
 
@@ -278,12 +259,26 @@ grub_efinet_is_mac_device (struct grub_net_card *card)
   return 0;
 }
 
+static grub_efi_uint32_t
+grub_snp_attributes (void)
+{
+  /* Some firmware will completely screw up the transition to exclusive SNP,
+     doing things like not honoring receive filters or taking multiple seconds
+     to make the switch over.  So don't bother using exclusive in this case.
+   */
+  if (!grub_memcmp(grub_efi_system_table->firmware_vendor, "A", 1) &&
+      grub_efi_system_table->firmware_revision == (grub_efi_uint32_t)262798)
+    return GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL;
+  return GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE;
+}
+
 static void
 grub_efinet_findcards (void)
 {
   grub_efi_uintn_t num_handles;
   grub_efi_handle_t *handles;
   grub_efi_handle_t *handle;
+  grub_efi_uint32_t attributes;
   int i = 0;
 
   /* Find handles which support the disk io interface.  */
@@ -291,6 +286,9 @@ grub_efinet_findcards (void)
 				    0, &num_handles);
   if (! handles)
     return;
+
+  attributes = grub_snp_attributes();
+
   for (handle = handles; num_handles--; handle++)
     {
       grub_efi_simple_network_t *net;
@@ -319,8 +317,7 @@ grub_efinet_findcards (void)
 	  && GRUB_EFI_DEVICE_PATH_SUBTYPE (parent) == GRUB_EFI_MAC_ADDRESS_DEVICE_PATH_SUBTYPE)
 	continue;
 
-      net = grub_efi_open_protocol (*handle, &net_io_guid,
-				    GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
+      net = grub_efi_open_protocol (*handle, &net_io_guid, attributes);
       if (! net)
 	/* This should not happen... Why?  */
 	continue;
@@ -332,10 +329,6 @@ grub_efinet_findcards (void)
       if (net->mode->state == GRUB_EFI_NETWORK_STOPPED)
 	continue;
 
-      if (net->mode->state == GRUB_EFI_NETWORK_STARTED
-	  && efi_call_3 (net->initialize, net, 0, 0) != GRUB_EFI_SUCCESS)
-	continue;
-
       card = grub_zalloc (sizeof (struct grub_net_card));
       if (!card)
 	{
-- 
1.8.1


