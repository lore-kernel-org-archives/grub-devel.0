Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUDiT-0008Vu-Et
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2022 16:24:25 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47790)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nUDiN-0008Qj-AR
 for grub-devel@gnu.org; Tue, 15 Mar 2022 16:24:19 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:60106)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nUDiK-0005Bn-Gd
 for grub-devel@gnu.org; Tue, 15 Mar 2022 16:24:19 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22FITXcL020317
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:24:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2021-07-09;
 bh=Hz59IAXCsbCjaNKbBGdk7oVztGg4CNSallgWi2wJ4Xw=;
 b=XG328oiQRlvX0nfqi7BKKFZJDbNWR5XGcu1QC+16t3ETctZ0muVppEEaNLOZqjIfIPbG
 jIlcDfXixmD8yNF00ACFAgHWFUtRqblPNeQYvdytfXeTbL0voIvcj6pDP2EwSjcX7gUe
 cDtW4mir3b7S+XZFkdJWkohKsNP73E5dpj28nm/eq9foPL7RSrehMnaJsjOf20+wLoZQ
 l0spJInEAtVHSVGzegkKWiHGJhU0QkIyt1U79gTsFXh6ieDx62QoV2cEiJljX0TDhPPa
 FHLsW99ZhRrce0VTNDFoOHGQP0b7voFszw3CDSktmGsyCJgnCjqgWalUqF7P8ODdLLPi EA== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com with ESMTP id 3et5fu4dms-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:24:11 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 22FKAYER027499
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:24:11 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3etunpr5mn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:24:11 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.16.0.36/8.16.0.36) with SMTP id 22FKOArD013768
 for <grub-devel@gnu.org>; Tue, 15 Mar 2022 20:24:10 GMT
Received: from localhost (dhcp-10-152-14-18.usdhcp.oraclecorp.com
 [10.152.14.18])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3etunpr5mg-1; Tue, 15 Mar 2022 20:24:10 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 0/7] Fix coverity uninitialized scalar variable bugs in
 grub-core
Date: Tue, 15 Mar 2022 16:24:02 -0400
Message-Id: <1647375849-24164-1-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
X-Proofpoint-GUID: yPYvUm0-kWlTacXqKAt2Nfr6sIhY75hS
X-Proofpoint-ORIG-GUID: yPYvUm0-kWlTacXqKAt2Nfr6sIhY75hS
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Mar 2022 20:24:20 -0000

Coverity identified multiple uninitialized scalar variable bugs in multiple
components of the grub-core. These patches address these issues.

The Coverity bugs being addressed are:
CID 375026
CID 375028
CID 375030
CID 375031
CID 375033
CID 375035
CID 375036

Alec Brown (7):
      grub-core/loader/i386/bsd.c: Fix uninitialized scalar variable
      grub-core/loader/i386/pc/linux.c: Fix uninitialized scalar variable
      grub-core/net/arp.c: Fix uninitialized scalar variable
      grub-core/loader/i386/xnu.c: Fix uninitialized scalar variable
      grub-core/net/net.c: Fix uninitialized scalar variable
      grub-core/loader/i386/xnu.c: Fix uninitialized scalar variable
      grub-core/net/bootp.c: Fix uninitialized scalar variable

 grub-core/loader/i386/bsd.c      | 2 +-
 grub-core/loader/i386/pc/linux.c | 2 +-
 grub-core/loader/i386/xnu.c      | 4 ++--
 grub-core/net/arp.c              | 3 ++-
 grub-core/net/bootp.c            | 2 +-
 grub-core/net/net.c              | 2 +-
 6 files changed, 8 insertions(+), 7 deletions(-)


