Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mwemm-0002KC-Sp
	for mharc-grub-devel@gnu.org; Mon, 13 Dec 2021 01:26:08 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45518)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mweml-0002K2-Cj
 for grub-devel@gnu.org; Mon, 13 Dec 2021 01:26:07 -0500
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:40671)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mwemg-0005ZU-6g
 for grub-devel@gnu.org; Mon, 13 Dec 2021 01:26:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1639376757;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=hlgdpZrdDnWQeqqKoJuErk2u7c0uyp3g8H/tIV4oS6A=;
 b=XrYpa5dIfv/z5dKbDiYo4Er55SIiiCHvyn050vTHOLIpVbndXr0EiLjP4rYQIxLYsKpwyM
 D5lMSd47mqMMreWAyzRgzrddg9FhrMS0egoCXpKTTLERsGtClFMH2ESs5fRy4BsswDCMRv
 9I7f2NaSUxhpHtaOelhRSbOM9ac7mt0=
Received: from EUR04-DB3-obe.outbound.protection.outlook.com
 (mail-db3eur04lp2059.outbound.protection.outlook.com [104.47.12.59]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 de-mta-18-CkjlWB4mOrCB7EucunqoUA-1; Mon, 13 Dec 2021 07:25:57 +0100
X-MC-Unique: CkjlWB4mOrCB7EucunqoUA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=A/yRrs/RT6A3IFwSGqou2JbOWaJWO9fYw7TTqyL1cyufqnH9ierwCqkSOqyuIlMU1thX05lRwSACu1B/OeIKt3vEzyQIkXKiseGaQWQuudvDgwElp37yLwHXQkVVnilqMwej95ynVTCOl0t1M1vG8a+C32wJ+jxtKMYePWJxOVCrSySmst6vgGPglJ8ZQtRgT05N2UboB5QVlmIfgyF7mpjRmpMxsaS4ilahpWYvz2V5I33jnCcPuHLMw19okj4Fv+9IbaUGkBGI+2Mq7kAc/I0NAK7znf3f7bYauXl9B/xCY5g7IbgOJfEqEGV7XvoPHhpWbvP6m7TBcfefD25s7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cFEcURjInPnnVA1pqyD8u29Qo6woe3l4zaB9sIRFMhE=;
 b=h6h32lNDsV6ErH+yBWdBru/9lBgnQ4sajFvccisKaQMzdm2n9uXxLf8c+F+3Gm9UnGs8rdKyWGuDwTyHLm6QwGTW0HWRh2x/ZZgIPx1WTXl6qVACBJCecr7Ca8RQxNTa1UW78gFnopVDh7j3XqqbKA2C7mHtbj8QoykpJwHZwp9gK1P1nQyK8gWV5e7/knbz9j6ImqC+xCMOxjtu8oyB9GVG29/0s6xLxKxZL4J0PaaF6lpP8Dhls7M/hXfBMjr7wiNgFA8oOCaKg0mZjTKMfR6A+9DIC3D4aWUnqrHKOuaYu8oprZCv/pHbXYFN61c1ySeXR2AVGwXsIXaMP2cEGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DB9PR04MB8496.eurprd04.prod.outlook.com (2603:10a6:10:2c8::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4778.16; Mon, 13 Dec
 2021 06:25:54 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::a0d2:ba21:3a3f:6478]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::a0d2:ba21:3a3f:6478%3]) with mapi id 15.20.4778.018; Mon, 13 Dec 2021
 06:25:54 +0000
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2] Use full btrfs bootloader area
Date: Mon, 13 Dec 2021 14:25:49 +0800
Message-ID: <20211213062549.13085-1-mchang@suse.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: HK0PR01CA0054.apcprd01.prod.exchangelabs.com
 (2603:1096:203:a6::18) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d90da645-5aca-40de-9b55-08d9be016adb
X-MS-TrafficTypeDiagnostic: DB9PR04MB8496:EE_
X-Microsoft-Antispam-PRVS: <DB9PR04MB8496DF79B657241D39918541AB749@DB9PR04MB8496.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2043;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 4pxFjVsgWZglwo/964j8P1/SAxbzKs0P8v2bmO0t3gx7LreLb2tSN8yN6EAHEKQsIILbaBP253pGuI0QpmKmbPlZEmW742+N2bvj76t8TUbNk14nZAoyP0jP/WWcGthxDDD/BJK3EBht2970Utjr1q77xi7CA/BJ6tqg6O65fTDzWT7oEWuQUDTv42NAAn9wRbgtk0ufJy0PwdmX5NuUp0B/cSxGQQct0B9MEsYUqf1Het6frV9KIJPOjDLrZXTIm8Sb+JFdyQQL9OZ5ih7Z/Ks8RplX8YcHTHcd1w3jtCkYDFbYipw3PYychP5QUYLCE19CllLnGpkg2HZX70T0kTqbqbk7y94eknUCFHinhIGHACIZrFaZmemIQ88WP41CltxcfHRGrV+e4UUdBpQa9Y77tCAdcRQJEVMsrmYxNPIIaiSUAufZXdZEnDs1kqq8IwVjXAyKSXfmYpF0cjRNFN1fZ1SKA+/TBp7S7QUPlbRB2i2jZQlMnnezFtiQwWnVskLvefZayn+rwEby34M1t3/WH35ARojOcIAdSz+rwXMVMrQMRJhdkqtQ7bBf3oYfwsEG9qOdEObUMmG1IaobT8DETEKUAdDcia+djNPDhCqNRaeDU07BDHmz2MeVhefVVJ5T/Yyl5x2QLLugwWhUgOhQ96ylZIlVYAUtGzidE6xM1GbXUAQRnM8H5wZ/+SfpW0MU9NdIyoDJj4RmG0n63kIqrThlgX4qpItaCCTsnn0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(6512007)(966005)(66556008)(8936002)(508600001)(36756003)(66946007)(2906002)(186003)(66476007)(83380400001)(8676002)(5660300002)(6666004)(16799955002)(6506007)(2616005)(6916009)(6486002)(1076003)(86362001)(316002)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?72Ay+nZ6hKkVyC3+KQEbJ+83mgxdadX4GKhPnmtk4AN7a0Z+2TKOZsOkdZJu?=
 =?us-ascii?Q?G0utIaEpo56TtLuGaRZYBodY6/647wTGVCZ4X3uC2xCJK0pSi2MYOkqUUF/C?=
 =?us-ascii?Q?vbzXMIFU7w0cn9b0jVtPHDAX9VmTioG7RLLiYpSslVu8xuB67Lj06oVKPxPU?=
 =?us-ascii?Q?p/SbNC4Yqm2uyqyZl2ZROxT5OaOhPLmKCfGl94QPAImt/pnYmUTygIB9wPdn?=
 =?us-ascii?Q?KByGJuDwRNKO4+/swEOwIDUiRn+f0eyS2dtNl0eeAraJAgpP4UwIIDKVQmgU?=
 =?us-ascii?Q?R43UaSQvOovQsaOzTK/1Ua5pkxm9wRCCjn73wAk58yqfxqMtUeN5VKPu7YYB?=
 =?us-ascii?Q?8nTbHk1POw+uPrz9zu6IlK3vNDORuehJKc04yCCr3ZxJkYGk2OopOxv5aY7H?=
 =?us-ascii?Q?sC4GenZpIUMsCisrgkBE29Xnqty4f4NVGGmj9DghnG1ZwxWtqfcs31MigG3K?=
 =?us-ascii?Q?b7gY4JGEEoMChTHlYdKh9R9C9UvQjJiL/+npayqyBYi7apz0B+sfwmXZqgft?=
 =?us-ascii?Q?s3bSpYAahl3Vwo+brclpS9vNWyaKE5Vdj/xRcVM/lCW6Z4v8O+c8NjaFn9hJ?=
 =?us-ascii?Q?DJrNpwR1aL1EtHexuNgQWXi8hB6dI4dM7xUpA5h/+OIcLO98y/bqm8WOzmHs?=
 =?us-ascii?Q?cpyZeLDrhTGn/sXTre33nCC4N3ksv9dOpfsQvfkedYDKbZ7HNXcE/TRNtnzv?=
 =?us-ascii?Q?3vSZEPF0qnHImNgndB5BgotXSEzflg2n9firLrBAnJ2hdPAs7WA482rARIua?=
 =?us-ascii?Q?stCnTMlvqR9Jdxsm0sgfyoG4Wnvuh/duOeWjgjXa//BbN9YvJ5Y3KBo0/xVb?=
 =?us-ascii?Q?/eMeieBnMz/e1sCpwJ2KYR48DNTPcPVdIp5c8mNNr5aNUBkj/+s98wYASqiU?=
 =?us-ascii?Q?x3SCFqRWiP9F6cB6KGt0fdpSTf1VZyVESF95PjMonbw4bs9GE2afe6piMRI/?=
 =?us-ascii?Q?o8ZYfOmZCPER7Q5p62aOEN4zO+DIbLw6zNl5LNn2BfXJE0uT3yQLtaJ1TDaI?=
 =?us-ascii?Q?p4D5YckLtFCn9UJXEe5JlkU398N1VcK/IGyRJp221rUAHUm56vmmBK62gzKd?=
 =?us-ascii?Q?AAaJj0rWx+a21xyKfumipy7SAAngZo8MZJLxt9WfQO0/LYxuP4RM2/MRLgkl?=
 =?us-ascii?Q?S1h6OUTh3Pg43+cCWkus1tk7rAdmWuTqeBIwRn9HcAJ3YMgeHXu3PLFleEQf?=
 =?us-ascii?Q?vDIGzyS+9gQoz//Xn/PYi4/dpDdmIcG/daacJlnIL12OvLoNvAuznha3o/E/?=
 =?us-ascii?Q?+0ZURiOKU3HTMN5n4BXbHCl1Ra5CP1dRiKnHlx6NF6Dlw6VMr7+1Au6R+P8z?=
 =?us-ascii?Q?6fZ4zzdnfRBmI2afQlvGUjyTF2ubUmmqUzUiX/+/V6NxPSizIOUxYNfrPhlp?=
 =?us-ascii?Q?dkhh0h7xBPSaWj+lJfAcXxaKySOLBWmyUZL3a8yhgk8L1BHIkac3NRZSpxWB?=
 =?us-ascii?Q?X+j4KL9GTJMEozdFrI1ZL9OFqgwi59Oyxn9sBo7LluS+yHYT3dyUXuY6ak/b?=
 =?us-ascii?Q?MNd/EK8OOFnOLNX94VVOT85luu2iTBjHnsua/iSG6/zHHBxnSvQ8Wz5boPAT?=
 =?us-ascii?Q?ahYV9hBffe0rJC2fjkcmFfwm0mG7ZQbK1chcWOJkcE9au3DzBkJJq7ksS735?=
 =?us-ascii?Q?4VM8RP6GmTLk7aXMGz5luWA=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d90da645-5aca-40de-9b55-08d9be016adb
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2021 06:25:54.7722 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uPaTyVW7aPG/cMNZQMSWyPMHnwBoweWF9JSncgZW9i3T10yjSEy4JezKjQqbM3eN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8496
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 13 Dec 2021 06:26:07 -0000

Up to now GRUB can only embed to the first 64 KiB before primary
superblock of btrfs, effectively limiting the size that could
consequently pose restrictions to feature enablement like advanced zstd
compression.

This patch attempts to utilize full unused area reserved by btrfs for
bootloader outlined in the document [1] where this paragraph quoted.

"The first 1MiB on each device is unused with the exception of primary
superblock that is on the offset 64KiB and spans 4KiB."

Apart from that, adjacent sectors to superblock and first block group
are not used for embedding in case of overflow and logged access to
adjacent sectors could be useful to tracing it up.

This patch has been tested to provide out of the box support to btrfs
zstd compression with which GRUB has been installed to the partition.

[1] https://btrfs.wiki.kernel.org/index.php/Manpage/btrfs(5)#BOOTLOADER_SUP=
PORT

Signed-off-by: Michael Chang <mchang@suse.com>
---
 grub-core/fs/btrfs.c | 91 +++++++++++++++++++++++++++++++++++++-------
 include/grub/disk.h  |  2 +
 2 files changed, 80 insertions(+), 13 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index c908b460f..e58dcf242 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -2483,6 +2483,33 @@ grub_btrfs_label (grub_device_t device, char **label=
)
 }
=20
 #ifdef GRUB_UTIL
+
+struct embed_region {
+  unsigned int start;
+  unsigned int secs;
+};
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
+} btrfs_head =3D {
+  .available =3D {0, GRUB_DISK_KiB_TO_SECTORS (1024)}, /* The first 1MiB *=
/
+  .used =3D {
+    {0, 1},                                                        /* boot=
.S */
+    {GRUB_DISK_KiB_TO_SECTORS (64) - 1, 1},                        /* over=
flow guard */
+    {GRUB_DISK_KiB_TO_SECTORS (64), GRUB_DISK_KiB_TO_SECTORS (4)}, /* 4KiB=
 superblock */
+    {GRUB_DISK_KiB_TO_SECTORS (68), 1},                            /* over=
flow guard */
+    {GRUB_DISK_KiB_TO_SECTORS (1024) - 1, 1},                      /* over=
flow guard */
+    {0, 0}                                                         /* arra=
y terminator */
+  }
+};
+
 static grub_err_t
 grub_btrfs_embed (grub_device_t device __attribute__ ((unused)),
 		  unsigned int *nsectors,
@@ -2490,25 +2517,63 @@ grub_btrfs_embed (grub_device_t device __attribute_=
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
+  map =3D grub_calloc (btrfs_head.available.secs, sizeof (*map));
+  if (map =3D=3D NULL)
     return grub_errno;
-  for (i =3D 0; i < *nsectors; i++)
-    (*sectors)[i] =3D i + 1;
+
+  /*
+   * Populating the map array so that it can be used to index if a disk
+   * address is available to embed
+   * 0: available
+   * 1: unavailable
+   */
+  for (u =3D btrfs_head.used; u->secs; ++u)
+    {
+      unsigned int end =3D u->start + u->secs;
+
+      if (end > btrfs_head.available.secs)
+        end =3D btrfs_head.available.secs;
+      for (i =3D u->start; i < end; ++i)
+        map[i] =3D 1;
+    }
+
+  /* Adding up n until it matches total size of available embedding area *=
/
+  for (i =3D 0; i < btrfs_head.available.secs; ++i)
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
+  /*
+   * Populating the array so that it can used to index disk block address =
for
+   * an image file's offset to be embedded on disk. The unit is in sectors=
.
+   * i: The disk block address relative to btrfs_head.available.start
+   * j: The offset in image file
+   */
+  for (i =3D 0, j =3D 0; i < btrfs_head.available.secs && j < n; ++i)
+    if (map[i] =3D=3D 0)
+      map[j++] =3D btrfs_head.available.start + i;
+
+  *nsectors =3D n;
+  *sectors =3D map;
=20
   return GRUB_ERR_NONE;
 }
diff --git a/include/grub/disk.h b/include/grub/disk.h
index f95aca929..06210a704 100644
--- a/include/grub/disk.h
+++ b/include/grub/disk.h
@@ -182,6 +182,8 @@ typedef struct grub_disk_memberlist *grub_disk_memberli=
st_t;
 /* Return value of grub_disk_native_sectors() in case disk size is unknown=
. */
 #define GRUB_DISK_SIZE_UNKNOWN	 0xffffffffffffffffULL
=20
+#define GRUB_DISK_KiB_TO_SECTORS(x) ((x) << (10 - GRUB_DISK_SECTOR_BITS))
+
 /* Convert sector number from one sector size to another. */
 static inline grub_disk_addr_t
 grub_convert_sector (grub_disk_addr_t sector,
--=20
2.31.1


