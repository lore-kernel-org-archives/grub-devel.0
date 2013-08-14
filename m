Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9bUr-00013Q-B2
	for mharc-grub-devel@gnu.org; Wed, 14 Aug 2013 09:52:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50934)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V9bUg-000115-28
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:52:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V9bUU-00014G-1W
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:52:09 -0400
Received: from e8.ny.us.ibm.com ([32.97.182.138]:54688)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1V9bUT-00012l-T9
	for grub-devel@gnu.org; Wed, 14 Aug 2013 09:51:57 -0400
Received: from /spool/local
	by e8.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Wed, 14 Aug 2013 14:51:54 +0100
Received: from d01dlp02.pok.ibm.com (9.56.250.167)
	by e8.ny.us.ibm.com (192.168.1.108) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Wed, 14 Aug 2013 14:51:52 +0100
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by d01dlp02.pok.ibm.com (Postfix) with ESMTP id 874886E803C
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 09:51:46 -0400 (EDT)
Received: from d01av01.pok.ibm.com (d01av01.pok.ibm.com [9.56.224.215])
	by d01relay02.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r7EDppSY172250
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 09:51:51 -0400
Received: from d01av01.pok.ibm.com (loopback [127.0.0.1])
	by d01av01.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r7EDppfJ005350
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 09:51:51 -0400
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av01.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r7EDppXf005343
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 09:51:51 -0400
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 205211600003; Wed, 14 Aug 2013 09:51:51 -0400 (EDT)
Received: from 9.8.8.244 ([9.8.8.244]) by imap.linux.ibm.com (Horde
	Framework) with HTTP; Wed, 14 Aug 2013 09:51:50 -0400
Date: Wed, 14 Aug 2013 09:51:50 -0400
Message-ID: <20130814095150.Horde.D6IPSJir309SC4t21xgyeAA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Get proper mac address when using qemu
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_UofakJir309SC4t21vMieAA"
MIME-Version: 1.0
X-TM-AS-MML: No
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13081413-0320-0000-0000-000000AB576D
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.138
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
X-List-Received-Date: Wed, 14 Aug 2013 13:52:20 -0000

This message is in MIME format.

--=_UofakJir309SC4t21vMieAA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

This patch fixes an issue when net booting GRUB with QEMU. It was made  
by Avik Sil, a colleague from IBM.

QEMU uses the local-mac-address property to store the mac address but  
it uses a 64bit property for it. This patch makes a proper treatment.

To illustrate, this is the property from our tests:

0 > dev /vdevice/l-lan@71000002   ok
0 > .properties
...
local-mac-address                00005254  00123456
...

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group

--=_UofakJir309SC4t21vMieAA
Content-Type: text/x-patch; charset=us-ascii;
 name=grub_get_proper_mac_address.patch
Content-Disposition: attachment; filename=grub_get_proper_mac_address.patch;
 size=1439

=== modified file 'ChangeLog'
--- ChangeLog	2013-08-14 09:10:09 +0000
+++ ChangeLog	2013-08-14 13:35:34 +0000
@@ -1,3 +1,8 @@
+2013-08-14 Avik Sil <aviksil@in.ibm.com>
+
+	* grub-core/net/drivers/ieee1275/ofnet.c: Get proper mac address when
+	using qemu.
+
 2013-08-14  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* include/grub/i386/pc/biosdisk.h (grub_biosdisk_drp): Fix device_path

=== modified file 'grub-core/net/drivers/ieee1275/ofnet.c'
--- grub-core/net/drivers/ieee1275/ofnet.c	2013-04-13 18:12:11 +0000
+++ grub-core/net/drivers/ieee1275/ofnet.c	2013-08-14 13:30:17 +0000
@@ -202,6 +202,8 @@
   struct grub_net_card *card;
   grub_ieee1275_phandle_t devhandle;
   grub_net_link_level_address_t lla;
+  grub_ssize_t prop_size;
+  grub_uint8_t prop_array[8], *pprop;
   char *shortname;
 
   if (grub_strcmp (alias->type, "network") != 0)
@@ -235,16 +237,20 @@
       card->mtu = t;
   }
 
+  pprop = &prop_array[0];
   if (grub_ieee1275_get_property (devhandle, "mac-address",
 				  &(lla.mac), 6, 0)
       && grub_ieee1275_get_property (devhandle, "local-mac-address",
-				     &(lla.mac), 6, 0))
+				     pprop, 8, &prop_size))
     {
       grub_error (GRUB_ERR_IO, "Couldn't retrieve mac address.");
       grub_print_error ();
       return 0;
     }
 
+  if (prop_size == 8) {
+    grub_memcpy(&lla.mac, &prop_array[2], 6);
+  }
   lla.type = GRUB_NET_LINK_LEVEL_PROTOCOL_ETHERNET;
   card->default_address = lla;
 


--=_UofakJir309SC4t21vMieAA--


