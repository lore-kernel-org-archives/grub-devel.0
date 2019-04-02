Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hBMUu-0001vA-3d
	for mharc-grub-devel@gnu.org; Tue, 02 Apr 2019 12:42:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41098)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hBMUs-0001tt-Cd
	for grub-devel@gnu.org; Tue, 02 Apr 2019 12:42:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hBMUr-0003mW-G6
	for grub-devel@gnu.org; Tue, 02 Apr 2019 12:42:50 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:59094)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1hBMUr-0003fi-4c
	for grub-devel@gnu.org; Tue, 02 Apr 2019 12:42:49 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x32GTFqA085739 for <grub-devel@gnu.org>; Tue, 2 Apr 2019 16:42:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id; s=corp-2018-07-02;
	bh=4Pd0OIGm9gK3atGlUAMO/oY/AGq4OQ+XcYwLgWrNFGk=;
	b=EFiRVIDnPUSLAGeRPDwG/cPXJOZyKrp9jMFLE0udSFpLGBUvXXwm8UE8b7jCY5ELbne3
	zp2KbWCK4YY/Hr1l6ZKW8xqY1yMhcuNcvhz3IU+yc6yS3sfRhy40JmLMzd3lEVrIBGC4
	LzJL4iAMpksCYNhfNljiO70D+YmvJr/KS0XyNKVMtaUDLtvNGG4xsXnTc8Mc2RdpaN0Z
	DGaSVr2Ap7VXH7tWtDdbYKVGZslK4rMFDoy3s3mQGU2wPOcEL64FcF2ztCiBuND2c09N
	dglzqmMfWilPdw7aUEsN73ckcU5ylBKvDxL+fCIEClb/8pYSSRHlDCuUqWIWGwdQwrBQ
	lw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
	by aserp2120.oracle.com with ESMTP id 2rj0dnhyg4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 02 Apr 2019 16:42:45 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
	by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x32GdFSe074244 for <grub-devel@gnu.org>; Tue, 2 Apr 2019 16:40:45 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserp3030.oracle.com with ESMTP id 2rm8f4v1um-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 02 Apr 2019 16:40:45 +0000
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x32GeiHS001622
	for <grub-devel@gnu.org>; Tue, 2 Apr 2019 16:40:44 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 02 Apr 2019 09:40:44 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH] ieee1275: Null pointer dereference in
	grub_ieee1275_encode_devname
Date: Tue,  2 Apr 2019 09:40:31 -0700
Message-Id: <1554223231-94892-1-git-send-email-eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9215
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=815
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904020110
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9215
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 lowpriorityscore=0
	mlxlogscore=866 adultscore=0 classifier=spam adjust=0 reason=mlx
	scancount=1 engine=8.0.1-1810050000 definitions=main-1904020110
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Tue, 02 Apr 2019 16:42:51 -0000

Function grub_strndup may return NULL, this is called from function
grub_ieee1275_get_devname which is then called from function
grub_ieee1275_encode_devname to set device.  The device variable
could then be used with a NULL pointer.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 grub-core/kern/ieee1275/openfw.c |    3 +++
 1 files changed, 3 insertions(+), 0 deletions(-)

diff --git a/grub-core/kern/ieee1275/openfw.c b/grub-core/kern/ieee1275/openfw.c
index 62929d9..4d493ab 100644
--- a/grub-core/kern/ieee1275/openfw.c
+++ b/grub-core/kern/ieee1275/openfw.c
@@ -479,6 +479,9 @@ grub_ieee1275_encode_devname (const char *path)
   char *optr;
   const char *iptr;
 
+  if (! device)
+    return 0;
+
   encoding = grub_malloc (sizeof ("ieee1275/") + 2 * grub_strlen (device)
 			  + sizeof (",XXXXXXXXXXXX"));
   if (!encoding)
-- 
1.7.1


