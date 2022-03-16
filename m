Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUXOo-0007NV-SH
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2022 13:25:26 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49638)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1nUXOm-0007LU-DH
 for grub-devel@gnu.org; Wed, 16 Mar 2022 13:25:24 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:40728)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1nUXOh-0004CQ-CA
 for grub-devel@gnu.org; Wed, 16 Mar 2022 13:25:22 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22GFCKqV011495
 for <grub-devel@gnu.org>; Wed, 16 Mar 2022 17:25:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2021-07-09;
 bh=HCa9W8U5GkirZ6TnCzQZ/xeuG/OMpMe9w+NlRpewhuA=;
 b=P6s114+ZCVoG1ogCqwBwu0LPfezzKepF2UC8TaUrSJ+7Eq0XSOv7yrPEXbAVY+ykmnPy
 Nu61W3hzftNU4Ei3sQjwksLiiUcWmlcvclxYlgBWWCUl0j7HHbgLsEHBCzcT+5NtFIXt
 dOXFg/FhWs5zofe5V2jX7MaxJtcU12OVrheXNk7Cz5DUfPgD9y1ENafU8EscQKvLBZbF
 kTkWETFp7oL+gjazkNIqdi6uni2MJlwwjXiwLlYNEqMcpSqdKYYcvl8sSwjxdF3HGh+q
 3QrlI8WqYXAF6P+1AmPBtV1FVBw1nk2a6edgB1QucghN2AmBaZ8aA8GSTZUvVmaXkFTX QQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3et52py0qt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 16 Mar 2022 17:25:16 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22GHAXcF037335
 for <grub-devel@gnu.org>; Wed, 16 Mar 2022 17:25:15 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2172.outbound.protection.outlook.com [104.47.57.172])
 by userp3020.oracle.com with ESMTP id 3et658u8tv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 16 Mar 2022 17:25:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jsIaAw47IuGBZHlv22D92U7JaFuuB6oZn+Fi4lIHdXpoZ6NlRvMtC08iqbeRU53JZNUdYnD+mPfLYAcfdlQG3ZurhjwfV52ERCpIAP2D/DXnJdG/vgu1f28nCqsv11tLYSztTBkR3jLnANYm5Q8W/I3ZZMHm81se2L0XiPILFX2qcDxSwVjAPoYvEdfF68Z+oNercZdiPGf/2ab6tn3kLivlKrQo0joy5jYMigEjHoEmid1QozUL3LlQrLECYr5myfF6713mDMkiQvBNt/eQ4qNUAh+6OCaQ7D/4c/aHabkCTurhibVbaP7MMsQZGPMOi9L1VSdapEcK4SwAMAlFQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HCa9W8U5GkirZ6TnCzQZ/xeuG/OMpMe9w+NlRpewhuA=;
 b=X0n7Tnr3FnYIqymY4gHJV3PmgzwGTCvI+LqSGN6EAjk2IxFP5DGF2YoTaHyjNOE/GssJb9HRP2dV+i2rNuNTTCjf3uARk8hHZDLqcpP40k57bEfAlD9aKY7Hl+2gYflG4Wf/+oHjH+xhGiqcDBDggWAiXXduxlBgdVIaA1p1e75rlHDz6p5WMpsDPgErAIlC5W4xQmygO3AqqDkWO5Jn7UwSSihfKIw4Htj29cZng8M+EIuoPAAueSSsLo/a3ScFUhDQbmGuXBtL8E9Wn3yRAoxgTDagD6eYYJW4tCgVHvAMSeYXqZHo2rj1drUpHYriB/NCWthc0wUA9pOoil3xbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HCa9W8U5GkirZ6TnCzQZ/xeuG/OMpMe9w+NlRpewhuA=;
 b=JGfYujuNOLMa1KKYd7vaZPTaaKqaS9gXuLsQFq7z52MtLjLD+Ib7FLefya6C7FBgNTHzU1YKT3AsM/aLYVctq0kGvisLF4GYmVolXzjt+9CbPSZrysAEgtPYBEszb93NzpFdXF6lpfB8xz2zyArEVEq+t0cbKqrOIk+neBJjzpA=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by DM6PR10MB2890.namprd10.prod.outlook.com (2603:10b6:5:71::31) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5061.26; Wed, 16 Mar
 2022 17:25:13 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::dd67:ca23:16c:36c3]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::dd67:ca23:16c:36c3%5]) with mapi id 15.20.5081.015; Wed, 16 Mar 2022
 17:25:13 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: darren.kenny@oracle.com
Subject: [PATCH 1/2] grub-mkimage: Only check aarch64 relocations when built
 for aarch64
Date: Wed, 16 Mar 2022 17:25:04 +0000
Message-Id: <a0802259765b7304c38d9b48cad152fcd970ef19.1647451397.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.27.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR11CA0072.namprd11.prod.outlook.com
 (2603:10b6:806:d2::17) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 05e3a975-1e5b-41ba-d8dc-08da0771edea
X-MS-TrafficTypeDiagnostic: DM6PR10MB2890:EE_
X-Microsoft-Antispam-PRVS: <DM6PR10MB289018C1BF864CA7DC20EF8BF4119@DM6PR10MB2890.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: BhB3H4sOhly62KQgrtfj3/RxbG+WgNT2uxrZ+/A1tYlwtWf1c6s1BMGRRpNFAe6Ws5nr0IdKhTG1U3mjfu3GdkNUmiZXBtgQlOL/XMJ9xWcUElmxD4FEMwqDXLziKQCC+9myqbE35wVffOYpImD9ar11LfFOIFm1gZXtGHK29+o7iyYWbxUZQO2toXq6iZBNlmEGlb5vZb/5DFihAWOEzbc7vVYLmfOL5Me20IVbsfZADH4N8zriO5G5VgvYpA3Qoj3JzHqW8QfEsNCQaQICNNjl1GwYdQj6g9Qv59mL2qFW7OvYezcm7xlJO0dWbvEs25YxmkmCHDEyElcpWh9NZiwxegbmblnwbFQx8cMoWe40LGwGYn+a+wqZTk2xsBB14BYZzIv3R1t3WRzC0q49ET5A/KcCam+ltMXbx/uyJpqhR6rkwAqOCaeuRZH2uYPbKLeJxdVlRWzh4AVFuWwrYbT2EOi76ntASrtVxcBWQN1XqNJg8rxonOTZUhbTW3RTQvDe2Lw1T+GmP+FgO8pMmu1MT8k5pxE+iVAh/7zSN52PFgWNW81mBHCx2ovEGPCS5az/6hvWW/xcQNicN+tO9OMePWmuExIcPihEFaX0LqZ6/piCCuYB0xVEvGAud6KGumFdlBARrHdEa1WAChVByyoWXS+Wc+oi9IucRt/lWBFxCrIu0QZ3R/DDaL0JLfcI1l2/rokLruOW94+GOZDw+Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(38100700002)(6916009)(316002)(36756003)(8936002)(44832011)(4326008)(52116002)(66556008)(66946007)(6666004)(5660300002)(2906002)(6512007)(6506007)(8676002)(66476007)(86362001)(2616005)(26005)(107886003)(6486002)(186003)(508600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZTmBVRrh+NNzuUu5mXKbfOHeElh6OJ5n1H5V+qqvSE1KWjaDG9AWT7Ar/X/h?=
 =?us-ascii?Q?swS7eDL07mHoZfk2oaqqWbgClqhrtnzOlHUduApu7BFA2FOg4FGvd6/zOANg?=
 =?us-ascii?Q?AuIIY6lZ83CtgMjFSsjIBDwIp+Sde3I41wj6NFdEOxjLHsfqc3AwvOPlOIpR?=
 =?us-ascii?Q?op+/IfdimX/QWf53jnvqu0ya1dR6ef8TTLNgwCMRcKs3f9ccM5l7nxD+8ZQE?=
 =?us-ascii?Q?tiFFsbkzMJVYIplmTRAy3mfRuZfLSm/uI2MC2tnWA6GrfwglE6VTDy2NgOwi?=
 =?us-ascii?Q?MzY5t67M4sdOdotwToMN1hPoug5CtsdGChlhB+0fykGCIN0ZcOUh3uulCgOl?=
 =?us-ascii?Q?RnVyYIe8k9GgSUZ3C+MzBRL/81rdmWXpEweEPZVWp4JHgGcwgfzAmxmA6QtT?=
 =?us-ascii?Q?zY8wu/BhZPQEd1WsTOhMV0gAN0a+40XLA6ez5eUf8lfe41la8aOO+beCuz0i?=
 =?us-ascii?Q?1W/9yr8TnHoupmK0TgtMDth2mn6cbHfo0RRIsUhE401SXnbgFbom13mAX3W5?=
 =?us-ascii?Q?9448oZxdIykH4CkyOJ8zfOFnBAYZ2zc793unprAbXoTog2mo34dYgfBfPN6U?=
 =?us-ascii?Q?cyOR5+iPr+05FJTKbl0zjuPo0yk9HmmI7KEzEHjU7zIO+4wU5q4OaqLzBWWD?=
 =?us-ascii?Q?T1BJhjEL7/pPmqBl1ov29kJraxkTSCsUzabYHB7ymYFj9Yd8DAq5YvnR99Zo?=
 =?us-ascii?Q?fjBmNv6Gepq5d+U+uDtArnAXupkxta+aOsoyGosEHQ7OmffO8dvN3edRXFM0?=
 =?us-ascii?Q?tsErE/FB8jBQmE1SEqMdHfNnys1JPWz/mQAPwUVTqkanWxNbMNqPwOo+mDVS?=
 =?us-ascii?Q?EICA79kcEoATdTDXgcwqtvaiD+4aYs3V9pz/wLYq0gQK5iP1LOf6qCwdA+wQ?=
 =?us-ascii?Q?yUbKCZfvizYSJRanEy9O3hxUFuvMdVliXqvC2DP+HMRpXWoeiYJGS6G9hQAt?=
 =?us-ascii?Q?nqp45oZdN1dM+qgTBMa7Owi8tJbPnyXr3U4nXhuaup9qJRrqy2sH5yjgwh0T?=
 =?us-ascii?Q?lWpFbd7Tz/hyorQpndXggF4t7tTov4npsCq5jnRSQuPIWSHAWvVOwEYMHjsD?=
 =?us-ascii?Q?Su2bxN1S7WieWYhAmFvdvmUTPJrICBCE4xUZf+P8moeASpJHfnEskSVS/D8i?=
 =?us-ascii?Q?aCbcOaNyt06WcR0voTI65g5lebYXE1+MZpC+hMYOIOOgIlqHXOgRWmerP29r?=
 =?us-ascii?Q?8oX9WV8ua11jiMjC/6zbOW3+x7Qnboy655ALNv5snO43XKpPYNovgLTBub4U?=
 =?us-ascii?Q?UMRCI8ceet6j3os4pcNtGjq6PgKHOndtl9aTuVXrerxCMkL/JQWXesNnFan5?=
 =?us-ascii?Q?bCc8CiQ2QzwB2mZYN+zgTFGFidWfnzBdN68178Wlefjf6P4yA8q8K+QTi/5Q?=
 =?us-ascii?Q?zI6EWLaK/5Ix8TkAwqeLGbAIUJQMhGx5cnVzygscr/8G5cJwoHfTU1X5igas?=
 =?us-ascii?Q?qCHRw+XJJ8/4VE9/LIFc0UFoc3cSaoTGNblxFkmSZLMSXcpPDFqshg=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05e3a975-1e5b-41ba-d8dc-08da0771edea
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Mar 2022 17:25:13.1886 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GjrVhY9e0t+Dvb1lMQSiUkZmpema/1M/ha8+dg51FA6jwEl+ULX4Hg30K1gmSvUUWG70rbscv08egGH6tBkDmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB2890
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10288
 signatures=693715
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 spamscore=0
 malwarescore=0 adultscore=0 bulkscore=0 mlxscore=0 mlxlogscore=999
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2202240000 definitions=main-2203160102
X-Proofpoint-GUID: ckTGtFymHq4a4Y1XJ4omqGoG_oLmo8X_
X-Proofpoint-ORIG-GUID: ckTGtFymHq4a4Y1XJ4omqGoG_oLmo8X_
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Wed, 16 Mar 2022 17:25:24 -0000

Coverity flagged the switch checks for R_AARCH64_* as being logically
dead code, since it could never happen on x86 due to the masking of the
values earlier in the code.

A check for building on __ARM_ARCH (which gcc and clang define) and for
MKIMAGE_ELF64 (which GRUB defines) has been added to avoid this dead
code being built in.

Fixes: CID 158599

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 util/grub-mkimagexx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
index 9762bc80e40d..9ff31083f746 100644
--- a/util/grub-mkimagexx.c
+++ b/util/grub-mkimagexx.c
@@ -1631,6 +1631,7 @@ translate_relocation_pe (struct translate_context *ctx,
 	}
       break;
     case EM_AARCH64:
+#if defined(MKIMAGE_ELF64) && defined(__ARM_ARCH)
       switch (ELF_R_TYPE (info))
 	{
 	case R_AARCH64_ABS64:
@@ -1666,6 +1667,7 @@ translate_relocation_pe (struct translate_context *ctx,
 			   (unsigned int) ELF_R_TYPE (info));
 	  break;
 	}
+#endif /* defined(MKIMAGE_ELF64) && define(__ARM_ARCH) */
       break;
       break;
 #if defined(MKIMAGE_ELF32)
-- 
2.27.0


