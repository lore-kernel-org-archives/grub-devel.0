Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfNzq-0000DT-VX
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42160)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzo-00008Q-O5
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:12 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:5464)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNzm-0002Xw-Oc
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:04:12 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19QDxIY1017058
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:04:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=LvmT4qwbz6f1XNFN8D3M1/ESJMpY5nWg5HKE/CV8Rn8=;
 b=wnKeyOnKVsABv1MqAWutee4QprSB+eZ8oPl++z5n3SnV36xf9w3Rs5HeQXncm4xWdooL
 /oevFTJ+UTENGmXd8mHNQC3bOIEouSXMCLLXMe+87nl1jgQe539s2NYWgw6AjD999D89
 Z0T99pSsKTIBLvpz+KVIioTV/sqpkTtT1i8BLAxXSNFK0Ll76urvNCsucqK3XSd17xQ9
 CL8AVDMeAkD8helQAc6UyiN/XInDf+/gyZXvowCdffwOWE0QwGxCtGXi5n2rKqZh9hUV
 mWsT1pidYvjuSk0I056jASAqy+fg3gZRal6REjPiBQyTr/USTb+2vsDPNljgrNW+CsC9 Ig== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bx4g14937-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:04:07 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19QEjWPS047707
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:14 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2109.outbound.protection.outlook.com [104.47.55.109])
 by aserp3020.oracle.com with ESMTP id 3bx4gb4sm9-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=OZKRVFZUIgW/EWyASvrRij6gDUIv04jYHoV1BoOXOePnK/m1SyR+LOMrC1r2ZU56Xy7r7qwRjKRPuOk/qNM96Neu5/1owClf1tIFYBa+nHB197uE2XojsnbmQNtbXzZSyfLFLaahRTb+8Ldu+4FlpJZaNzrCnk+2qMK7DBVKUbgocnT3dYRtNplhFu491Z6XKJpFij+QcUbO+ubMaLnYrg3bWL7sMOZ27enH6fxTZ6tAJ0YK5ZggZ95Q0GKLrOC2LkcxyIIaNZFAzZU/ADpJQi+qR+LTE5kEL54sVUB2KxN6YssIX5G4rhWYJr2qKRd6QlY9znCHjFUsjx/zIB1F3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LvmT4qwbz6f1XNFN8D3M1/ESJMpY5nWg5HKE/CV8Rn8=;
 b=QjS+q1QxRDQGQWvlQCtfDIx/yDW2x2ewo6A+CBlTIGENoKRcRSOfCMoD2iZYYP4rewTJbKONrvHLnt9efPij5Rif+7ItQughvkox0/gijDWlTn8FjT+sIT2GfusSPGLSgLUScvPk5A1nCd5aWHVfYg6JmjVHLnX0aMhz7dARPgpxIpZ/xls0ybl4LtVNtYuJJvRJpLaMcG/b7ZMf7pYppJIh2Hg9EVeXDC/mI6cNpqEuy8S2IO/BuWPOIqOH1Xx3N7QzdyysNd7RTu7Q56UP6K+GWvXlPFgP6+1sTaDmpXhmV+4wyzcQQu8BjV0mkFx61RspZ505D80/Y38EDSxQNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LvmT4qwbz6f1XNFN8D3M1/ESJMpY5nWg5HKE/CV8Rn8=;
 b=STFSmAnn8qrWH2/VP/OhE9n/1kItM9qJE6rGU1nQB10un1H5Bs8KzsE2peE60GF6fb3swJMkTMhgHvPCumujjtgyWr9H+Z3a7hVLhG0MDLPtrnBOvMIGeTwoT/PsUwKsZd488m20ftGkUWkYrEoLv1vZnJ/5illNsJTPRJ8tIvY=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by BLAPR10MB5234.namprd10.prod.outlook.com (2603:10b6:208:30c::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.14; Tue, 26 Oct
 2021 15:03:10 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4%6]) with mapi id 15.20.4628.020; Tue, 26 Oct 2021
 15:03:10 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 1/6] grub-install-common: Fix memory leak in copy_all()
Date: Tue, 26 Oct 2021 15:02:35 +0000
Message-Id: <e0765386c7d9dcbed02404377bec324b5fd33dad.1635260363.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1635260363.git.darren.kenny@oracle.com>
References: <cover.1635260363.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR11CA0195.namprd11.prod.outlook.com
 (2603:10b6:806:1bc::20) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
Received: from darrenk-20210928-1216.osdevelopm1lhr.oraclevcn.com
 (141.143.213.44) by SA0PR11CA0195.namprd11.prod.outlook.com
 (2603:10b6:806:1bc::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.13 via Frontend
 Transport; Tue, 26 Oct 2021 15:03:09 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e7f18596-cc45-4856-8c99-08d99891b9c1
X-MS-TrafficTypeDiagnostic: BLAPR10MB5234:
X-Microsoft-Antispam-PRVS: <BLAPR10MB523471CBE5BB5E9EA1A13BA1F4849@BLAPR10MB5234.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6108;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ODqBiGZaN9ZhGHvJibX9HHqkHO7sutGSX1rjRs15E4Ika+ajvYkWYp4I6cUPnn3fLW3hhNPf2CWDxNN/SV/OO53Ym7Ceo2pxFF5b1QkV/llbUBPA0MWATET5e3OSwT9dkhj4ZyU9+fGYDH5TI+Fm0u7mlAXTKgnl8rMmDpIv2Tl0rgwjdy3xNoqYGBvXV3vnjXGd1kzPoeCDj/kEZQH+Sz+kAYoB0/S002wN/xYImI+gNGZPpxoDCiBqbv15YjCgnkv2M+rL3MUD+wVGBf2/PDg3mpV0chFSpNBz/3oeF08ZLRlKLUnJnre7kjFeKA+rlhnV8DqNkTDOIlGKYq6qzXkn/wBwHPpdsLPhKFk6bEIT8+lu6gyE1UCiyQZAe2dYk3VeTr1KTtFyjgDixgaxzjuvkvjrbly24Hc4f7+h+waBKuQiThTurn3pwIhkZZX989xh2uUN6WOt1C7G+I/dkxUT+vi6JS1jgb1yvCyAVDSFXvb7uIIFinXz0O1W5kwZus6lrgwqUbkZ8KYILag6D4GU2wKnQr+JSqE2lM8VxzPSdRM48PVyQFxYhpSL8m4+Q7HJL/X+8apSPSnvXRWdF81a4tlPzoSEdWjHfW24tXfc8duQpZNmLw4oTplaj32UyXz2kuS8Aw8H6FleY35r9H0sniBXoTyW3oxbUmF+aGstRWtDpSIzk/Kx+DPHD2odLAdhcyC+4fPzWm2rSZxHuA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(36756003)(2906002)(6666004)(83380400001)(52116002)(26005)(956004)(6506007)(2616005)(86362001)(44832011)(4744005)(316002)(6512007)(6916009)(186003)(66946007)(66476007)(66556008)(38100700002)(4326008)(8936002)(107886003)(6486002)(8676002)(5660300002)(508600001)(38350700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oOaOLQWvDmTA8uWLDbVTRuDi9P/6z4cJISnkLu8+EToqHCSsEzia9crxCVVK?=
 =?us-ascii?Q?/FDNR8o0ZIBmsB/qm4LUKKAWhjKtmVpe2E/36AfQknLSgH74Zm5C40wa8aRE?=
 =?us-ascii?Q?v65NBgBYnoU6tFEXzCQIQlHi9f9SCzPDn+YMmbXszSIybvINw6H1ngjdJ9Uo?=
 =?us-ascii?Q?yLbcUW5LfTZnxkcPob9KaUasUP4/aaMS0Bsl+Rf1wrnBmd5Q2IgnwRTARB2F?=
 =?us-ascii?Q?TwfrH+CV9ni/gG3rMLIFC8ALQDvChHuzAhf8hb/pakDHP6KbWcqno7B5YMui?=
 =?us-ascii?Q?ZbjEQZr2ASKnpPmIaRc/skX9a8of1AdftO+n8sDqS8tLDcGehgL7g4T/tx9V?=
 =?us-ascii?Q?xgBlYbomRhhmPkFW/opeVEx8BYvluBTAkzha0cEjNzUa1YPYVrjy3APMDMcu?=
 =?us-ascii?Q?MDI8CEhfaBwl7poyNeq7AUKfGQMatqmGvL5Id46qpWlwwPgUS4LEnLEmEHJt?=
 =?us-ascii?Q?R0QwDfwKw7q6sSKxyKs/ulO1Rk1oqEELKR3MSP2NqQa1oFqWKro6oOdWZo3p?=
 =?us-ascii?Q?RuE+Hra3PpH0ubPYtTOAEN/7iZAYSwqzI+r6WY5JKvr/OeRbT8DDDIdyvmOh?=
 =?us-ascii?Q?ijp3I0Wz7W3t1FVBPzHJGWxhTIp+4mYh/EKb8Khs57Dv/JL3aL8aDCOYP52k?=
 =?us-ascii?Q?YV/XOWwwSRf8csdaLgfeHCky6elZGDcmneVZmAc1GFSTTDyci/B1EmMcY7eu?=
 =?us-ascii?Q?34CxJdVXLWI9DRp+VObjWQSj4tfbUUT4bW02G/8Tw9u55NbyLB/Y/XvfqSAp?=
 =?us-ascii?Q?hGdnfSigR5ln47BhAF9HxdLRyuDsLTlSx+TsmzoYOgpiXBY5d45wi/PjmLaL?=
 =?us-ascii?Q?Zdh+bK0NysNKzbi1a/Xhg1Ppwg3ch5m1RfxskFPjc3YRLtp3wrbX7FzDGT63?=
 =?us-ascii?Q?v7XzsPaY88x0DdMbCAnxr3PM6ecWR5NDGor6DBYpjLpzps06OMXHD9pkBSs/?=
 =?us-ascii?Q?olYsHYAzByLDdbntwNBqm+x1SkTq2jUWFeJ9z1fpyrtTG4FjTVkJWfLAEs/5?=
 =?us-ascii?Q?t9bF2qV0yvPRauvpoA1twjRXjYkGoKOxz4cyZ94/jvRUrIsTlOtlFu+oF95N?=
 =?us-ascii?Q?4S0+MLcLTl5ZxyBDykNHKDOwYeBIl1qix+NV7NtGrNwM96bRNhD24+ZsE013?=
 =?us-ascii?Q?gtOs1/tJMyRfywoa5K+OEQQA4U6DFB1RYggrc2MB7DD9UMwhIh8/A2XAw1as?=
 =?us-ascii?Q?hPqAiVqZCbDCco7S6oil1f6A0PYW1pjzp51GHCb9ZYUAKF/x2KrrYmasC7i+?=
 =?us-ascii?Q?74hEgfYTxtxx8XWXMqGNtV7oo/t+18b+fqUVIPawvEMKdaFAP63bZyUSag7+?=
 =?us-ascii?Q?GUHfSnwCddkNSeGhl5lBYnSGvrhvNQyZ81lxPe4GOF9VZjlqtteHZ2u1vAWL?=
 =?us-ascii?Q?lxC+gZM6Ft85YUEBH/r7Be1cOMir1k/BIoAGG1j7TlagD7WKwAVSoowFoicp?=
 =?us-ascii?Q?EzlYdShA/lzVuhXj3ABk0zablz7LsDp4z4Bg55BHhMEGcZf50N9lRyyq6xex?=
 =?us-ascii?Q?1iVwzWZLxh55LgzS9o+wk6nR8QE9y+8RCJu6ExsXgWpfsXLrCfL4r6rOicGG?=
 =?us-ascii?Q?6Erew48uIbngrp9sv7zs74U09In9bI93qQEwXFcNTBw6VPOwJGrJ+jaNQ3yC?=
 =?us-ascii?Q?nG7Z4k0q0K73yQGmCVUTVyY=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7f18596-cc45-4856-8c99-08d99891b9c1
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Oct 2021 15:03:10.5039 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 80LnTUeGKcUOWP7HSfkB1s9On5n+/kXpSV8ROClcANwMNo/+9NBiHSEvQsC4Sf62Ny6BXigxIVxwKntPgePYYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5234
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10149
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxlogscore=905
 bulkscore=0 phishscore=0 mlxscore=0 spamscore=0 adultscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2110150000 definitions=main-2110260085
X-Proofpoint-ORIG-GUID: maK4Vm8_Jwyb4b_Khqd6zAAAFawCnYFc
X-Proofpoint-GUID: maK4Vm8_Jwyb4b_Khqd6zAAAFawCnYFc
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 26 Oct 2021 15:04:13 -0000

The copy_all() function skips a section of code using continue, but
fails to free the memory in srcf first, leaking it.

Fixes: CID 314026

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 util/grub-install-common.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/util/grub-install-common.c b/util/grub-install-common.c
index 4e212e690c52..0995fa741834 100644
--- a/util/grub-install-common.c
+++ b/util/grub-install-common.c
@@ -753,8 +753,10 @@ copy_all (const char *srcd,
 	continue;
       srcf = grub_util_path_concat (2, srcd, de->d_name);
       if (grub_util_is_special_file (srcf)
-	  || grub_util_is_directory (srcf))
+	  || grub_util_is_directory (srcf)) {
+	free(srcf);
 	continue;
+      }  
       dstf = grub_util_path_concat (2, dstd, de->d_name);
       grub_install_compress_file (srcf, dstf, 1);
       free (srcf);
-- 
2.27.0


