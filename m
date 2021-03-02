Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Oo-0006Rz-2n
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34482)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Om-0006Ny-G7
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:32 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57212)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OT-0000GJ-B7
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:32 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxb3f180660
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=fxVGCHCvXAgoPL4nZojATP666Lklnkg8tXM9Kq5XiYg=;
 b=odwSXinmfwqxlnUi7s5fQ7u4+CN3TxSbKPxwx897PTnXGFli5SHDqzf1TePpE3dpkbws
 yX4SyjGCsSYQuJrQ7qLFha94VsaFLOqk7bQhMRK17YZzWYsE+QnOnHEYy8vt/MHUx0hr
 Ikz8+Kxpq/odjN66T/k/l7FdzjqSaqaUT5iuLFZoGAxTWgrDQLXqCkGalUgv7wXjULdg
 oBkbIjRk4ta6XPCJzqHkqTPyLV7CgWLC/Naj2+2nVksvgODYUnSiCxPevA3rJXR8ITbB
 +FB2fIIqF8UL6zdsYJ3Md8nm8e/7oJrJY/8ymD1+/c57TnWNjqBfH+yoiCv1p+fqinxX 1A== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21t3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:11 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54Tr151176
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:10 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by aserp3030.oracle.com with ESMTP id 36yynpgqhh-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=W+5AoK8BB8daTyfe6J+5QGUz4ASmBLdYsGULO3LWWnSlUAuTgaca4JoB5Z+jw5JuUpYQkuUBJO5K+uzW461wL/tSkvotOJKRjck2SUvFc8ddjFEBzEttPqDQ49j0oMK4lVRagKyNPI919ltPLuACpFXEF6IF7Ehw9DVQE/6Bm1iKTOr2T0rnk1DHr5Mfmm36yYj//0eSodnXX7ZTUQNr9canCTt9fzYpD+MyugAxUwPjlJSmoOM5+7G9/vgEG9iGVF50xpK3o+/WBq4o363I/8w5RK6WYTjwsSU4KqNYuIL2VusLFMRKuSQPwQH7rpNUfGNIY6DQSEXpxzF4XQNbpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fxVGCHCvXAgoPL4nZojATP666Lklnkg8tXM9Kq5XiYg=;
 b=XIXd6EutT9JdxIToqJ3dm1uh/w70I2d7368675zpR2LJKyGZyMrpoUaCvX2OS/6Eh0bQSA0OiUGGmOHnAlkeBztrRcM2Rt6UyaBhAfTD9lvuOu6U9WNHoNIL4EXkCxunI3CR5vxbGuJWnVHQKEnx/rm7Ol31/X7WslD/EHeWAZJ4rtRXfDhnJFV8DfaWc7fVuf7x2lpDIIUSOULFvvI1H67MM3R7WazU8RZtfFoLfmqNc3uH2VwZhWvusBEP1DbmWY7dn5G2zbjDsLbt8hw+tkgs3MBhXF5wK8ueUeipWx5nfJCWaup7c9rbo0Lvsthc2lE719cldtBzBGye3lnjRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fxVGCHCvXAgoPL4nZojATP666Lklnkg8tXM9Kq5XiYg=;
 b=WJx+g4GA4j+vNjiDqdZYfgqQ7KeEaHU+31rUqIHqZfLMs2v+VkMipiBNN/gN8A6R3I6CVL9XK07jp08Rv20RcbeFPvWNN2Yuy8NhgRK/baiXq4JFYRqtR7koUnjpVysVVPgNHEFe0NS1CXVh1fINFF3PJFCVGzsEdf0k68Jm128=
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
Subject: [SECURITY PATCH 099/117] kern/buffer: Add variable sized heap buffer
Date: Tue,  2 Mar 2021 19:01:46 +0100
Message-Id: <20210302180204.23887-99-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:05 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 90087f78-d4e5-4946-47c9-08d8dda591bb
X-MS-TrafficTypeDiagnostic: BN0PR10MB5256:
X-MS-Exchange-MinimumUrlDomainAge: gnu.org#9230
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5256A83DD9457CAF615A2917E3999@BN0PR10MB5256.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: GS/GQWyd4C8p5FzwrvKfNp+FSerRfa7qAdSNLqPbOB4VPGvjYcAOo+85U4mjzfOAr+dmi0RqnNoSlYanwBVDo75PSq3Tez15e1skSv7B8X5WQgWV2SWiLfEFGh6kszOL0oaoG1g0ZB7LO+gPNvZWozzDhh3G4ZUadEt5OqVkZRN6/4McRWH1hDJDJguZsZRbySP24YqzuFLeTKoxasdAqG95/RMM5w6bRF4D2GdgWUjRWVKbBMc31xdgfl+WOx28pVFB1sOkEofbVKXBwz01giGAVRMu4ZeTPVv4oHgAp3U9dnxPyQ3GP32Plwbn6VgNvLBwFn+G/uNv4FJnGPIn/ThXkSgB7cmUAXkdJBBBIxVJ9BMO1+2GRp+Afds9kJkrqLQ83AVB2wU9wkbSDpekmJJp+PIOJcXYfMKgYvqKrjkL6TlmEr8/8pTaVOehsmR6FG6jZE1vxwD1FqKh8i2aq0lJRWAha3XuAw1NitB3n5GUQ9LFlJv/Jn8FU3/41F0KIP3gdim1DBha1ATtmF4AmLxyjE155gfQ5+bYl8JVA/Fv4LIvX0kSWBx3Z5q17ro/bEFMvpoTmKK98mKiKuyFRNXzIbkzy3o5IV/nBWRnMmP9eDfVWvATug5WSdm5iI+amqew0CyXBjQjMvUHMy7oDw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(346002)(396003)(39860400002)(136003)(5660300002)(6666004)(2906002)(52116002)(83380400001)(36756003)(6916009)(316002)(6506007)(1076003)(86362001)(6486002)(8936002)(66556008)(26005)(8676002)(6512007)(2616005)(956004)(186003)(478600001)(66476007)(44832011)(66946007)(16526019)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?BR2R1bX6oC6fi0ENmDSea320QSU4qDrq+7R63nrxlvBrZrmwDaFddL/fqEtr?=
 =?us-ascii?Q?0aAXyoy/fwDkLqkZBOWocN/MyqYS/dJsx1ClqkBr2wtGgEITcjgrhkzwGwoy?=
 =?us-ascii?Q?Ipup7BEtIT+Tr3jqENBsIHwYy/Ce2RSKQpzCOOBt8/j5u0QAtb7Lx7JCPFpJ?=
 =?us-ascii?Q?1qi5yWiV2I6/BmnzoweV1yY9aRpOaoJ2bzXPvkPWAlVm3ZNLg2bHYCMPr2lp?=
 =?us-ascii?Q?I7OTGlCdejEZEoNaa+L7Ms/mdlfvXDGvxjA4tIpmHehDhixv65cmkLemGlB0?=
 =?us-ascii?Q?ZoFxnwBaGUbca9LKigclnw00cypWRko3rIF031ISUoNrZyw9YOfmdyLBgjp2?=
 =?us-ascii?Q?53vxBvBpDjD0m30W1LFjGT58hkZks1+5MuSkVl8jdjn8eb2iLAO12B7/5DyF?=
 =?us-ascii?Q?4ieBRr+QrMhGmd4SYkhZfb3uLZyWyfGOqMIbJpAoa/0gb2hW61EX1JoVAKfq?=
 =?us-ascii?Q?+qv+ySobnf0c/bWtp5xejFHFnKkNBeHiPGQUOROQ//OpOfYI2Q2Qo/CndJcr?=
 =?us-ascii?Q?8nvf9ACEI25JLGFQuYgVwh6YB4h86oUlfssULTj2FUiyGzQ42B6+Z9oscAJC?=
 =?us-ascii?Q?n07jGxyqnSWdD6g607NfhPpKZiAaRyDwhO28UY3YmfQOzOMhk5T9+3mlliNm?=
 =?us-ascii?Q?VJS0CXSP/uh1CoCN72Ioi88yfLbfeV1ZCdZhtidvp6gTk1zQgj+uKCPA841y?=
 =?us-ascii?Q?VxKgbWE1sioHyqHirYxpBbgN+k74yXAcE4U3l2p9tnvVrplalrBV9ud7YnwY?=
 =?us-ascii?Q?lNqy3Kp6VkpLcKdQ2gKrng5hcyXXzZOY945N/KVZpwzXZGAJ6eogh6iK1h+U?=
 =?us-ascii?Q?gnCbCDlkTReR/NUCYcoE69VrBCZ9h5rOPdSmrpTStl/jmwoZV1tdahbIoQKI?=
 =?us-ascii?Q?IlK0WDWQT99E2RsjoxqYhM5pwdUxzWSspPQJ9qPoOGFH8VVQ9EH3bAs1kpgX?=
 =?us-ascii?Q?kPEziTpm7vs8bhFHG5+9gZbxWgOzUFSt6E4fdWrWhIA/xKaoE7XBp6pkubbE?=
 =?us-ascii?Q?swdHVxhxZtszqT9jTFG5z6Sx0S1kW9D0Lx/68+snZTvS+vOC4ZfcuuI0FfPV?=
 =?us-ascii?Q?HR7FWBjWlt1WXjFvGzmRl1GbojBPnV0PELLNuIC45pThO2p3+T8BhxS86Cho?=
 =?us-ascii?Q?kNpMPL4zMfh8aIXr7gJXOh6Mf4aXgGy85JeXSK/b4fhjV9PFLmE5FH/TuTSa?=
 =?us-ascii?Q?/4kUbuMl/gxT+XwWy9plVxPEBKdJ+Qkx4MPkFbezyqAyXgphXWx8n1AigfC9?=
 =?us-ascii?Q?NzL/lApIURRbE7B1Kz+wGnaV+M/p+1izcTGC/+3dIsteWbExCdPkaJ31/rkd?=
 =?us-ascii?Q?UcH4kACY9P1RADT3FxZ39wpT?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90087f78-d4e5-4946-47c9-08d8dda591bb
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:05.8556 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: voraRVQTqW408aJZzSq7lSmVA+TCUeL7fJHkCct6McexyXDA+rqohQso3KZor6Xipe7JXbdTbtwx77FhIEbM7w==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:32 -0000

From: Chris Coulson <chris.coulson@canonical.com>

Add a new variable sized heap buffer type (grub_buffer_t) with simple
operations for appending data, accessing the data and maintaining
a read cursor.

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/Makefile.core.def |   1 +
 grub-core/kern/buffer.c     | 117 +++++++++++++++++++++++++++++++++++
 include/grub/buffer.h       | 144 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 262 insertions(+)
 create mode 100644 grub-core/kern/buffer.c
 create mode 100644 include/grub/buffer.h

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 1f450a98f..8022e1c0a 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -123,6 +123,7 @@ kernel = {
   riscv32_efi_startup = kern/riscv/efi/startup.S;
   riscv64_efi_startup = kern/riscv/efi/startup.S;
 
+  common = kern/buffer.c;
   common = kern/command.c;
   common = kern/corecmd.c;
   common = kern/device.c;
diff --git a/grub-core/kern/buffer.c b/grub-core/kern/buffer.c
new file mode 100644
index 000000000..9f5f8b867
--- /dev/null
+++ b/grub-core/kern/buffer.c
@@ -0,0 +1,117 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2021  Free Software Foundation, Inc.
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
+#include <grub/buffer.h>
+#include <grub/err.h>
+#include <grub/misc.h>
+#include <grub/mm.h>
+#include <grub/safemath.h>
+#include <grub/types.h>
+
+grub_buffer_t
+grub_buffer_new (grub_size_t sz)
+{
+  struct grub_buffer *ret;
+
+  ret = (struct grub_buffer *) grub_malloc (sizeof (*ret));
+  if (ret == NULL)
+    return NULL;
+
+  ret->data = (grub_uint8_t *) grub_malloc (sz);
+  if (ret->data == NULL)
+    {
+      grub_free (ret);
+      return NULL;
+    }
+
+  ret->sz = sz;
+  ret->pos = 0;
+  ret->used = 0;
+
+  return ret;
+}
+
+void
+grub_buffer_free (grub_buffer_t buf)
+{
+  grub_free (buf->data);
+  grub_free (buf);
+}
+
+grub_err_t
+grub_buffer_ensure_space (grub_buffer_t buf, grub_size_t req)
+{
+  grub_uint8_t *d;
+  grub_size_t newsz = 1;
+
+  /* Is the current buffer size adequate? */
+  if (buf->sz >= req)
+    return GRUB_ERR_NONE;
+
+  /* Find the smallest power-of-2 size that satisfies the request. */
+  while (newsz < req)
+    {
+      if (newsz == 0)
+	return grub_error (GRUB_ERR_OUT_OF_RANGE,
+			   N_("requested buffer size is too large"));
+      newsz <<= 1;
+    }
+
+  d = (grub_uint8_t *) grub_realloc (buf->data, newsz);
+  if (d == NULL)
+    return grub_errno;
+
+  buf->data = d;
+  buf->sz = newsz;
+
+  return GRUB_ERR_NONE;
+}
+
+void *
+grub_buffer_take_data (grub_buffer_t buf)
+{
+  void *data = buf->data;
+
+  buf->data = NULL;
+  buf->sz = buf->pos = buf->used = 0;
+
+  return data;
+}
+
+void
+grub_buffer_reset (grub_buffer_t buf)
+{
+  buf->pos = buf->used = 0;
+}
+
+grub_err_t
+grub_buffer_advance_read_pos (grub_buffer_t buf, grub_size_t n)
+{
+  grub_size_t newpos;
+
+  if (grub_add (buf->pos, n, &newpos))
+    return grub_error (GRUB_ERR_OUT_OF_RANGE, N_("overflow is detected"));
+
+  if (newpos > buf->used)
+    return grub_error (GRUB_ERR_OUT_OF_RANGE,
+		       N_("new read is position beyond the end of the written data"));
+
+  buf->pos = newpos;
+
+  return GRUB_ERR_NONE;
+}
diff --git a/include/grub/buffer.h b/include/grub/buffer.h
new file mode 100644
index 000000000..f4b10cf28
--- /dev/null
+++ b/include/grub/buffer.h
@@ -0,0 +1,144 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2021  Free Software Foundation, Inc.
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
+#ifndef GRUB_BUFFER_H
+#define GRUB_BUFFER_H	1
+
+#include <grub/err.h>
+#include <grub/misc.h>
+#include <grub/mm.h>
+#include <grub/safemath.h>
+#include <grub/types.h>
+
+struct grub_buffer
+{
+  grub_uint8_t *data;
+  grub_size_t sz;
+  grub_size_t pos;
+  grub_size_t used;
+};
+
+/*
+ * grub_buffer_t represents a simple variable sized byte buffer with
+ * read and write cursors. It currently only implements
+ * functionality required by the only user in GRUB (append byte[s],
+ * peeking data at a specified position and updating the read cursor.
+ * Some things that this doesn't do yet are:
+ * - Reading a portion of the buffer by copying data from the current
+ *   read position in to a caller supplied destination buffer and then
+ *   automatically updating the read cursor.
+ * - Dropping the read part at the start of the buffer when an append
+ *   requires more space.
+ */
+typedef struct grub_buffer *grub_buffer_t;
+
+/* Allocate a new buffer with the specified initial size. */
+extern grub_buffer_t grub_buffer_new (grub_size_t sz);
+
+/* Free the buffer and its resources. */
+extern void grub_buffer_free (grub_buffer_t buf);
+
+/* Return the number of unread bytes in this buffer. */
+static inline grub_size_t
+grub_buffer_get_unread_bytes (grub_buffer_t buf)
+{
+  return buf->used - buf->pos;
+}
+
+/*
+ * Ensure that the buffer size is at least the requested
+ * number of bytes.
+ */
+extern grub_err_t grub_buffer_ensure_space (grub_buffer_t buf, grub_size_t req);
+
+/*
+ * Append the specified number of bytes from the supplied
+ * data to the buffer.
+ */
+static inline grub_err_t
+grub_buffer_append_data (grub_buffer_t buf, const void *data, grub_size_t len)
+{
+  grub_size_t req;
+
+  if (grub_add (buf->used, len, &req))
+    return grub_error (GRUB_ERR_OUT_OF_RANGE, N_("overflow is detected"));
+
+  if (grub_buffer_ensure_space (buf, req) != GRUB_ERR_NONE)
+    return grub_errno;
+
+  grub_memcpy (&buf->data[buf->used], data, len);
+  buf->used = req;
+
+  return GRUB_ERR_NONE;
+}
+
+/* Append the supplied character to the buffer. */
+static inline grub_err_t
+grub_buffer_append_char (grub_buffer_t buf, char c)
+{
+  return grub_buffer_append_data (buf, &c, 1);
+}
+
+/*
+ * Forget and return the underlying data buffer. The caller
+ * becomes the owner of this buffer, and must free it when it
+ * is no longer required.
+ */
+extern void *grub_buffer_take_data (grub_buffer_t buf);
+
+/* Reset this buffer. Note that this does not deallocate any resources. */
+void grub_buffer_reset (grub_buffer_t buf);
+
+/*
+ * Return a pointer to the underlying data buffer at the specified
+ * offset from the current read position. Note that this pointer may
+ * become invalid if the buffer is mutated further.
+ */
+static inline void *
+grub_buffer_peek_data_at (grub_buffer_t buf, grub_size_t off)
+{
+  if (grub_add (buf->pos, off, &off))
+    {
+      grub_error (GRUB_ERR_OUT_OF_RANGE, N_("overflow is detected."));
+      return NULL;
+    }
+
+  if (off >= buf->used)
+    {
+      grub_error (GRUB_ERR_OUT_OF_RANGE, N_("peek out of range"));
+      return NULL;
+    }
+
+  return &buf->data[off];
+}
+
+/*
+ * Return a pointer to the underlying data buffer at the current
+ * read position. Note that this pointer may become invalid if the
+ * buffer is mutated further.
+ */
+static inline void *
+grub_buffer_peek_data (grub_buffer_t buf)
+{
+  return grub_buffer_peek_data_at (buf, 0);
+}
+
+/* Advance the read position by the specified number of bytes. */
+extern grub_err_t grub_buffer_advance_read_pos (grub_buffer_t buf, grub_size_t n);
+
+#endif /* GRUB_BUFFER_H */
-- 
2.11.0


