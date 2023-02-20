Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pTzmv-00054b-LW
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 01:36:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pTzms-000544-4u
 for grub-devel@gnu.org; Mon, 20 Feb 2023 01:36:34 -0500
Received: from mail-vi1eur04on2051.outbound.protection.outlook.com
 ([40.107.8.51] helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pTzmp-0001An-VF
 for grub-devel@gnu.org; Mon, 20 Feb 2023 01:36:33 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aUvtMmv6Ie0yL7utj2ZPSBgX/UveJijn9YPaA/HRtnalAIW2R3xDAu//9J0b4to/SXQFs0r4u77VrQyN2xcYVxciGwzPle3jSyvxXvmhSD/aM+O2JMwVdxBJ5QoFDzl0nN9GeK408eImIWY5QseJ2nhVChgDZF55KC6/b8RA+v5oJBLoKJjD+whaiuqBjCBuDlMF3IaqJuPIepbAacARD9/dvn4TqCO2I21q3ClNtrGcZK1EkENFLhatDwN9pslIhVD/XMJDQ3F35rerXzJFDnOOMe4+P/NAm4SezF7vAS2XL9tROzqE7xAg1kIPiGmoXDBaG1B2Iieo4hNyeC6iqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B8F5oIwP8/fuOTy2dtIMAU4uynHXPWVI77DbckjWv6w=;
 b=LhBj/0MJNlVR4l45xb7vftHqCin00tLt6jWF6PuTt5CNtrQyfmjRHjLsnnLGs/jkc/K1VjG+5EKOfiGiZqd8KqwKc16bY1UJuCViPzO7GrtNPEQMHcGBrKj7ci0hkS3RSvqsPG95l+e1e/NA8hdFTzoWagetnvMSk3FzeZQE6svYolHMFq0JW3ELrTo7wLl5A8T2+Qin4CoKfvIdz9bGBFAO7yTEEpbyKJnFmCerU0pSihvww7RpLHiVp2iwMG6VYMUFdjCNmTJ75uxvH1ClW8ftQH4/x7l5TWznkcLRr2gByGcNrABtN9zLgNOWpZBEPbSM3SRjWlgDCYqL/Vg4nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B8F5oIwP8/fuOTy2dtIMAU4uynHXPWVI77DbckjWv6w=;
 b=TpLRWNJX4mRQLLNNtlxCZOH/ytShcPio7yF0amCUWpPl0u/GTKcewauQHWhyY0WeNXnnj+BX2KBfb/TCHo7mfAoqyQpM4Ag3Epo/6H7rDkNgkUgXAsjdRl0CDhjFF7UBvS5PdLRkp/UOmg3TWkkN6VK+bKOGtsHvIZQHK6esfrcCIfcJOuPAQ3Rzucnkn9lc6osd0e4fwzll+n3gPoU+1lfJnLsPs8sABVNP8vo9opd8psC3Daa7xYi+NhH+y0yu2HkjEmXYYKXCq3Ikhp4JeCDC2xNFCpNGxniXXrEX9u46iMzT3AkhskLkCqXed0JeqKdm5G8NJOg13NApY+uKJw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DB8PR04MB7132.eurprd04.prod.outlook.com (2603:10a6:10:12e::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6111.19; Mon, 20 Feb
 2023 06:36:25 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::298c:3cad:5c55:4b5e]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::298c:3cad:5c55:4b5e%4]) with mapi id 15.20.6111.019; Mon, 20 Feb 2023
 06:36:25 +0000
Date: Mon, 20 Feb 2023 14:36:18 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3] tpm: Disable tpm verifier if tpm is not present
Message-ID: <20230220063618.tdyhtvfkgrgiln54@lore>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: FR3P281CA0201.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a5::13) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|DB8PR04MB7132:EE_
X-MS-Office365-Filtering-Correlation-Id: 72d30e30-ae32-4787-57af-08db130cc829
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: XjvIyXRuN8EXtbXLgj0l56fgKB9hbOzxTyyjM9h7h5CMfMKDnr3Scn64Hx0/KjZfCy9hlKhpDgCu8aWlTeghe2lfYjeS/EZ2if+gERv4+1q9yb1H6PhQUnlauJoUi/RRDDKQx8uVcxOT8HGLLuMH+m7hny+qRXyTz49QTTnwKb63N85P+VnGhF8WWE/f3m/H3Yf4uqNo2u1MhXr92W7fTpAf/n2VWjFN+mUU0eCZXkGHNaSHFaicrl/Sz5Mo+pDDkCfyFUTHgKGcqFNIOApzoq2x1o8K1s/MGEk7UN6tbKwTed+gZoHQ8cvO+LKRTJ9r7agXg1eAPrCFpnRsSToFXqLjnRJNTV7wE3SoF2qijzda2T60U24u6FQp7ap02oxEYsSVGXJBbt9BGnQQCIB9Cep8TVKmdqKsN0Kg3lOPTWgzHGxeFqaixpS8gIFFEpikl+Swmbm1fO6ZnPk+y+vZoN7PxBKf2HpbNx2jCnBmdVOrCZ6S1Cg+19lZ66tLe52sBQsdg3doN6nvMcZD6EekmrsuNpvdeeoEfeHg2ST2NYY3jCpk/+cPCC5BllQ0e7Bpoj5i6uyUi4qY2/CKXXcYtS19TWzFH5U7k9vkmjLiD/9bJR6HFtB64+cATBza2RPpxlMXnJ5ddD+t0ln44wjn7Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(136003)(396003)(376002)(366004)(39860400002)(346002)(451199018)(33716001)(8936002)(5660300002)(86362001)(41300700001)(6486002)(1076003)(6916009)(186003)(4326008)(83380400001)(2906002)(66476007)(316002)(9686003)(6512007)(66946007)(66556008)(6666004)(8676002)(6506007)(478600001)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OaN160oZh+LSpFpDYmQ5bRe3V1VPQ73FpOgY1kvoW6Tlu8GGVOVCv7ralzGN?=
 =?us-ascii?Q?8z3iTim6LYT8Tjqpi1/WXLRqYKjLjomxhhnLJ6DlDHkwLS5DCfPMqWtKM+Iy?=
 =?us-ascii?Q?5V921Z6QhUkv11ztlxdALsero8/i+yN1GRFp3Ms1E+/qRMc3M5nIf40umekh?=
 =?us-ascii?Q?B/Mwd/WTZ7GsO4SlInYZnmC1KYVn7JIUGsMStbhWaUgIl8pw5OFg9ztDhSsW?=
 =?us-ascii?Q?tawhIW0g/sqBvgPGh8RZocPSQ72oUtnaLRr5hCFb29Np+ETi73YzIhO5NDiz?=
 =?us-ascii?Q?85x2iz2PDCaLq6uLScFb6wGrcMYtJxbLV+eMBTxymVmII/SRZNE5KdqzbZ3K?=
 =?us-ascii?Q?4/3FrrhYxEUz+nNGmCjKHZOgySErC/H3ebwHNXIPZGRIn1kIwe/vB4257zzq?=
 =?us-ascii?Q?g9skFPP/4oH3cruocu4KFrj/2zLoPtbBYqJ12lpPmokSrDDVKGIH1yeT2eHE?=
 =?us-ascii?Q?OfbwkrhkSGy4q8VSq++WKMBJwsSqUIMA4opD7DxjyT+v/ZPyVy6nfhunWOSG?=
 =?us-ascii?Q?mmsnqvjLR7gz+sEwveOVdygKWZ7KH2PDkfaCCt58uya5HOysxHAX9QgHz5eb?=
 =?us-ascii?Q?cW+xZUgFjLb7+p5Ye8uoNWepo+CCcuSG4jp0hnGdu77SJqeNN3c7nRoUDh9j?=
 =?us-ascii?Q?n1FOG1vrHy65TwNX2HQc547gpf1peT4L8nEBactfFYFWqDDIVyx92oHceCwz?=
 =?us-ascii?Q?uYCpB8GkWPKcWe0ldlVkxNRSeZ5w59UDthWlJ1h7K/u/9t8RGtF2T7cFNg1Y?=
 =?us-ascii?Q?Y58wr74vp/9/isqLnBldZsitfqJq8Ez/cX6IjLanMneEm/h0KcHA/IZFe6T7?=
 =?us-ascii?Q?fKcNII1sfxitXI1XzZ/+jOcIqPJaNE59GrJ9m10zJd6Etk3E6fH4izKpFlcB?=
 =?us-ascii?Q?eDu6E7sMGzSLyYDm7rZUPOw9+gxcbHsw97m1vK16A4+9PcZpKCrO9SdCmSyc?=
 =?us-ascii?Q?IxM9e5P5FoWmmZlO8HqAZDV4bg9N/3mo3BInzdK2VL3eVb78OSbesC+fTTwg?=
 =?us-ascii?Q?LFuljCC6MnpqUMDWNuG0EjwMt66DtF4x+HfGLJIpJyzJlMiAGc+8EChR2mP6?=
 =?us-ascii?Q?zl+BvylDgxSqiQSzV1b7O09OTx38GYlXgxLnk8lXQSpcvyCx7J7NdMz/EH0n?=
 =?us-ascii?Q?9AaALV7yXMOe/VgxRiJa4iiQDaxVtV2MZOTZo6RnQizT4dYGSoex2HYpzvm1?=
 =?us-ascii?Q?OLdwfMgyLgKrz++OvqdKIsCJ26xaRIOgZXt1QvzvhwuvO1LMqwVPR39iLiUe?=
 =?us-ascii?Q?gmVJujsSIjdwmqkMyaaG054TcTtJrcwVe4yHJwIDFhpk9gt5vDJd0FLGJwS1?=
 =?us-ascii?Q?ns6QLZM9xAweGaU/Nz/yWbKeHsAYSDajBQLoM+8PfbTA/RKL4f6/savViu3C?=
 =?us-ascii?Q?qfKdFlSP5QRt+B20JxZ98OvGopF/fyZo+g77nfqSoZCXi8q+47/Ms4dVHB6G?=
 =?us-ascii?Q?uIR9ydWhMtLJVR5uACgea18J/EimPTkLahYyBT4AtrCvxm9DcAJZidL8OmK6?=
 =?us-ascii?Q?nw+PjlwScBIibgGqlYbLLCtEZWHwmh8UgNpklueNIWD1sqQfCD6ZX9fDmxZ4?=
 =?us-ascii?Q?Ebol1b07q0CUZG1bTar0Rb5edAyQ0tTsSp8MPiOeQGOeQ+CPHrhm1S+fMQQH?=
 =?us-ascii?Q?fZQnPAbRodKYDe57zVLRjBlIDi1AgEfut/gZlVYEEK2d?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72d30e30-ae32-4787-57af-08db130cc829
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Feb 2023 06:36:25.3773 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mwlUQWKlkq2+ghXXHGCwIAgWKJ1TyHW5y361kdI1CyJM6Do14jR5jEmuEHyvR6zB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7132
Received-SPF: pass client-ip=40.107.8.51; envelope-from=MChang@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Mon, 20 Feb 2023 06:36:36 -0000

This helps to prevent out of memory error when reading large files via
disabling tpm device as verifier has to read all content into memory in
one chunk to measure the hash and extend to tpm.

For ibmvtpm driver support this change here would be needed. It helps to
prevent much memory consuming tpm subsystem from being activated when no
vtpm device present.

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
2.39.1

