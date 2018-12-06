Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gUtu4-0007DX-4W
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2018 08:41:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45861)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gUttx-0007DP-Rm
	for grub-devel@gnu.org; Thu, 06 Dec 2018 08:41:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gUttu-0002Ja-2u
	for grub-devel@gnu.org; Thu, 06 Dec 2018 08:41:13 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:36478)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gUttt-0002Hp-GV
	for grub-devel@gnu.org; Thu, 06 Dec 2018 08:41:09 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wB6Dce9A185597; Thu, 6 Dec 2018 13:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id; s=corp-2018-07-02;
	bh=zsSPraqkVi2dtHuyQKfuAsihihuGXG2hkPW3MQnvODA=;
	b=lWW2ngPJMMW/uqbyjUrc11uJQyzabNTZ3SYkKveqnj2JjrzmNgiJSIZN0acWjZNgm2+/
	tbKu8SSY+qCnY+K9G5Wd3TajWQZb370HK3MeoS54gny2Wdryih2Pk8SJdOx4FOonXwtF
	JoZD/Y4LvSd096++nya4FO2A5nxQVoyWnAdjRqyXvsOYMRNrXI0cvlnFJBsmsj0/1vek
	iwVzMZOCrLUoFr/qnB9KuZWl9YCNb5ey8TwpBh9oMb0MVSNrLI4oT8LGdCouTnEZ9Txm
	wd79WFQ+LEY9ftJ3r0m/PGkiaAD02XK6zlRdzqzGrtsurOSIMQ+FPAyxTP6QomGIjzrs
	HA== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2130.oracle.com with ESMTP id 2p3hqu89jg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 06 Dec 2018 13:41:00 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wB6DexCO024788
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 6 Dec 2018 13:40:59 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wB6Dewr6017108;
	Thu, 6 Dec 2018 13:40:58 GMT
Received: from tomti.i.net-space.pl (/10.175.168.4)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 06 Dec 2018 05:40:58 -0800
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Cc: farrah.chen@intel.com, fu.wei@linaro.org, julien.grall@arm.com,
	lee.jones@linaro.org, leif.lindholm@linaro.org, phcoder@gmail.com,
	ross.philipson@oracle.com, xudong.hao@intel.com
Subject: [GRUB PATCH 0/2] verifiers: Fallout cleanup
Date: Thu,  6 Dec 2018 14:40:31 +0100
Message-Id: <20181206134033.19884-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9098
	signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=665
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1812060119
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
X-List-Received-Date: Thu, 06 Dec 2018 13:41:19 -0000

Hey,

Yeah, fallout cleanup after verifiers introduction. Sorry about that.

Now I test build all x86 and ARM supported platforms. I am going to
add others to my test script soon to avoid such mess in the future.

Daniel

 grub-core/loader/arm64/xen_boot.c |  8 ++++----
 grub-core/loader/i386/xen.c       | 14 +++++++-------
 include/grub/file.h               |  5 +++++
 3 files changed, 16 insertions(+), 11 deletions(-)

Daniel Kiper (2):
      verifiers: Xen fallout cleanup
      verifiers: ARM Xen fallout cleanup


