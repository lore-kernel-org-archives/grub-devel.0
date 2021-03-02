Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nh-0004dR-94
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33758)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NY-0004VH-R2
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:17 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41124)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NN-000079-Jf
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:16 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hwu63176916
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=oKTKAZH/TjktZxOmKXs7EjWlMUvJSj12ir5D8Ttpado=;
 b=JwE+d4Y/s9pVkrt+x/00mO8BIO4OlOvcgT2UqI9e+h71u6r+8xcxF4SQjEILNKVkVhXa
 R8gWceqyGsm+ECAVvzKGqdrb0XjqXVun0QxBEI1wrGoyvzJS6z63eCUuFw6/WY+q0UFd
 yVUjwWwkfEEqEWMRztiZ6rD3K63M/D4u8dSAft0p5NViSjt35AxtbrTjXPKvG3FpmISv
 shntm+Q1m3sZO8mxT6MjA3r6lXq6o58K2JKhX/CCBP9+ymU4lEO6mxCFrS3HblanUmgH
 hEsnND27ccyh226C/7kEG7uPx87RvAwuOgE3qdadoy3TSQv5ddDeUvm6P29Ja6uT9A2A ig== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 36yeqn0jvp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:04 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12s5173242
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:04 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2051.outbound.protection.outlook.com [104.47.38.51])
 by userp3030.oracle.com with ESMTP id 37000xc0px-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=oR86kcGdiSlBpCPC786hWTdIxjv+u/9HQwOiHeycKT7nbclQXWcqKbEGnTqkDPErqv0/baLml3cuvjUvKO6E8OheYl5DDih/JPsICSKAHs9saZVb6LRkeXXq8mjaGs4O9mG5oa93wBHneIctLY0tI/yqKHqXzXu8ZPsNW3fACMHAomWr69BoS0BMj+WPq2b1iiS/TpvkOEYH/8zhfr3m2gRQxALAtnj3cj2qjPffkmSsWtWRp9SBxj6b+imLt1pINaTidcDB/18sWZHEq+Y2NrxVQU0L9bDlq84DHHtQduLRAHOyiX0x7YrN7S4qb45wRbUMJm19mrzX3SoKVsI0Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oKTKAZH/TjktZxOmKXs7EjWlMUvJSj12ir5D8Ttpado=;
 b=jb5ZdsoJp6o8UNyiiiLmqBARf645oJfwZbMuuwD6UjulbyAdnGZB9/BSxgtFJt10bcE8cAcRBet1S5Bf3MpIFWCHEilSQEvcvsu/9MODVhtww2gc5MaXcG3GcsPBSuKHSNMtHoAj0gNbWeAX1N8sP74P8YdX0BXDtcsQKz9u2MEiyrgQdC6ejV9wOV72q1TX1va5Zw8Fa+wSa2hIzWKuR8reHgRmElQHq3YOAofLGsGi/empz6BMTKETQX3Qi4NwQP55kRw/vYVzXY4zlvuZkwTFmC6YF4+gi/blK3ncOS00R+eaCZ2mlfT1rVMaNMcP11f4HzC3S1zQ3AjgyOPpBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oKTKAZH/TjktZxOmKXs7EjWlMUvJSj12ir5D8Ttpado=;
 b=duoztTL4MuZSPzIcFlmeMhCoRsHiWTHtQnA1wgxCkZcEEE1eu4EJyQUCZi47U5cuo9D57kcyPvWvEMRLcmCY2C73/azeZjujglqj2MXQ+MAXFah8EJ/uw6aW6OFO5lQElaTexlII0Ju8zd8HWDjbce/C3WJNfcxk12bciQxC1/E=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:02 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:02 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 062/117] script/execute: Avoid crash when using "$#"
 outside a function scope
Date: Tue,  2 Mar 2021 19:01:09 +0100
Message-Id: <20210302180204.23887-62-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:31 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 226de0c4-9bc9-40a9-ef0d-08d8dda57d93
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB19374391219338089F82D8EEE3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: mKLYgrJaQUL1MNu0dMlAlUJXgcLsJSquiuA8S76AEPZIzkDND+MhJnVCUzXedsipo0JcybkEIvu9g/1yF9pINUKe9ljFRJG5Ogt7V80kVZ9GsAdncorp+eImoLwNja1lklXsPsNkYjYH3/w7OYboDOg6yGCRj1oMINI6nncWDT7DJ4IRYSXsg0i2RAN60g5WVyLjD9aEjjBAqbJRylXIDwstDXp/9pDRtc1F+O3hNGe0ac7YPsT9WiOc6zUds1xYGij3aTAtbpYLtOxoOt+OZ+Jy0WXw3Ux+p+UDF9puBcTqBZGC2A4R9iSYhJ9NyQ2//KtgU4IPmRZwujEY0dfGGf90MjMK8NgWuerKqDbq86Xh9plsqKto+81H9sY4sxq/Kwe/2Gqwd6tOZn664DCGvR5xAEyI2MFrS2dNHGMHQYgv0VYI3z8/oBSHgtXfmYBcMZIKV6p51Kdp15cpApl8vp6PNXkEBs/WBPvAsR7E25hnlpkcCgy5aISrzAXW9yxNaxQzyMXq8pQRbO78zlpcrA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(83380400001)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?UHn6CDZbhEXMk+K6AevsDdlGFPrm+v7Rbwka2EULaHQwHjIfjiiKz2Y03Fkv?=
 =?us-ascii?Q?OxioBr2unDO25TcqcfRZ3vodESfYiPgZlj3QyOTjJnkY6V3VEXTa3otndN3w?=
 =?us-ascii?Q?bemyH75aq8j6/+Fyyb5NXYJCUmoQ9sUvLlrK6DErFdg9yTurkyrB3IChuVDJ?=
 =?us-ascii?Q?urH+M7P68/K4P1D13oKn4/xI+egluesDc1GaWoTY8JoFieUDxoBctWaVPmuu?=
 =?us-ascii?Q?sh8CC2/Ya9OiV1ARUIPp69wCrUHUVscJ3kUlzzGaNp4H6AT8tlVdleqCAp+d?=
 =?us-ascii?Q?Rh3HUSPA5XW8P6XBShISd3wNDPBS2qU7TndehIOUbOb/4dvjB456mhYpXQ7c?=
 =?us-ascii?Q?nhzFBIN3uzhOLcBNrK3SyHJQi2bko/wqQx/3Wz27IVrszTe9m15J1w0h/v6p?=
 =?us-ascii?Q?wE44ZR8IelL7yDvyMNgjaDw0DQJBqtGNEbu4F/95mTeggl9GinPZLnoiOazx?=
 =?us-ascii?Q?yRjc2j5DEFjEqYjIFAOmT/tVnGCVvMZdtsvW48SE9jXjK0HR3u63bHhyBT6B?=
 =?us-ascii?Q?GfU7xCHWTwBYysbZkbMHSvvusw59VE1XyDgG0PKRf2B0prSm15dwWnuOQUik?=
 =?us-ascii?Q?HrzGBmVqBlNIvm1G2p1CLBQvYpZo2iGqZ5k4CEgv2hrUSegEXSlUt009/xLF?=
 =?us-ascii?Q?t1gS6po3JIs/JmTHGJkv7uxfeHE1a4b3xIQRlDgSnsbHixHYoxneB8eSFLCp?=
 =?us-ascii?Q?doHZZrKy5dJGVgP3zf9kHhnr4KUwxwiHmis2eEnT+AdIeA/LXRZB1dYkytXb?=
 =?us-ascii?Q?lDgsEQF0OTqqyRXI1913IKYAwd8m4BByQTkuvHH2GY8KGV3IQsgvDaOip1Ak?=
 =?us-ascii?Q?iaXZMP/fwI1beg3BI0GG+stqlWKvbv1Dm8JQcNE976cFUwQ7Spsv7oL50Sq0?=
 =?us-ascii?Q?qIwxGeO+sYSWxkz+VBky4TIabqAyjJRijGvmoG+RvYU6hSXBAAETDaISMRry?=
 =?us-ascii?Q?WQrkJ9jAj1TtEsXwO/wdqAjvugnfrBD8/nhw3n2UldkYSUf0n3+huwrK+0z0?=
 =?us-ascii?Q?UPau6FYGActEYuhS2maJ/2Ktr6nUfOvHpI9bvmXQ4swW49dXSAd7fFzl8NwL?=
 =?us-ascii?Q?DjxXZEKnmAoCNZHC9LX7D1a22aLvvhd9tWi1qng4UiumEBbB/9iiC8jPbiHN?=
 =?us-ascii?Q?gcGZDu5I5yBfs7XOi5/sDFYXtrowt+qXAsC4yF9WSF8kqmCtfzIuAQq6w3/e?=
 =?us-ascii?Q?w5DJfxrzRCp3/NlyVr9Xo2Ix85kGqIjERvah/PRKJ+D9BEzQ0AdJcQaeBviZ?=
 =?us-ascii?Q?Zdlm81PlxHvv2a00rdSqdfgI3dgWTeatuMRbJuIz370Ea7JOcn6gy+93V4AT?=
 =?us-ascii?Q?sMlFHg2vyZC0AiyNZdWIzZlG?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 226de0c4-9bc9-40a9-ef0d-08d8dda57d93
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:32.1383 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zp86kes62/QNZwoCLs87tHREDl/Mbb7YIG0nkrDq3tlpGFKeX6uh7Cf0aynFfyN4lmK5hbXH8VzlEaDsnZeUYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:17 -0000

From: Daniel Axtens <dja@axtens.net>

"$#" represents the number of arguments to a function. It is only
defined in a function scope, where "scope" is non-NULL. Currently,
if we attempt to evaluate "$#" outside a function scope, "scope" will
be NULL and we will crash with a NULL pointer dereference.

Do not attempt to count arguments for "$#" if "scope" is NULL. This
will result in "$#" being interpreted as an empty string if evaluated
outside a function scope.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/script/execute.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
index 3ad468fce..b88765f1d 100644
--- a/grub-core/script/execute.c
+++ b/grub-core/script/execute.c
@@ -485,7 +485,7 @@ gettext_putvar (const char *str, grub_size_t len,
     return 0;
 
   /* Enough for any number.  */
-  if (len == 1 && str[0] == '#')
+  if (len == 1 && str[0] == '#' && scope != NULL)
     {
       grub_snprintf (*ptr, 30, "%u", scope->argv.argc);
       *ptr += grub_strlen (*ptr);
-- 
2.11.0


