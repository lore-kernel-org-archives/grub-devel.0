Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h9cpI-0002dX-0E
	for mharc-grub-devel@gnu.org; Thu, 28 Mar 2019 17:44:44 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57155)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h9cpG-0002bi-CY
	for grub-devel@gnu.org; Thu, 28 Mar 2019 17:44:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h9cpF-0008T6-HF
	for grub-devel@gnu.org; Thu, 28 Mar 2019 17:44:42 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:37350)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h9cpF-0008SS-6G
	for grub-devel@gnu.org; Thu, 28 Mar 2019 17:44:41 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2SLdMUj040934
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 21:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id : in-reply-to : references : in-reply-to :
	references; s=corp-2018-07-02;
	bh=xUuVXS2DUWatrvgdlBtcvPCDvvqg3nM6xwJRYXXOxEk=;
	b=K1mo7atnQekzVFZi4WxluAQ396jbNeywlmM+BzOskCUcxGW7dqAfCuDSnpqhXvXnEUfh
	v45Wj993s49qZN/d2lfna8jSesMTZSp5Ip7ihG43h+DVi8qGIza+Y4hPpBAPjprx1l3O
	Q8cXjwb14a754dSAYo7FbwIKz0Qjs4xrkpSIJ5giYbUGpc8e9CPf6qMRnsbYU+RwM7ce
	ZVN18GakZptt/+qXGZAWxY1IJZhXeZjxaDFuDWbnkEm8hPWkv3GZWSBmVk1s8Q1Echpe
	uu9TzcmotqnSgBdyEiERrdURGgNaHF4m7JbW/20EDIZC/HeaK0zahC8a2CqBVpPwLBD5
	xA== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2130.oracle.com with ESMTP id 2re6g198va-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 21:44:39 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2SLicJG003519
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Thu, 28 Mar 2019 21:44:38 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2SLicbp031550
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 21:44:38 GMT
Received: from localhost.us.oracle.com (/10.147.27.110)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 28 Mar 2019 14:44:37 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: eric.snowberg@oracle.com, daniel.kiper@oracle.com
Subject: [PATCH 1/2] efidisk: null pointer dereference in is_child
Date: Thu, 28 Mar 2019 15:26:36 -0600
Message-Id: <611df2359bdc9299a2998ac4c2c589ca0ea4ea0c.1553807708.git.eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.8.3.1
In-Reply-To: <cover.1553807708.git.eric.snowberg@oracle.com>
References: <cover.1553807708.git.eric.snowberg@oracle.com>
In-Reply-To: <cover.1553807708.git.eric.snowberg@oracle.com>
References: <cover.1553807708.git.eric.snowberg@oracle.com>
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9209
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=1 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=939
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903280139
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
X-List-Received-Date: Thu, 28 Mar 2019 21:44:43 -0000

Function grub_efi_find_last_device path may return NULL when called
from is_child.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 grub-core/disk/efi/efidisk.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
index 961c155..78ab2d2 100644
--- a/grub-core/disk/efi/efidisk.c
+++ b/grub-core/disk/efi/efidisk.c
@@ -162,6 +162,9 @@ is_child (struct grub_efidisk_data *child,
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


