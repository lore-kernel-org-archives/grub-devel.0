Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRmcI-0007fi-My
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2018 18:18:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50052)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1gRmcG-0007Si-0E
	for grub-devel@gnu.org; Tue, 27 Nov 2018 18:18:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1gRmcA-0001yA-Tk
	for grub-devel@gnu.org; Tue, 27 Nov 2018 18:18:04 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:45716)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1gRmcA-0001v0-DH
	for grub-devel@gnu.org; Tue, 27 Nov 2018 18:17:58 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wARNE8WW011437; Tue, 27 Nov 2018 23:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id; s=corp-2018-07-02;
	bh=gQRZM1ioWoT2uzduGkRiUGYKd6j7TKE1RndxccYUH5Q=;
	b=XdzR/CKQXthz54Q68ZkIsfLx2S06O8xFQnctEMV+v0+KBjqTyD+8+lA0PPRDjZBYGmC1
	Go50DB5ZceQzbh3ffw8tSyLcnfaN8u9kK9RSTkC0RiqmyRtv6ahxbzzBIduaaaIsbAu1
	kcELLhxupC8xceWVkZ7ZtaAwhZKSyBj95McQ8dhW4Iu8RPApT9douD7AwLBkKujkQk8m
	2L3ybBpD/bBdxbBwLlfzrL2UHHvdLtulgPUnGV690GWIMdGHDdnFNJaugyjicqYxsnQt
	DLtf0E6Qjgh+6dBeASP/1Ep7NRkZ+KQffwb7g6UfG3iW5DMyqHIfch+1Ij/pD2maaRKK
	vw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2nxxkqf2rk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 27 Nov 2018 23:17:52 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wARNHkaI003130
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 27 Nov 2018 23:17:46 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wARNHjEp005983;
	Tue, 27 Nov 2018 23:17:45 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 27 Nov 2018 15:17:45 -0800
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, eric.snowberg@oracle.com,
	julian.klode@canonical.com
Subject: [PATCH] ofnet: fix build regression in grub_ieee1275_parse_bootpath
Date: Tue, 27 Nov 2018 15:17:26 -0800
Message-Id: <1543360646-135229-1-git-send-email-eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9090
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811270194
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Tue, 27 Nov 2018 23:18:05 -0000

The grub_ieee1275_parse_bootpath function (commit a661a32, ofnet: Initialize
structs in bootpath parser.) introduces a build regression on SPARC:

cc1: warnings being treated as errors
net/drivers/ieee1275/ofnet.c: In function 'grub_ieee1275_parse_bootpath':
net/drivers/ieee1275/ofnet.c:156: error: missing initializer
net/drivers/ieee1275/ofnet.c:156: error: (near initialization for 'client_addr.type')
net/drivers/ieee1275/ofnet.c:156: error: missing initializer
net/drivers/ieee1275/ofnet.c:156: error: (near initialization for 'gateway_addr.type')
net/drivers/ieee1275/ofnet.c:156: error: missing initializer
net/drivers/ieee1275/ofnet.c:156: error: (near initialization for 'subnet_mask.type')
net/drivers/ieee1275/ofnet.c:157: error: missing initializer
net/drivers/ieee1275/ofnet.c:157: error: (near initialization for 'hw_addr.type')
make[3]: *** [net/drivers/ieee1275/ofnet_module-ofnet.o] Error 1

Initialize the entire structure.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
Ref: http://lists.gnu.org/archive/html/grub-devel/2018-03/msg00034.html
---
 grub-core/net/drivers/ieee1275/ofnet.c |    4 ++--
 1 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/drivers/ieee1275/ofnet.c
index 00abc64..856e88b 100644
--- a/grub-core/net/drivers/ieee1275/ofnet.c
+++ b/grub-core/net/drivers/ieee1275/ofnet.c
@@ -153,8 +153,8 @@ grub_ieee1275_parse_bootpath (const char *devpath, char *bootpath,
   char *comma_char = 0;
   char *equal_char = 0;
   grub_size_t field_counter = 0;
-  grub_net_network_level_address_t client_addr = {}, gateway_addr = {}, subnet_mask = {};
-  grub_net_link_level_address_t hw_addr = {};
+  grub_net_network_level_address_t client_addr = {0,{0},0}, gateway_addr = {0,{0},0}, subnet_mask = {0,{0},0};
+  grub_net_link_level_address_t hw_addr = {0,{{0,0,0,0,0,0}}};
   grub_net_interface_flags_t flags = 0;
   struct grub_net_network_level_interface *inter = NULL;
   grub_uint16_t vlantag = 0;
-- 
1.7.1


