Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xor1y-0005yM-MM
	for mharc-grub-devel@gnu.org; Thu, 13 Nov 2014 04:49:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34678)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Xor1n-0005ww-LX
	for grub-devel@gnu.org; Thu, 13 Nov 2014 04:49:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Xor1e-0003ZA-Dx
	for grub-devel@gnu.org; Thu, 13 Nov 2014 04:49:23 -0500
Received: from mail-ob0-x234.google.com ([2607:f8b0:4003:c01::234]:39864)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Xor1e-0003Z2-7D
	for grub-devel@gnu.org; Thu, 13 Nov 2014 04:49:14 -0500
Received: by mail-ob0-f180.google.com with SMTP id gq1so585061obb.11
	for <grub-devel@gnu.org>; Thu, 13 Nov 2014 01:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:from:to:subject:date:message-id;
	bh=iiKqfEFj91pNTVeVU9eQK0CXOx/LSM3eOiQe3iBK7sg=;
	b=jtUfSAAbJxvTjHLXZeHw0yxRD/HLkgNJe3IZ/hzsGix7VSzeBpFYgfY+mw8ahBry02
	v46M6BbnY6rfxY8xkJw/G9u5RavxrncWGcexGJRgb5tLTMPdYXc2rWkTIybV4456DJkn
	8l02EEyenWO7OQgJAjp2di19U2nBWMf609m/X2vKANIebpxKqBZRIrgkxWEr6Fp1yz7f
	GhXVtr/AI8Gk92Dv63PeHDu12V1OSaZcm9x6blOfgfLUIeIeg/igq7i/kzl4nvTIwf0+
	KtHmGQSjoo2CKBgZEAhZBQXgh96S5LtgE26tC1Xt9PtUxuHe6vBAoleeh9CHB74EkEv3
	Oy2Q==
X-Received: by 10.182.4.10 with SMTP id g10mr1135316obg.35.1415872153364;
	Thu, 13 Nov 2014 01:49:13 -0800 (PST)
Received: from localhost.localdomain ([130.57.30.250])
	by mx.google.com with ESMTPSA id
	d185sm1982560oih.25.2014.11.13.01.49.11 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 13 Nov 2014 01:49:12 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [PATCH] send router solicitation for ipv6 address autoconf
Date: Thu, 13 Nov 2014 17:42:23 +0800
Message-Id: <1415871743-17879-1-git-send-email-mchang@suse.com>
X-Mailer: git-send-email 1.7.3.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::234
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
X-List-Received-Date: Thu, 13 Nov 2014 09:49:32 -0000

Many routers have long router advertisment interval configured by
default. The Neighbor Discovery protocol (RFC4861) has defined default
MaxRtrAdvInterval value as 600 seconds and
MinRtrAdvInterval as 0.33*MaxRtrAdvInterval. This makes
net_ipv6_autoconf fails more often than not as currently it passively
listens the RA message to perfom address autoconfiguration.

This patch tries to send router solicitation to overcome the problem of
long RA interval.
---
 grub-core/net/icmp6.c |   81 +++++++++++++++++++++++++++++++++++++++++++++++++
 grub-core/net/net.c   |    4 ++-
 include/grub/net/ip.h |    2 +
 3 files changed, 86 insertions(+), 1 deletions(-)

diff --git a/grub-core/net/icmp6.c b/grub-core/net/icmp6.c
index 796d549..87b264f 100644
--- a/grub-core/net/icmp6.c
+++ b/grub-core/net/icmp6.c
@@ -72,6 +72,11 @@ struct neighbour_advertise
   grub_uint64_t target[2];
 } GRUB_PACKED;
 
+struct router_solicit
+{
+  grub_uint32_t reserved;
+} GRUB_PACKED;
+
 enum
   {
     FLAG_SLAAC = 0x40
@@ -81,6 +86,7 @@ enum
   {
     ICMP6_ECHO = 128,
     ICMP6_ECHO_REPLY = 129,
+    ICMP6_ROUTER_SOLICIT = 133,
     ICMP6_ROUTER_ADVERTISE = 134,
     ICMP6_NEIGHBOUR_SOLICIT = 135,
     ICMP6_NEIGHBOUR_ADVERTISE = 136,
@@ -533,3 +539,78 @@ grub_net_icmp6_send_request (struct grub_net_network_level_interface *inf,
   grub_netbuff_free (nb);
   return err;
 }
+
+grub_err_t
+grub_net_icmp6_send_router_solicit (struct grub_net_network_level_interface *inf)
+{
+  struct grub_net_buff *nb;
+  grub_err_t err = GRUB_ERR_NONE;
+  grub_net_network_level_address_t multicast;
+  grub_net_link_level_address_t ll_multicast;
+  struct option_header *ohdr;
+  struct router_solicit *sol;
+  struct icmp_header *icmphr;
+
+  multicast.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
+  multicast.ipv6[0] = grub_be_to_cpu64_compile_time (0xff02ULL << 48);
+  multicast.ipv6[1] = grub_be_to_cpu64_compile_time (0x02ULL);
+
+  err = grub_net_link_layer_resolve (inf, &multicast, &ll_multicast);
+  if (err)
+    return err;
+
+  nb = grub_netbuff_alloc (sizeof (struct router_solicit)
+			   + sizeof (struct option_header)
+			   + 6
+			   + sizeof (struct icmp_header)
+			   + GRUB_NET_OUR_IPV6_HEADER_SIZE
+			   + GRUB_NET_MAX_LINK_HEADER_SIZE);
+  if (!nb)
+    return grub_errno;
+  err = grub_netbuff_reserve (nb,
+			      sizeof (struct router_solicit)
+			      + sizeof (struct option_header)
+			      + 6
+			      + sizeof (struct icmp_header)
+			      + GRUB_NET_OUR_IPV6_HEADER_SIZE
+			      + GRUB_NET_MAX_LINK_HEADER_SIZE);
+
+  err = grub_netbuff_push (nb, 6);
+  if (err)
+    goto fail;
+
+  grub_memcpy (nb->data, inf->hwaddress.mac, 6);
+
+  err = grub_netbuff_push (nb, sizeof (*ohdr));
+  if (err)
+    goto fail;
+
+  ohdr = (struct option_header *) nb->data;
+  ohdr->type = OPTION_SOURCE_LINK_LAYER_ADDRESS;
+  ohdr->len = 1;
+
+  err = grub_netbuff_push (nb, sizeof (*sol));  
+  if (err)
+    goto fail;
+
+  sol = (struct router_solicit *) nb->data;
+  sol->reserved = 0;
+
+  err = grub_netbuff_push (nb, sizeof (*icmphr));
+  if (err)
+    goto fail;
+
+  icmphr = (struct icmp_header *) nb->data;
+  icmphr->type = ICMP6_ROUTER_SOLICIT;
+  icmphr->code = 0;
+  icmphr->checksum = 0;
+  icmphr->checksum = grub_net_ip_transport_checksum (nb,
+						     GRUB_NET_IP_ICMPV6,
+						     &inf->address,
+						     &multicast);
+  err = grub_net_send_ip_packet (inf, &multicast, &ll_multicast, nb,
+				 GRUB_NET_IP_ICMPV6);
+ fail:
+  grub_netbuff_free (nb);
+  return err;
+}
diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 82af3a0..21a4e94 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -380,12 +380,14 @@ grub_cmd_ipv6_autoconf (struct grub_command *cmd __attribute__ ((unused)),
 
   for (interval = 200; interval < 10000; interval *= 2)
     {
-      /* FIXME: send router solicitation.  */
       int done = 1;
       for (j = 0; j < ncards; j++)
 	{
 	  if (slaacs[j]->slaac_counter)
 	    continue;
+	  err = grub_net_icmp6_send_router_solicit (ifaces[j]);
+	  if (err)
+	    err = GRUB_ERR_NONE;
 	  done = 0;
 	}
       if (done)
diff --git a/include/grub/net/ip.h b/include/grub/net/ip.h
index 7a8e614..dcceaa5 100644
--- a/include/grub/net/ip.h
+++ b/include/grub/net/ip.h
@@ -92,4 +92,6 @@ grub_err_t
 grub_net_icmp6_send_request (struct grub_net_network_level_interface *inf,
 			     const grub_net_network_level_address_t *proto_addr);
 
+grub_err_t
+grub_net_icmp6_send_router_solicit (struct grub_net_network_level_interface *inf);
 #endif 
-- 
1.7.3.4


