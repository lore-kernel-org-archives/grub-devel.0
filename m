Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h9cpH-0002dM-SZ
	for mharc-grub-devel@gnu.org; Thu, 28 Mar 2019 17:44:43 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57148)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h9cpG-0002bf-2A
	for grub-devel@gnu.org; Thu, 28 Mar 2019 17:44:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h9cpF-0008Sm-43
	for grub-devel@gnu.org; Thu, 28 Mar 2019 17:44:42 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:40092)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h9cpE-0008SK-QJ
	for grub-devel@gnu.org; Thu, 28 Mar 2019 17:44:41 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2SLdJIm036697
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 21:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id : in-reply-to : references : in-reply-to :
	references; s=corp-2018-07-02;
	bh=wOB9enRcUQhnkUP8b4kVvD1yEbiafGegX1Y95zELo2I=;
	b=t64SiC/hhf8C6zVuqWC963RmR1NZoyyJmuWWnUj4EY7kTvSEFxsbPmcHbm43GIVTfq/L
	lbPkyGMLOI05MkoeX2SZyBYsW929Z1W2GAgPSkoaYf2oJJ3AlWmDCLheay4WyoKz6HYh
	SpbfGQ2FwRpu8hbDD4Vwu0NH2C10nN3F8IPwQKYUFcmy1euulaWiPE7D3WzdSEFg/pdX
	9I27Y42mz1AvCuD9AM+HzRsFmj7oRmSQn1TeRmSAzHpoVRzXWM1JaExJp3gT6nOruLac
	UtCzqzogwIft2F6YfB+mwWCFRJ582CQdbv1L8+L0/aSuL8Rp1kiGfxr3r2CUzULGRmh0
	SA== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2130.oracle.com with ESMTP id 2re6g1h7h0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 21:44:39 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2SLicOi003522
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Thu, 28 Mar 2019 21:44:38 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x2SLicjd029012
	for <grub-devel@gnu.org>; Thu, 28 Mar 2019 21:44:38 GMT
Received: from localhost.us.oracle.com (/10.147.27.110)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 28 Mar 2019 14:44:38 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: eric.snowberg@oracle.com, daniel.kiper@oracle.com
Subject: [PATCH 2/2] efidisk: null pointer dereference in
	grub_efidisk_get_device_name
Date: Thu, 28 Mar 2019 15:26:37 -0600
Message-Id: <3ed0c20c8f25434978a18fd0402e492639f36b14.1553807708.git.eric.snowberg@oracle.com>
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
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=953
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903280139
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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

Function grub_efi_find_last_device_path may return NULL when called
from grub_efidisk_get_device_name

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 grub-core/disk/efi/efidisk.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
index 78ab2d2..9e20af7 100644
--- a/grub-core/disk/efi/efidisk.c
+++ b/grub-core/disk/efi/efidisk.c
@@ -836,6 +836,9 @@ grub_efidisk_get_device_name (grub_efi_handle_t *handle)
 	{
 	  grub_efi_device_path_t *dup_ldp;
 	  dup_ldp = grub_efi_find_last_device_path (dup_dp);
+	  if (! dup_ldp)
+	    break;
+
 	  if (!(GRUB_EFI_DEVICE_PATH_TYPE (dup_ldp) == GRUB_EFI_MEDIA_DEVICE_PATH_TYPE
 		&& (GRUB_EFI_DEVICE_PATH_SUBTYPE (dup_ldp) == GRUB_EFI_CDROM_DEVICE_PATH_SUBTYPE
 		    || GRUB_EFI_DEVICE_PATH_SUBTYPE (dup_ldp) == GRUB_EFI_HARD_DRIVE_DEVICE_PATH_SUBTYPE)))
-- 
1.8.3.1


