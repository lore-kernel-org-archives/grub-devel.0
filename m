Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ov-0006WG-EG
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34522)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oo-0006S5-6h
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:34 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54144)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oa-0000F9-2N
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:33 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxYGq041457
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=aygY1ebZ+LqzxdIqH46K2Xvele7VAkjqgS7tWrf9EcE=;
 b=Uj0KHkZfy+gKIv/J4zfAVPt6D6MB5zxUXT5Tbbst+0ScisAp+5fg5Oi9VT3mmyOVX7Zc
 ulBtKEjJwy+s79ArzCLGxvbgeARnV2vxqSp/bfI56/27KV7lQtxTBh1ScX6uWHKVDznp
 V1Xe83jy0ipREKgCSvKqJ5y/hVFfC3Cr4UYSiuILVgmAldfSMo6pc7/gTu5Ns/6ukxh8
 KNs5M8AGrp9ldifpA1UxyQMxQ5JUmSk9u/KrpO+D69uOh2efuxpsN4huDVEPNJWonqOd
 m1dGoE1OteZKN0FAga2M6hvZNZjbBlju4DqrJHRE8Ts8ilUELPiF9+BqmHuih9zTx6JZ bg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r3c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:07 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54oK150973
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:07 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2174.outbound.protection.outlook.com [104.47.55.174])
 by aserp3030.oracle.com with ESMTP id 36yynpgqde-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MLmziWqGn2+J82FvKt1BrV7HPkHmvQmPedz5vD836DJx7jGuT3qSy5StLfdsMMan+x1TghSAn1UsdwryH2oYUJ9Z2McP8bvTloTKU+lgjUcJNynb++PU5tZWiax/a8dNqbILH6Lqwm07s7kkeDsvNoWORCFnmDwNqlzcv5ubyXFl+TBApRSdF9uCbd9Dz6FgFo76FEocEwpHKJJ6fhuHGWlgwSS2Kt5BRO18PkH9fbU0P4pUt879EjF2JPp5VBrGsag/rACk0AySzqeYsOjKVeXaOvUPlSjWw5AwYlOZV9NHCS6SyXZ92cd8mce4pgKD4QSiQm1y/HTZJgMy5DRNFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aygY1ebZ+LqzxdIqH46K2Xvele7VAkjqgS7tWrf9EcE=;
 b=WZZ+4436Vi02yXGoZFnEHaXWWPmO7iWfdZy+6CZTpx9IGt+4KlefHEkmoZTUgXNkD6PUUG2/aYnJDDaWGHP/Zy6eoXOBDsMnPu06cmhZTRBkIbsXg1Qlff6esLN4EIdWvonwRk3jBGR92QEA/etOVyWaxWP+02/jMg+BhOtCMSDLYCCPN3CGVPbx4bCvk8D2vwOokq334ABdY7LYxPUH9aue320N4DWt9Ciq/sTblJw4Db2kN715vHaHnO/NaysCb6W9OwHtruUG/DYywrTs44lfG0z2aE8ei3+rsFSnzxNB5bxkcXLebJ6zm8oxepoGPB61AfChzOajalUQYZmBWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aygY1ebZ+LqzxdIqH46K2Xvele7VAkjqgS7tWrf9EcE=;
 b=PCkNC+MGA9JNaL7eU0LJBy/sylQ5ihbd7d0HJH50N7524m6MA7lyYFoq8y/YlYaHOcykclmTNc+FlOMNyJQMuq1T5CCnoV9m5BWKWr8GW1v0aJlqSrBAPvYNBwyNwV7K5TANfEG088qJ6QM3VYEPNWusxELmUR3+/UBz8majV8c=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR1001MB2225.namprd10.prod.outlook.com
 (2603:10b6:405:2d::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:42 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:42 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 074/117] fs/hfs: Disable under lockdown
Date: Tue,  2 Mar 2021 19:01:21 +0100
Message-Id: <20210302180204.23887-74-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:42 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2c834820-8b17-45c4-d7c4-08d8dda5842e
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2225:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2225209D3F59404B3BAF4711E3999@BN6PR1001MB2225.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4714;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: dmll+9IQYAgjEgoEfWrc5ofpHnK+Y8su0KSRN8y69eRbHHQz3oGaMfjhAcu92Hl23EKC6sMNOz1vjLaVz68TFnEaLzifA4h+5y1TfIIf3pLDYRfyz+6Njk7+I+nD11Ox1XkBMXwXMSWouoVtHXdUGLXl7tO+IxkY9vMZjOevzb3RTXIXMzfBMHrpQtik88dyZ6fJUDFThCCKdOTiqpk82/2fJ21ZJ+2j3DxoO1H/rPhuq5CVRm7N7OqimjxUkiSyhXcrPLGf81LHXhSvmUQysNOe3RtbccykLGmSzOIMJgjyWb6joyjrjioYnV/I/2IoyzIhp3Zpym47ESIKvi8bMXSdPSc6Ow8RAwX7SzEKB9xVLEJhFsiOfU3mBW6SCh9TRNyD4DQzfOFxGsqKfYOtUbTwZ/j+ec1Y1WSTpZIWVi+W8IHuWnXK1gK+j7QHtaoBpLSzzFkkmGHHgIRt31PaN8zocV2S9mHgkNa6aYHajyj8LI1fQQNpXxfbWXo0+6AlP5DcO91hLWOpUf6vIJ1jiw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(376002)(346002)(366004)(396003)(39860400002)(316002)(8936002)(6916009)(4744005)(5660300002)(36756003)(2906002)(6512007)(44832011)(8676002)(6666004)(26005)(186003)(478600001)(16526019)(2616005)(1076003)(52116002)(66946007)(86362001)(6486002)(66476007)(6506007)(66556008)(956004)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Xs5ZSUTQNjjg4hvPUKGWZt1aBHl0dStv50yMH88gEV3IVrCU28hN8SSfBOlk?=
 =?us-ascii?Q?9jLgJtKjSssjKjvwZCIq21qIoS95hN488kcNelEIVsUU+x8r81AP7DyZ8BJv?=
 =?us-ascii?Q?c7wprBhFFmw4Whj+0oTUnmB/mMbxMvuaWmrdoyNdgw3wBtelC6Dpq3MLSdXX?=
 =?us-ascii?Q?X0LDVoZXdW7sEU5eQymnJNA5UDj6Wwkto8Pwa4FbjEmVIgf3fMUNHh8ed6z7?=
 =?us-ascii?Q?nsZ6P4Mc0/8r02JRk/87e1O+0zxpNJF1/u9SzkbhM623icGU/j4StthxDH4u?=
 =?us-ascii?Q?1OlLTOYO5KZtVtigRscgmGY4V9qbj4uvge6c5iAq0kkdRxXrP4aKAq24gVFK?=
 =?us-ascii?Q?G2I1aFZsQARKZXoMB4DAexCC4GQ+IwxSAvjFwDRQR8vn9IJQkpCCK2l4BUw8?=
 =?us-ascii?Q?LxV5yUrjb9tpUIAIAdTyN2eUQCIrOZntSptovaTliWVIrQWdgqZA4ACaeIt4?=
 =?us-ascii?Q?52KJgPbdsow3GySa1wsf+H7mH2F43KqZmdSsB9GlppnmWEqOjXHmNBYlMvG/?=
 =?us-ascii?Q?CRkPCRa5Sfo8YdKhc2XSpr5bPI8CuHr/Vwgf4ahQJLgzsVMLGoF63UV88Y4c?=
 =?us-ascii?Q?7+76umi49WzeidPAQKaR0fEg2TEvP7aHb5gIBAEv2lW95SeWuxA9NuBs5+uJ?=
 =?us-ascii?Q?T1gGiINLVnVBO8niJx/Sz2yGt2a8l9i8VvEXwWL2MRgnwezWdCn0ZrJXrD8K?=
 =?us-ascii?Q?9uKzQQPmUB43BoSpKZm/YXC07ooINoxOeoqHUKBIty3MPCnTdaLjwUsSLJ2q?=
 =?us-ascii?Q?qQtWshCKXOyWrHa39zLnlYUf5Z4pq4KhvnTTqhUcQk9j3CZ2J1c9chmCyibq?=
 =?us-ascii?Q?POYTZQdJsaoDpUEt+z8wQJCE8/40uSQN/NBEpBOt620NynBXQ/jipUxTVHRg?=
 =?us-ascii?Q?h5otKF3IRLPk/CUC7vhDyZ1g4log/2Lekh0nJFMq6us6j3DsHtj1kxWeKF73?=
 =?us-ascii?Q?3wwuCPhGEw7o6xMmVeCcIBgIHQgEWFFv3YmL2IiDr4emo4x8CsWety/gmmk0?=
 =?us-ascii?Q?x/SG6PY0Ab2UexapygkQlKnTF2yQ7sJhAbGLEmqjHrEx2foAofNQxz/Pglfl?=
 =?us-ascii?Q?ZL6ZMjrsCUduClA6Rh+RWa4IfdrZbF+XTjAh4lsuJDhbh3ACkBg4AWk52qez?=
 =?us-ascii?Q?xrl635oL0XjDPeQ0sp2H3/Z72V5ruLI3VpRPNi8+ygdDQ00Q2ctr71UmYUaH?=
 =?us-ascii?Q?lQCIu4UgeSbU8G0sFwOCeAumZWeytLcQF6knsSD/x84EI/9WgnjKnSbUT91T?=
 =?us-ascii?Q?tXEhSeaU1hcbuCG+BNYff/NESuCj8RwG2tBiDbMiq6fV2iuDsAB6S5PW7xq0?=
 =?us-ascii?Q?4V/X1XA/X5hxYvPi3HUiGItk?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c834820-8b17-45c4-d7c4-08d8dda5842e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:43.2358 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IwOYR/NEiKhagbqmG77EaOV26haSP4+0BLNPJLrREyPLrUAc9PwDEEEfVlZaSTqlvKBQI8xBi5NDSvQRnL8Y7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2225
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:34 -0000

From: Daniel Axtens <dja@axtens.net>

HFS has issues such as infinite mutual recursion that are simply too
complex to fix for such a legacy format. So simply do not permit
it to be loaded under lockdown.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/hfs.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/grub-core/fs/hfs.c b/grub-core/fs/hfs.c
index 3fe842b4d..9a5b7bbe9 100644
--- a/grub-core/fs/hfs.c
+++ b/grub-core/fs/hfs.c
@@ -30,6 +30,7 @@
 #include <grub/hfs.h>
 #include <grub/i18n.h>
 #include <grub/fshelp.h>
+#include <grub/lockdown.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -1433,11 +1434,13 @@ static struct grub_fs grub_hfs_fs =
 
 GRUB_MOD_INIT(hfs)
 {
-  grub_fs_register (&grub_hfs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_register (&grub_hfs_fs);
   my_mod = mod;
 }
 
 GRUB_MOD_FINI(hfs)
 {
-  grub_fs_unregister (&grub_hfs_fs);
+  if (!grub_is_lockdown())
+    grub_fs_unregister (&grub_hfs_fs);
 }
-- 
2.11.0


