Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NE-000407-02
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33420)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NC-0003vs-Hq
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:54 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40954)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N7-0008UI-2D
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:54 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0H5s189541
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=60uG4bowtBvN1GtEW7kv4Fq8nAXJSlmEYPDVkv/k5qs=;
 b=lo2jcktb00LclIKYpDhJ/tz0zbPQrNNXbOLavJ8AkII1Ruve2NkAWHy0jJxShknVpQnk
 YmKPAo3GptcidNGQi1olBkFX6K8xdpoKJ/pYZwe+18zYIh0aqSinvjMBkmiGHks5pnWy
 VTMOnZqvPFJqnhTerf5HNaqaQwFhdYjFL1YA8f6t6QHoj9qx2GuaD2VsUa6DguXE1RAC
 HvTbIjSoJzlPOLA0/1TVw+yNpnptE5w24/2qv85RRpVnvIMg7KPS2lhXFLdLz4qIqQ5r
 ksEf70ZsDtxRR8z29Ebfpuqs8KO/t+nfQJZJrH6yJ6L2paQFBBOQ46/phvaNpBXC1LfN mQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2120.oracle.com with ESMTP id 36yeqn0juk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:47 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u5177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:46 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mjoIdcFk3JOAhvRLYVgYvA8F1FQCR0QlcKQpe51bkUR1DDSrbjjbj2CxjIvG/KRkq1wdKAQeCrSGP2EwJe3UH9MqKpSeu0QlQZGLogQKxrKgYqJ39/KQddIu5ob+pnVKWLUXEbc/pi9TfHe/DRs9Du2oW/6DrQHBH6mFd8MI6/AFLnWsUT3/SuOSoM3pM0sf/xZQFmAGcS0Key5hCWaRUGA6Ca7Pw+RA152hY7MBoWo0ikoI9+CBOLbExAfn60XMbPeAH6gCnmTnMOQeSugmGgD1npYLaCD6Du3TtBSFSWfyU7r2Q+tSKx/BmuFPljkopOuvAk6d3IRMKiLUXMoHTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=60uG4bowtBvN1GtEW7kv4Fq8nAXJSlmEYPDVkv/k5qs=;
 b=J/RTwY2JEU1GlGUfDWW2ALX7AD249m4id0n76iEWAabQlKxtGKLDqNPPuvM/6rsDBe1nwSiGk0FUoXOjkAPkvYJirhyD0dpNC25VreQuJk5cHNtcrjsgzJPWMpWW8LHNNDFAiaRo66ZG4eNnTsvVgifZzPzpgHgq2J4D4sDDffgQCHm6ANxUfw53bbJ+wzBPWTT//Tl/Ic6MP+4EhomENCB3TJcTUdGyZTCRyg7aanCOeSToOYPD17V6sBYF+4VRPmEkY/MVEmhX7ygtlG6ypOIqu2NnquV1i/MDYJvcVcLMMzbCF3b2FBK8bbPbfJliVxBYww4hOxV9mNoRalIIPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=60uG4bowtBvN1GtEW7kv4Fq8nAXJSlmEYPDVkv/k5qs=;
 b=rjThojdxYw+6gMztr03arQoCNJnd70X4ZXPE4g5T/5MILI5oxhR1qpiZw7tzw88UdBwL6tFT6miU+THz/ZfPONvicyJDeo4ECAXsH8eD0bePUU52JbU9lQ41l+ikwEAZaObqZg5ec9zDYtNR7wtWabyUB4ryd9uuqPMT0oA8NQ8=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:45 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:45 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 045/117] commands/hashsum: Fix a memory leak
Date: Tue,  2 Mar 2021 19:00:52 +0100
Message-Id: <20210302180204.23887-45-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:03:16 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 435856ee-c1fd-4274-3bb7-08d8dda574ce
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51924F5321A825CB8C2C697EE3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:153;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Fq7a5txoa0MH3ryRPA4qPsF3rN11tQT1pqYaeW5yRiU1NqEyYl6Jf5eA4QAh9js0jXBK+2a9+eG0j1GCCvKzezAreMiyy1rAAUMgADmTnZ8Yw4zFWNnoxcjoTPVRSaxiEOxlUZBdfzFBhtBv7gQpSNw0EzwrNinmGkJkoGIDs+nvys5JckCyIdUDp0JlqG9bLOswnKRLmafgncGqJO9IE7fmYIB/zCBQz5JeVf9caWYwmxPabxR7TSxPmQ3wwtlG/lagneHQRaXicxEsMXFCWzbTnrzU+SBpMVqB6ACWa3cmKI24Pt/KMKIwPfTQiNQseT0Aab0DBUuj/FKZRcjtvteaE8PHiLrKy1a70QF3QGeXAjt4g1w4r12oq5+dY1yDjNyrDqSdVy1DUDc1YBzkeYc0OArBCjYTGnbfFSxOEi4+PWrih4m794RooS+izCLlTrVI5XtMFPTCBcwIWrIVreXfwFtrDVZvXbhJ3zjipl4u6n+WEnOo1niaAD/Bs5V9KpMB1lKNOMrc2pnndkDgIA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(83380400001)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?2zU7IdITma3NhVi5l/h+CRZ16zQ/6IJh4KpRybsahKXw4WxFtxFRYFB8+oQj?=
 =?us-ascii?Q?Vbds7iuacWxRrSBq4FZbWmUfVi4pf5gt9hUuYj7Owr6rMiCvR/T4VSHZnWwl?=
 =?us-ascii?Q?d9D96CXbpUitQxxO8TU7Ymhq3FKY+wgrBCHPHIOZ4NNJ89/gKxoOEpp9xf2L?=
 =?us-ascii?Q?es5igMaRRF54WYCHfGYY+UNg2KCMhvEh5nmyE7yZKzI6fXSsTPfp09ltVF1/?=
 =?us-ascii?Q?BfCdsWhOUTJb/9ZZa84u5d0+m/3MxSwwigsnsEay8u4nLaWYm2SpVbOF38/M?=
 =?us-ascii?Q?xw/cOB9pa7cRldizYPsNS7Q6yYG0oKu/zh1ZrJkhxPgx1I7sHK2MFZOiIAWE?=
 =?us-ascii?Q?SBW1zI+iPJ1p39SlK9wMRd1lT5jm4FpSKC+azr2LkJ4T6JegoBnvJ4ZMrF3q?=
 =?us-ascii?Q?2QSbNTkmTJGj4i8Ud4vL3epEG7X+UZenHowjmLRIL/Fd0Tn3FsXCDjwy0YLo?=
 =?us-ascii?Q?FAEhndxuCZyC8R5te3BCZ4eq2uH5yZHLHdowDPTWnUJVxtF5pitOK+g8Jrus?=
 =?us-ascii?Q?PfWWgf9rOCqAFl9UVyYKLTozWX3Uxi5TX4tLWjhCFQpktZcvwPyaKZky1kDN?=
 =?us-ascii?Q?IUMfG6Iw5UJQHgVqAEHukyIXqAClgwReZhNRJtshgogmCfosfqo6YSjKFjbd?=
 =?us-ascii?Q?Ew9aczZWPowXrYT5el9ULTwxYeIjOmrutr127LIYYDmnghczMPJPvlxfvNt4?=
 =?us-ascii?Q?17c2Nx6MGmatLgM1cKRdWULoWGon0DsKRllEXmOd+4xa+jFSkcVT8BOh+4O3?=
 =?us-ascii?Q?qRWIPhmY2n+Xa1iZpVcwfIxmzn66HqYPXDKLmWpRwYeMjHMK5hzVrVO0SR/W?=
 =?us-ascii?Q?9LpLkp6C67H6MSG7iGMbvJap+fYm7ZYX6oZOI7JaOW792uj2rrceEr8ca1rJ?=
 =?us-ascii?Q?V1t+bDo31onvq5bw7WEk0h4l5kgEtcB+JQDKsr39fK+pCviZ7bLPEcbAufso?=
 =?us-ascii?Q?qrzs8oRhYNKqHYGTy5/4Xupq2F12w6YRMOOFXC7+596XB7KTQXdzfeHxRjY/?=
 =?us-ascii?Q?oejwKM76WFAadVt3AUA7qlipO67mCv+x4rC1k5cjATaFeNqQ6UNPu5AaxP1k?=
 =?us-ascii?Q?riwPhz2G6VV7YgcdlpchhYskR+jFiU99MuBRUZ66Ubl7fTMWuwNGnGxLT+w6?=
 =?us-ascii?Q?g75fXA229D+CaAA2v5a81Ie1UUwLV2v2FOopOplm6528COmnLLx31ASkKpa5?=
 =?us-ascii?Q?lpmJFIjyfo7dzGiyGHzI1PeQJM9zRZqA0OkjFhQQugQ1Gnr/baOa3jrijAib?=
 =?us-ascii?Q?CDOM7Lg30DWk9l5p3ozYH7CHTbfK7Tu/EOsfI59/ACraJZdWQazO9El16p7j?=
 =?us-ascii?Q?iJ8rUas/8uIkvst7uuMbAFtj?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 435856ee-c1fd-4274-3bb7-08d8dda574ce
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:17.2979 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zcJ6i5TBmj2l+cRM71W+AdKAQBFgzC3R31E9obAGiSp0cGlFC30U2IXew7/H44/HzS6yLE8CykWfjptNHXvyxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5192
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:54 -0000

From: Chris Coulson <chris.coulson@canonical.com>

check_list() uses grub_file_getline(), which allocates a buffer.
If the hash list file contains invalid lines, the function leaks
this buffer when it returns an error.

Fixes: CID 176635

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/hashsum.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/grub-core/commands/hashsum.c b/grub-core/commands/hashsum.c
index 456ba908b..b8a22b0c8 100644
--- a/grub-core/commands/hashsum.c
+++ b/grub-core/commands/hashsum.c
@@ -128,11 +128,17 @@ check_list (const gcry_md_spec_t *hash, const char *hashfilename,
 	  high = hextoval (*p++);
 	  low = hextoval (*p++);
 	  if (high < 0 || low < 0)
-	    return grub_error (GRUB_ERR_BAD_FILE_TYPE, "invalid hash list");
+	    {
+	      grub_free (buf);
+	      return grub_error (GRUB_ERR_BAD_FILE_TYPE, "invalid hash list");
+	    }
 	  expected[i] = (high << 4) | low;
 	}
       if ((p[0] != ' ' && p[0] != '\t') || (p[1] != ' ' && p[1] != '\t'))
-	return grub_error (GRUB_ERR_BAD_FILE_TYPE, "invalid hash list");
+	{
+	  grub_free (buf);
+	  return grub_error (GRUB_ERR_BAD_FILE_TYPE, "invalid hash list");
+	}
       p += 2;
       if (prefix)
 	{
@@ -140,7 +146,10 @@ check_list (const gcry_md_spec_t *hash, const char *hashfilename,
 	  
 	  filename = grub_xasprintf ("%s/%s", prefix, p);
 	  if (!filename)
-	    return grub_errno;
+	    {
+	      grub_free (buf);
+	      return grub_errno;
+	    }
 	  file = grub_file_open (filename, GRUB_FILE_TYPE_TO_HASH
 				 | (!uncompress ? GRUB_FILE_TYPE_NO_DECOMPRESS
 				    : GRUB_FILE_TYPE_NONE));
-- 
2.11.0


