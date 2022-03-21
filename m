Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWBY0-0004XG-1n
	for mharc-grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:45 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47058)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXt-0004TD-L3
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:37 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:30280)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXq-0002DX-Sl
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:37 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22L6KVRb027768
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references; s=corp-2021-07-09;
 bh=+w9BxuqiG99ZrptrMju0BWJH7MHM+JVlKBS7wtinKiw=;
 b=AFYrkbMLTfQqaF0sVwM32NDtvIrrefLQFmRVJuWR+9NuLNgLWtYW6hKIR7M0oCSBIkkM
 4nEVTJaVVvKymH0KTSuLcyTC4vl/MguHdocgYOvyOElU5HDz1vEleYLtG6Si77C/gTnb
 tn1Pb/+IbM6Nt/xFU6fHDry14Ln+5VqoHZrpzcwY3gId/fm7abafBDN76URk0d5i8LGw
 jkJHvi1I4NrzeFdC5zyGYvpflDSFvKt7Rylm1Rnajx2HD7GJ0AzJ2gCci7jqbmybJqos
 KG18TB2haN9DOmcxM8HD9o+9dVAYrubFNP9xvPANZsdEzlWF2719CCC2j+AUjumaEXIC tw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ew5y1t87m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:32 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22L6JELU155741
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:31 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by userp3020.oracle.com with ESMTP id 3exawgfkvd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:31 +0000
Received: from userp3020.oracle.com (userp3020.oracle.com [127.0.0.1])
 by pps.reinject (8.16.0.36/8.16.0.36) with SMTP id 22L6TVno169139
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:31 GMT
Received: from localhost (dhcp-10-152-14-18.usdhcp.oraclecorp.com
 [10.152.14.18]) by userp3020.oracle.com with ESMTP id 3exawgfkva-1;
 Mon, 21 Mar 2022 06:29:31 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH v2 3/7] grub-core/net/arp.c: Fix uninitialized scalar variable
Date: Mon, 21 Mar 2022 02:28:58 -0400
Message-Id: <1647844142-20619-4-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
In-Reply-To: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
References: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
X-Proofpoint-GUID: dkigBH8-WL1fct10p1WDz0YprPGNtKOh
X-Proofpoint-ORIG-GUID: dkigBH8-WL1fct10p1WDz0YprPGNtKOh
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 21 Mar 2022 06:29:38 -0000

In the function grub_net_arp_receive(), grub_net_network_level_address_t
sender_addr and target_addr are being called but aren't being initialized. In
both of these structs, each member is being set to a value except for
grub_dns_option_t option. This results in this member being filled with junk
data from the stack. To prevent this, we can set the option member in both
structs to 0.

Fixes: CID 375030

Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
---
 grub-core/net/arp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/net/arp.c b/grub-core/net/arp.c
index 54306e3b1..1d367436c 100644
--- a/grub-core/net/arp.c
+++ b/grub-core/net/arp.c
@@ -128,6 +128,8 @@ grub_net_arp_receive (struct grub_net_buff *nb, struct grub_net_card *card,
   target_addr.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
   sender_addr.ipv4 = arp_packet->sender_ip;
   target_addr.ipv4 = arp_packet->recv_ip;
+  sender_addr.option = 0;
+  target_addr.option = 0;
   if (arp_packet->sender_ip == pending_req)
     have_pending = 1;
 
-- 
2.27.0


