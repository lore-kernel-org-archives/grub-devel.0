Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1etKJ3-0004fu-8f
	for mharc-grub-devel@gnu.org; Tue, 06 Mar 2018 16:39:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45122)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1etKJ1-0004e8-BO
	for grub-devel@gnu.org; Tue, 06 Mar 2018 16:39:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1etKIx-0004pq-AY
	for grub-devel@gnu.org; Tue, 06 Mar 2018 16:39:31 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55454)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1etKIx-0004oj-1y
	for grub-devel@gnu.org; Tue, 06 Mar 2018 16:39:27 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w26LbSBi129497; Tue, 6 Mar 2018 21:39:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id; s=corp-2017-10-26;
	bh=mtoFn05mvDjiw6ufjBk04sVx7P22eCeMs/a82+QPGN8=;
	b=SV/RK66chcA14yvonCsrBBgADESiU+frc3ArfU+595ZhIfOKCFbcvnhuh8gRJqXhqQA6
	64yfKrpqPBY8ja9h3EMRG++IxxSnQmqyn75tQT6yjQS2xzVl4PgvX8Lji83e/xuDNcCL
	4AeDls5OCLz1pG6esjcSh+h6lGxArKIY5CsqEapFaMWxX39nlImEK5wX2kFaYpzJ5UNl
	2qJbxGRHq5yiKwps9P0TPQd7ic6EBp/AHQ6BxxElq0RcTeisPHGu35RoODCAjwI4zMAO
	LKV7jO81v9sBNyatE9fA4L+4X6Ghev9gsFWnYF1d8m4wRf752S+FaZcIcAd2OxEV7XaK
	sw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2gj2xyg1yp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 06 Mar 2018 21:39:23 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w26LdEem018506
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 6 Mar 2018 21:39:15 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w26LdE4n025043;
	Tue, 6 Mar 2018 21:39:14 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 06 Mar 2018 13:39:14 -0800
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, pjones@redhat.com, eric.snowberg@oracle.com
Subject: [PATCH] mkimage: fix build regression in grub_mkimage_load_image
Date: Tue,  6 Mar 2018 13:38:58 -0800
Message-Id: <1520372338-120508-1-git-send-email-eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8824
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=911
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1803060232
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Tue, 06 Mar 2018 21:39:32 -0000

The grub_mkimage_load_image function (commit 7542af6, mkimage: refactor a bunch
of section data into a struct.) introduces a build regression on SPARC:

  cc1: warnings being treated as errors
  In file included from util/grub-mkimage32.c:23:
  util/grub-mkimagexx.c: In function 'grub_mkimage_load_image32':
  util/grub-mkimagexx.c:1968: error: missing initializer
  util/grub-mkimagexx.c:1968: error: (near initialization for 'smd.sections')
  make[2]: *** [util/grub_mkimage-grub-mkimage32.o] Error 1

Initialize the entire section_metadata structure.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 util/grub-mkimagexx.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
index 11d05d7..a483c67 100644
--- a/util/grub-mkimagexx.c
+++ b/util/grub-mkimagexx.c
@@ -1965,7 +1965,7 @@ SUFFIX (grub_mkimage_load_image) (const char *kernel_path,
 				  const struct grub_install_image_target_desc *image_target)
 {
   char *kernel_img, *out_img;
-  struct section_metadata smd = { 0, };
+  struct section_metadata smd = { 0, 0, 0, 0, 0, 0, 0 };
   Elf_Ehdr *e;
   int i;
   Elf_Shdr *s;
-- 
1.7.1


