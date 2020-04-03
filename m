Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKLk5-0002BU-8T
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 08:48:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55691)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1jKLk1-00025g-OD
 for grub-devel@gnu.org; Fri, 03 Apr 2020 08:48:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1jKLjz-00019P-MM
 for grub-devel@gnu.org; Fri, 03 Apr 2020 08:48:09 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:42904)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1jKLjz-00018d-ED
 for grub-devel@gnu.org; Fri, 03 Apr 2020 08:48:07 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 033CleTk119037;
 Fri, 3 Apr 2020 12:47:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2020-01-29;
 bh=Z/JBLfxmtj84ym0fPEKXh4CkqRC/cpQsRsnELBmSTGY=;
 b=gjtYiIFfR5XgbSrDlT5ZsB1pZyOjs7P1QFM5K5cVrmldaUF9cE6WTpubJ7Nhu6a5h+gs
 VhNSnfzbOSDEr8f+fhrSaW830OCsk6eCC1Dd3k4Lm71fQ0T6exZkRj2ei7iJSBWQtxOz
 pSzxEskPBo6ioQkGBf0MSsjDxE1SCznz30UEtNvq8aB7xuYFD3S+L5Xx5TJ8L1FMM74F
 6GvFF7CE2hSAD3kdBTShJOZBLNSnBGsPFW0Mcq/jMf+ICxYpNkRenXD15wM0CqltM1A5
 tw851rt3X5DZxDoWtMlKuhi67dB/dEJRirpRNV5Kox4lKj0yoSNd8QKGemmJn2+k6lcp mw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 303yunke54-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 03 Apr 2020 12:47:48 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 033ChEef023627;
 Fri, 3 Apr 2020 12:45:48 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
 by aserp3020.oracle.com with ESMTP id 304sjsq3yn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 03 Apr 2020 12:45:48 +0000
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
 by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 033Cjdri027758;
 Fri, 3 Apr 2020 12:45:39 GMT
Received: from tomti.i.net-space.pl (/10.175.166.95)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 03 Apr 2020 05:45:38 -0700
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: eschwartz@archlinux.org, floppym@gentoo.org, javierm@redhat.com,
 leif@nuviainc.com, olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
Subject: [PATCH v2 0/4] Various build and doc fixes
Date: Fri,  3 Apr 2020 14:44:59 +0200
Message-Id: <20200403124503.12779-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9579
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 mlxscore=0
 malwarescore=0 phishscore=0 suspectscore=1 mlxlogscore=652 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2004030112
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9579
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0
 malwarescore=0 adultscore=0 priorityscore=1501 mlxlogscore=710 bulkscore=0
 suspectscore=1 mlxscore=0 spamscore=0 impostorscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2004030113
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
X-List-Received-Date: Fri, 03 Apr 2020 12:48:12 -0000

Hey,

As in subject... Please review...

Daniel

 INSTALL      | 51 +++++++++++++++++++++++++++------------------------
 autogen.sh   |  2 +-
 configure.ac | 16 +++++++++++-----
 3 files changed, 39 insertions(+), 30 deletions(-)

Daniel Kiper (4):
      configure: Drop unneeded TARGET_CFLAGS expansion
      configure: Enforce gnu99 C language standard
      INSTALL/configure: Update install doc and configure comment
      autogen: Replace -iname with -ipath in find command


