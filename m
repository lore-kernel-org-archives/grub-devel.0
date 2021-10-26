Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfNzB-0007df-5M
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41902)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNz6-0007ac-Oa
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:29 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:64066)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1mfNz3-0002O3-7G
 for grub-devel@gnu.org; Tue, 26 Oct 2021 11:03:28 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19QEjvVJ031428
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=eNTsKZ44dZFkczgghEsgJDV8W5i+3O/Pkc/A8M4J7mg=;
 b=BQmuuuHOo7+3GlbKh2754vM/VIAbuFv3OKhOsDB4M+qBNVdimqMEO73vnZcrP2tPuAeV
 VrZwhaU2+dulQv+61qo8pcLjfFCvIclbLkyzQ/f0Umu6FOWvCjV9vBF9cZH095n1iJz1
 ipNB0aePoT6jERHqITLefIVmrWLnTYFtINlyof6zhifi/O3ptQQogJIWoVg6Z/yLZxbY
 rrp5bvofGK57tQguaEhUbgL83sf8gzf0imJ4flEMIlMC+3zgCS6vASOqtLLO287sHBkr
 D7rY2GrqFwuf3neObfZjJYAqZK8nwj2sRot7bKBvSYSYs0dUurTIdmHHW4l/pVUONbIe og== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bx4ffvg0k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:20 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19QEjvH5008833
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:19 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2103.outbound.protection.outlook.com [104.47.70.103])
 by userp3030.oracle.com with ESMTP id 3bx4h0pqu2-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 26 Oct 2021 15:03:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LI0cHVjGMVTa72sHbQSxK75UyRfdhqmTTbmlyw1fRLZEIoKwaz4mU84qkSmrwOs9di17rnuGaiSo1jGIziQ8qEoiO823Tual5DHQI4HbwwVQU3ggf2hUhtvgj3BudGj3AhW7u7sUNHexXp4cvTemEMTk5UHbO2dbAwKn3uJov+cddg9co9vOAGZGWt+p+0h+qLf6K/9k9fCftZ2xBINFpeWCyKU3xqp8PUl0j5anDRFVJoluVkyg0Kb1vWziPD1iTwDiEWiJ2wF9Sy0tsnL6kaZHNrp2cbhDn0f0zCxPoHmeVWBXJG6cvxT6Zpm0uT0b/aO/XmC58dRf/tTM7/ZRAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eNTsKZ44dZFkczgghEsgJDV8W5i+3O/Pkc/A8M4J7mg=;
 b=H6Km7ToJeTM/Fat2aSwbAPi9ZEACFkw43zT8cPXI+OmGF+NE54oxekO2++R6HAZWJTtDQDBsCuiKADQ14alAcUSOaLESTnUL8gbs4fioGEySvaFwKl6/egQYEGTnGm80gF4qrrZgqPCaAF19T/tJGkxnIppK1WEB6nSLEP6YNi+P7mksJdV0MzOxY1mXRYg8U1gHH+oeKbl7aKQRFT/C3/9d40yq018kJLd8+e4BfNaPITBfyK0b8Cg9ll1kLZTv4B6do0Y44AXodV06I13GZw/piDiEzCWAjDBwkvHYvb+EJRzGLTC4UZpPWAUl71VL3CNxFPicvAQANxRlvt5Y3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eNTsKZ44dZFkczgghEsgJDV8W5i+3O/Pkc/A8M4J7mg=;
 b=oBAENVamvaLC9Pu9POz/3IJFlJCtGhXB5bAkWyYm/4+25uRSVTg8+mqw8mviBT5LbpnzFWdZv4jKH3YjlBglUuEnciZETLTQpZhG2FxW2w3vzU61PmaxquMPQIFEvi/k3UIPT6fuc5Xc3K4xNdWiU8ZJMKAAh+16RRlWgNrYzrI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by MN2PR10MB3856.namprd10.prod.outlook.com (2603:10b6:208:1b7::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4628.18; Tue, 26 Oct
 2021 15:03:18 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::9418:7fcf:86ec:e0f4%6]) with mapi id 15.20.4628.020; Tue, 26 Oct 2021
 15:03:18 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 6/6] gzio: Fix possible use of uninitialized variable in
 huft_build()
Date: Tue, 26 Oct 2021 15:02:40 +0000
Message-Id: <c7e15ed5acdb293b1129f24c8dba60a60c740d87.1635260363.git.darren.kenny@oracle.com>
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
 Transport; Tue, 26 Oct 2021 15:03:17 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 07508c4f-85e4-4af6-9d51-08d99891be44
X-MS-TrafficTypeDiagnostic: MN2PR10MB3856:
X-Microsoft-Antispam-PRVS: <MN2PR10MB3856FB1949B3E5D1B33E7D51F4849@MN2PR10MB3856.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2657;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 14D5ZdQWsAv7dR7dOJqyYuapzDaHDMmy0EVfw3kx8l/Rm//L3bHTxt+76hKSKAKs5M9mXS11yVGspfQF2UABJv5D1N0I6QCbgXwuh75/QlvE9/tdnK3YSwnTpW8Jq5Q9tSVDXNktAaQb+9GVFxYhIY5HiTt/SPVwqp1sLoVQrBQNFQTcyktiQ0N0aliRVuCUWyKHVc2KusJu33a0ymSFsIYsvRD4N2hBD5kJKyZ7yyiIVKh6qNFuD7MFS2pIjXiu2otuGvhFe86Fd6DFZMPEgSbdkWGorix9wbaGneag0P+S1LivWcCm7+NkQaWs0itonuKAfwm8ISXYKvnLyC0Qza3s/Y3cD6RLpxWWqT4qNXUmXtvq4xoSolxhnKIh7A0GG5KS86Xp/gMWz7Y7xp3cjIO/wTzror1gQtMWB2LO0atYhqxdpCi1uGdKqacyqyC1L6FNljXOtECQTK2TY5c1H9evwRys4/ie9FjEe4lZfhquB2N7UE2sbHKg+9RUkpsb1eyvMtsgq+zb9WgN7vNF3UAl0NIQ1Q2pEG27tO85FOnnw67MPCfOKFTphDfh2bzO4Gv7JZBpW6FreFYEuZkp7/iNV40ixAWFwRrkrxszZGB6jU9L72qyAugT4akUfVXa+HrLuND61cvTVa/0jWNwLESFoSyN6zHtZkKUY/20HP6ksW4JXd62s+81ZAWWkesKNrfTcVg9tPIJyRoHQfyW8Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(4326008)(83380400001)(6486002)(2616005)(4744005)(66556008)(44832011)(6506007)(186003)(316002)(5660300002)(36756003)(26005)(8936002)(38350700002)(38100700002)(52116002)(2906002)(66476007)(107886003)(66946007)(6666004)(8676002)(508600001)(6512007)(6916009)(956004)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UN6WjzdDd4YgSTUI19arHGMtMXelnFCxXRVaXaAJvTWA4Ylryv5i/7TJc1Je?=
 =?us-ascii?Q?TKW+RkSbbSGTy949Q8dnLOljgxzVamXwmu+rM+UXydb31ldjWOXnKPBqwPXA?=
 =?us-ascii?Q?79PS9FRAUybA0OGwlFwGRCirBmlLIwiI5oM5ujAxTjh5yL/23cu9UE7u86a/?=
 =?us-ascii?Q?szfTITOTErIp9Rq+lPGD/LamtFC5YWVtyE5beykM5dagrF/4tW4YOdLfKFWa?=
 =?us-ascii?Q?COxMmmqfjL/tlmpmf4XYb/xQv8Y9OqOIkWZp9rdGxLFQ4kd3OzjDsHxHcJHH?=
 =?us-ascii?Q?lXsOJbALJKNmsMs+wFci99dR7u05KT31u3X89kMTNPKcYUlZL7z/DbyxBK+4?=
 =?us-ascii?Q?ubm+pnklJRcUXlJymjG2gyUr6bZ5DOILS4pFl2NTKk2NpnqoJpvIKGivQTAg?=
 =?us-ascii?Q?CQK2yoliK8wKjvpFPKBpQ20KXIVmjn0NzHbFKsqB009eiSZJ1snzYP7ccA/S?=
 =?us-ascii?Q?gTSh16mpL7CdIi33IkHXnTVsSoO2ZgTXeb8oWoYL2PCbqYHttVqnXRb79eHG?=
 =?us-ascii?Q?Pf7u6SIDOFp61km8LtwK/MELRjNsdGamXqfnpUnAnB2QqAjnm1A7D98Ry2pn?=
 =?us-ascii?Q?Vy4Bzr5c756xgR98mD7x9mwraZR3q8NKE+Vpi12mOQAE7veZ01LetD6e7PQB?=
 =?us-ascii?Q?Fk+M9KaS/h25SuGOxTtqA3pMPF6moRgBo+fz9Rxmv5Pb9vkRkGEgRU5sH24p?=
 =?us-ascii?Q?mC2WgWI2olxAp4DoW8RhkRH9Cv9zXnVB5GNDBFhKkZJIvqwzyUexa1ciycBL?=
 =?us-ascii?Q?U9hfkWaWecWjT+FmGPWbVnCcMXfP+SQOfGh6M9ALu7nFfyJgbrLyJ+yc3vk/?=
 =?us-ascii?Q?YREp5WP255wUpYvdnvqnvY5qnV25L8PWgligOyt7CEr1wURTUaiuK+gLNAYq?=
 =?us-ascii?Q?KOV2Mv6NKN8rMHc9tllqHR4t0o7CqJqz0DGh+cTqptXzTOVCZdoec7+8LTmQ?=
 =?us-ascii?Q?A6BzF9mXQiSo+0JMoqmHSJtxc01FVH7+Dwy5PGW8CMhXT4KNFkXgBIsBtclL?=
 =?us-ascii?Q?oQvj2uycj0te9pc9TUh+mLABkVDpGqNdZYMItlQS22TlkFSxANkkGy8vZ/L9?=
 =?us-ascii?Q?8usYhbEvD6d0p+3W7lWyUWucmZ11M2ceqdmDrCVGM4ST74ROIYhWekeJv9y+?=
 =?us-ascii?Q?Fccub98JRkF7RvtIROsEuI16s9kV3+4c++exiVdMzxfnsdAzAnIzpeN+GgI2?=
 =?us-ascii?Q?GuQPT7X1Lfkwci7NSb5jtb34M77g2GZ1crhb0dbkmRPQcHk9dIPvaNmjAHlk?=
 =?us-ascii?Q?kGIw1RMBKjYLmcPw+DZHdR2yO+FTXvhthaCSb4VC2JJ5KUo0kqsuItRD/AW3?=
 =?us-ascii?Q?S4UT8RqhwRVR91F1ax0vOtsDl0fjOog0MeC93WmqiDDrNkk2HW4WjEFHisyv?=
 =?us-ascii?Q?1Mdm/L3EJzny+PFhgZetMHwK06golaA+h99xsSqbyoHIiRVpUNmmMHNO+eNX?=
 =?us-ascii?Q?0m+88r99yuDNLmK5lOK+bWiptDaAAPdVWgRMD94CqGINI6JgFr0ntaN2owF1?=
 =?us-ascii?Q?sg+WhQpbhh8pAB9mS9I49vUimAnsnmPcsTWn7P/DwnhFSnZGXwqzrXlqyP4S?=
 =?us-ascii?Q?aQaK5kxM5pOr74PFeqKsxR+wFGxNSyf01Ra4l+RikGNnMmolANQnOo/TDRuZ?=
 =?us-ascii?Q?wR7CdQ5maVOuskXhgyqUon4=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07508c4f-85e4-4af6-9d51-08d99891be44
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Oct 2021 15:03:18.1195 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V8qEOyIKRPOHU3n7ElqOmHfsJIPg7crTTi2hyWMGhV+CUDQc+u+f+9Gn7llW1S1x7q1EYk7zYZj/5oMtDc154Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB3856
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10149
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 suspectscore=0
 mlxscore=0 adultscore=0 malwarescore=0 phishscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2110150000
 definitions=main-2110260085
X-Proofpoint-ORIG-GUID: hMBkCxsgMG7-GpV56O9DX6Uskb1sDH6M
X-Proofpoint-GUID: hMBkCxsgMG7-GpV56O9DX6Uskb1sDH6M
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 26 Oct 2021 15:03:29 -0000

In huft_build() it is possible to reach the for loop where 'r' is being
assigned to 'q[j]' without 'r.v' ever being initialized.

Fixes: CID 314024

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 grub-core/io/gzio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index aea86a0a9a92..10156e569c85 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -447,7 +447,7 @@ huft_build (unsigned *b,	/* code lengths in bits (all assumed <= BMAX) */
   int l;			/* bits per table (returned in m) */
   register unsigned *p;		/* pointer into c[], b[], or v[] */
   register struct huft *q;	/* points to current table */
-  struct huft r;		/* table entry for structure assignment */
+  struct huft r = {0};		/* table entry for structure assignment */
   struct huft *u[BMAX];		/* table stack */
   unsigned v[N_MAX];		/* values in order of bit length */
   register int w;		/* bits before this table == (l * h) */
-- 
2.27.0


