Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h9cA3-0006nS-0T
	for mharc-grub-devel@gnu.org; Thu, 28 Mar 2019 17:02:07 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h9c9x-0006kg-9H
	for grub-devel@gnu.org; Thu, 28 Mar 2019 17:02:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h9bz2-0007oJ-R6
	for grub-devel@gnu.org; Thu, 28 Mar 2019 16:50:45 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:60102)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h9bz2-0007mb-IC
	for grub-devel@gnu.org; Thu, 28 Mar 2019 16:50:44 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2SKhwpL194365
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 20:50:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id; s=corp-2018-07-02;
	bh=ZYUtFR4o7t6pq4QOMNsVB9MqCyP8yanEqebivULXADQ=;
	b=LAKH8enAMAL2FvWYoYLkA1bKpkIMvKbpD1hbyNNRYro9hAUsfFQ8WLXyWHwniCRm8CZU
	EpjUhzDcewBbcIjAHVftyeR2hGehFaCopHLczUPML94Pw1htrFEzMmHybUJE6B8SJ7VQ
	/26H7RUJzKask+ANtNLgQR4kRyqtl0R5JdiJkePve+mTprhHJSlSar8wIbJi2fLx+0yE
	0DeOb4muHEz2k1z9i24q/j83XFvC4C5rBSQCyAoTgaNQXewTqE9m24uVz3A4wvyplGXn
	RNkVqVXC9CFgb6V5TDDq1GZU392ZwkyO0mKP8NKP6HU252dN0bUsN8MSY+gVgDCYWCsi
	Pw== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2130.oracle.com with ESMTP id 2re6g192hw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 20:50:39 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2SKobWX000353
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Thu, 28 Mar 2019 20:50:38 GMT
Received: from abhmp0022.oracle.com (abhmp0022.oracle.com [141.146.116.28])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2SKobh2028357
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 20:50:37 GMT
Received: from localhost.us.oracle.com (/10.147.27.110)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 28 Mar 2019 13:50:37 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: eric.snowberg@oracle.com
Subject: [PATCH] efidisk: write to null pointer ldp
Date: Thu, 28 Mar 2019 14:32:31 -0600
Message-Id: <1553805151-31636-1-git-send-email-eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.8.3.1
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9209
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=1 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=951
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903280134
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Thu, 28 Mar 2019 21:02:03 -0000

Function grub_efi_find_last_device_path may return constant NULL when
called from find_parent_device.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 grub-core/disk/efi/efidisk.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
index 0f132f5..961c155 100644
--- a/grub-core/disk/efi/efidisk.c
+++ b/grub-core/disk/efi/efidisk.c
@@ -129,6 +129,9 @@ find_parent_device (struct grub_efidisk_data *devices,
     return 0;
 
   ldp = grub_efi_find_last_device_path (dp);
+  if (! ldp)
+    return 0;
+
   ldp->type = GRUB_EFI_END_DEVICE_PATH_TYPE;
   ldp->subtype = GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTYPE;
   ldp->length = sizeof (*ldp);
-- 
1.8.3.1


