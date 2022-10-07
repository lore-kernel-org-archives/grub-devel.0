Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ogg3Z-0007uO-9J
	for mharc-grub-devel@gnu.org; Fri, 07 Oct 2022 01:37:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54012)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1ogg3Y-0007ti-5d
 for grub-devel@gnu.org; Fri, 07 Oct 2022 01:37:56 -0400
Received: from mail-eopbgr20079.outbound.protection.outlook.com
 ([40.107.2.79]:15747 helo=EUR02-VE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1ogg3V-0001v7-1b
 for grub-devel@gnu.org; Fri, 07 Oct 2022 01:37:54 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=V/DLxAcuiznj6SF4/QKqJTvK5hSvvsnQ1evgvR8/9HbUwVCT5VXz5x3Zp8eS3RO3VIgQo7Dhb3AZNEysHl8IlizvI4ELwLCoAjLbc5tSUECgBxv0IN02Up9Hg7u9AXDfya2G/U77XyAEEcmy0Jk4lxqnrZxFVas6cNuG/82LMomnobN0zwf0GYMqnVAhxLZzTQ4P0MA5toL4GvgTvo2MGGnX5c6yAyDZfBZyADS+mr3qbNBfWn60tfgU9mjU7SzLaoT1dGijB8ugfIpHz+b2pPDp3Q8pFJwGpPpl2mgGFT4BYOei8eSxEJPnPrnU9zygmNSGqfi/cBRzpTfBhdCtLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DtMXIubF2khRGOt3Qm/az/buuh9cU5zRH8cBn8xws+Y=;
 b=JJcbYWM+J30GbHZMDl4/Ys2P3GlOte5c/yqh9mzEHBPn8+xnf9OmLTerR/RdGo5HIXuvFAi3+YfUSoAC9rUsBHbqNKHss1gOKc0Z1HCRI1OJoC/+hqQXdVgVtNlY6/QhBt2uYPYBSkzHDVp/7hLXzhbnFQSBuBFB7bEJK38/ye7NZpHXDTqrbAD4+mD6Ka3hdAf0N2KEa8Av1vaWRBiu/FnQ4w8MZ3FU8Z5bJI4fSoZFbd0E+SkYKdH+Lh2Mc72xNl+QYy6pMlxUlIiBUZ+NSj1K/rI6JWmgY3sY2ps7SHLrhCN5iPyJ62BSetJ7siRNcMzk9U699nNIBFZAIlIQug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DtMXIubF2khRGOt3Qm/az/buuh9cU5zRH8cBn8xws+Y=;
 b=V8jLrk1xBG17WWSt2u3YxumM30g1C3Ysu0fxEIacxIYvkFf6AVRGkpE0CicR+qHQgiUvRHsxeidLMOdavOKZQ0ZjtfbnbBePJ6QGr8vwPq4eMZb74nVT2MfhmgvFn3RdB7NWdI85SpLV7jvlkf2QddlAiRX048YQZpiXhLVJRQrr72yybCAh5vJlVybm/L4UFvQ9VufTAudOnTr0EuEjkI1IREMIwyVlLHje1eKgutqxcEbxxAVzRH0a6o3j2QWRWGpJi1JUS78RuvCrTO4TSZTj6B4xi/iXVVak9AwMYU985aWHPkT6PwDS2FSyOiwVQArh4pDFJ5Kp2KQHX36buQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DU0PR04MB9658.eurprd04.prod.outlook.com (2603:10a6:10:31f::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5709.15; Fri, 7 Oct
 2022 05:37:13 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::4cfe:2bbe:ccb9:caf7]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::4cfe:2bbe:ccb9:caf7%6]) with mapi id 15.20.5709.015; Fri, 7 Oct 2022
 05:37:13 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2] tpm: Disable tpm verifier if tpm is not present
Date: Fri,  7 Oct 2022 13:37:10 +0800
Message-Id: <20221007053710.18345-1-mchang@suse.com>
X-Mailer: git-send-email 2.35.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM6P192CA0016.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:209:83::29) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|DU0PR04MB9658:EE_
X-MS-Office365-Filtering-Correlation-Id: 7daa2412-ff4f-4833-5bdd-08daa825fcc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 65A7nryLrk7hCbIrN08l2Op6kCOFdLsiA1kMHWYtNkyuxTSpNkd2iQ/U2kyGzJqEMSzlwIDWhG8Qm1KrkijZ4azJN7AqDAUrXNfPJd5XBBtbqiGBYwGLpniRb5j5vdjv2cCLrqrKglRpr6lNIEvmhsR14+mOzDlynvs3sOV5872V8PtSQTdTftCmkeg3mD7IWOy3L20ricyDa6WuAC62az5RGCSfK8NQodg34HsaPQ21yudT4gyA4RK6eLDyKQF3kH9f6whS3ly8rMuJQMrIoClOf4oYJUAPgYLqCnPBvXQEp5vRAdvMnipY2ThwHKl99zYAwT1zjoO+wInz+bEdr17PZ2E/LA6E7E43+dcGiAdT0zJHBLa8X1sYBegFwr4rs7kzIvCf51dCNBZloKb5V9sQYtlFfyT6PB0nhHWyVH+YDBcBpbpcZuULX0sSxNEsXvRQFCs8xmyDlebWBdBK584FcSM3h93oSU+f6E2eQG0IUcptwBEq7wOKWdZ8V7f2eHa3WUOl7JmIeCJ2pvqo/cneeI7/KC0jgUbp7y6DizVzMjg2ohecmMWWE5O0+Lelyf23H76AEm1vV/P56lyPqNsxtGEakNsjH8QlqOLaA5r1+cCALO7t+/4QBb+6iiVK9vRnYeXUzW5CYxxEj7r1f/J6X1wG8eZrnMn4iDFdllsJoK80geoNA2yAWxsLogj/3/VXmX7jv88gZbrwUDwJlg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(39860400002)(396003)(366004)(136003)(376002)(346002)(451199015)(8936002)(8676002)(5660300002)(2906002)(36756003)(41300700001)(66476007)(66556008)(86362001)(316002)(66946007)(6916009)(6486002)(478600001)(6506007)(6512007)(2616005)(1076003)(186003)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?djINHa9kTscJq+zoYpnSmfFHNQCy+tgS9IhmXNjBmPNrHtHt8OZ8QjViRG0G?=
 =?us-ascii?Q?Sd/UOakDQ7UTyOQzK6Op0oN64a2zKtDN+4MA/8itAZiMNAu3x05ZC2kForlU?=
 =?us-ascii?Q?Uxo770WrcplxxfXjocpTVDFahggj27BYMQvQV/MBSJXOFVf/eeFfYebOl7B7?=
 =?us-ascii?Q?pGYXi/HURm/C8pQkp2j0XdPMWgCbjUgzwv79PGdWrJnE88VZEDeejdoDRrsY?=
 =?us-ascii?Q?wJgVfZvH5ExIQz2i45o9HulpcPpWCmiPK/QlDjwDPMGdlkbK/cGMlY0tn67N?=
 =?us-ascii?Q?E5/yK6eC1GSqQiYp1IYAQGn6dbXUciUMtyX3caeHLM3Bvt7Il3svvwk/bPKl?=
 =?us-ascii?Q?yUkPJ/5dLyvl+z/SgzNoTiaAV42ARF5w7HLUL6hkWxgW14wi0uI1JyjXJzRc?=
 =?us-ascii?Q?XnCIJcSOqFMzD9z4W+A6LmuxpB3lLS7iLeMpG+YHItF9Z/5fVjc359ilOvRB?=
 =?us-ascii?Q?QREVbcwbH79sBSBbBdc6jYziK203iaI9knFNbK2I55jb9Gn2g5sdjYjLnnwE?=
 =?us-ascii?Q?6dRcbqkuuOdsP+YuYicEqXum14omVPMsUxuN1m7+wb7oO7HF5GEvqYNSc3hy?=
 =?us-ascii?Q?Rtexbt0jzF193zFVH1bf3FxMbIfLMONXpt54cSwKxWWb0LSoC148G3mH7+8j?=
 =?us-ascii?Q?IwLGoAE2Ye75telVPuJPLkZ2SAeEMV010Vln0S7e3rP/mHRCh7PHnxuWE9sL?=
 =?us-ascii?Q?HTYsZhOXnOfVSMQZTonmGZkgwHQhMTKdjydqZvIpDQVtw0Ug9IGuP+pM06rx?=
 =?us-ascii?Q?N05lym3wyAHBIURt5CsfzE+tUTKAbtvJZZaZs9Mp3rsvp08qTdirMFX/cOml?=
 =?us-ascii?Q?n9il460YZE/RdBdC/IMqeJpanRhSimOeSiNcgciXs/l+sFyZYExpCaotUKf4?=
 =?us-ascii?Q?sH4YmPK6GFp1mNk7ltvt7wptFoLVs8E8ygafVw5huAQlBqzJfMowx/I/OKoc?=
 =?us-ascii?Q?dfsGcq2AE9bYoSy70rirqTCVKWBC5EqzV7YFFFs0T6KN6KpDC3CkHdcLhzWa?=
 =?us-ascii?Q?agNV27JLU5QnxIpAL1KS2fshNyHqq4KFksf8FF6yBV9sz3nu7ErLeXg+cwtV?=
 =?us-ascii?Q?zClMoZs9r4jGkl3TrgNiROlf84mZ3kFNR/IOz19BxUzIsXHZb6FJlan/iDCn?=
 =?us-ascii?Q?DWuv8c5LNG+GKE8Ywqb3f7JSxKhyUYxZYiOM9JKKYGZpV7RG9oipKxZ/hr4w?=
 =?us-ascii?Q?1yVjGzjeUxEdj3rBcegbrikTfqzGhArSDly5EA9dDlWaptatJCrOmMwzW6Af?=
 =?us-ascii?Q?h0zWW4TCh7MK+N/GK0XauD0c8j9jrCILAvHPRa50FiDaIKy5gIDnEk5i9y/x?=
 =?us-ascii?Q?NeXmpsdKnJ5n+ZaE3rSVJxwKtTv9UXyi8clvn+Cg8AGU326UART5LILQggQx?=
 =?us-ascii?Q?l6+Qq8ujc+iD2mCWrwuDpUUOWoYlnjvWs1GypmQ9a/qZiZsOUXHsOVPgLW8f?=
 =?us-ascii?Q?VbHxSrIvNzrIX6I6YAfYH2LzvHi+l4r4piMjU8EObkddMXhsGQAwR8e9u5lZ?=
 =?us-ascii?Q?HKKJiHf2nOyzyY2drcBfODVORmq1FsyxJYvWWhFQxuXTfR4KWrpBAP2kzKKI?=
 =?us-ascii?Q?8aaOylVAvSg8+5oao9nnLWYe6bRKKnnHwi2iNy1s0k69r3syD7wTUUWg59YQ?=
 =?us-ascii?Q?yPpHuWramg6wT5jNlStsrDHZHDjCa7HCqRNapmeGmO50?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7daa2412-ff4f-4833-5bdd-08daa825fcc3
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Oct 2022 05:37:13.8013 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ks6pRfpCv3IGZT4me5MkYzeeh0nnuNRAxuWPyIpzjdJBeCF1jN1Y9Hc3kb6VtFUm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9658
Received-SPF: pass client-ip=40.107.2.79; envelope-from=MChang@suse.com;
 helo=EUR02-VE1-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Fri, 07 Oct 2022 05:37:56 -0000

This helps to prevent out of memory error when reading large files via disabling
tpm device as verifier has to read all content into memory in one chunk to
measure the hash and extend to tpm.

Signed-off-by: Michael Chang <mchang@suse.com>
Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>
---
 grub-core/commands/efi/tpm.c | 37 ++++++++++++++++++++++++++++++++++++
 grub-core/commands/tpm.c     |  4 ++++
 include/grub/tpm.h           |  1 +
 3 files changed, 42 insertions(+)

diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c
index ae09c1bf8..e1f343fea 100644
--- a/grub-core/commands/efi/tpm.c
+++ b/grub-core/commands/efi/tpm.c
@@ -287,3 +287,40 @@ grub_tpm_measure (unsigned char *buf, grub_size_t size, grub_uint8_t pcr,
   else
     return grub_tpm2_log_event (tpm_handle, buf, size, pcr, description);
 }
+
+int
+grub_tpm_present (void)
+{
+  grub_efi_handle_t tpm_handle;
+  grub_efi_uint8_t protocol_version;
+
+  if (!grub_tpm_handle_find (&tpm_handle, &protocol_version))
+    return 0;
+
+  if (protocol_version == 1)
+    {
+      grub_efi_tpm_protocol_t *tpm;
+
+      tpm = grub_efi_open_protocol (tpm_handle, &tpm_guid,
+				    GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
+      if (!tpm)
+	{
+	  grub_dprintf ("tpm", "Cannot open TPM protocol\n");
+	  return 0;
+	}
+      return grub_tpm1_present (tpm);
+    }
+  else
+    {
+      grub_efi_tpm2_protocol_t *tpm;
+
+      tpm = grub_efi_open_protocol (tpm_handle, &tpm2_guid,
+				    GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL);
+      if (!tpm)
+	{
+	  grub_dprintf ("tpm", "Cannot open TPM protocol\n");
+	  return 0;
+	}
+      return grub_tpm2_present (tpm);
+    }
+}
diff --git a/grub-core/commands/tpm.c b/grub-core/commands/tpm.c
index 2052c36ea..cb8ed6b94 100644
--- a/grub-core/commands/tpm.c
+++ b/grub-core/commands/tpm.c
@@ -86,10 +86,14 @@ struct grub_file_verifier grub_tpm_verifier = {
 
 GRUB_MOD_INIT (tpm)
 {
+  if (!grub_tpm_present())
+    return;
   grub_verifier_register (&grub_tpm_verifier);
 }
 
 GRUB_MOD_FINI (tpm)
 {
+  if (!grub_tpm_present())
+    return;
   grub_verifier_unregister (&grub_tpm_verifier);
 }
diff --git a/include/grub/tpm.h b/include/grub/tpm.h
index 5c285cbc5..c19fcbd0a 100644
--- a/include/grub/tpm.h
+++ b/include/grub/tpm.h
@@ -36,4 +36,5 @@
 
 grub_err_t grub_tpm_measure (unsigned char *buf, grub_size_t size,
 			     grub_uint8_t pcr, const char *description);
+int grub_tpm_present (void);
 #endif
-- 
2.35.3


