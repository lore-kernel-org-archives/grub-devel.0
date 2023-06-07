Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q6i14-0004BX-40
	for mharc-grub-devel@gnu.org; Tue, 06 Jun 2023 21:31:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1q6i12-0004Ax-Dw
 for grub-devel@gnu.org; Tue, 06 Jun 2023 21:31:13 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1q6i10-00050q-Td
 for grub-devel@gnu.org; Tue, 06 Jun 2023 21:31:12 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 356IYmB6032156 for <grub-devel@gnu.org>; Wed, 7 Jun 2023 01:31:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : mime-version : content-transfer-encoding;
 s=corp-2023-03-30; bh=vrI6YEpUP0wCRaxK6bp3+vHF3JKyGisYE7u95jbDUhc=;
 b=KdK7l1G76PUBwfTEgQXIzzZYHDUOwoQxta2fNRkHaOqTP6QWJ+a89FZjTpzBEU3w/KNh
 Julwete7nFLKqHaUv3ItEhyI357E+Iwk642DtwGTkTxM5dgwxO+XBCPP59t51jej/1uF
 s4riLTJw7Hx8/73afporAOsyZ5fICi/QLJzxMuqJOaZoHq49nCCEKzBdGdFkQ0qzuPnb
 5JANeQNuMO6v6d7FAarhLFg/8i2QoHirpPQGidimaJditqW3y5bTRoTeHC5bVXKKTu7D
 FCZjjKwZymCVKrykjuVbp4ebuAhW9FBrUi1nH+zIOPgFfu5lWR11z0nPfi2MC0zULYHF 0g== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3r2a6r8pb9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 07 Jun 2023 01:31:08 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 356N94jS037297
 for <grub-devel@gnu.org>; Wed, 7 Jun 2023 01:31:07 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3r2a6gkk99-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 07 Jun 2023 01:31:07 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 3571V7L3021727
 for <grub-devel@gnu.org>; Wed, 7 Jun 2023 01:31:07 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 3r2a6gkk8v-1; Wed, 07 Jun 2023 01:31:07 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, lidong.chen@oracle.com
Subject: [PATCH v2 0/1] fs/udf: Fix out of bounds access 
Date: Wed,  7 Jun 2023 01:31:05 +0000
Message-Id: <cover.1686100317.git.lidong.chen@oracle.com>
X-Mailer: git-send-email 2.31.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-06-06_18,2023-06-06_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 mlxscore=0
 malwarescore=0 adultscore=0 mlxlogscore=905 bulkscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2305260000
 definitions=main-2306070009
X-Proofpoint-ORIG-GUID: vhk0C60NEy5qHRyHwGtP_uVmhstaW-GQ
X-Proofpoint-GUID: vhk0C60NEy5qHRyHwGtP_uVmhstaW-GQ
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Wed, 07 Jun 2023 01:31:13 -0000

Thanks Daniel and Darren for reviewing the changes. This v2 addressed
Darren's comments.

Lidong Chen (1):
  fs/udf: Fix out of bounds access

 grub-core/fs/udf.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

-- 
2.39.1


