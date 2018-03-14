Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew8ik-0001pm-JN
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 11:53:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39275)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ew8ii-0001pS-Rb
	for grub-devel@gnu.org; Wed, 14 Mar 2018 11:53:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ew8if-0002Ln-Az
	for grub-devel@gnu.org; Wed, 14 Mar 2018 11:53:40 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:50818)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1ew8if-0002KL-1J
	for grub-devel@gnu.org; Wed, 14 Mar 2018 11:53:37 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w2EFr6qw106894
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 15:53:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id; s=corp-2017-10-26;
	bh=FCx+PlhrvJIArJHRVOxQHhyG1h1gW1vM1mWDifp5ziM=;
	b=fdZ9lPm8VEgKG8HV2j3/OL7/Td9AOWIfw+ZSIzMC/cIVU+EyarnAyvmPC+HrIxSoYew1
	xahIuH8OOfDdE3qmDU+m/WjGebkdKtdPA+CMbpQIkEjSL6B2pfQNGu/+wBjIGoozpp+q
	QZAS8UaAJZ1yaPUZzB/SeNXXpakGFB3ZO6je8K5yIdtnltxjxfDfcBMajSyINQbScRKX
	9UFj/O5clEcoWbbxCTGgLTUyO4sI+B+GgfaKpTtzaCakMjJqeuyN0vPSwB4Pw7HjhMOK
	AkmN0zsEm6INVhFRASVO3l6ibz9+QnPQN3oZPpkokWvizukw+Mb/UFJDlLwJtncuUksl
	Eg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2gq6ne84x5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 15:53:14 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w2EFpSqA020757
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Wed, 14 Mar 2018 15:51:28 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w2EFpSFE018198
	for <grub-devel@gnu.org>; Wed, 14 Mar 2018 15:51:28 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 14 Mar 2018 08:51:27 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, eric.snowberg@oracle.com
Subject: [PATCH] ieee1275: NULL pointer dereference in
	grub_machine_get_bootlocation
Date: Wed, 14 Mar 2018 08:51:17 -0700
Message-Id: <1521042677-22017-1-git-send-email-eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8832
	signatures=668690
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=708
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1803140180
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
X-List-Received-Date: Wed, 14 Mar 2018 15:53:41 -0000

Read from NULL pointer canon in function grub_machine_get_bootlocation.
Function grub_ieee1275_canonicalise_devname may return NULL.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 grub-core/kern/ieee1275/init.c |    2 ++
 1 files changed, 2 insertions(+), 0 deletions(-)

diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
index 62dfb8a..0d8ebf5 100644
--- a/grub-core/kern/ieee1275/init.c
+++ b/grub-core/kern/ieee1275/init.c
@@ -110,6 +110,8 @@ grub_machine_get_bootlocation (char **device, char **path)
       char *ptr;
       dev = grub_ieee1275_get_aliasdevname (bootpath);
       canon = grub_ieee1275_canonicalise_devname (dev);
+      if (! canon)
+        return;
       ptr = canon + grub_strlen (canon) - 1;
       while (ptr > canon && (*ptr == ',' || *ptr == ':'))
 	ptr--;
-- 
1.7.1


