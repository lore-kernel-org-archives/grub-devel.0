Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWBY5-0004Yu-1Z
	for mharc-grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:51 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47060)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXu-0004TE-0i
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:38 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:32474)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXr-0002L1-5Z
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:37 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22L6K5e3017476
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references; s=corp-2021-07-09;
 bh=6rcLvG9uWVa5sd8qf2XaOgNASm+oALZmAx26AF3py1k=;
 b=AX0TwaR9NP9Fv9DgPaa7BVwLJPR/Xfph6FZ6vQMVGz/kEtZ04t3INm3Jq8D+a6p/wkAC
 BpTm/EWGfDpJA94hR8+kkjOwIGB/a5FOPkQopMFd85j4pzbK1NhF/0PWCGopVsFEILDf
 ePrE/Q0LGvXiLGzSdTcUtF1tC5xWK7SJXpcZBsmVOfbdd46Wl0WQwILzIDhjrVbUVncT
 aJN1CByT5oM/acABvP0K1JaOBmpd3IkL26nL+k17+7eSBxAAOgTx3ByuCmBw4xJJLHiL
 sLw1pOjBI+b/4xnxg1kl00gJevRJR7ip2NCB/21CTRCNcR9F/ymLkcgs7h4EtJ2DDxbq RA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ew5kcj87a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:34 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 22L6FZ2J006011
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:33 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3ew5m10dm4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:33 +0000
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.16.0.36/8.16.0.36) with SMTP id 22L6TWN0036786
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:32 GMT
Received: from localhost (dhcp-10-152-14-18.usdhcp.oraclecorp.com
 [10.152.14.18])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3ew5m10dkv-1; Mon, 21 Mar 2022 06:29:32 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH v2 5/7] grub-core/net/net.c: Fix uninitialized scalar variable
Date: Mon, 21 Mar 2022 02:29:00 -0400
Message-Id: <1647844142-20619-6-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
In-Reply-To: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
References: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
X-Proofpoint-GUID: lWzFzy4A3gPgbnGnwQpzh3-RcR5GIS31
X-Proofpoint-ORIG-GUID: lWzFzy4A3gPgbnGnwQpzh3-RcR5GIS31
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

In the function grub_net_ipv6_get_link_local(), grub_net_network_level_address_t
addr is called but isn't being initialized. This results in the member
grub_dns_option_t option being filled with junk data from the stack. We can
prevent this by setting the option member in addr to 0.

Fixes: CID 375033

Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
---
 grub-core/net/net.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 4d3eb5c1a..b6eb1f951 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -292,6 +292,7 @@ grub_net_ipv6_get_link_local (struct grub_net_card *card,
   addr.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
   addr.ipv6[0] = grub_cpu_to_be64_compile_time (0xfe80ULL << 48);
   addr.ipv6[1] = grub_net_ipv6_get_id (hwaddr);
+  addr.option = 0;
 
   FOR_NET_NETWORK_LEVEL_INTERFACES (inf)
   {
-- 
2.27.0


