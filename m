Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbb-00084X-Dd
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37604)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbB-0007lc-3r
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:33 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:6746)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb8-0005T2-89
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:32 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9R4p027364
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=5POMZnXv035770P6eZUNloOVMXAWAsqkq1iJdhbXOYw=;
 b=V8A/1omcrozbF300CndZ4W8nmTc9eEFVBQWUMaO3CDHgKO+AeiIgOpJiSfjCOAJ1Cgd+
 LYXzDiKsppJpaHtPIsPrfG0P4oBVZvqGIvHYSH2SGxF3gezwZHi/F0BEaweaDEts0pDG
 +f8UWIS9Z/a+qSeECEiVU0et2fYBjv0eoJMM8kKO79nJyx6mdSpDcL6Vx7vYblEPximX
 n4iz3rlnAjO3NhWrUqea5xHS5bCxlCcTrFf30WJHg7+QSP8WMeAZHOSBSUFqf41GnijP
 btb7yekAoZM0aKzhHWXQkTTyBoJ+nRMBqvLVYj9s/Whxd/QlJv711PFMcusI3iR9ngai 9A== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfydqpb6s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:28 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1BQb026510
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:27 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2105.outbound.protection.outlook.com [104.47.55.105])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu9vvgf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YWFvk+3Rx3BAe0a1+ELjQLTPZ3tTZzvm7XbDmNaTXUIqF8MXLHkVR6x+C32ZzGFLXOTVey3GCy8EMDcpOEwBQn+ZWVVkyOEu03FOxU+qHsOqU9brybub55/6WpTBQcqmTGkOQLSMXPQncMp+mKHzC65Y2WTM/ERSdX3mGT1bkYKWcuBPTDgBuLCvyl8LBqZMjT2yL8Vc7JQR7OeFILC++SDuyXoPv6KU9Lwvf3ptyaSm5LD6+0l+jWyI24jI/m+L3Ax+5J+4Ycelji2jXvPbqnUHRXmPJ+GFzI6pwpP3yhm4uCIQyf0rhxlQ6nYsKo4nutKi9VTMu1+zVq77lQhOow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5POMZnXv035770P6eZUNloOVMXAWAsqkq1iJdhbXOYw=;
 b=bs027s3XqxgStv7zxu+fLXhPYCbFYZWpvaHDL9juLRfIXYAk2A00zzpCAdwMopwrbTc9GAaKNrCSZgTll1vWGsXUjZWKWXLIz8fFmb/+79J7J+MFTn0pHhkMwz/wfg19p91hHlVoFcIQQgnsGcekh1k45VZzxV+vOdaspZ7jNeG3TNIjSwspPiVmz+Lw29fTMhQCqwSl87cXhlr643667Hs3W4PHgIWO1dLe2YlobqGPwe6OaDba1huUwbQMNVlcsPPPGMbUe4rD0iGOC7YpcCxN2Qqium/VPfKFXibm0txf0DJHXzaJhwwb45f8ICkcUU3Eq78VtIGXJQXCvntPnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5POMZnXv035770P6eZUNloOVMXAWAsqkq1iJdhbXOYw=;
 b=T60P4Lgud8Z0bFeGZJYdtQAvqyTAMiFQUxVTajYnkSHIKebFOy6SIAaLj8/eKlMnb2Np1F94DO/M9k/7MAEfGITJRI5vQlqiFJDdb1cSelfJZk+ayRfGYLZhxebdKwK9SGP20KR/PIiXf35+JN/JclcPG/8opzR2c3wtUo8LxZw=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:19 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:19 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 20/30] net/tftp: Prevent a UAF and double-free from a
 failed seek
Date: Tue,  7 Jun 2022 19:01:29 +0200
Message-Id: <20220607170139.19968-20-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 658a8abd-716b-4685-a0c0-08da48a77b56
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB21807CDFB8F183B3179B8946E3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: a7VN1LTOYE9mte22qZfczRpSF9oys95xy7QhXY3lwXtGqMGsaKUI2Rv62COg9NZdFzxYWWIk6zoe8BBKDDuDlEYiHLmGwcxYEZ8oGCK1GD0xFzsEm+TScbTnMApBIy4Afy0Qv2SBKYa37O89xScGRrUixsqsbv1fZ89NIO1OmC+gebSCpYrJBDjTEgfIw4J9bizbOpLOp8gOOzhYmu79EU1PFiIIYzmak0KkGriJEokiAkQplSJ1QX3bIuQcSWtezkagYsGguR3kPg5MsDldGdUV/cAcTZil7lQKVndMIyp4S02D1VGD4rEKEyeffh7nPkRWkljK8HYdDLlXO8i/eR3xSaS8BFc6cfHRCjfPeML+Ls7bvjpTl16ZKJL4+I6Ss9/CZYCFbtPvo7Uen9BuLpFZF14ZtPHwoD1c3l06+geF2fzmx2wMj7l0Ezal1lj0AGhqjKvmSpEp51ZOY3Q++bp78mkzIh87FvrphWVdP1NfVU2vGDte2ewFVPWamyChEh+EJGykAwiqvK2S22urTmacozgoKcOXOSovmHdefBzmCDSzYiSGxrl09haXsGwRFprBV9LFOSZxkHJyT9NWd2OiTbUWH9LN9Cix+CSsBJwMkvT2NPFeWfED0ny0RVdLczMlM5L8OVGBSuNxbz8H68XOH9m2IlcyriP5CsM3me+Dn5YOpMDaUerqJvVyh5FmqrMn80UDSTo1pO4KOWxITg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/dT3tTW7aDQ0fYZl92QvtA+zwqYJVF2BTeHXAkzmdDI6MlFvDFHEwL64EXGr?=
 =?us-ascii?Q?RHgeuhJsnmGfmGFfPpjS+pTSLHtWqO+iRbrEfgXgPDYANHtX3vSmr+K/7N9s?=
 =?us-ascii?Q?xffcQ89IbwfIlrU76+xTBGkIImRX5btWLnFKekm8b6dx0ublxC1syGk862u5?=
 =?us-ascii?Q?aQo5mdXeh2TDLL/9Xp0Su0OPgVGaso6aUyUMCmAZgLMgtUH15NFYd58xzsrE?=
 =?us-ascii?Q?zPr4TklVegvUqxUrAJ/PGHLIx1E0GRiU9KbFiVoVPV1ByzHgz1NIMPUkWjnP?=
 =?us-ascii?Q?EN5UB7IZZ6af7Kyxh2AG/0YBBEyuPEeUCgIFKKCRzzI3j3dfJPCjaCNathE0?=
 =?us-ascii?Q?JxdV0xHKO2pwbVxa8kUwpjm3LfUDUA2y91MvGYRLj2fxFEKKaCg+r1Wf96RL?=
 =?us-ascii?Q?P3j2hnPgVv5Il3tarwHhtih7jdhiRLYrMJ/4dnzN2GdDjZG6WLJIaB3Xr1so?=
 =?us-ascii?Q?RP37FFOS3BMZw6AbzRqH+4IpF8YkvKxMdl6DMCZULldIhunrC8Nbz1/lIfcf?=
 =?us-ascii?Q?IlqR5dj8VjFAM3nKO2/kZMgq8mHNMpqCrVI8bgh7U7Ad8VBdRvRUWOmUT3C5?=
 =?us-ascii?Q?pVWyy555CEold4G821cyntcubz3JM9JuNXInX0XyJaA/3NIhYiZ4pU7c1jAu?=
 =?us-ascii?Q?S6bwJRXgJbpObQrzIbN5fG8jBCmEBETLy8/hJ705fWbqQiDCJEPOu4AmYSHb?=
 =?us-ascii?Q?AVWc6r6q2yqz+lw62936tK17c2GfxMvcVGGPuUXho2x1eFRvZd0lh4o0dwql?=
 =?us-ascii?Q?kb02/rCshXmIVeXGdliRN9s6Ln7Im/ANd/4jgFmIrKH75qNgzmrDuKQNVcvQ?=
 =?us-ascii?Q?aqm9gpjipGtyo4ShnnE7L9J67MQW/kDVMybrZGZTvcTbj56KH7fw2DkeYVe6?=
 =?us-ascii?Q?nutLp+XF2F4L3C8WuqEerBBpkA9PunLBIcnIGNTjUBUu2C9BKY2kz2p/m/k8?=
 =?us-ascii?Q?6r1iJPM4RyYtCYNhoQkYbdlL4puIxWOB/d2iKrT6of2njj+NSqPqXacHWlzl?=
 =?us-ascii?Q?HkA1cpoildIOEGjSigQdXp1ng7i8a/4g23n8u4rC0nMaDeiOcQEBYWtcC5m2?=
 =?us-ascii?Q?LVEDSPYMPvthpJGRqrBLaNCSi6U2ZfH3ruhcUFXa669khYO5n2VxiS/wKsq6?=
 =?us-ascii?Q?yyFyz2ffPIDKF+rZvc05MOVfuUkvHgMPbvsKP+h3cCZVZz0mv5alOUJYVeYf?=
 =?us-ascii?Q?uuwIOsNLdbUbfuW72dU4AIPfFqskyQusgmMbRXD4IhMqyAT22AEz9vZzS5/N?=
 =?us-ascii?Q?jGukLpBlHZujq/s8axuF3lNg7kyyKJ/DI1BEtldT79aqmGdmLfq8hIBjK+yf?=
 =?us-ascii?Q?7L9d38xXsaDz7QjPMnvzB6cs6wcoJwuomNdjCCq2G/LC3wivGxYa8vSBHbcb?=
 =?us-ascii?Q?jWZvmv2/dPeSrZV4wkr7fHSEUkPKxgA283cvj5PP24oCr9yahNTXY69Jf74m?=
 =?us-ascii?Q?AgVHa9ahals9F7bvkwphAU1jSPhOa30qKVRZZGADDhH3WnADZStZMf/8lR63?=
 =?us-ascii?Q?SZYN32Ls1xeQivw7+vxn0JT0kKNW/BP+orP+0hhuofpOsrQ3edQPCzWjL4ym?=
 =?us-ascii?Q?oIlPbpV5kWvocbW37tTbzv/4g76R2T7Td5tEJZmNcac7ZCt+GusxByytu9+5?=
 =?us-ascii?Q?YVIjnOinSO5kvZ3BE10Qz3y+RvlY+VhPtR0Fv3s7wHqmUfW1sb9HGQPrZp0B?=
 =?us-ascii?Q?UrBN8+oGOyVrcQP8NryCNzfYZZIFeYTjfUPGW8FT61SoLQE8pVD0LzirnyKo?=
 =?us-ascii?Q?ZBgCq6ghqAcPRMmmKoKbtV2YLjnG6Ug=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 658a8abd-716b-4685-a0c0-08da48a77b56
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:19.3765 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TVZxba8sAgwM/7hJkgL4vLyyGHRBGcmg+gxusQ9BukHGYWkkkhK74aomOBUKADmjzJkBvvhsiqxyCrTisE7xyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 bulkscore=0
 malwarescore=0 mlxlogscore=988 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-GUID: _xpwEQEmCIuyWIjM5SicHopIXMJVlUZV
X-Proofpoint-ORIG-GUID: _xpwEQEmCIuyWIjM5SicHopIXMJVlUZV
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:33 -0000

From: Daniel Axtens <dja@axtens.net>

A malicious tftp server can cause UAFs and a double free.

An attempt to read from a network file is handled by grub_net_fs_read(). If
the read is at an offset other than the current offset, grub_net_seek_real()
is invoked.

In grub_net_seek_real(), if a backwards seek cannot be satisfied from the
currently received packets, and the underlying transport does not provide
a seek method, then grub_net_seek_real() will close and reopen the network
protocol layer.

For tftp, the ->close() call goes to tftp_close() and frees the tftp_data_t
file->data. The file->data pointer is not nulled out after the free.

If the ->open() call fails, the file->data will not be reallocated and will
continue point to a freed memory block. This could happen from a server
refusing to send the requisite ack to the new tftp request, for example.

The seek and the read will then fail, but the grub_file continues to exist:
the failed seek does not necessarily cause the entire file to be thrown
away (e.g. where the file is checked to see if it is gzipped/lzio/xz/etc.,
a read failure is interpreted as a decompressor passing on the file, not as
an invalidation of the entire grub_file_t structure).

This means subsequent attempts to read or seek the file will use the old
file->data after free. Eventually, the file will be close()d again and
file->data will be freed again.

Mark a net_fs file that doesn't reopen as broken. Do not permit read() or
close() on a broken file (seek is not exposed directly to the file API -
it is only called as part of read, so this blocks seeks as well).

As an additional defence, null out the ->data pointer if tftp_open() fails.
That would have lead to a simple null pointer dereference rather than
a mess of UAFs.

This may affect other protocols, I haven't checked.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/net.c  | 11 +++++++++--
 grub-core/net/tftp.c |  1 +
 include/grub/net.h   |  1 +
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 2b6771523..9f09f8e48 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -1521,7 +1521,8 @@ grub_net_fs_close (grub_file_t file)
       grub_netbuff_free (file->device->net->packs.first->nb);
       grub_net_remove_packet (file->device->net->packs.first);
     }
-  file->device->net->protocol->close (file);
+  if (!file->device->net->broken)
+    file->device->net->protocol->close (file);
   grub_free (file->device->net->name);
   return GRUB_ERR_NONE;
 }
@@ -1744,7 +1745,10 @@ grub_net_seek_real (struct grub_file *file, grub_off_t offset)
     file->device->net->stall = 0;
     err = file->device->net->protocol->open (file, file->device->net->name);
     if (err)
-      return err;
+      {
+	file->device->net->broken = 1;
+	return err;
+      }
     grub_net_fs_read_real (file, NULL, offset);
     return grub_errno;
   }
@@ -1753,6 +1757,9 @@ grub_net_seek_real (struct grub_file *file, grub_off_t offset)
 static grub_ssize_t
 grub_net_fs_read (grub_file_t file, char *buf, grub_size_t len)
 {
+  if (file->device->net->broken)
+    return -1;
+
   if (file->offset != file->device->net->offset)
     {
       grub_err_t err;
diff --git a/grub-core/net/tftp.c b/grub-core/net/tftp.c
index ebbafe7a1..ee305e18a 100644
--- a/grub-core/net/tftp.c
+++ b/grub-core/net/tftp.c
@@ -400,6 +400,7 @@ tftp_open (struct grub_file *file, const char *filename)
     {
       grub_net_udp_close (data->sock);
       grub_free (data);
+      file->data = NULL;
       return grub_errno;
     }
 
diff --git a/include/grub/net.h b/include/grub/net.h
index db21e792f..a64a04cc8 100644
--- a/include/grub/net.h
+++ b/include/grub/net.h
@@ -276,6 +276,7 @@ typedef struct grub_net
   grub_fs_t fs;
   int eof;
   int stall;
+  int broken;
 } *grub_net_t;
 
 extern grub_net_t (*EXPORT_VAR (grub_net_open)) (const char *name);
-- 
2.11.0


