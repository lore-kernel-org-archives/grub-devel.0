Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWBYE-0004ao-4q
	for mharc-grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:59 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47084)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXu-0004UH-U8
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:39 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:34026)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXs-0002Qi-O6
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:38 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22KJNiRI019422
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references; s=corp-2021-07-09;
 bh=AgBVKANn3+6Mg6GstaTQwNXwqmNHcmlwL3JtFxnAMSs=;
 b=Gqf/miIKvgXsNTd1Tne7ZfYgQ3JJUOB96rtrpwV99khz3OuXdkzufPN8TZcLzLuATFDO
 HjJhNlGbtA/STaKxvmU51jr6SyFf2J4ar1mwXWIlSYqh6D8fa/3mXD7IdJCerK3Ntn87
 lva9lUIHsVy2D/FaUMTyREsVteOFDhFGZWV4Vivpm3BLo1Lgu8JZrkZ7jucpZlWMumIv
 BQS0JE96FE7yOEfUdzeDxM3CZTH1IE+ACpfp6ZhLvxgAaqXnHolIPIoYqGfdI5P2gviE
 9T4bpCcDqcnl+GdWnsh+vX0iHrlYLglF0SYoMzqltdvdjNgOa3LIZg3lbkiQl1BHRbuU 4Q== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ew6ss26wt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:35 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 22L6Gmov012642
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:34 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3ew5m0spa2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:34 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.16.0.36/8.16.0.36) with SMTP id 22L6TYk6002800
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:34 GMT
Received: from localhost (dhcp-10-152-14-18.usdhcp.oraclecorp.com
 [10.152.14.18])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3ew5m0sp9u-1; Mon, 21 Mar 2022 06:29:34 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH v2 7/7] grub-core/net/bootp.c: Fix uninitialized scalar
 variable
Date: Mon, 21 Mar 2022 02:29:02 -0400
Message-Id: <1647844142-20619-8-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
In-Reply-To: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
References: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
X-Proofpoint-ORIG-GUID: lbhfWd8tVIg8NSkjeiWOgncWJmZ8K-ts
X-Proofpoint-GUID: lbhfWd8tVIg8NSkjeiWOgncWJmZ8K-ts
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
X-List-Received-Date: Mon, 21 Mar 2022 06:29:39 -0000

In the function grub_net_configure_by_dhcp_ack(),
grub_net_network_level_address_t addr is called but isn't being initialized.
This results in the member grub_dns_option_t option being filled with junk data
from the stack. To prevent this, we can set the option member in addr to 0.

Fixes: CID 375036

Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
---
 grub-core/net/bootp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
index 6fb562702..8dbd1b232 100644
--- a/grub-core/net/bootp.c
+++ b/grub-core/net/bootp.c
@@ -244,6 +244,7 @@ grub_net_configure_by_dhcp_ack (const char *name,
 
   addr.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
   addr.ipv4 = bp->your_ip;
+  addr.option = 0;
 
   if (device)
     *device = 0;
-- 
2.27.0


