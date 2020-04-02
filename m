Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jK1UL-0002Qw-81
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2020 11:10:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46787)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1jK1UH-0002LJ-Ax
 for grub-devel@gnu.org; Thu, 02 Apr 2020 11:10:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1jK1UF-00046J-2v
 for grub-devel@gnu.org; Thu, 02 Apr 2020 11:10:33 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:56810)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1jK1UE-00045K-Qf
 for grub-devel@gnu.org; Thu, 02 Apr 2020 11:10:31 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 032F9jHo119215;
 Thu, 2 Apr 2020 15:10:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2020-01-29;
 bh=+IzVvZD3YDyrqU/3e7+43xi4WAeV3ybHgACuhK4Zay4=;
 b=rx3mEYI/h8ketsdI3v7pCPoluZlspEk7JPTBDh3+RgD+5WBw6rBkAZgV4ZEp7xsjpUek
 llN2yLLjPr5sJQCQhYYFuj5Kr597R0r47banQh2YMwQDsRHT7+rsdFbjojOMAmm6dAUb
 0D7W/d+6etvqHDXfnP0VRxOTROZVWcGBN7sydFFTOP3ew4+/EymLkKH8JfmcVqTHyg3J
 zp1KhOGVGxUrb4zh7sqksmr3KuSuqmodNl1TEPb7tTDO4GHAxJBQCiAbTs/iUmV/NQGQ
 4I+7NGr7TdVebMMX/EgWlHI7V4Ih6O5zV4gBVWBbK6qfbKc4JRY3sb+yvsv8onzD1Vvl 0w== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 303yunenmc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Apr 2020 15:10:24 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 032F8L8G043301;
 Thu, 2 Apr 2020 15:08:23 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by userp3020.oracle.com with ESMTP id 302ga2kj1t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Apr 2020 15:08:22 +0000
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 032F8Gpa019310;
 Thu, 2 Apr 2020 15:08:16 GMT
Received: from tomti.i.net-space.pl (/10.175.171.156)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Thu, 02 Apr 2020 08:08:16 -0700
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: javierm@redhat.com, leif@nuviainc.com, olaf@aepfle.de, phcoder@gmail.com, 
 pjones@redhat.com
Subject: [PATCH 0/3] Various build and doc fixes
Date: Thu,  2 Apr 2020 17:07:47 +0200
Message-Id: <20200402150750.6665-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9579
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
 malwarescore=0
 mlxlogscore=679 bulkscore=0 mlxscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2003020000 definitions=main-2004020131
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9579
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0
 malwarescore=0 adultscore=0 priorityscore=1501 mlxlogscore=743 bulkscore=0
 suspectscore=1 mlxscore=0 spamscore=0 impostorscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2004020131
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Thu, 02 Apr 2020 15:10:35 -0000

Hey,

As in subject... Please review...

Daniel

 INSTALL      | 51 +++++++++++++++++++++++++++------------------------
 autogen.sh   |  2 +-
 configure.ac | 21 +++++++++++++++------
 3 files changed, 43 insertions(+), 31 deletions(-)

Daniel Kiper (3):
      configure: Enforce gnu99 C language standard
      INSTALL/configure: Update install doc and configure comment
      autogen: Replace -iname with -ipath in find command


