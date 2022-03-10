Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSSLB-0005Lt-V1
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:05 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36596)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nSSLA-0005GO-GJ
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:04 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:47866)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nSSL5-0006k7-1C
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:04 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22AMxEjf004098; 
 Thu, 10 Mar 2022 23:36:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=VIwd7Axha7cM1/8lV4rLQiwTywiIGdVqb2TiX10tvng=;
 b=Aa9y21JqTfDh05eh+uMsQFRny81Djh78vtYvX0ComT+cKeSuvuRjgyKMCMnLCTsnFt7r
 RqYBnOgmbKp7tM3LrWPSPTL5Uf0xPoAIxEyRKnR+GpEdeAoZawm1eZr3ppbjETrjX9lH
 1i6mP1SbX2AqLkgK9217wethLsofYyO3Yt/D0GcU3KMMxtENu1TKlJAB3ist89/cHEyF
 nTMzEsqiUpbuC8Mpk8TNcSjDo+D9llii+zEsHY/rRs60w6PwfVbR9Txm40/YyMMlDkxZ
 pTu6vO9ZoIGX2C0B9xqhHsre4Xixoh8prFr7jFYaEr7Wg/bliH/TQIKcr7pKwkgsMGdv bg== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3em0du6y4t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Mar 2022 23:36:56 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22ANRXiK183613;
 Thu, 10 Mar 2022 23:36:55 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2170.outbound.protection.outlook.com [104.47.57.170])
 by aserp3020.oracle.com with ESMTP id 3ekyp3vkbq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Mar 2022 23:36:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=d9+tAgIg57HjV0mAM7qnqZmDp1ueCxhGidFM2evOsYH4fWTHMLueXeuHDGXcMdQgIUPVc1vAHluOIHDnP7EacJWnF7urWloXatcs4FdH2jjlcayHmr7NZI4SCvWKBFLLqzL1XWHqQGcvT7CFqY4ribc+3pQx5ouKemu5uGSZTnUYHNF3K5Akg+yZZD77VW6g1Xv9rMf2xp6PXCPSsqP14+UXuipXqCTW8tYpXYYnhqtMIaW90crf4ONgUU0CCyjm/6zyik9+LEScNxhgRJ+8NGLamH7FfZrhATELMEbb/QlK8NQaT60rIdHLUMlpBYKapCLH1oAYU1IKy9QanIuGtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VIwd7Axha7cM1/8lV4rLQiwTywiIGdVqb2TiX10tvng=;
 b=h2RSsOG2Or/mDu78uXjBxjnFNIoUiVDSRLQNvLZPqo5SBg4RotrBxaAIl+0Nig+kHq2WJ6JSHIHewGy2az228+KzVYHVuRzOW8b7w4uLcCOMsZY7YhuTu1/gVLsvL2AT6cOFPUHjGJpYIilIKIYOGOLn9hinJ8VJ1EykU4cMtAVWiJy7/yUlTiRvxa8g47io3HjKpmf4okkdqmLGs61r08LaoyWlaWxO/nrhjEbpGAwzR3KSR8/sR7Hy//DWy3DRZmRcyGkEWPmvSm1lHpNkg0djfjBNJ+kBUOyXIiJxyXfHEQ7l8PoVW2c/V1X0MRK4LPlui1xD6QNM5ZR3Wt7Yww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VIwd7Axha7cM1/8lV4rLQiwTywiIGdVqb2TiX10tvng=;
 b=oDsAjFZVsr+6QQQX+7BU3dbkiKoA+mXsgOKPKZ6Rr6rtWe1vD+UjFN1WZhNmjlyprycR7dNjPbA8BRCDcmUfK3eq6UvHzOwYRMRNxWC4utrnM0S8j/YdxzDhuAju3n/YDH71ROjp1MOu6FvhL6gGwxnoQqetKm792kVhhsajP+w=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by MWHPR10MB1871.namprd10.prod.outlook.com (2603:10b6:300:10c::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5038.15; Thu, 10 Mar
 2022 23:36:54 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152%9]) with mapi id 15.20.5038.029; Thu, 10 Mar 2022
 23:36:53 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: development@efficientek.com, rharwood@redhat.com
Subject: [PATCH 5/6] configure: Drop ${grub_coredir} unneeded references
Date: Fri, 11 Mar 2022 00:35:59 +0100
Message-Id: <20220310233600.25910-6-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220310233600.25910-1-daniel.kiper@oracle.com>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0002.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1d::12) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0c85252a-eaf2-42c7-4e78-08da02eedb98
X-MS-TrafficTypeDiagnostic: MWHPR10MB1871:EE_
X-Microsoft-Antispam-PRVS: <MWHPR10MB18713F335609F0B5C45A1A9BE30B9@MWHPR10MB1871.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: tspgFReL+MrmudhLLbcCFY0wYKnMG66iBYNRGLM8toSf3jO8K6owpP5jHZAPAS+pD1pJLWkeYahMweSXPL9/v0pOpL1vIsAs6EdlszHHZIPylmOyzybk/1p5LNL8bcVCJvGP/Q3ebFaee9RCg5Yjryc57H5MRVafZWlqpCIhjgCZ64b1Mvzx6qXX4tka75hNRbt9+CijomGqpEsTjKV5xplUmCoJLaOxlTim/MjQhmI0NzB8ZkZabnYAo2skKyHJ2B04XLlfG0a6ftvRrfFzlG3LedzZou08haUUzAroHF7JAGX69PJ5VTvF3aYqRVHyE1X8j/idCWcQ4ev4Wx8AjvIN6ppKuKEcF5ZenYNhynPuCfgKIeK0FuF39U74G0Y/aJOe+STO3OHpbtwJmf6cxfFKmIFq+PiKnRo9VatSzqINHxZtq6sGmAjxbddUSh6KxmWb3+xCCgudNdRZ2KgfiMJiGlKpTOrloREodo+YouM7GR/kg1AVzuGS4ZS81I4bEhLPBWl5HwKPQyAEEw2AIMgD3QtcsLB4gC0S10YonEmkjvMbih8AOLUBrDSxRnqvLBujC/cxBI3eMMvrpYzd+s+pbUzmGtTqyx0tBc0X3YWwQekziaTdSDg3p+vsI8fW/nczWAQdphkFmfw7/Vl35fZSXFR8W4PNyzfCE2JrvnIq1OGDShrnb0U2KiNj+I+rC+aRySnaVLk5xBxEG+X5AxXs1IrxuA8eI/IVfrze3/8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(6512007)(1076003)(83380400001)(6486002)(2616005)(186003)(26005)(66476007)(508600001)(4744005)(8936002)(66946007)(8676002)(66556008)(4326008)(44832011)(5660300002)(2906002)(38350700002)(38100700002)(86362001)(6916009)(36756003)(52116002)(316002)(6506007)(228453006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wYR9iW6Qkp1WLx4NV/A22vsDNnPge7Wrxtpjc1mQHcFPof6Fzlyvl5dPJoCf?=
 =?us-ascii?Q?YzT16mCJqJdV4s7gUXjJMVxFslrj7emhQLfmTXDJaFxWG97wAjVbDIR8rml4?=
 =?us-ascii?Q?jUM8DszX9wa7w9x3gEoWwQ2P8WQcbQU+0GVx6gipOkPX0ScBxVphSpndsxGt?=
 =?us-ascii?Q?048R96xPYyJ+C+03o5OUW18Eyy+ATFUIqox5pfDfVl0at0yoDzff5OyD8xOy?=
 =?us-ascii?Q?rS1H+1okUOFbE3JqVq/6Ij5MavHDKYZnpgJtN7jq0jq8bsVJRhHDGXJ8qbpP?=
 =?us-ascii?Q?IQn+nti4NhUQ3s5lqFsyhealbioBhyy4XDVSDzQQ/bqUZVIQO2rwGmmdAQXd?=
 =?us-ascii?Q?iwFD5R2SECyEwJ5lV7ndzInTXu0Cm5MmRy7Fh4w2iGu7a2pMulJxWsgmeIAX?=
 =?us-ascii?Q?Eyx4wylCxPkl0DMnvILBe0Iq+w59Y2Z9OEkB/izkhXwzRJL1lU3q33lgIUz6?=
 =?us-ascii?Q?MvypfuP4VzUaqZfdTp2vkajvGdOMeqWr58qvmH7vH2lSzO/TfL6PNXxj6yDl?=
 =?us-ascii?Q?MY8eh3r5iglIgr+cqx9t2mAR56njBocs4O2ONl6MFnL0N1xwtajnZYNI6Y3E?=
 =?us-ascii?Q?FMIQxO7VGvA78I1b/wIg9rkfFIzNOXg0cTIkZ0TBvg5R/IpixZby4OLb+yH2?=
 =?us-ascii?Q?v0MTyhcOSIoZIvplTuY5huI5mV+ahZC1ptvCMu7TfpBEjYIiYUCOtcvqQxgF?=
 =?us-ascii?Q?imqWRbY9a5YjU6HNph3UwLjgJSSfZUNT6xThvHdP9Z9U1VvKrZwggyYOnj4S?=
 =?us-ascii?Q?P7z+rdEQZ7hwZnNg6w1+ePwy9h6R5tdeDleM5P/YZDjBG1lEMNkSqRomL13B?=
 =?us-ascii?Q?sXCgPjkfKYODGnkWgB15BAxt5PYXZwXkGo2RAUxTY6toLku6HH4sfwkWSQ8W?=
 =?us-ascii?Q?BYQBwUgYBRPcmJPuN0mshQZOcYQ2ekJqjbeHdfazi8DBeb9Xoo7zNNEgg8z+?=
 =?us-ascii?Q?goxbBxvHx0fTJn4mooDxePLVc8rJQ7w3Rzou10/1LbmujIcVroYNjIrf2+9k?=
 =?us-ascii?Q?vFDCKXRzYmFy9KGvw7AZ1vwKtePitFnbbwlx5YLW6EvyMkkYXv26TL8D1TRi?=
 =?us-ascii?Q?VIKuC2/2//2oXFhVBSqqKwWrOSry19plFJ1l37QDEHeyEA//RTLchxii5Tvl?=
 =?us-ascii?Q?20CuGsCpPuJXcnnpWK8sfUgZbnVpTS0agnlEvyOPaUmEHGBzweOROKygmPxK?=
 =?us-ascii?Q?qcRPVx7pyF93DdFSxpihI4Lccjx761e7o2JIxpL0NcVtKOejRRbe2/TaxjMN?=
 =?us-ascii?Q?XVuCA59BbGbpWT1wP3qO6UsFRKfGZExtn4iC347JjhKHsZf4BnL2BdqYyn15?=
 =?us-ascii?Q?AW1/rakrFrgnjVxRPTwRJs3/9fIK4SdmY89wSQXzt1XHCGK67EQIPDVuC576?=
 =?us-ascii?Q?6aCwwNc/kblya5nqCExukzfgOp6twbcmnqSDhjnOsnWnKb5i5ERAmHYic2La?=
 =?us-ascii?Q?1YXpVRDiHsIM2hkskxSHNAvKuYWp9KivKqj68JhFardDdcrXv0VIm/oaGE8A?=
 =?us-ascii?Q?b27NfeQ+g7q7UjMcScXYAO9yj91SgMcsFUsr3pb0KvqYsKRt7woDiKnYGlib?=
 =?us-ascii?Q?Hgfsp1teJaEGDIFLym8dp3STomVXV9KRprSsHSmOTCEVbqgi9YlC/6r6Vat6?=
 =?us-ascii?Q?oEZMbw3IITuGa3wyRroRT1I=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c85252a-eaf2-42c7-4e78-08da02eedb98
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Mar 2022 23:36:53.8666 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ekM/BOdVqhp/GDHM0hRIj9WoVr9GgulKAV+YtWetqXue7HY7/EPxi0nbbVFXnGa215Zol/RH9ldKMbybV7wGEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR10MB1871
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10282
 signatures=692556
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 mlxscore=0
 bulkscore=0 mlxlogscore=892 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2202240000
 definitions=main-2203100117
X-Proofpoint-ORIG-GUID: coVqQMjmGn6pwEOIrntxa7Wcv_ErjXr3
X-Proofpoint-GUID: coVqQMjmGn6pwEOIrntxa7Wcv_ErjXr3
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Thu, 10 Mar 2022 23:37:04 -0000

These are probably stray references left after earlier removals.

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 configure.ac | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/configure.ac b/configure.ac
index 50f7bc6a0..560d40515 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1128,9 +1128,9 @@ if test x$grub_cv_target_cc_link_format = x-arch,i386 || test x$grub_cv_target_c
 elif test x$grub_cv_target_cc_link_format = x-mi386pe || test x$grub_cv_target_cc_link_format = x-mi386pep ; then
   TARGET_APPLE_LINKER=0
   TARGET_LDFLAGS_OLDMAGIC="-Wl,-N"
-  TARGET_IMG_LDSCRIPT='$(top_srcdir)'"/${grub_coredir}/conf/i386-cygwin-img-ld.sc"
+  TARGET_IMG_LDSCRIPT='$(top_srcdir)'"/conf/i386-cygwin-img-ld.sc"
   TARGET_IMG_LDFLAGS="-Wl,-T${TARGET_IMG_LDSCRIPT}"
-  TARGET_IMG_LDFLAGS_AC="-Wl,-T${srcdir}/${grub_coredir}/conf/i386-cygwin-img-ld.sc"
+  TARGET_IMG_LDFLAGS_AC="-Wl,-T${srcdir}/conf/i386-cygwin-img-ld.sc"
   TARGET_IMG_BASE_LDOPT="-Wl,-Ttext"
   TARGET_IMG_CFLAGS=
 else
-- 
2.11.0


