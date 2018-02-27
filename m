Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eqUAb-0004dO-Md
	for mharc-grub-devel@gnu.org; Mon, 26 Feb 2018 20:35:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37043)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eqUAY-0004cz-TL
	for grub-devel@gnu.org; Mon, 26 Feb 2018 20:35:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eqUAV-00087u-PH
	for grub-devel@gnu.org; Mon, 26 Feb 2018 20:35:02 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:55132)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1eqUAV-00083m-Gg
	for grub-devel@gnu.org; Mon, 26 Feb 2018 20:34:59 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1R1WWBn005154; Tue, 27 Feb 2018 01:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id; s=corp-2017-10-26;
	bh=rnth3hbI6GeJMrew+u2bUebwDMEInzU5ejI/IGhbVwE=;
	b=PBBVel5mHupoE/Nt5Fk7QoT4Jy50GWonghEaKpiopg7U1pxKS4Lol1XkAcTwFUMqowjr
	zVf56UZDv36sXOZd6YjOJ6Ss6VUWCdUNEjgAiHelE4Dg3668V3UhvcyjoIsu50JaLEpC
	4rfA9qOkqr+bkMtkOsHeL2V3K9oddGBB1CXxbK/96eS2yoF20Sk/Q1gejEm+PrGVK3X9
	fDmpoS2r3bAnBiwlbGfW7hbQu6NRy1WqsI6H6IAs0Mq5CkT3EHiFIiaH2IPY6gkYSSq4
	bfglTPnk7/k6h3HZTgLFvXfDNabf5at9DCKfBqseHeXPtG1zm700EB5xLOy+u6SOY8ma
	7Q== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2gcwe5r1rq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 27 Feb 2018 01:34:55 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1R1Yr8Z007919
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Tue, 27 Feb 2018 01:34:54 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1R1YqBh009392;
	Tue, 27 Feb 2018 01:34:52 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 26 Feb 2018 17:34:51 -0800
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, glaubitz@physik.fu-berlin.de,
	Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH 0/7] Add additional IEEE1275 methods
Date: Mon, 26 Feb 2018 17:34:13 -0800
Message-Id: <cover.1519694571.git.eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8816
	signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=553
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802270014
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Tue, 27 Feb 2018 01:35:04 -0000

Add additional IEEE1275 methods.  This is in preparation for a follow on patch
that will make use of all of them.

Eric Snowberg (7):
  ieee1275: decode-unit command for 4 addr cell devs
  ieee1275: encode-unit command for 4 addr cell devs
  ieee1275: set-address bus specific method
  ieee1275: no-data-command bus specific method
  ieee1275: block-size deblocker support method
  sparc64: #blocks disk node method
  sparc64: #blocks64 disk node method

 grub-core/kern/ieee1275/ieee1275.c         |  198 ++++++++++++++++++++++++++++
 grub-core/kern/sparc64/ieee1275/ieee1275.c |   53 ++++++++
 include/grub/ieee1275/ieee1275.h           |   24 ++++
 include/grub/sparc64/ieee1275/ieee1275.h   |    2 +
 4 files changed, 277 insertions(+), 0 deletions(-)


