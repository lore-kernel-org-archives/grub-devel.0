Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppOXS-0002ob-Km
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2023 03:17:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1ppOXR-0002oH-7H
 for grub-devel@gnu.org; Thu, 20 Apr 2023 03:17:05 -0400
Received: from mail-he1eur04on2053.outbound.protection.outlook.com
 ([40.107.7.53] helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1ppOXP-00028Q-F1
 for grub-devel@gnu.org; Thu, 20 Apr 2023 03:17:04 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jqTOCMr+KRwetjLYtVQ1a7UexPnyEwtihpu5J62FQ1NLZ96lnKtmYgRq/HD/Z38mKHxHUOKCIbDtmM6iqOaxSCqim26GrcCWOkSLBmjKyCozM2Uo27IpIx4AM0xyGWbcBoVo3ywbWYo4I6ly6UJl6tnYb9zsFeZ+pTkgRrCuwfEuMMafjHcfeXiu2F2h+H8ybV1uhLJwadj+ghHvDnXqdPRsDdMw+mbLkFwyIAhhBT4Q5pwbv0Lh4vkSKm48GvXI5huALWPILd99mFMqSs4GROW9GgmID/HgTbCgBP1NcdJ5sBsRc2/+1M9bwrjLDWryc3b1+b6csYblnHns9UnhDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SGJPIMzwQplmvEaIRsTeZ8Z+UZQbGnebjSg4oZuPM60=;
 b=XufVTxVQqhPH3BrkSzmv6VgrtkHCQ2oGe+4CkOIh6ePvo8U+IvVyvmpGU7PMOZa5y+cV+i5CYxGkqFK+b3+jpTq3RwTOymxHGzSrvtOslhjWeNC1uyyJNNo4+T5/yLhNXNxbuDLGYeLeD9ZyWoLHDYqrL9YYDFdRWF10Z3ioJJ2v6k1hwM0qF8VXyQe49KqhVIqeGzUBy3BXxnw0jw5DMklbfato7r9ptkqhOnsfiCKaQlmVywYe4PK53LsVB38SEzIUGvGWJ8i73ut3IxR/86XfrunXnQlbrwQ4kcfRPOpbfpelGLuaZJthdgxm3lJceBccjcB5Pgf3tFqo5BINGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SGJPIMzwQplmvEaIRsTeZ8Z+UZQbGnebjSg4oZuPM60=;
 b=GtLusqHmUAGpr8Gm+Xn7yPig80P9v7wJn1vNPQST7u/d8P0R4hX9Z/H+uB5vP9LjqvF9mWJz98Ud0zQ1NRIQ0Xu1DZu8i8vs1oJVyvgMznVxKKceGiq5i5rTyf/pqC6F9mor1pxzG3ECkJ6K3Qr/uaallYPM7gJZdvKOEwl3V2n4egDT+GxjG+bkbB9zcYX8lphytXVDTuPCaznNKXJRX4Sh/LA+XH2LD/BPC/NmO1Lh51d6oRrGAnYx01dyj7BV1gbdlU2jkgsG2NA11QgV+/SlDSiOhdi4B9P1nIeHMoaKo0Q19Ni5Ujy5I3eD1qbDf6aamupnVsTs3picT0vdzg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PAXPR04MB8094.eurprd04.prod.outlook.com (2603:10a6:102:1c1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6319.22; Thu, 20 Apr
 2023 07:16:52 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::dc0f:b8e1:84c9:2906]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::dc0f:b8e1:84c9:2906%6]) with mapi id 15.20.6298.045; Thu, 20 Apr 2023
 07:16:51 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: [PATCH v4 05/12] libtasn1: compile into asn1 module
Date: Thu, 20 Apr 2023 15:15:41 +0800
Message-Id: <20230420071548.28286-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20230420071548.28286-1-glin@suse.com>
References: <20230420071548.28286-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0159.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::18) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|PAXPR04MB8094:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f62937f-3c34-4760-d6ff-08db416f36bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Fnf78k+DxMHZNjvvj7lM51nnEKdM9LZrht8k35pZVLpruRqAFXlbMpuU2k/BtCLPu5eRfz67jFyi3sfiYvVuKUSIjccerunRTEjqeXdIqkCO3tqpWskFPe6Zu8F8a3U1Md3R83WXY+VfPX97/hRLJbawjvyVsdx/lPy4tG6/0U99DJ5rZ5CTKnIW4Gk46Lu5Q74BMs6c9TPVoc9E9tzB82xe5A1KRx5lbgZFgpqfng/3izuGDKOLuTDxQSMtLCm27djFULuwvwNaz8rEEyM+mCj4xMJ+CP1nNIXNc2tA0vdBGp5g+Ow7VugnDbVKtdU9aPHD4qEy5CL6+oLZ4cLm3Ed8t2Jqjkr3mgd8eHIHHYkmSVVLucBOcTUt+CpmZ+o/nDc9BjbFGo3/GSh4qgR1uUrXLqKm5t4VL9ZzJytqGDmMFe/ydU9EqI90P71Jsw8nhl2kbYeQHnVhjZgd9UwVJN5TFfOstRpVhhSJyW8zeLs09chX1YTxTIWy1IHhi+TRkCdvEca/saH7LAs7jf3X7qkYkLzwB+MDgoFQp6p4FyiF1Krk3GxenpsuFxbNTE88eRRYPKyscld8LvKi0PRtEynpVSRSFOpLm8nqlWC9BsY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(136003)(39860400002)(366004)(396003)(346002)(376002)(451199021)(6916009)(26005)(6512007)(186003)(4326008)(316002)(6506007)(1076003)(8676002)(8936002)(2906002)(36756003)(86362001)(5660300002)(7416002)(478600001)(6666004)(54906003)(83380400001)(41300700001)(2616005)(38100700002)(6486002)(66556008)(107886003)(66476007)(66946007)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FRSmS1kdKOf71n9GtaYVYZtQrTBJTMGwDlHiGHDTbc8fCVouVnXhk+gdTVsd?=
 =?us-ascii?Q?jyVadbBHO2K5YnNpTNGT5ZKph9klX2UDLEUDqD8kLwt6/It12aCiF9E7NuwV?=
 =?us-ascii?Q?7i2glzIW0483wSIQZF9WMLkZpVvUJQ94VPfQ88Py1kT2dTLIo+CuPMPE4y02?=
 =?us-ascii?Q?5RitSOjBFi4O08TcGIUBPruwjsWptJwnY4ySEfDVXKfXCUyrIMOG5jgWoE1C?=
 =?us-ascii?Q?RGl/KjGJJJd4kN7nbr7fKtadfW149ngqjm2ub/arSiAL48/jzuM3EXczmfqF?=
 =?us-ascii?Q?JbB57XzB2KN8JT/ezPNMfI5n61oQmF9PPWBvIyyDUjlfg6ECAU2DO8yjHCbw?=
 =?us-ascii?Q?WLfpRlqeuT4V6vAC4JPum63ZHTfyUPLlio62+Bbzv0gNk4lTCAjWzmLvr9pp?=
 =?us-ascii?Q?qJMgdUwsmWFTeBFW4K4ZTmObgi15UfZNAn+XrtSAXq0z16DugHRGhUqP5zNC?=
 =?us-ascii?Q?/xop/bdW1KOQVq+5J9geVMsyzEaP3nb1Bt7Oj0SzweYfRURB8yiofvWb9x/m?=
 =?us-ascii?Q?xsGyaCSX/MaHeGZ0m8Os/LbXsJHicXyQYkGf04fcTr8LnhEgp3hmf3DUrYr+?=
 =?us-ascii?Q?apXBEh9ZhpPhwp/kwIxItaJMwtlaJqg5x8e29IgLBptpgKJLMBUQFjz/peBc?=
 =?us-ascii?Q?LMjgWrfOg7QmM3FYs8Fly1ho8sKqe8nZthi6Vf+ofxBjVUc7KW+RJF5PuIcu?=
 =?us-ascii?Q?z3cRbpsLuxVIZ8VX6mLiyB5lCfhzBnOdQHqxj4I9qOAZyaQIJrt/mFwmm945?=
 =?us-ascii?Q?51JWfz+UqLUVGmeyC/AFBeFdufN15TpPwgfpS20XAjAxOGCef2neE5wcpUxo?=
 =?us-ascii?Q?F0AhQ6gESG9XXO1QITL5LSjdBxTAKDefrY130eHc42Trj3TslCx1CNNP+qxR?=
 =?us-ascii?Q?4FK7eOoSUc1uGg/gkTb8QaFHYY4/EBBTpqSL/IV1tcOh/G228MkL6KvRkYLQ?=
 =?us-ascii?Q?Hmas8dV9u1j5ohS6NAbMw1yX+NysnaYiGeVbZqbX0e0eyB2BP8mu2YdM1LFd?=
 =?us-ascii?Q?ZEc91gkVth7dtB9IXXBo5xefzukcE+/vLHLrUeWDsxz4C1/iDc41GTA0y6PC?=
 =?us-ascii?Q?HO/jauGTQLQUqlmUea2ICuHPxEuGkSOMvc30NaNdk0CiK/4fNdQhelhEuHna?=
 =?us-ascii?Q?+fo52A40Gk+Tf/fxpacpze6hBiCl1GmV+9T1DD5OICQ2fIg7dOBE/BzTwQoL?=
 =?us-ascii?Q?lz8a3QyGJ6Efa3hXAyWosgKnLs/L2QR2pD61aeBbOB5UgSEitTiMWmNx+o5W?=
 =?us-ascii?Q?z3Vfl183ynjucM9KJQQflcAz9EHX/lNiTuaQlQvFASx78mLc5E8tjHGxd7TW?=
 =?us-ascii?Q?g5jUOQU9NWNrL+Dj5bdmZRrTCoXYohLEQYRcv+SGtj8azFbz0xS5ZW7oT/Ut?=
 =?us-ascii?Q?9X4SwQyaSLNe6/hrMWnE0Hj1gOrQn26T9HzC8ulJWfAYTRhPo73puVh0uZmQ?=
 =?us-ascii?Q?5jEejtzclHRLuB1dpJ03dhXni6PYi21NfkztaKfrcV7RoW7Fua6Y13t/8oUd?=
 =?us-ascii?Q?Ukh/TfGtW+V+YjXzgtOOP3gT1qJIi6Xy9uNKWrJSj14MJDHm6Gl8oLhLTuVy?=
 =?us-ascii?Q?dMg7LhH3uGPswea2FF2IrgWH8xm/WVLfaC9AdTLB?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f62937f-3c34-4760-d6ff-08db416f36bd
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Apr 2023 07:16:51.9576 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: po1m8kvbCUMDEL6I+Af0imAdskO7rJqyoJMymmvWM7Df0r8TGyhJ4Sr3BTfIy6TB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8094
Received-SPF: pass client-ip=40.107.7.53; envelope-from=GLin@suse.com;
 helo=EUR04-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 20 Apr 2023 07:17:05 -0000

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
index 801df7c21..b2e05fdbe 100644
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


