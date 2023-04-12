Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pmTmS-00061z-0p
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2023 02:16:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pmTmJ-0005za-IW
 for grub-devel@gnu.org; Wed, 12 Apr 2023 02:16:26 -0400
Received: from mail-am6eur05on2085.outbound.protection.outlook.com
 ([40.107.22.85] helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pmTmH-0006Qx-Ir
 for grub-devel@gnu.org; Wed, 12 Apr 2023 02:16:23 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YBt5xWhAtuwBHKWl3Ox++4m9UIJicNh5aiGPIkmv6MvdDSAqviIDGztiNrXvI2iXsUr9etAmpIUqFDNyljQu9Pa8YRKtBKv5Km0kcB0nergow/+7D6bSckKgn+FvcqyPZ5ivOqPIWv7kKvhrUIEO7p/Pzko1r+7O2dJ6EajhI9Fdb7wmgZRbznB5B0XQ9+LV8gB8OKHeT2WTXdqLaLw9oYOqlkSAAfGthGwHODgwq8GUmr2iU9TZAV8EbmxNb32FWha4pwCa9XoLRPj2dYCr58cD4SZ8aE5P7hQoolmRP7FIo//qEbhhx0X2u1+Ot7zsUe7q8Pmi5ntVXIEI31lb1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/m7dFWogbifVePe80p/Ji+gHaZSvkLsdX6vY9kFJ9e4=;
 b=LuXOaFiuHATtBOptcVMPLxKC43aVjPupo4w2agjwI5NpbcYCAxuDqxWAxFuD9tYMbgZbq57wJvmCNprOwxgS4xKixRGoXl9BYBMucXiz/bWTQ1e+uIrhgple7KY3oU75TmcLGWQBYMrOdhGzsBulKaEE8w51RyT6Uoxub7x3dm/sz06gryJ3Gx6h+PqeuYOhQDqvmDRbjV8pWZ+KPiatgGVfj24RxexeqcIuarmtWUH1iE+7oDmZtKSBukWn+6UNCBjb11tA7mqXQRB1hfKtyrPOaMbg4CJyclMhxOb4M9VYfl0pdk2rq+EWNf8+UeNl7IHXc6quodI3TNLpD6cMNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/m7dFWogbifVePe80p/Ji+gHaZSvkLsdX6vY9kFJ9e4=;
 b=I/itnkOA4VNxIMh5sDznoBwri+BdcL2+xjfabHRy5b60cE78LbbZjiDT7mXXcYcoxzZcnFPP9LqKuvS8TvVpoyrEdlAnTLPDkPDSX41zVRNTP3+cYo7jPTx8oMCHvpzskiMTWjdiGu0HEyIVnnUsNC7a5HHBoIufNXiO43BLS6dTk9B/8uMrquYhM18gkc7owdROqC3ydSLk1hqLPvOC2PLda/ALz/C2EhvIu1Cmy0viYnOK9OITsmLpu7Yuh46Cu7xbiMEAaFNqPB/X17wztNWENtVJNu8JUb8bJ5rnzSLvwRg0inKbBo9iaI9pktaaNE7tRMX4MnsxwvzhDXuxnA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DU2PR04MB8663.eurprd04.prod.outlook.com (2603:10a6:10:2de::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6298.30; Wed, 12 Apr
 2023 06:16:18 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::8e45:fffd:c1eb:3ebd]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::8e45:fffd:c1eb:3ebd%4]) with mapi id 15.20.6277.038; Wed, 12 Apr 2023
 06:16:18 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: [PATCH v3 05/12] libtasn1: compile into asn1 module
Date: Wed, 12 Apr 2023 14:15:46 +0800
Message-Id: <20230412061553.7597-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230412061553.7597-1-glin@suse.com>
References: <20230412061553.7597-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0250.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:af::20) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DU2PR04MB8663:EE_
X-MS-Office365-Filtering-Correlation-Id: ed34f10a-4c60-4838-1cbc-08db3b1d6d8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 6UvXhoyzYvvvtmAlWoLoTZbUEKkvg5uoO3fn3KBXFDo8F9eVEDPMx6JPJ5sAW+xlK02nTOpQs4jOMB+KA8KVrW215yNMHccY5sj5URHs4mU8Ko+OjDXyT2haY2hsnpACxM+cfH/ASW2VCT2Yx6jewFjDR47c2+m4Wpu3558ixsinrLWamOSLnT9f40ND0xsH2x9oJO/Jxi+1wZKd+DEGPkjJ3MRzFHXpRxTmrpT1hKN8EbXWeGJDep23b5dvC0NuTQ3cP6TwiVpC8qBSI+v7NW0sffZm9NcmnBFVPlITMZJhn2iBngW3EFbrMVugP6Q+z2HSvuNHaIwftNdAeoktN3XnSij7BsDPRCrqaFaD9nS53wytRGtgQ99Y7IeOjZQS71mKpnjgQxxCP17mEJjiQ8vmDKiWNU1gpXITgsEiycuSW8XxSrHVvuWhgGDki4zMuUhPn/3YwZ3017RPIs5p+l48GJ02PQpOi+f1BWX+NaAuAFal5AuG1296ILXfrLyabNzwYTIuo+68F1ASw+egY4Cf+go8VXGJXEMmM8NO44pRLi0nN85Vw5NeTp7Y8xSQilr1FcOSs7iirEpMJXJP6YsYKlhaLqeRQvgTYS34YSw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39860400002)(366004)(346002)(396003)(136003)(376002)(451199021)(83380400001)(107886003)(2616005)(478600001)(6486002)(6666004)(186003)(54906003)(26005)(1076003)(6506007)(6512007)(2906002)(7416002)(36756003)(5660300002)(38100700002)(66556008)(6916009)(4326008)(41300700001)(66476007)(66946007)(316002)(8936002)(86362001)(8676002)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?g8ScZadmd4YMHc/M0RA8POeI1ngSBrZ5rICDG6Pva8OrxDo/SyHM1GB/ffFX?=
 =?us-ascii?Q?fZf4aCX26xyACCHNKEdwFYsQP+ufomUSfiU5CjCHQfuCKunSXEcO8YFVuC7L?=
 =?us-ascii?Q?SNwnOBOjjOeMCaeEENcKcHGQdLjj7s+LRakISoiTcY9mLQPdq/El3AAq/Ug5?=
 =?us-ascii?Q?N6YlngwUlEUDbZcn3DT1//VU+Uwkdc4tX3y+p2o/MHwdUY91z+1Rdn5BGuJQ?=
 =?us-ascii?Q?wTS/cR/6rT0QOOXEVmksWekkRPAoNoYapwN0CNTTs57T0bL4Y+YMWg9fAxnU?=
 =?us-ascii?Q?toM/QdQOLl0nzRwyowlo7DZ+VyaQYX7VJChYcCgLwYn9YoUrEQ0MMqUhIPwH?=
 =?us-ascii?Q?SrJV3Deskl/2TdrYNyW490/7hLRcfV51LgyIxBxHGVhxr1zuhsrhafuXyKxP?=
 =?us-ascii?Q?0TIkaG84w0pqqQe0uFHf8STPM43ubFJ0lEaDjZIKzj4GZAtcBBC/59Ykc3Zn?=
 =?us-ascii?Q?Dge2wx9B9HjVqQyyIgj1ufGU1INdsO1hCKraC6cfreGxWIx+T6kIeOFgoCCg?=
 =?us-ascii?Q?IAR7lC4YVmxeO1d3ekErlDOlOP3zCIvaWgnh3yZyYrc2sGICbD7LQYT0n08L?=
 =?us-ascii?Q?AboxMpe1wKP7UIC1ZAGDXrwCtn6flLEuUNsic7ktlDhYLEtcMdOQVkDW3xwV?=
 =?us-ascii?Q?r9BniMKIj18n1VHXipRYanNZ2zjo9rcq1pCO6o43eOW1vkcJDPD02kV2dl4k?=
 =?us-ascii?Q?xKCo1bIkUGwPMPV1EzVCIDQnefmWsrRz30Xl4ltnklwI0an00C3gZ7LgepAU?=
 =?us-ascii?Q?E43JiByYrCiBAKA1ZVP1TFhuBeLTQ9Da9eCG5GUYXz6A7PBC6z6VA2rwgtFp?=
 =?us-ascii?Q?0+q0WE9Qan+gaLuyuINFsAETFCcnSnDmxUDzOxf+0dLvo840+dElKLcOAEBv?=
 =?us-ascii?Q?XuOpaRKvENi/1N7b19t5bdZ1HPeMUaJ1UitYez7LIBaqvKMLxUfQqfDkQHL0?=
 =?us-ascii?Q?cbuYGRw7PmCEtWQcyQeTrHU9QpYakDmG/zJ6ZdLWeOxa6Mh6OEV1ehntU9Mr?=
 =?us-ascii?Q?cfGngDGKu7aHhEQ/DZijD7CAkyDWu4If+tZa6+K8O0CsPnCHk3XOwVHblEPc?=
 =?us-ascii?Q?Rs8XfY0I9+ReVYm8tCXMemTRciuZQxgCtE+nipmwQD4axUr7b6ZxDgVfECpO?=
 =?us-ascii?Q?XmuteX14LlyJfeNVBC3tYeLCq5RLANVmqvxQwQ287HMAIki4gTkijQ57y87Y?=
 =?us-ascii?Q?pquo1M0wN752rx5WsBYxwqaTfQwGQJtSaVlqb1xIvg3CgberrcAzYhpNR23N?=
 =?us-ascii?Q?8oM5Au75/EpAChFDE1+RWEQmgMxYAHiGmfUx4VOEvvJyY+35ChKvo6KHAQjP?=
 =?us-ascii?Q?u7U/ZfMUdhH06rbIqU4ouBSVu6iSe9cV9GJZ5dPJ+6oa9TnIiS5B9p/+Cil+?=
 =?us-ascii?Q?uf1vAh5dFSJzV58uMJrhA/jleU0cA55J31PWF4Kcig8Axqt7QThzRL2VAius?=
 =?us-ascii?Q?dGHZh8fJarpQ3Lks2ikU+jNz0MXfBWTUwu7v/SRW0nlHxBd9Z+b/2W3J7tAf?=
 =?us-ascii?Q?1vC2H5+PWtYiXNn7aCD/xYiIu70O9xuxqQqDm1+AjGBBmwtSNKmecVEzJ0BJ?=
 =?us-ascii?Q?dtd44i41HN2Kl7aWdYc=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed34f10a-4c60-4838-1cbc-08db3b1d6d8d
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Apr 2023 06:16:18.4200 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FkzJtE6c+5hGVmyKvvOlVzKYv0j0YCzRiXv/O9v/Uj2XPCKOyxs8TopYzRXhx+8G
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8663
Received-SPF: pass client-ip=40.107.22.85; envelope-from=GLin@suse.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 12 Apr 2023 06:16:30 -0000

From: Daniel Axtens <dja@axtens.net>

Create a wrapper file that specifies the module license.
Set up the makefile so it is built.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Signed-off-by: Gary Lin <glin@suse.com>
---
 grub-core/Makefile.core.def        | 15 +++++++++++++++
 grub-core/lib/libtasn1_wrap/wrap.c | 26 ++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 grub-core/lib/libtasn1_wrap/wrap.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 501cb008d..859776c91 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -2561,3 +2561,18 @@ module = {
   common = commands/memtools.c;
   condition = COND_MM_DEBUG;
 };
+
+module = {
+  name = asn1;
+  common = lib/libtasn1/lib/decoding.c;
+  common = lib/libtasn1/lib/coding.c;
+  common = lib/libtasn1/lib/element.c;
+  common = lib/libtasn1/lib/structure.c;
+  common = lib/libtasn1/lib/parser_aux.c;
+  common = lib/libtasn1/lib/gstr.c;
+  common = lib/libtasn1/lib/errors.c;
+  common = lib/libtasn1_wrap/wrap.c;
+  cflags = '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
+  // -Wno-type-limits comes from libtasn1's configure.ac
+  cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/libtasn1/lib -Wno-type-limits';
+};
diff --git a/grub-core/lib/libtasn1_wrap/wrap.c b/grub-core/lib/libtasn1_wrap/wrap.c
new file mode 100644
index 000000000..622ba942e
--- /dev/null
+++ b/grub-core/lib/libtasn1_wrap/wrap.c
@@ -0,0 +1,26 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2020 IBM Corporation
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/dl.h>
+
+/*
+ * libtasn1 is provided under LGPL2.1+, which is compatible
+ * with GPL3+. As Grub as a whole is under GPL3+, this module
+ * is therefore under GPL3+ also.
+ */
+GRUB_MOD_LICENSE ("GPLv3+");
-- 
2.35.3


