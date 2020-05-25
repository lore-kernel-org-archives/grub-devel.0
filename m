Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jdIPC-0007P6-Tp
	for mharc-grub-devel@gnu.org; Mon, 25 May 2020 15:04:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1jdIPB-0007O1-An
 for grub-devel@gnu.org; Mon, 25 May 2020 15:04:57 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:34424)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1jdIPA-0000yL-ET
 for grub-devel@gnu.org; Mon, 25 May 2020 15:04:57 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 04PJ1WK6095027;
 Mon, 25 May 2020 19:04:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2020-01-29;
 bh=lI/wnEVzMwOFP0CqBu7zcqe/ZstCLhsal0kGZdhaBR4=;
 b=e4He19e+Gau4KLAnvO2CE2PGfAWB7rl5j5m9qZnSVApq2TH9xjIp7hcLE6tmkcmK9Now
 8QRJtsadGmLUj5Ss7dyh5TzF4WG8N2q+A1fvsQaRMEuc6wYqlI97IBvuu/d9afkPnWFc
 sqbW7aAe5jxTIt0gWo3Phc1SQRZd9i44rr+7LSA6wd2STDvvXF+O2v0+4edQGL4nE8p+
 29w8emO3agn+pCzEsH8hTL94BffYDqGJmwqVhDJiKAdMXerTLJbq2Ql+cshs4SukdTrI
 uLKgWhgHdEIUkKBss3wB8ZOkhTNK5Ajc5skDdA/suyVaWl4Fxe9bbcLKxgN3zeDpi0Dl eA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 316u8qph0m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Mon, 25 May 2020 19:04:52 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 04PJ2lpX132041;
 Mon, 25 May 2020 19:02:51 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by userp3030.oracle.com with ESMTP id 317drw3q4j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 May 2020 19:02:51 +0000
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 04PJ2d6I020229;
 Mon, 25 May 2020 19:02:46 GMT
Received: from tomti.i.net-space.pl (/10.175.171.6)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Mon, 25 May 2020 12:02:39 -0700
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: cjwatson@ubuntu.com, higgi1pt@gmail.com, javierm@redhat.com,
 fsf@martin-whitaker.me.uk, mailing-lists@martin-whitaker.me.uk,
 mjg59@srcf.ucam.org, olaf@aepfle.de, phcoder@gmail.com
Subject: [PATCH 0/6] GRUB: Bundle of various fixes and cleanups
Date: Mon, 25 May 2020 21:02:09 +0200
Message-Id: <20200525190215.16390-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9632
 signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 malwarescore=0
 mlxlogscore=999 adultscore=0 suspectscore=1 bulkscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2004280000
 definitions=main-2005250151
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9632
 signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0
 priorityscore=1501 spamscore=0 cotscore=-2147483648 suspectscore=1
 phishscore=0 clxscore=1015 mlxlogscore=999 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2004280000 definitions=main-2005250151
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/25 15:02:58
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
X-List-Received-Date: Mon, 25 May 2020 19:04:57 -0000

Hey,

As in subject... Please review...

Daniel

 docs/grub.texi                 |  3 +--
 grub-core/commands/efi/tpm.c   | 97 -------------------------------------------------------------------------------------------------
 grub-core/kern/i386/efi/init.c |  1 -
 grub-core/net/http.c           |  4 ++--
 include/grub/efi/tpm.h         |  8 ++++----
 include/grub/tpm.h             |  3 ---
 util/grub-install-common.c     |  4 ++--
 7 files changed, 9 insertions(+), 111 deletions(-)

Daniel Kiper (4):
      docs: Fix devicetree command description
      tpm: Drop unneeded code
      i386/efi/init: Drop bogus include
      efi/tpm: Fix typo in grub_efi_tpm2_protocol struct

Martin Whitaker (1):
      grub-install: Fix inverted test for NLS enabled when copying locales

Olaf Hering (1):
      net/http: Return an error on HTTP error responses


