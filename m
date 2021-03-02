Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PG-0006q3-HG
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P3-0006bD-Cu
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:50 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57216)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Od-0000GO-BL
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:44 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxx1R180788
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=qv36WCPnhJj31yNJsDVaoVd0fHOog5gz4136NoJnjhI=;
 b=UaC5Ctyg4cs8CfQgUcXAJ5CvlSo1tCNJGJjm1FzQW2fOtXGCpuhCF3BVrVXc2BvepbXm
 Es6FqQxJYeCL5nZmtXWRAHEDnTwtTgcIgykEkB91PaSGxuVAxyjjL2aAO1s8zNnUTgwB
 5Z7AXboy1AuXleZx/vOzvhz3yxv6EYCSlo48W1O6cU12pPwoEWws9ZdJ3DjwpCqP3BK/
 xfDWqaZMUk6d1fsgce1CH3TdKq0/DzR44wr6t5q42nhnqZ+b6DmE20raQlVAwzqvS+P6
 KZjFTcauBcwX8mXoUGbNK5QEoEMUiDwAmLye8aMPk9RYMWKVDmWFValRb2K3OIPXMlkE Nw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21t4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:12 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54Ts151176
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:11 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by aserp3030.oracle.com with ESMTP id 36yynpgqhh-6
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=j584l7DbSpHGJBXIXmwbsdNmzaCF/oKIff0n7FoJ4VstmNABnxHkw9KwU1HFLcrU34E1++NIeTly465ODR7qX/d9P7pO7SrNbh/ud/2kihQYEvH7m/2caQSQVJrs6u7GThTuMwE04jGs7rMlIw+JnYo08EQglBYTeTQvQGbbZ53HLf2/EsCjfFy311AY7Pz2kQ5rFQwzjAAtGlu/Bj0aN8JrqEzwHRn937P/NOcBAdboLe+kOcFizqBYgWrUAROz0sxs0ewRrnYDse/lp7J409AzrskeBQqp2Wg4xOQm3MW3WgjkQvNe/n7p6/uNy3MpVD9IES6uHGvMSOiySbI8gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qv36WCPnhJj31yNJsDVaoVd0fHOog5gz4136NoJnjhI=;
 b=H18hDuWgz411n7MDJODLZW9B0SP2O0ulkJ4p+Eakptv1HrlIMhibw39a5MZ2KVyQ0HvzSRqB2wxxv8biEmLINooK+3kVrFQwHhMsGRBpr/hW7G56ChaaaoBg3s0lAsSwATGcbEw50DEvHqFporq/vyKHd2PeK0EqMLQpsSFtwrQj6D2LT7OtwfLU6TEMKKiLqfF4j6qvBpq9Pr6II7TQ47vgYZ0L1W+q/c9AmkwX1Mt5RPR1rWl9Hd5nD3X8ETVM6G5X0IlvkCV3RiLOfbJkhfWT9LkjRzshd3hcU1J32Kfn070PLBHgkxI2DMggoiX1a0GZUrB+uNyT3bLEoQV7pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qv36WCPnhJj31yNJsDVaoVd0fHOog5gz4136NoJnjhI=;
 b=wljK8zAwaB779ggNde5kUjho0KNTjxJbdyHSm4VB54f/kkWl611oL+HsF3fuNiYmdJQQrPJ7FljoZdBh38on5Of4TEV8tdqk3lv8dRhhYwtbIaT0U8kcJ+ko4TaAM9NDkVOvfdcMVTtMVRFRJDKxvTRJ+ZGSyo9X30Ds7/oXBXU=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5256.namprd10.prod.outlook.com
 (2603:10b6:408:12f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:05:06 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:06 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 100/117] kern/parser: Fix a stack buffer overflow
Date: Tue,  2 Mar 2021 19:01:47 +0100
Message-Id: <20210302180204.23887-100-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:06 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d02d97de-38c7-4d12-4324-08d8dda59237
X-MS-TrafficTypeDiagnostic: BN0PR10MB5256:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5256680217B24C3E6990E9AFE3999@BN0PR10MB5256.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5M2f1TgltVwus5u1upAKjx9hm3CL9A7wKNRt9YLSgQ8jcBxpiXjHILWpCsewgsvzwcPNSkOBzcC2z0nCHLZvuSmLJ6vCn0r52BiSDnzG6qTFXaBM665APdU6qQ5gllhS+epnLS4UqzTAMkpuZyV777g4lLseHn5ZtVfSUloXtl/N5LC3KafdTVcSUP+jbCJ9WIG1sZEcjQ0GtR4F9MedouFjyvLCUCGskiStCA5fLegp0UejoMAuDqaE5Ai5yBfq/AJTFw/dx6PVbtRIoqENLOq8MNW0RmfrCqfPiT+4GvE0E75oT0HEflCmagiI2v6BVBMOOAz5o/nfEDE3VSrn4KPmBR0AStEFvqHN9rRkXBPHY9hnEYtjEByKeiotZyI+j1vyVZaV8/EXdUzMJemqtazxV1RgQQ7mfoV5cimorc3kf70K6qYnwO5B2sBhA7jAxNOziddjQDLez1zTXPyGERtm4DJdlvkPIA3q68sW0WAxHgZ3JgVf8Zp1aF1JBdPfd3n6BuomAQ+G5efzAsWgDF9cRPO3gvUkkkw27kHJDTri+3XmVDaydHeR5kY0M6au
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(346002)(396003)(39860400002)(136003)(5660300002)(6666004)(2906002)(52116002)(83380400001)(36756003)(6916009)(316002)(6506007)(1076003)(86362001)(6486002)(8936002)(66556008)(26005)(8676002)(6512007)(2616005)(956004)(186003)(478600001)(66476007)(44832011)(66946007)(16526019)(21314003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?sXSdrCXtyIHvEM0fHkYFYpOdINHn1LWzjBaBt1b5MuuAf0qFKFR+Wz0t7pzv?=
 =?us-ascii?Q?rfbs0XSt0Q73DPMscdpG/MB7Zxga6W26ZOIiR4nesjD0dJc+Cj2NDB3hMFx5?=
 =?us-ascii?Q?GlPluTyHkQ6s1djpl0u4IkVDj2SY4u8Og/gx1pzCl3UF8IUaSYfAY4QSR6GB?=
 =?us-ascii?Q?QPBv9pAdmknOIT/10VtbHfcnokvnXSiD/sInX+IWDHFSJQjwsaiaVpSUDsOU?=
 =?us-ascii?Q?vN1SesXSsKOICve2HzNENttRgQpADVu7Y0gdFPl3sioQl3vKGVQUEC8qPTZK?=
 =?us-ascii?Q?OwodH7cE2f3EnufD08QX4NWVuRAbDUTZiGFg8Wo47/Xbhfif2mBNRUjY7EdL?=
 =?us-ascii?Q?xSJDgdvQv3/Y9Wl5+wZ38CptVGOnnB8QNpsTnLSlK18uXsuKjnjv6Kq7HrH3?=
 =?us-ascii?Q?EBr9eN/pwQbcpH8YRKsPXjkYiAFGynIbV1U5Lym0jXOpG1QfvA0SiIOxihnh?=
 =?us-ascii?Q?hN4DaduTWyJRXoxR0jPMc6EelKYN8NsfVzb6WvyYicO88QA8iW74Wf8KcNQ6?=
 =?us-ascii?Q?3sTxfkJSjVmMt79HKqZSELVQ+akDJ1n809d+C8BkK6T2bBzRWqywZ9fxm0yd?=
 =?us-ascii?Q?7bkIx029IVZIBaVtsi+UIeumf/qit/uMjPi/bWNRX42fXCxH5UrUB3jMeXR8?=
 =?us-ascii?Q?rrTcK5JVSWE8JDapDEMMmCz29OQYjnnRQ17E+yYZI6SI9W0S/wgb0Knnh4xf?=
 =?us-ascii?Q?xtehEn3w+3rLYIjY6JI8rtiVHLk4riI2u0JC9B9KlLBE+0l1SblVrYF2iknD?=
 =?us-ascii?Q?e76oS+J0mxmczYn+l4e9DZgf3wy0/QzJRo6XwbpNACxIkwbrQIEWXktbEY4t?=
 =?us-ascii?Q?TQajgCtPe81R/JRKTz0J9MQz1yy7752TuCZDIcj8231HhG957jXlH4QAeO9m?=
 =?us-ascii?Q?1OXxp2Q3QUXKiCOumMYuDR931NRwXIpx0essu3UfZ+86CYZMBJzzwin91alz?=
 =?us-ascii?Q?fdtnOVuVXOIXhGlyM23LhIURR6b7aFZHFsPFcP2SQv3BnHRprXUJo27sHh7S?=
 =?us-ascii?Q?7oGUKFIrtOa19ZXXB/RH08fDZgHqaG2n4CIVcqfSBLHDfR//CnC85QewvJPX?=
 =?us-ascii?Q?Nx485GanirJaw8dg4uIVKo2Dt3MV7KDUtMa3HFWYzIH5oKO+eN2OyIl5GrjX?=
 =?us-ascii?Q?8QeMci/915XxDV9R85cKlBLEOpVZsnJCFO9g9ISOO66UP/tcIM2De/QqcwB7?=
 =?us-ascii?Q?UZRZlD74R8kSViM+YqwsQbFoY/6vmdsdztS62zXcVH3fd25QK/uuxD82EkU1?=
 =?us-ascii?Q?GNGb60WVOsfGYq4zmCJCm7rEjB5FguApGPg2zQFdlEtmb73lfYZU5MmIhiCF?=
 =?us-ascii?Q?CzU2NSyWqpqesDBYakeNgv8m?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d02d97de-38c7-4d12-4324-08d8dda59237
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:06.6452 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4mC6YwMv4Pzgz3mC1kVUXJ4TFSBFRqMf2yelmw8Ls9aBGBKUpEFVUKkhoh2pCFiQOmOEliLg1Hi7+qonAUERHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5256
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:50 -0000

From: Chris Coulson <chris.coulson@canonical.com>

grub_parser_split_cmdline() expands variable names present in the supplied
command line in to their corresponding variable contents and uses a 1 kiB
stack buffer for temporary storage without sufficient bounds checking. If
the function is called with a command line that references a variable with
a sufficiently large payload, it is possible to overflow the stack
buffer via tab completion, corrupt the stack frame and potentially
control execution.

Fixes: CVE-2020-27749

Reported-by: Chris Coulson <chris.coulson@canonical.com>
Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/parser.c | 110 +++++++++++++++++++++++++++++-------------------
 1 file changed, 67 insertions(+), 43 deletions(-)

diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
index e010eaa1f..6ab7aa427 100644
--- a/grub-core/kern/parser.c
+++ b/grub-core/kern/parser.c
@@ -18,6 +18,7 @@
  */
 
 #include <grub/parser.h>
+#include <grub/buffer.h>
 #include <grub/env.h>
 #include <grub/misc.h>
 #include <grub/mm.h>
@@ -107,8 +108,8 @@ check_varstate (grub_parser_state_t s)
 }
 
 
-static void
-add_var (char *varname, char **bp, char **vp,
+static grub_err_t
+add_var (grub_buffer_t varname, grub_buffer_t buf,
 	 grub_parser_state_t state, grub_parser_state_t newstate)
 {
   const char *val;
@@ -116,31 +117,41 @@ add_var (char *varname, char **bp, char **vp,
   /* Check if a variable was being read in and the end of the name
      was reached.  */
   if (!(check_varstate (state) && !check_varstate (newstate)))
-    return;
+    return GRUB_ERR_NONE;
 
-  *((*vp)++) = '\0';
-  val = grub_env_get (varname);
-  *vp = varname;
+  if (grub_buffer_append_char (varname, '\0') != GRUB_ERR_NONE)
+    return grub_errno;
+
+  val = grub_env_get ((const char *) grub_buffer_peek_data (varname));
+  grub_buffer_reset (varname);
   if (!val)
-    return;
+    return GRUB_ERR_NONE;
 
   /* Insert the contents of the variable in the buffer.  */
-  for (; *val; val++)
-    *((*bp)++) = *val;
+  return grub_buffer_append_data (buf, val, grub_strlen (val));
 }
 
-static void
-terminate_arg (char *buffer, char **bp, int *argc)
+static grub_err_t
+terminate_arg (grub_buffer_t buffer, int *argc)
 {
-  if (*bp != buffer && *((*bp) - 1) != '\0')
-    {
-      *((*bp)++) = '\0';
-      (*argc)++;
-    }
+  grub_size_t unread = grub_buffer_get_unread_bytes (buffer);
+
+  if (unread == 0)
+    return GRUB_ERR_NONE;
+
+  if (*(const char *) grub_buffer_peek_data_at (buffer, unread - 1) == '\0')
+    return GRUB_ERR_NONE;
+
+  if (grub_buffer_append_char (buffer, '\0') != GRUB_ERR_NONE)
+    return grub_errno;
+
+  (*argc)++;
+
+  return GRUB_ERR_NONE;
 }
 
 static grub_err_t
-process_char (char c, char *buffer, char **bp, char *varname, char **vp,
+process_char (char c, grub_buffer_t buffer, grub_buffer_t varname,
 	      grub_parser_state_t state, int *argc,
 	      grub_parser_state_t *newstate)
 {
@@ -153,12 +164,13 @@ process_char (char c, char *buffer, char **bp, char *varname, char **vp,
    * not describe the variable anymore, write the variable to
    * the buffer.
    */
-  add_var (varname, bp, vp, state, *newstate);
+  if (add_var (varname, buffer, state, *newstate) != GRUB_ERR_NONE)
+    return grub_errno;
 
   if (check_varstate (*newstate))
     {
       if (use)
-	*((*vp)++) = use;
+        return grub_buffer_append_char (varname, use);
     }
   else if (*newstate == GRUB_PARSER_STATE_TEXT &&
 	   state != GRUB_PARSER_STATE_ESC && grub_isspace (use))
@@ -167,10 +179,10 @@ process_char (char c, char *buffer, char **bp, char *varname, char **vp,
        * Don't add more than one argument if multiple
        * spaces are used.
        */
-      terminate_arg (buffer, bp, argc);
+      return terminate_arg (buffer, argc);
     }
   else if (use)
-    *((*bp)++) = use;
+    return grub_buffer_append_char (buffer, use);
 
   return GRUB_ERR_NONE;
 }
@@ -181,19 +193,22 @@ grub_parser_split_cmdline (const char *cmdline,
 			   int *argc, char ***argv)
 {
   grub_parser_state_t state = GRUB_PARSER_STATE_TEXT;
-  /* XXX: Fixed size buffer, perhaps this buffer should be dynamically
-     allocated.  */
-  char buffer[1024];
-  char *bp = buffer;
+  grub_buffer_t buffer, varname;
   char *rd = (char *) cmdline;
   char *rp = rd;
-  char varname[200];
-  char *vp = varname;
-  char *args;
   int i;
 
   *argc = 0;
   *argv = NULL;
+
+  buffer = grub_buffer_new (1024);
+  if (buffer == NULL)
+    return grub_errno;
+
+  varname = grub_buffer_new (200);
+  if (varname == NULL)
+    goto fail;
+
   do
     {
       if (rp == NULL || *rp == '\0')
@@ -219,7 +234,7 @@ grub_parser_split_cmdline (const char *cmdline,
 	{
 	  grub_parser_state_t newstate;
 
-	  if (process_char (*rp, buffer, &bp, varname, &vp, state, argc,
+	  if (process_char (*rp, buffer, varname, state, argc,
 			    &newstate) != GRUB_ERR_NONE)
 	    goto fail;
 
@@ -230,10 +245,12 @@ grub_parser_split_cmdline (const char *cmdline,
 
   /* A special case for when the last character was part of a
      variable.  */
-  add_var (varname, &bp, &vp, state, GRUB_PARSER_STATE_TEXT);
+  if (add_var (varname, buffer, state, GRUB_PARSER_STATE_TEXT) != GRUB_ERR_NONE)
+    goto fail;
 
   /* Ensure that the last argument is terminated. */
-  terminate_arg (buffer, &bp, argc);
+  if (terminate_arg (buffer, argc) != GRUB_ERR_NONE)
+    goto fail;
 
   /* If there are no args, then we're done. */
   if (!*argc)
@@ -242,38 +259,45 @@ grub_parser_split_cmdline (const char *cmdline,
       goto out;
     }
 
-  /* Reserve memory for the return values.  */
-  args = grub_malloc (bp - buffer);
-  if (!args)
-    goto fail;
-  grub_memcpy (args, buffer, bp - buffer);
-
   *argv = grub_calloc (*argc + 1, sizeof (char *));
   if (!*argv)
     goto fail;
 
   /* The arguments are separated with 0's, setup argv so it points to
      the right values.  */
-  bp = args;
   for (i = 0; i < *argc; i++)
     {
-      (*argv)[i] = bp;
-      while (*bp)
-	bp++;
-      bp++;
+      char *arg;
+
+      if (i > 0)
+	{
+	  if (grub_buffer_advance_read_pos (buffer, 1) != GRUB_ERR_NONE)
+	    goto fail;
+	}
+
+      arg = (char *) grub_buffer_peek_data (buffer);
+      if (arg == NULL ||
+	  grub_buffer_advance_read_pos (buffer, grub_strlen (arg)) != GRUB_ERR_NONE)
+	goto fail;
+
+      (*argv)[i] = arg;
     }
 
+  /* Keep memory for the return values. */
+  grub_buffer_take_data (buffer);
+
   grub_errno = GRUB_ERR_NONE;
 
  out:
   if (rd != cmdline)
     grub_free (rd);
+  grub_buffer_free (buffer);
+  grub_buffer_free (varname);
 
   return grub_errno;
 
  fail:
   grub_free (*argv);
-  grub_free (args);
   goto out;
 }
 
-- 
2.11.0


