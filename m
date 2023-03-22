Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1petZ0-000329-WC
	for mharc-grub-devel@gnu.org; Wed, 22 Mar 2023 04:11:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1petYz-00031y-Nt
 for grub-devel@gnu.org; Wed, 22 Mar 2023 04:11:17 -0400
Received: from mail-he1eur04on2079.outbound.protection.outlook.com
 ([40.107.7.79] helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1petYx-00030F-VS
 for grub-devel@gnu.org; Wed, 22 Mar 2023 04:11:17 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hWzS7ptLf09/bk57BsCFforgenYrD4jEESuUY1uF3q9pwUa3I+Y0jgmClnrcFikn8/ORdX++G1KZuELzCL+clkLZKHmhyrOpSOjbfnEFBWlTsPKfbO9PraHYXO8Ocg/KUu1sp8bCJgXGa6GTrJvwziOWLDrlI42qDk8QRIPZvw7UU95voRWLjeILG79zz6D3fyH7+z5EPX2JiDRctV18f2TqrYbDLszs1kmnWvphwqo/gGhEFixsnA7NUuVYQKPxJLm/M0H0OlZ5pK+xn7G5vCJvRfNV4vmY1onHyHkS7vHSQtTjmmqcAmhF+Q3pHZUzccxycOWvaETu1apHwUzlvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/m7dFWogbifVePe80p/Ji+gHaZSvkLsdX6vY9kFJ9e4=;
 b=cfGxFK7EFTPhSr98vr4r0vDrrnQUxCmCMmi9KUiICsHYXgqHt/1sN725du04dxnB+lnpTcotwWbGoR2W+lJ0YO2R//sqDI9OKTEr1QOSBNhETvKwAAu9uPa1P6rgmt6XuXqg6X1sXdXZMt9En8aERaYLUE0o42xdb8zP+noLJLm+Nwm9iCwd8xJBNnl0DFRVPIQ6YA45RM+KfQxxfBgCO4ZOfiMnwiGxX6xMeKb5KipUZo+JRaXuBSnaU/KH6qs86umIz5jRRqMky3TZmAKdOxYgyVXL/F1r2HzwJa0XxYEriqlz+CRnzVeTw6ioJrm81A4GdeP8nGfRMefi4gT8kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/m7dFWogbifVePe80p/Ji+gHaZSvkLsdX6vY9kFJ9e4=;
 b=zwvz7QMvvlFIzDJUvZsqwOprqKBQB7Oi4bstT8aNoLPhoMDOm2wIoQtBHbnDCJCH+99bVlcawJCFeO6igMiIfl9agruoJwt19TFC9TR5BEw09XRP6wfoFj1wdXGvYUJlu9tsENBJFaInunzRWy9urTIXclcbLnaEroMVR81m1oMOQO2M8gliS6OO+b+l/K5OI333R3wiHVuRNeqM1ZWGupe4/rf/iI4vZ+Z5xHfmxKT1GKWnSyDPl10dS3i03U5uPQKE4xxAudNsI6ulfOrsuxzX9uFCcHmLifU/gqTOJTXMkZkyFGwV3waUgeKSyBVvNHZA5+8UUYeLLvaznLcOaw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DU0PR04MB9585.eurprd04.prod.outlook.com (2603:10a6:10:316::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.37; Wed, 22 Mar
 2023 08:11:12 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6178.037; Wed, 22 Mar 2023
 08:11:12 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: [PATCH v2 05/11] libtasn1: compile into asn1 module
Date: Wed, 22 Mar 2023 16:10:10 +0800
Message-Id: <20230322081016.12075-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230322081016.12075-1-glin@suse.com>
References: <20230322081016.12075-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCPR01CA0188.jpnprd01.prod.outlook.com
 (2603:1096:400:2b0::20) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DU0PR04MB9585:EE_
X-MS-Office365-Filtering-Correlation-Id: 268d49e5-b588-45f2-e769-08db2aad0028
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: OwuZTufUdVL9vp2s//CDWPv3Ch6AHMje4gu7uI98qq9QiEG2CfSTq2/swrRaiex9fnpVZbxEaHmtZbdPiCndajcl74bdKrV3OSErCHZQ3YjhGuuYp51H55gOqu8P2a8v717PLzj263jDJJNOCXkcB+DesW7vnW16W4z56p3XhCRf9uTl9AcU+AsKhpz+z8Sn2tp9PurnzEHILr6XhdUG5PvjCmM78/wayW/yj6VarN0DBjwnWBmp0hXwL+IKVcLTL5kLcNluR93yYTzbqJoMERdB4MygCv6pRjYT7U+ZsGgy6Q1TptxlBQgoKblNQILxdaR+5obnBL4UhirZJY8sHVdZSkMXGNrOm0uSWAWNQLK813QIiKpTwG2xC14xZ0hDsCaqcqQ+hB3a4DTQSPR1S+M11tGvbkcdaYa3pq6vJdTUD+LhGW62gnNB3mYD/YpWJBEd8mh5Ytu3jOt1yuJMPH3Gh3ss3X+Bz70eI0fP8jUWYxVd7+zWdhoGUkY5EeqBQOqYZdg56TO4qMRVLBt5cWLz+BzBJ5tsrVHlyxpOgWR/3oUCYYxhhhiaL3CdNN7mjvcRsDPlEDjx4xD7Pv/2zbn16d93X5BBEQ3SU6cAKQReuc0G5xgfKaa8nSJ9SpJ5zqGxuaXw2ehZ2+wlgehnfEeNVahLGSZmeolOctjk0NAHJkMHbJSyUQfsBHz/sMUq
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(346002)(396003)(39860400002)(366004)(136003)(376002)(451199018)(478600001)(2616005)(6512007)(54906003)(83380400001)(86362001)(38100700002)(66556008)(66476007)(41300700001)(36756003)(8676002)(4326008)(66946007)(2906002)(5660300002)(6916009)(7416002)(1076003)(8936002)(316002)(6486002)(6506007)(26005)(186003)(107886003)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?C/iawXyufSYqnL4cXsekNbuAEu2/Z4VH4TWUjCd/DEMUZIYGOxVnnD2icDRG?=
 =?us-ascii?Q?Wm8SckUIynOZpksZO3KHUdtQi/AzdpTjrsHLtGfMWVe1c0s/wb/4mGsZ9ke5?=
 =?us-ascii?Q?jOXNCYKvaTTTr8yWw657ScWnzWO5tfqhb/ReDQEI1kmRfp6kcI1DrbfCWnay?=
 =?us-ascii?Q?ave3XIcSIJbMyaF0gLy5UusnUGFq9DnNr/lrQZhvuVZLgrceq7rwhWIahBfD?=
 =?us-ascii?Q?98/hdSAKMv+7MfGfN/dc8VFJaKrhtplD9aQv6zHAiPacVKF2lFv0SbKCR/v8?=
 =?us-ascii?Q?+hfHZy/wfOztuYrCaw9hVLXbKN+Ip8iqJtb3vNkEQZ76QbMOkmw0rT4ftdLw?=
 =?us-ascii?Q?36cAx4L5z84J5xF4qAyjx9pXjjBschH9tusF9EswJdf4Uas9vQ/ZDhUwCuIE?=
 =?us-ascii?Q?C1qP9PeL+fDqq4XWl8yru9hEqjDgcF6WsxJXeqnZEoTtCWS9/CCkiIHY4r0/?=
 =?us-ascii?Q?w7V/aop+IQM+u15RQYEnyEXhZRtCd6YtuX1RovjYM5OBc+eyoimYzrlUITrZ?=
 =?us-ascii?Q?ax+w+4YYGNkQtRrotJU4cIuBzm3hXCaLyleGsDciEvb+Odg9AxdLQjwlPpRv?=
 =?us-ascii?Q?ETiNrK87ougDxuhqbZFHLSppKNapE4MqptBPWIgpScmOiG14DEkOHRGna/UO?=
 =?us-ascii?Q?nFCeJPJtVLTLkMXRstuFsQ7nMQyEZopFgz+3uFt/hyPOMFM31B4IJVHk2y5H?=
 =?us-ascii?Q?stCYD6YRUoGDleda+efZnZ7lst04VNSJYDMOveByrbhcupffiVN10WSsoH4y?=
 =?us-ascii?Q?25hVEKjoIsKjkanT4fLKtvvc8PGMPDKLvX28rfTRof3Ic6lshzzkOH06LXwE?=
 =?us-ascii?Q?xQzizKgbJmWK+5I7CBCiKxINXOskaJKO4dOcTTt23SKsClncHH0DQSDBvPiS?=
 =?us-ascii?Q?JZO9dxL+piEgyFCut/6kVSGxjuX6agA4wTyC5myueSpBvgyEm8EgqVRdP4Cl?=
 =?us-ascii?Q?dOoLYeu1YF+HiCTYaAOKN5DcvLQoUyhDI7HO/9JdCF8Oj4Ycl30Lehgudc1S?=
 =?us-ascii?Q?z0VCEik/N/JEuffgAT3UKiVkNvBu83xs04eIrnUampNx2+8NwTTVwVDRd5+w?=
 =?us-ascii?Q?CxJf1VXy4vfD5hHuRX+9u+jsDb4id0ffkYgKbjbQ31rqQ6ZPMsPqIuYpOI3m?=
 =?us-ascii?Q?BocuujK5AdXfvL+YK3/fNx7qg2Vq1Punr2bUEU2jA2WMzd8wbQ28RZTrnPAa?=
 =?us-ascii?Q?6Y9wwvGANneNJmC7TC9eCQ02G9ENtG9x4aPZwKgjYiF85z3WniZUPR+Hq6xG?=
 =?us-ascii?Q?S/CSLb+W7/Mem0nbYTda9vJnG1F4l4pJb44cHqwqcsR5jGIP1BDkvmvDDnKB?=
 =?us-ascii?Q?6zF5KBXcArJ3gPWAW3AvK9EtlVRMnKv1AtmignMaDyEMbAUww5B+STpoBk9M?=
 =?us-ascii?Q?ZYQiAxdczn1tTQ3C9/pm58yYX07CvmuXEeQ3Kwkx+T/ZtSX05R4j5JS2umXv?=
 =?us-ascii?Q?72vw1qX9nwGdcUWWK9YfRGiBPmOlUUR63LgSIZa8qxw2Fhwcv88qV2dLYCzF?=
 =?us-ascii?Q?mWztZGZCegrDAeIEC1BLqaGpZJao+KP1JGj8fFN4lzHH5udn1p9yddp2WOXS?=
 =?us-ascii?Q?6gOItG4XhqxHpHIUiNiXgRfpv/9o2B84R73ljS9J?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 268d49e5-b588-45f2-e769-08db2aad0028
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Mar 2023 08:11:12.7508 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gBEJeMYVA4w6aQlqNdVe7mAgE5F1wUhad4OsPPAiojS3Duzv62yGbW2aF6NiBuHF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9585
Received-SPF: pass client-ip=40.107.7.79; envelope-from=GLin@suse.com;
 helo=EUR04-HE1-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Wed, 22 Mar 2023 08:11:18 -0000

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


