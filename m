Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hdkJd-00063P-6u
	for mharc-grub-devel@gnu.org; Wed, 19 Jun 2019 19:48:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54166)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <eric.snowberg@oracle.com>) id 1hdkJY-000546-0S
 for grub-devel@gnu.org; Wed, 19 Jun 2019 19:48:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric.snowberg@oracle.com>) id 1hdk5L-00011o-Qx
 for grub-devel@gnu.org; Wed, 19 Jun 2019 19:33:51 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:58298)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
 id 1hdk5L-0000si-H6
 for grub-devel@gnu.org; Wed, 19 Jun 2019 19:33:47 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x5JNTJhY054513
 for <grub-devel@gnu.org>; Wed, 19 Jun 2019 23:33:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2018-07-02;
 bh=BafU0wmH5eGl7Xgg7BmSuFwQF5FphkuaW4dVI1r/Cl4=;
 b=tfX1SZjzkXsILebboz57pAZu8h+BHMps9RKZnUEjle8b98je3plswyineQQyd4V2uRzr
 TdrudIvjzEjuVzpjx9yyf3lkVRmzADVRBM6E/fSAkrpLLIdGB9LRvjTErn3oVFS/lF31
 ngjqcydGS5q5Jcjb4DgFaAmi4FOPVYiZWEjcJwR55cEx9MadMNHiZks3uz9hGFSGsV40
 gywsUjXyfO6xPcyDZCIWeEe94BwJA25XEh70hxUnpNVBu1EJzdHt8zgLJsvguYKc43fB
 eaRfCLFIv2FxMJ18YqAZLjy+8dxr1Svckf0TRbNFbUm8bd57Grf3ygcJDYMvKx32UUV+ /Q== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 2t7809e3r1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 19 Jun 2019 23:33:41 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x5JNXMAi006979
 for <grub-devel@gnu.org>; Wed, 19 Jun 2019 23:33:40 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by aserp3030.oracle.com with ESMTP id 2t7rdww8vf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 19 Jun 2019 23:33:40 +0000
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x5JNXbwf032679
 for <grub-devel@gnu.org>; Wed, 19 Jun 2019 23:33:40 GMT
Received: from localhost.us.oracle.com (/10.147.27.110)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 19 Jun 2019 16:33:37 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, eric.snowberg@oracle.com
Subject: [PATCH] docs: bootstrap changes required for older distros
Date: Wed, 19 Jun 2019 17:13:23 -0600
Message-Id: <1560986003-45432-1-git-send-email-eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.8.3.1
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9293
 signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1810050000 definitions=main-1906190191
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9293
 signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=1 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
 definitions=main-1906190191
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Jun 2019 23:48:32 -0000

Some older distros do not contain gettext 0.18. Document the workaround
to use the bootstrap utility on these systems.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 docs/grub-dev.texi | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
index 862a677..2945877 100644
--- a/docs/grub-dev.texi
+++ b/docs/grub-dev.texi
@@ -511,6 +511,40 @@ To add a new Gnulib module or remove one that is no longer needed, change
 @code{gnulib_modules} in @file{bootstrap.conf}.  Again, run @kbd{./bootstrap}
 and whatever else you need to make sure it works.
 
+Bootstrapping from an older distribution containing gettext version < 0.18.3, 
+will require a patch similar to this to be applied first before running the 
+@command{./bootstrap} utility:
+
+@example
+diff --git a/bootstrap.conf b/bootstrap.conf
+index 988dda0..a3193a9 100644
+--- a/bootstrap.conf
++++ b/bootstrap.conf
+@@ -67,7 +67,7 @@ SKIP_PO=t
+buildreq="\
+autoconf   2.63
+automake   1.11
+-gettext    0.18.3
++gettext    0.17
+git        1.5.5
+tar        -
+"
+diff --git a/configure.ac b/configure.ac
+index 08b518f..99f5b36 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -362,7 +362,7 @@ AC_CHECK_PROG(HAVE_CXX, $CXX, yes, no)
+
+AC_GNU_SOURCE
+AM_GNU_GETTEXT([external])
+-AM_GNU_GETTEXT_VERSION([0.18.3])
++AM_GNU_GETTEXT_VERSION([0.17])
+AC_SYS_LARGEFILE
+
+# Identify characteristics of the host architecture.
+
+@end example
+
 @node Porting
 @chapter Porting
 
-- 
1.8.3.1


