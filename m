Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mhot8-00039t-9C
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2021 04:11:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51226)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mhot6-00039i-OA
 for grub-devel@gnu.org; Tue, 02 Nov 2021 04:11:20 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:22462)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mhot4-0001qh-Br
 for grub-devel@gnu.org; Tue, 02 Nov 2021 04:11:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1635840674;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=VfCO85cT3wXsCNGVeda07LkUV3ru0XZrIBFPPtnNt/g=;
 b=Cfpcnd3+NuB4XT0WjEkaQBn3JCwwbZvhL9eEi+JI48SGU5HhgSDt752bujIHjtYQ0EdeAH
 kni/OutyUp6B8FW4VM27/PV7Tg5ecF7F/KC6H7pMrcIA1HCe0lEzEI2y/4ERJfA9tVQQxC
 aGN9WLkpqWun/iecPHY/Gl7Ajj9wYHE=
Received: from EUR03-VE1-obe.outbound.protection.outlook.com
 (mail-ve1eur03lp2056.outbound.protection.outlook.com [104.47.9.56]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-13-1Bk_fc_SNLGOP9tNajohyQ-1; Tue, 02 Nov 2021 09:11:13 +0100
X-MC-Unique: 1Bk_fc_SNLGOP9tNajohyQ-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Bn80xnMDwPUt7aw0rPD/EyCEHuMX3v+Zd5DV8sVC/EKwbXJtwv4cPP5YJLQWOSpOA0p47Y7NUDvE03yoULZDWXiyLStQSF7seewondLxRjTeyRZL4X4gRLrYsE8YSR5xYWTvhjx4nSWi3H+PgoIap3mecppqBqQrq2sGNzT2bZYcHVL/5Ax5Wns9+YPKLgIM8WDgaSllNvu0sr5lJ8KOzro/vX56+IOgqkswkN8z1f1p0GoarrRaGOOaSFB+f7VGX39KSBtuKAJjxuJ+WJMMu1DxXP7opScv2FGqQ0IaWe8tvP+cZxpYB0Wn8HGfkLVgCTTh/hMa7OL/3NjmWPHMnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5LuY7r0njo3OHlNwCWTVzSDo/bBm760Pxll4hMILoYY=;
 b=Ch/hgk/e2AF7BqwifmHRqqCQG8v12S3k+7OFkWsygEaENzsfbrnVOemBjQ0wXY4T5jlegMhV7f6/DetcJiIuNB59P5eJBWpdAYwlAoT7V/ujY+pAJme9ZDvypDcN9txsiHp+uVkMrp/C9XkKTcSJWTp9xUcyyIiRRnxZwYjKl23b4kgt0AI1xyI0uZsLPXrFmiGyWrl4NHRFQr8MCS2sz+CTYBcTdld9pJLQf+TgCJGwC329aIMXXWnolypx9tgB8JsUSg9nZYsj5609yK0VuXb2xA2vkABo5Tx5SmXa60Na7E2ub20P3dALJvFwof6KTH3cVzLpqzTTBY+ee7twdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DU2PR04MB9099.eurprd04.prod.outlook.com (2603:10a6:10:2f2::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.14; Tue, 2 Nov
 2021 08:11:12 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::7cd1:e04d:486b:a216]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::7cd1:e04d:486b:a216%6]) with mapi id 15.20.4649.015; Tue, 2 Nov 2021
 08:11:12 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] Use full btrfs bootloader area
Date: Tue,  2 Nov 2021 16:11:06 +0800
Message-ID: <20211102081106.11484-1-mchang@suse.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: HK2PR06CA0005.apcprd06.prod.outlook.com
 (2603:1096:202:2e::17) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
Received: from localhost (2001:b011:30d0:1d3b:6600:6aff:fe77:a7be) by
 HK2PR06CA0005.apcprd06.prod.outlook.com (2603:1096:202:2e::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4649.14 via Frontend Transport; Tue, 2 Nov 2021 08:11:11 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 125d8b17-00ca-4974-c236-08d99dd8557a
X-MS-TrafficTypeDiagnostic: DU2PR04MB9099:
X-Microsoft-Antispam-PRVS: <DU2PR04MB9099F9F40B03BD1C7E71AE14AB8B9@DU2PR04MB9099.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3276;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: FscuIUfq9oVJ/l6NBYK1edlfGpqhyLG/a6lNGAS9Cz39oM90RPb1mGWYpT33kmM8Zp22SLD1rLUkg6tGPCwh/l240Q4QMihxxcINGUuuibxeEmEGxdxyA0WOSTCkfeUPVYYHY9ag9CyjB/sqgMgXxtQKkjXCc5ANfzJ1EA3qdo1M9povEmI0y3UwR+F2tQtHPjMCjaC6grLz5QcVgedslp8TVxXKr00gcmvD/oFgZYD0akOF1Neja6rM51smMugmKQqLjsajynuQAr+eS/846GCkAMlAv2mJ0JVYbAGT7hWbooQBZLT/Ud8mFTygnrtIotD2Cfq2DmEtVcXH9gBIVyDVSn96BM3zNeW1Vbkp1GeBNLBqCYfK3LK18Gud81qJtRIvrI2tzYf84jC5swT65hVzoaGRqTJT0yJTcMX85nHIfRIkmzWoV4yWGAFsKUHMEtfjIyumLF3iH2Tp0zfgWR90aH5T/tBeOPBd5osIj6jX48zZML7LlzrMOjJg3nI+C2eaNk9sJIRDBX7Kj4TJ2gfKamfOLySreq5JlBwhvpRUYbKAcKH/Sdu/0dIi2QFcIomlrTSoxSfS/BjWJCagvSNs6q26Gplf0rd2fKCiqo6dpQL5wWmjlVxfWcCV1n16bS0iCzcU1WaiDeJLWUhdkxhhrC9kGVX/w1kWrH56QFJYJYgOny3Ts8FrljkEU8Z7npm5sa7wnNRl2grAVieZxUxj9zk7m92I61VWa3tNNC0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(5660300002)(8676002)(2616005)(186003)(66946007)(66556008)(1076003)(6486002)(2906002)(316002)(83380400001)(8936002)(66476007)(508600001)(6666004)(6496006)(6916009)(86362001)(16799955002)(38100700002)(966005)(36756003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ty5nnLsfC2bsymDuI3mQ+6gRAAxRH/VNoUptwWzTg0AQZ2+sAzUr59i569mJ?=
 =?us-ascii?Q?RrhgLWONXdrJt0cqidvpK1ty4AA51IlN1CL7emJ7adR2yPp2GUKUjkQBDU/6?=
 =?us-ascii?Q?ZzaGiK5iDG/j1B6V7oFzoOilV4s2qMQ8NRTsX6xPJbEw7kN9MDMTKG+nNzqZ?=
 =?us-ascii?Q?Kblyjz1Kvly4f8hpdML0l4V+HZ5o2GQuPWmQ5fB/iU0RIS/y5PvWb8EopJqH?=
 =?us-ascii?Q?57Ekr4kV4QWjcHuqNQyGv+H1LnHyrRnhN2gFhV2fzt/YVZ76KIt19QTcxMWD?=
 =?us-ascii?Q?E82Fgy5hI7LWGzpdhlYIr+QfNnYlL9PT8iwSIGB1Xv+TPiQ82WDgPNcMJBIg?=
 =?us-ascii?Q?nKVaQaP54B0opBa2pIcmva8n3VhVBh5C9XZNCXAeavlwRARzjSUrkkWR412v?=
 =?us-ascii?Q?8q0NofUCze1bLGcADwiDHtp5r+y9f1uGxw2LoTaxyrlN18Qxtbr6vJ46Rhf/?=
 =?us-ascii?Q?/VsD1AH+ofZc0V+5+BqVmUKvBNV7FzVRbaOGm7Dz9M8rcvtMX+wwQnM8Ffxl?=
 =?us-ascii?Q?natpmfwKau/1CkA+zvLwcEFDAD5nYCqHuUgPozgUL94YAuB4juouzK3gK5Jx?=
 =?us-ascii?Q?AoEA6QTF9znTUNo1Qd7l7V/C9SZ4HqYU9R5U/OFPKum7CdxuuG35gCHNxwmc?=
 =?us-ascii?Q?7nCIj1pwktWA0d4wTxjE+qKJr3BGUo4MGyJHo50GiYHs0zfgq64yJnn2bKwu?=
 =?us-ascii?Q?pYn2OEOO/7GsfQvxkpgKVSOCUa7e3tBUjYw7wUA2O5QN/AIiA/Qu6M0nE0As?=
 =?us-ascii?Q?mjR1uCcabcUFVLiW6/5L84s5RgUblazsMPej1xsFp2iZZKR+niVFrdqYRMY7?=
 =?us-ascii?Q?IdNgv6zGP5E1+JN4+8p8wc/Bmvn9SJ2343ILiEYPTww+ANsPJ+KRVvJLLkfc?=
 =?us-ascii?Q?QRm3Qc7lSpUbx/MabyGhwW2SIODgVIUQ5X/5OFyxWioz57VHzNX+QmCtfbw0?=
 =?us-ascii?Q?UqCc+LZaRZgzbpZmmF7JL+975xwYMLHZfBf0DBC+uBLzCvIMZlViXFWCTL9y?=
 =?us-ascii?Q?pq7VGLG2YyaPyMSE7yXf86G5h8JUZzfCiuh8/5+qN9c76fG6rmO2Z7b9QjYk?=
 =?us-ascii?Q?ycxXHHBGiEdTaQp0Q5zErPU733nFRK1uFFUwPLIL3fczR9mv6vztxHjf6L4B?=
 =?us-ascii?Q?lC8N/HwjDfa3HGya0kvoHkOdUqLOQ3Tvo0fn+e554dXWSAGr3Ywt7mOyoPjM?=
 =?us-ascii?Q?J2ZWTAOvax04eVDKYVEW7T6JNWCrJ4gwTLFGl6guQVMzBRl6UOUGw6W+BeNW?=
 =?us-ascii?Q?+lBVhp124A2k07HRhftbyrknkfQW1pMKA9yMUZowRBorfHCqfB8BhdvmtooR?=
 =?us-ascii?Q?wMzkuMxWEQS7Q9qpN3K5PNP72cFyYwpUbnZ7+BgGJC1lhal8knUQdRJSrU7W?=
 =?us-ascii?Q?leV4ylRmuvGtpNxA+fQDR2ckWA2ERNxqkwJkWNXUXg+fIxkBZkrpNNeZJxTK?=
 =?us-ascii?Q?FihJoiPFPxFuQcoym02MSeLB8iAcMKTdHnE9B/1k9TiSQZCixZIaPR16IB7/?=
 =?us-ascii?Q?gLaxNcj/bMpAsCgC/jIAaaVtRTz03qMEiH5pAjrDUL9a20EmbOLh7nBCvd5v?=
 =?us-ascii?Q?dHRTeOkmVpps0C5HL7NUHn17c3fBTKCV9TOvYKjm9e4Z8IhLnB+VjX1+rjAu?=
 =?us-ascii?Q?Gd/aGLrGcizsoxmxxCxnLmw=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 125d8b17-00ca-4974-c236-08d99dd8557a
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Nov 2021 08:11:12.2957 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uvibc+0FsTLco1wbdGFBIbjrLtFqP6ORmU5dVNZScRR/S6S6V3LGfkrRIM11XV12
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB9099
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 02 Nov 2021 08:11:20 -0000

Up to now grub can only embed to the first 64 KiB before primary
superblock of btrfs, effectively limiting the size that could
consequently pose restrictions to feature enablement like advancing zstd
compression.

This patch attempts to utilize full unused area reserved by btrfs for
bootloader outlined in the document [1] where this paragraph quoted.

"The first 1MiB on each device is unused with the exception of primary
superblock that is on the offset 64KiB and spans 4KiB."

Apart from that, adjacent sectors to superblock and first block group
are not used for embedding in case of overflow and it's tracing.

This patch has been tested to provide out of the box support to btrfs
zstd compression with which grub has been installed to the partition.

[1] https://btrfs.wiki.kernel.org/index.php/Manpage/btrfs(5)#BOOTLOADER_SUP=
PORT

Signed-off-by: Michael Chang <mchang@suse.com>
---
 grub-core/fs/btrfs.c | 80 +++++++++++++++++++++++++++++++++++++-------
 1 file changed, 67 insertions(+), 13 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 63203034d..dcd4635f1 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -2159,6 +2159,35 @@ grub_btrfs_label (grub_device_t device, char **label=
)
 }
=20
 #ifdef GRUB_UTIL
+
+struct embed_region {
+  unsigned int offset;
+  unsigned int len;
+};
+
+#define KB_TO_SECTOR(x) ((x) << 1)
+
+/*
+ * https://btrfs.wiki.kernel.org/index.php/Manpage/btrfs(5)#BOOTLOADER_SUP=
PORT
+ * The first 1MiB on each device is unused with the exception of primary
+ * superblock that is on the offset 64KiB and spans 4KiB.
+ */
+
+static const struct {
+  struct embed_region available;
+  struct embed_region used[6];
+} area =3D {
+  .available =3D {0, KB_TO_SECTOR(1024)}, /* The first 1MiB */
+  .used =3D {
+    {0, 1},                              /* boot.S */
+    {KB_TO_SECTOR(64) - 1, 1},           /* overflow guard */
+    {KB_TO_SECTOR(64), KB_TO_SECTOR(4)}, /* 4KiB superblock */
+    {KB_TO_SECTOR(68), 1},               /* overflow guard */
+    {KB_TO_SECTOR(1024) - 1, 1},         /* overflow guard */
+    {0, 0}                               /* array terminator */
+  }
+};
+
 static grub_err_t
 grub_btrfs_embed (grub_device_t device __attribute__ ((unused)),
 		  unsigned int *nsectors,
@@ -2166,25 +2195,50 @@ grub_btrfs_embed (grub_device_t device __attribute_=
_ ((unused)),
 		  grub_embed_type_t embed_type,
 		  grub_disk_addr_t **sectors)
 {
-  unsigned i;
+  unsigned int i, j;
+  const struct embed_region *u;
+  grub_disk_addr_t *map;
+  unsigned int n =3D 0;
=20
   if (embed_type !=3D GRUB_EMBED_PCBIOS)
     return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
 		       "BtrFS currently supports only PC-BIOS embedding");
=20
-  if (64 * 2 - 1 < *nsectors)
-    return grub_error (GRUB_ERR_OUT_OF_RANGE,
-		       N_("your core.img is unusually large.  "
-			  "It won't fit in the embedding area"));
-
-  *nsectors =3D 64 * 2 - 1;
-  if (*nsectors > max_nsectors)
-    *nsectors =3D max_nsectors;
-  *sectors =3D grub_calloc (*nsectors, sizeof (**sectors));
-  if (!*sectors)
+  map =3D grub_calloc (area.available.len, sizeof (*map));
+  if (!map)
     return grub_errno;
-  for (i =3D 0; i < *nsectors; i++)
-    (*sectors)[i] =3D i + 1;
+
+  for (u =3D area.used; u->len; ++u)
+    {
+      unsigned int end =3D u->offset + u->len;
+
+      if (end > area.available.len)
+        end =3D area.available.len;
+      for (i =3D u->offset; i < end; ++i)
+        map[i] =3D 1;
+    }
+
+  for (i =3D 0; i < area.available.len; ++i)
+    if (map[i] =3D=3D 0)
+      n++;
+
+  if (n < *nsectors)
+    {
+      grub_free (map);
+      return grub_error (GRUB_ERR_OUT_OF_RANGE,
+		         N_("your core.img is unusually large.  "
+			    "It won't fit in the embedding area"));
+    }
+
+  if (n > max_nsectors)
+    n =3D max_nsectors;
+
+  for (i =3D 0, j =3D 0; i < area.available.len && j < n; ++i)
+    if (map[i] =3D=3D 0)
+      map[j++] =3D area.available.offset + i;
+
+  *nsectors =3D n;
+  *sectors =3D map;
=20
   return GRUB_ERR_NONE;
 }
--=20
2.31.1


