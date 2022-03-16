Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUXOn-0007Lm-Gz
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2022 13:25:25 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1nUXOl-0007LV-L8
 for grub-devel@gnu.org; Wed, 16 Mar 2022 13:25:23 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:51312)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1nUXOh-0004CN-AL
 for grub-devel@gnu.org; Wed, 16 Mar 2022 13:25:22 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22GHCAEb009585
 for <grub-devel@gnu.org>; Wed, 16 Mar 2022 17:25:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version;
 s=corp-2021-07-09; bh=9R32lkLcSClW/zrTA13t0SikEUopmCPcjeIWU+cF7c0=;
 b=aGPJWPNgK+TkF+0LpAC57J3fV7ITrBtKHLpQd59RgpNZMPoOdm30JMSYFhkI4IWS9f8X
 C9kkvnc4Zjyu1N8B/jUfE6S89t+lA1Lx9olm8yUujQXjnIMF/Mt+Ulv/ruBk+xPv7eqF
 RwSRAKb14/Y0uXxiUHKvwfaGGb5/aKAfym9YgpmvscMlWU8L638cAxOtdeK3Dmion4CZ
 8QtTFu0jXiSqBeHcZccJxHJDfxdn/XlkvASRKEAL5Yva9h8WCuFLeK+caTQpC+UV5fZU
 C+z70HmccBAx+1jbbHBB85Rfu9hFLX9sRVGTuNV0wgtFHyxSI7B02a8MJ1BXTpoW7z1U dg== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3et60rq006-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 16 Mar 2022 17:25:16 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22GHAXcG037335
 for <grub-devel@gnu.org>; Wed, 16 Mar 2022 17:25:15 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2172.outbound.protection.outlook.com [104.47.57.172])
 by userp3020.oracle.com with ESMTP id 3et658u8tv-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 16 Mar 2022 17:25:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Da8RgABQyOo7j7x0Qp/r19aDfjVp9rIH8he+tejcoGfpw087a/59+4GOyOCHqC0Odb56aSiSxMIPC0flJTa3ATMKDJ3YApPwHBVDjUQRhy00Ig6XLwrrds31d1BlHQUOhZnZYH6ukDEtMe1eqKzi2VmJliQx/zhEoZUQFrIqfzX2XaVr4/m0IjkJH7taEY7hrKxIcDGbQwtRpPfUzGG9rBHsGEWH2Imv8Llh4d1R87FuDZgNA3djSAIvsTDk2SdYkRzjKOPk7pZsusWsbuWGyxA4SWIEKJl76jjRjO4iJIbZehrJ/IRHHi6yZy3TkdTmNEFpdrT66IuOP7HE/3/ZJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9R32lkLcSClW/zrTA13t0SikEUopmCPcjeIWU+cF7c0=;
 b=TkPyEf2togUX0num0Z/zTMupnWKwHRGyDIu1ERB768ESMekK1F0gLaH0aMuFdkgq8BDtexCQU7aAhri9+OoTGWUq349hpyZ5A4quXMKMvSq6kTyFJM3b4XaetiJXTtes+7A1hDZXHf5wI7wHR8IIky9icJKV/glLMbRqlkmgD9ZzKApshnuVa3MuHx4eqz3o54hQLt6Y/qN96RpuJsopmRVgqMxhCt2cnDmkomrjoCUGi4f4WnTxKPJgeL1I7V+GfrbjAvsSRj1c0WNCUsFiTi5+mrzKxrZJPYsev0VhWyS8uCVHnTjiaqk/Klrjr88MIG9GOPS9L+svtO4dwZcU/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9R32lkLcSClW/zrTA13t0SikEUopmCPcjeIWU+cF7c0=;
 b=HiqxMIv7q84jDADoRtP/VhMMD1zWEwaBKU5omuiOqtd7nUNt2CqB09e3SX7StMiEm6pkWEYBqQp5zlvNzMA/xPBxtH5olAns5T/66jGF+SO2L+0STfQS9iCGXMjnMHXA3SnvFDAV59gwci1aSGMzyl901hJmsnNA0Gf4VVa8mPw=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by DM6PR10MB2890.namprd10.prod.outlook.com (2603:10b6:5:71::31) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5061.26; Wed, 16 Mar
 2022 17:25:14 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::dd67:ca23:16c:36c3]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::dd67:ca23:16c:36c3%5]) with mapi id 15.20.5081.015; Wed, 16 Mar 2022
 17:25:14 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: darren.kenny@oracle.com
Subject: [PATCH 2/2] kern: Ensure that parser allocated memory is not leaked
Date: Wed, 16 Mar 2022 17:25:05 +0000
Message-Id: <179d782a3f2b4f177f6396612eb47da1fc7995ed.1647451397.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <a0802259765b7304c38d9b48cad152fcd970ef19.1647451397.git.darren.kenny@oracle.com>
References: <a0802259765b7304c38d9b48cad152fcd970ef19.1647451397.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA0PR11CA0072.namprd11.prod.outlook.com
 (2603:10b6:806:d2::17) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 389f4476-afc7-492c-a427-08da0771ee7e
X-MS-TrafficTypeDiagnostic: DM6PR10MB2890:EE_
X-Microsoft-Antispam-PRVS: <DM6PR10MB289094DA54621E3F9A385A59F4119@DM6PR10MB2890.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: DRCfIGcPqfIJwPsmrKh2MSzWUqI3Qe0cgpGB/AnsLFIbs1S9xPPI2NzJDhki2kArebEb0HDmBmMSfeCRsk2C4LzD2von3jVXHe4xcsSUBtVc0f3TAonJHKrNwvPvbY6aMY6WKnMWHjHuV/cy9nJX6+VZbMd/pFnHY8/5BNQhwXE3nvf9uI1qkkS2rjneDgoZkbsQfH7EfCm+BIVak6b8Pg+BYpQ1h+F9eJjmU+tCb/W70J2I8adjEOLAz1Ri+/aE1Zli+2EjRfJPmbG/Dsro4dGXa327LEidjWecA6+6tlJYgT0047ifdpz15yBWEyhABpYYWyavgQCQKryNmbxhmozgqJ4VOuvYVKuDFU3GDGvVBwKk2ipz3p79gYiMc88x2/z6yy8jXBW9LOo0CfgJL/Kjhppz8nc0bIPKrxvprw1A5q5wLVgUmo9TquSopKu0t/0C9tVbdAHYiR1Fe4T3Y1196IQTY7BgCrOFY8ch/IGmm2t8inOAEvhNeuejJNTfJ7xkF52LNznaNA24ho91FPSSroxKp3oVgSWtqB76lR1OzBl1Iigl92fdEhcKN4XC/fxINP8pbNWqCLhay665oA3leC3BSk6RoG8ClQUbCPue11tyf0yptGa7svNn8X9d86zs91RhOfeLY+O+JubukMZUd8kk6tk3sD25+zT0i0c2rHBwZlLgzOGUgfNE/D9pgTB8WzCVtj72q632PK+uGg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(38100700002)(6916009)(316002)(36756003)(83380400001)(8936002)(44832011)(4326008)(52116002)(66556008)(66946007)(6666004)(5660300002)(2906002)(6512007)(6506007)(8676002)(66476007)(86362001)(2616005)(26005)(107886003)(6486002)(186003)(508600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+FHnuP8grZfT3Q3K/j9rfridJc60tBf1tlSP4zpN1iPrXe5zVZfALQG7Atw8?=
 =?us-ascii?Q?tSmiDZ61BFTSLMuTN7wQnrhU5VplYXaWJTUApx8XkjT7N1Q+tLuKSCSK1koT?=
 =?us-ascii?Q?LVGSV41MTGZTBf0TjAlmA31Gc78iHNchtCEN4hDY+8J7yPZXjPULk8il7UD6?=
 =?us-ascii?Q?R4srBnoKw0+yHS0pd6K1ReoQPaFWkspIeDf2yUc8Wd3VVrlq/nccP3Q5ZvDQ?=
 =?us-ascii?Q?bNSpieIYLskRgbVazI5ZVTdcd7p/AuMq/o64bKp/DPBBko5HuJpaStlDAMoo?=
 =?us-ascii?Q?QMTni+j5dEgVgYq2yyJQ4ZZ+D2iKetRU5YKCWl92802nkUnVDAd9doZWbBpz?=
 =?us-ascii?Q?Dmb6hiAOzle9s4ISz/SyMh/6QejV7rIKRGuUfC6jLguvBBj8t0lVW+USRsJ+?=
 =?us-ascii?Q?gN/hHxgEpJ1Awm6hhhiQWgnPt9hnNwbMIDAy9caxvFywWYdMAND5/BbZGKBX?=
 =?us-ascii?Q?vboACn1wvKLpIQCinVxn/MVyvTUJC3pd3mmKvP4Ubj+wHWZKBHFzTmqo6Ii/?=
 =?us-ascii?Q?FRhYrQRSdB89aKWgCleEM8jIFQxAe1mDFQCQpgDjbWXqpG2dsXKiNDYlOnJ0?=
 =?us-ascii?Q?w2FctQBmUqek4ImCiijU/9bTWi8ILMZBbEvhBRO3/o4SjrZbvhPKHOIV/tMc?=
 =?us-ascii?Q?sBrcz7zbp4UdH+mH2dv19uqHLCbIj6GGFr2Doy+vwhwA2Enbv6+811iMlJBO?=
 =?us-ascii?Q?2xCqrTsMWH9wf779KiTZLaxkwHC0mauw2x2gItmp5FrEC9g0d+KkkHbHI6Ce?=
 =?us-ascii?Q?9NKH7Dp4bocKaPVv4KrJA2zhldMfP3WqYn3P0sss8QAo7rGN7cLdvx0Fg96+?=
 =?us-ascii?Q?IvNi2OWtLlZ+DdOxPdAJ3z+HQOtq8oCOCdzlq3/1bKZsCiQV8+SuyPqWOMmE?=
 =?us-ascii?Q?ZSiXbyCs3G5muM1NKHSuZ3QL49vZQao0jTHiVkPzY0Hx1A/ek3JAnzE7X0P6?=
 =?us-ascii?Q?ZXnJRwORDcElMfIfQ8IHHGjeA64ecmhixyKF62u/d5dqoPkhRXhYVV1A3T1o?=
 =?us-ascii?Q?wSGtNiVWbwqjSKc3IEyX6DsnOwQAN68kGMMoCC6VPyaOs4/xklapdc2gZvz3?=
 =?us-ascii?Q?7IXGV9Zrp31YA8RjD0s4Jd4rCyLJU1gMO65xNAnzK4bdeZs0ba0R+ug80fjn?=
 =?us-ascii?Q?TS5IJlaJLXbm9oWgYIaAzU9M034CBapwvA+wCgGY6ZASR641nDBVDa4UZqKO?=
 =?us-ascii?Q?aojPX1GLKHRYDsMsgu8qvJf1fuQZGB2elD4EAB9ihfKBvHy18UPoSgjptoiP?=
 =?us-ascii?Q?qn71xo1Qp79ESzkWw3OWpCYYmPmT4JotbaJD/YWdS0qGKCW+KYu+4rM7vTeH?=
 =?us-ascii?Q?wf8bAF3OoZmsu+8FNW3qHCFbFthbSCjF/N7UU/AmVgyN6nZhyt0VEapOEj5l?=
 =?us-ascii?Q?qJAtgmxLxzpUZMefGi5d5DF4fBg2gixjsWJZKwbpPaL7bPyXRSHFxOcKds/o?=
 =?us-ascii?Q?8M6xSv6EYAfHnea19C4fkOXmeV516+mt8HNScfDTf+jGGETy6D1pDA=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 389f4476-afc7-492c-a427-08da0771ee7e
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Mar 2022 17:25:14.1103 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: swuBZ+T2QeX+eA5Lafgez/Smkaj1UayuXK3awOUpJE3jbOV/UNI/Tj5Xw9puP/6WYi3Ng+0TvK6LZHY7jOn4Aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB2890
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10288
 signatures=693715
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 spamscore=0
 malwarescore=0 adultscore=0 bulkscore=0 mlxscore=0 mlxlogscore=999
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2202240000 definitions=main-2203160102
X-Proofpoint-ORIG-GUID: MbdflvDdfVPpp6OXauJVDnRHoGlNaIVX
X-Proofpoint-GUID: MbdflvDdfVPpp6OXauJVDnRHoGlNaIVX
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0b-00069f02.pphosted.com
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

While it would appear unlikely that the memory allocated in *argv in
grub_parser_split_cmdline() would be leaked, we should try ensure that
it doesn't leak by calling grub_free() before we return from
grub_rescue_parse_line().

To avoid a possible double-free, grub_parser_split_cmdline() is being
changed to assign *argv = NULL when we've called grub_free() in the fail
section.

Fixes: CID 96680

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 grub-core/kern/parser.c        |  2 ++
 grub-core/kern/rescue_parser.c | 10 ++++++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
index 6ab7aa427cca..9b7b31a5162f 100644
--- a/grub-core/kern/parser.c
+++ b/grub-core/kern/parser.c
@@ -298,6 +298,8 @@ grub_parser_split_cmdline (const char *cmdline,
 
  fail:
   grub_free (*argv);
+  *argv = NULL;
+  *argc = 0;
   goto out;
 }
 
diff --git a/grub-core/kern/rescue_parser.c b/grub-core/kern/rescue_parser.c
index 63383669977a..3520aed40668 100644
--- a/grub-core/kern/rescue_parser.c
+++ b/grub-core/kern/rescue_parser.c
@@ -36,10 +36,16 @@ grub_rescue_parse_line (char *line,
 
   if (grub_parser_split_cmdline (line, getline, getline_data, &n, &args)
       || n < 0)
-    return grub_errno;
+    { 
+      grub_free(args);
+      return grub_errno;
+    }
 
   if (n == 0)
-    return GRUB_ERR_NONE;
+    { 
+      grub_free(args);
+      return GRUB_ERR_NONE;
+    }
 
   /* In case of an assignment set the environment accordingly
      instead of calling a function.  */
-- 
2.27.0


