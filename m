Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYq8r-0000m4-Rw
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 08:05:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34586)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1jYq8p-0000jk-Ux
 for grub-devel@gnu.org; Wed, 13 May 2020 08:05:39 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:49970)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1jYq8n-0007yZ-3v
 for grub-devel@gnu.org; Wed, 13 May 2020 08:05:39 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 04DC37vQ061230;
 Wed, 13 May 2020 12:05:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2020-01-29;
 bh=a+XDhTmbeddYxWbBL7h7psNxdrQVIVjPUss6uZX6OGk=;
 b=qI+oozflVsyeL5qJO1M9IPrjqHANFcOGxnVuz9H8LaPr7tcjKNQ3hEK6rBu0sNlvlGDY
 VciL9zStMfyva7U4GZBBZQe4aNzf+KVSIEEqut0ayPoTzkANoCttBIRVVVwBLFP/5kUU
 oE3Hdw5Q91PjNAqlEMX32Lob5z2R8Uvj65te/3oqhvocrK7ljCTzo8lV+g0sLpBv8Y5i
 eLu9jz0BFGRI6h1x7n96tVmIsHqT7hY9QplKdyaIpOR5KgGSI1tSnzrDJroYmgJUoRpx
 CRBBk5nQzS9wkfeh0Xfh7ka9/GrPwreJNPzYrG5HmqzXVJfXIYwaf8L/XnG4sVujM6Uz uw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 3100xwkqyn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Wed, 13 May 2020 12:05:24 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 04DBw1LY139575;
 Wed, 13 May 2020 12:03:24 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
 by userp3030.oracle.com with ESMTP id 3100yeefvn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 13 May 2020 12:03:24 +0000
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
 by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 04DC3F4R019529;
 Wed, 13 May 2020 12:03:15 GMT
Received: from tomti.i.net-space.pl (/10.175.212.163)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 13 May 2020 05:03:14 -0700
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: eschwartz@archlinux.org, floppym@gentoo.org, glaubitz@physik.fu-berlin.de, 
 javierm@redhat.com, leif@nuviainc.com, olaf@aepfle.de,
 phcoder@gmail.com, pjones@redhat.com
Subject: [PATCH v3 0/5] Various build and doc fixes
Date: Wed, 13 May 2020 14:02:46 +0200
Message-Id: <20200513120251.9861-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9619
 signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=1 adultscore=0 mlxscore=0 mlxlogscore=759
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2004280000
 definitions=main-2005130109
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9619
 signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 cotscore=-2147483648 bulkscore=0
 phishscore=0 adultscore=0 mlxlogscore=808 lowpriorityscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 mlxscore=0
 suspectscore=1 clxscore=1015 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2004280000 definitions=main-2005130109
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 08:03:43
X-ACL-Warn: Detected OS   = Linux 3.1-3.10 [fuzzy]
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Wed, 13 May 2020 12:05:40 -0000

Hey,

As in subject... Please review...

Daniel

 INSTALL      | 47 +++++++++++++++++++++++++++++++----------------
 autogen.sh   |  2 +-
 configure.ac | 19 ++++++++++++++-----
 3 files changed, 46 insertions(+), 22 deletions(-)

Daniel Kiper (5):
      configure: Drop unneeded TARGET_CFLAGS expansion
      configure: Set gnu99 C language standard by default
      INSTALL/configure: Update install doc and configure comment
      INSTALL: Update configure example
      autogen: Replace -iname with -ipath in find command


