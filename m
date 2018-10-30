Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gHTqB-0006Pg-U2
	for mharc-grub-devel@gnu.org; Tue, 30 Oct 2018 09:13:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44888)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gHTq6-0006LC-3o
	for grub-devel@gnu.org; Tue, 30 Oct 2018 09:13:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gHTq2-0006aA-QO
	for grub-devel@gnu.org; Tue, 30 Oct 2018 09:13:46 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:48166)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gHTq2-0006WM-FQ
	for grub-devel@gnu.org; Tue, 30 Oct 2018 09:13:42 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9UD9agt056258; Tue, 30 Oct 2018 13:13:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id : in-reply-to : references;
	s=corp-2018-07-02; 
	bh=VE5nVNzxx12HFerDyeyUjT0k97Rx/mTHte0JDjqWmgI=;
	b=GdUjzyJ/cr6kMyRNJolo5QgOURC4fEx6VXeOyGtSkQGsc9y5HETV2Dfc+gyBQ8jtXe66
	6F3VK1AV1ifZSjebUdz7hZ7YTOdxHu/YKpHM7Gk4sFEwjR5QuU1DSVI9XY3k1utoiUUl
	LUKECwYnN57rdVZDrmEkV/SZ5AC8VqDbr7bsrHwEll8XfZdkLouaXdJGPbUMnO/RfHSa
	VP64iS0rcTrcpwTYcv8LqP+QYOgZalm+0FP3/y++i2Li5guhAAaCjeqKBAGh5RjEuSxW
	i2GuBkprgzwBb4zRXAb41wHXlauJsBRfi37tFA8MLbz8xvqzJ8gtkkZSgLn6QvwrdXgO
	oA== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2120.oracle.com with ESMTP id 2ncfypv3rq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 30 Oct 2018 13:13:35 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9UDDYDg019374
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 30 Oct 2018 13:13:34 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9UDDWCa031054;
	Tue, 30 Oct 2018 13:13:32 GMT
Received: from olila.i.net-space.pl (/10.175.193.238)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 30 Oct 2018 06:13:31 -0700
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: dpsmith.dev@gmail.com, eric.snowberg@oracle.com, javierm@redhat.com,
	jonmccune@google.com, kanth.ghatraju@oracle.com, keng-yu.lin@hpe.com,
	konrad.wilk@oracle.com, leif.lindholm@linaro.org, mjg59@srcf.ucam.org, 
	phcoder@gmail.com, philip.b.tricca@intel.com, ross.philipson@oracle.com
Subject: [PATCH v4 6/9] verifiers: Rename verify module to pgp module
Date: Tue, 30 Oct 2018 14:12:55 +0100
Message-Id: <1540905178-28655-7-git-send-email-daniel.kiper@oracle.com>
X-Mailer: git-send-email 1.7.10.4
In-Reply-To: <1540905178-28655-1-git-send-email-daniel.kiper@oracle.com>
References: <1540905178-28655-1-git-send-email-daniel.kiper@oracle.com>
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9061
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=880
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810300115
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
X-List-Received-Date: Tue, 30 Oct 2018 13:13:50 -0000

Just for clarity. No functional change.

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/Makefile.core.def            |    4 ++--
 grub-core/commands/{verify.c => pgp.c} |    0
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename grub-core/commands/{verify.c => pgp.c} (100%)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 9af31c0..7904f85 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -888,8 +888,8 @@ module = {
 };
 
 module = {
-  name = verify;
-  common = commands/verify.c;
+  name = pgp;
+  common = commands/pgp.c;
   cflags = '$(CFLAGS_POSIX)';
   cppflags = '-I$(srcdir)/lib/posix_wrap';
 };
diff --git a/grub-core/commands/verify.c b/grub-core/commands/pgp.c
similarity index 100%
rename from grub-core/commands/verify.c
rename to grub-core/commands/pgp.c
-- 
1.7.10.4


