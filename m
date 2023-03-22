Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1peq7s-0001e4-Po
	for mharc-grub-devel@gnu.org; Wed, 22 Mar 2023 00:31:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1peq7q-0001dl-C5
 for grub-devel@gnu.org; Wed, 22 Mar 2023 00:31:02 -0400
Received: from mail-vi1eur04on062a.outbound.protection.outlook.com
 ([2a01:111:f400:fe0e::62a]
 helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1peq7o-0000hG-29
 for grub-devel@gnu.org; Wed, 22 Mar 2023 00:31:02 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hcZ4UBof6YrCW5HpD5RW6mQljhaUhfnkGkHMAXaJFnGH1MQ8nR4mkbFE4+T/si4Pp6ABSb251P2A+OS68Rjy2whawFL7iZ0a9uh05u1+6MH1ZXyEMqM+wUWHTA+q9ux5MJthb/qlCoi6VRgXH+xHeUErlBVkBulhGK+zWZliwtn0Pf+OEVVT1bMAYWgI5Q96fMNorLh3wAhPMRJQBX6PtzInhW9zrDrZeselO/LhXC2lcOPJQE4srvRoPtv3MfHn4bhdpTKh24AYQstLQGW3Z6CeCWaciyxdBYjyHcr5V5HnMlXFFdXNaWpp5L9rV5SNdJLVXXdplV4SxnMw5hPWcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VXPonsKHth48CoPkWWgrpN6+2Ze2DwRJCBdm1H704v8=;
 b=ZMc4k/Im0t18pb1EmsK9p6IOCno9oklBhbgkUsxf9IRWroyUyGzmJt5+W8LllZxGqOkJWJ4Jef4HoQW7CQo5+/isBq3UpoU0Qw9du76NqV4V4F6UC66zQnHItO4KmTPl2LS0KKyQCKnpF2a6h30t3hISG1nprjeI5LPUv49ta7ZwgbaneRVXu8BWWayyaq3wtBuw4rurmaOgn3RiTI+WUCY56+ZqeWmH8QLb9sC8RPPx3fobBC7iyMRbltn7a4CoRMPVxUbUDCTjLbmiCqWh2K56nG8pPnJP/vW+ibaoAi8IX5RUMKdNiCw89tFUzqr6BJwXzUH22sjWpWQtVxK6sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VXPonsKHth48CoPkWWgrpN6+2Ze2DwRJCBdm1H704v8=;
 b=s/TTGLezK8dw2zBiAOtIUEHNFg58LP0TidHnYCJpjKl4mPIRQE0soBAJ8BMJcFm+MUSYlRQBWWp8o5ES5H8ClbS5Q7yBi8WhTNQeKXa6ckeGod/PEQN4tTF0CyhDtT2TmYPjWVre2eva0YCxppsZlLtQU2rM+O0ZOpkIDk05lnNRmAlA+XBwI21DGe9syfYW1vPmPpISq2Yk2QpPGaWLbqdBv1CjbNrnamBRLspz8/1BGTKILwhOmnZTwIKCuCcLBp1w+tKouvr7GySyhYXpUE3JOPzotScPew9Shm5IWuL4azuSBEldH7UxaUYft1ySdnSCDvFjvYeYq3LxN5F2kg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DB9PR04MB8123.eurprd04.prod.outlook.com (2603:10a6:10:243::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.37; Wed, 22 Mar
 2023 04:25:54 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6178.037; Wed, 22 Mar 2023
 04:25:54 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5] tpm: Disable tpm verifier if tpm is not present
Date: Wed, 22 Mar 2023 12:25:43 +0800
Message-Id: <20230322042543.16962-1-mchang@suse.com>
X-Mailer: git-send-email 2.39.2
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWPR01CA0026.jpnprd01.prod.outlook.com
 (2603:1096:400:aa::13) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|DB9PR04MB8123:EE_
X-MS-Office365-Filtering-Correlation-Id: 339ea83d-8297-4aea-2c34-08db2a8d86de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: zyJZTuhUhY1FG9AjmdfiCkvjGKIrZJmrLBb3QUdAxmsdlduCvvz1uz31pLtDWTPgOwXhCGvNSnsUVwDxQIsG4g//iaQbnx0anjZhaU1T/BD88wiCtqbcl+PXhD+a0kLO/52N4fK6rya4Fku/z5HHuey68oZyDgVfMxIuksDa46jR0rA1B1npcaX7fO6FgENsQE3JjXav5750xz2bNR7eg/4CBZ0wVFF2LI8HCA75hGFHma1hkkjoBcC4gZkaxBJNs5lRrI3Umap2Q6KhIeirZTNwHANE/wMrBQ6Nn4XlJ1h3o4iGzhQmWCfr+0Rq0zl3KsqHhpEovl2A4io1dBLPszX3e6/cfhDxY4BY6BKl35Hd6yoYu5ziws52BkaSCw3mR0RgBo5qx+Pt5wIKSl9CfTYhnRg4EkihialwY3FfAmceowP+gkV9L2+5J5BFSM3/IdnKDTDt6eyVpzuTxZPDlHMrwUDCqs+LG0JZUMvLX//5XJcFVGdo4Wwn0134x5hpM+6mbjNxrnSo2V9WxjphQN9tmYmvkx9lur897b8KYszOssOz9oixxjGECkKA7MORKXoC+DrgZHwqTlzqciST91MLOvM38O0f3xeah9xM+SBTUYdglZc2XsPqBAbL6OdlFUwqCGV3MCgjzVQDxJ5kzg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(396003)(136003)(376002)(39860400002)(366004)(346002)(451199018)(38100700002)(36756003)(86362001)(66476007)(66946007)(66556008)(8936002)(186003)(8676002)(6512007)(6486002)(6666004)(41300700001)(6916009)(1076003)(478600001)(6506007)(316002)(66899018)(2906002)(2616005)(83380400001)(5660300002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZO+4WWSvPJolWFnZK7Z421Gj1S5YgMKw/u6TA4/30YjGb78PWOoElgGqy4BT?=
 =?us-ascii?Q?/PVCG1Pm8eJ3QhY5zRcgDqW4lik12WjNSeTI0TLs1//xl6vcpXrUIaL78k99?=
 =?us-ascii?Q?SLZlWoBFmETqg+DIONaTHEi47tz4rRhDbK2bGbwAM4fJc4vM6JRjXOS8KaYI?=
 =?us-ascii?Q?u/fqdvGuiXXwiLZbHdMKkbLsuxvWLgMTKB8jua3ks//vMOXvDkE3E44jrvgR?=
 =?us-ascii?Q?6lBr69k03Lb+wO4QIkjurmdBEzZK3+Wds8Vto+X72VLxEIq7VhZ9kgKfTlSq?=
 =?us-ascii?Q?jGO5JSUNjybXcf8JFfVMOG4cdW5OX6/hi6L4bEMoK2x1nzj8zbPS349y0sCQ?=
 =?us-ascii?Q?wjNHFWsSdnYFSwig739eQht61LjXKx/TukBsC5kIGPwJOx5/aL4i5RUJHajf?=
 =?us-ascii?Q?Cl0DG1OULLA9m3Zm5yyUB2cpoHTkRhUoAhEBzzive+/PnlXdcKsEJGbC6uQU?=
 =?us-ascii?Q?V7SXzhUvBhjOaOAZ+EePxxwc7FERL2kRIuYUvTwO9SlOcw5j0Sd0KWMKfi9Z?=
 =?us-ascii?Q?202mO94zice8UvprQ63m0fTpuf2h8iRVFB7MWbhLhhBOt7p4bdqxm6SNgdMC?=
 =?us-ascii?Q?K+v4Q6yqwQ1JkbHEJq+C2E1dCn9gTHgL8HSt41f4SFjPlfnXXtFHxGkc00fE?=
 =?us-ascii?Q?gIaJ71hqra0K1IISnDoU8RwThmbk3HqGAMYAoMSEuhUqIpAT3DYxYhmTAtYY?=
 =?us-ascii?Q?pjS5H2Wm/oHoUOV+BKJYbZJR1l/RyWtdp/4YT8pHKF5qyZwigdtvm/Sw7Zz9?=
 =?us-ascii?Q?Niwj1mQZ9EpYjkWyCEx411cMpYm6jVLeKwjjO+zhmCv7MzZE0dcR/MM7AbxH?=
 =?us-ascii?Q?O20mIE/6+yLfxW3vFVACU93wacmgx1TCeeEpq7CbHnC6XqjQw+deAycpjFCs?=
 =?us-ascii?Q?40u3jajQnhHGNnQMqE1dkjhPQCDqwteV5g774D+vM3L3t08mndKdwlNvFxz6?=
 =?us-ascii?Q?RQQFlLj5zDxacuQxiHRpgPQbn5UzELUoM2d3zoJY/rGUHxgBkFt03zgXNR2M?=
 =?us-ascii?Q?GbGXnGVO/VcaoHeMuFEEwuWNDgSHipi77ALFekVYpDoD3r6N8sUtKKaPLEV3?=
 =?us-ascii?Q?aeeqNg6skKXYh9mVvzKdsa0yLqlqv2GQMWVv14nInQosoDoxazebgfUoXdYU?=
 =?us-ascii?Q?gxVBrgaZXHrWpf0IR6yIduhxnjoYAQ3/sExslLnFmT3W2uTjm1Fchs6fp6pX?=
 =?us-ascii?Q?ocaohn9Sz33B9MTWfqQpT695PxozhSY4NDjSOwDdnG3wfUAx+otsbrEnXhzG?=
 =?us-ascii?Q?oKsCq5KYrs1vOnkg5tyjpXGYGRuB8yqY8X0Q17WPRWvYGqvchgEjVQ5SyD51?=
 =?us-ascii?Q?pCUhi9dPbJ3LV4f1deTdYQRkQIfxqEJOcG1lgKbE1z6yRH3c8yfCvwXM8Xt0?=
 =?us-ascii?Q?HeG1L3iS3rWGBq1vijfRKOAXQt7pvZ53tSAUebC+jhGzyl48wZkv1mtzb4SF?=
 =?us-ascii?Q?syr965wR6T7QYgwbExOT9sQgTQYlfpTsQqazNsO4TPP69cx5OVFuF6hRarL/?=
 =?us-ascii?Q?QKhcn8Fy9LBvNDJFSm3Zivg4wG5szdSKp+cVPBy4/jK0Ic1k8hZdrNVgxmS0?=
 =?us-ascii?Q?MClebQ/xIJLHySJszPW1cc3xuxVXcwwL57+KCCs+Cm58YYeWXIQbylHNx0nx?=
 =?us-ascii?Q?Jw9ZyhmRbZF0MUdejkmBHI/5blx/NgLQAiPpIZLaXF9e?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 339ea83d-8297-4aea-2c34-08db2a8d86de
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Mar 2023 04:25:54.8112 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sn6xgDEBCpPSLf+SfUMKJFAnNZ8tRMqqH2SwBeLyWgmEpST7VymkWEixScsxoIad
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8123
Received-SPF: pass client-ip=2a01:111:f400:fe0e::62a;
 envelope-from=MChang@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 22 Mar 2023 04:31:02 -0000

When the TPM module is loaded, the verifier reads the entire file into
memory, measures and extends the hash, and uses the verified content as
a backing buffer for disk files. However, this process can result in a
high memory utilization cost per file operation, sometimes causing the
system to run out of memory, which can lead to boot failure. To address
this issue, commit 887f98f0d (mm: Allow dynamically requesting
additional memory regions), have optimized memory management by
dynamically allocating heap space to maximize memory usage and reduce
the threat of memory exhaustion. But in some cases, problems may still
arise, such as when large ISO images are mounted using loopback or when
dealing with embedded systems with limited memory resources.

Unfortunately, the current implementation of the TPM module doesn't
allow for the elimination of the back buffer once it is loaded, even if
no TPM device is present or the device has been explicitly disabled.
This can lead to wasted memory. To solve this issue, a patch has been
developed to detect the TPM status at the time of loading and skip
verifier registration if the device is missing or deactivated. This
prevents the allocation of memory for a back buffer, avoiding wasted
memory when no real measure boot functionality is performed. Disabling
the TPM device in the system can reduce memory usage in grub, which is
useful in scenarios where high memory utilization is a concern and
measurements of loaded artifacts are not necessary.

Signed-off-by: Michael Chang <mchang@suse.com>
Signed-off-by: Stefan Berger <stefanb@linux.ibm.com>
---
 grub-core/commands/efi/tpm.c          | 37 +++++++++++++++++++++++++++
 grub-core/commands/ieee1275/ibmvtpm.c | 20 +++++++--------
 grub-core/commands/tpm.c              | 11 ++++++++
 include/grub/tpm.h                    |  1 +
 4 files changed, 59 insertions(+), 10 deletions(-)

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
diff --git a/grub-core/commands/ieee1275/ibmvtpm.c b/grub-core/commands/ieee1275/ibmvtpm.c
index 239942d27..e01759c17 100644
--- a/grub-core/commands/ieee1275/ibmvtpm.c
+++ b/grub-core/commands/ieee1275/ibmvtpm.c
@@ -135,16 +135,6 @@ grub_err_t
 grub_tpm_measure (unsigned char *buf, grub_size_t size, grub_uint8_t pcr,
 		  const char *description)
 {
-  /*
-   * Call tpm_init() 'late' rather than from GRUB_MOD_INIT() so that device nodes
-   * can be found.
-   */
-  grub_err_t err = tpm_init ();
-
-  /* Absence of a TPM isn't a failure. */
-  if (err != GRUB_ERR_NONE)
-    return GRUB_ERR_NONE;
-
   grub_dprintf ("tpm", "log_event, pcr = %d, size = 0x%" PRIxGRUB_SIZE ", %s\n",
 		pcr, size, description);
 
@@ -153,3 +143,13 @@ grub_tpm_measure (unsigned char *buf, grub_size_t size, grub_uint8_t pcr,
 
   return GRUB_ERR_NONE;
 }
+
+int
+grub_tpm_present (void)
+{
+  /*
+   * Call tpm_init() 'late' rather than from GRUB_MOD_INIT() so that device nodes
+   * can be found.
+   */
+  return tpm_init() == GRUB_ERR_NONE;
+}
diff --git a/grub-core/commands/tpm.c b/grub-core/commands/tpm.c
index 3437e8e03..3128bede0 100644
--- a/grub-core/commands/tpm.c
+++ b/grub-core/commands/tpm.c
@@ -103,10 +103,21 @@ struct grub_file_verifier grub_tpm_verifier = {
 
 GRUB_MOD_INIT (tpm)
 {
+  /*
+   * Even though this now calls ibmvtpm's grub_tpm_present() from
+   * GRUB_MOD_INIT(), it does seem to call it late enough in the initialization
+   * sequence so that whatever discovered 'device nodes' before this
+   * GRUB_MOD_INIT() is called, enables the ibmvtpm driver to see the device
+   * nodes.
+   */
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
2.39.2


