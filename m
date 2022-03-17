Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUjrm-00046g-I6
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2022 02:44:10 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38506)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1nUjrk-00042S-Si
 for grub-devel@gnu.org; Thu, 17 Mar 2022 02:44:08 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:60672)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1nUjrh-0007ym-RV
 for grub-devel@gnu.org; Thu, 17 Mar 2022 02:44:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1647499444;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ryVYtKOLmXOLw932Ji0yD3FDufQiF5qo9Y9atr05TCM=;
 b=kyypOpK7YLuHOEdqdXiN/gyD8tQNxe+MVgMbwzkWogIY0z/X9j6jU2f/1SNLyrK6Z/H6jS
 Ce/oIgB/j5KzPcPjEnp1l5496qBV6MdUnjlSr9B5JD4Dp1h6+LmMekGiPjRzK1zy+wyJ+G
 Cradri89k587rlpgy3ML7fUETSc4QcY=
Received: from EUR02-HE1-obe.outbound.protection.outlook.com
 (mail-he1eur02lp2050.outbound.protection.outlook.com [104.47.5.50]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 de-mta-31-H9tzX75TOPmWuYs3Xg0sCw-2; Thu, 17 Mar 2022 07:44:03 +0100
X-MC-Unique: H9tzX75TOPmWuYs3Xg0sCw-2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=c1bKwpsa8x8q00a4imf4eBgpeT+Fn8Lgx2Po4uw0a5vrYpvhuFJcS4Ya79UykM1OkPLixPSw6hzOeyOq/1rZYtiF8tolz5ZNXjc7ZG0c4lUQdAAtCslG4JCewV7Ef8FikRbk2XUGU3ffUY5yKqctM/Wf9c0ioAwQ6+mVnUj0VwTCIiHLrppNrjxs+NNV4qSkIardzvdzhrgqbi0N8Ua959tQKdB9OofTlO9pwZBFB6lHPAAbrW1fyqtUy4nAWnMSR7Qk4cxgIzTgRC8DsBArkLOm5imY8DgatVM3Eslmuwu2h/iIgFM0o9zOkr4eNzSPT7uzoHXHl9vBMYHZg/PsoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qg7+0AKYaSkbsajDshpki9Vz9ZNiBUcfoXIxz87kY1g=;
 b=X+08KOi47Tg0SV9mCgKxMDPCr6yiXNINR/YckZJ4zrQwciymqLTznazNwAbeEB8PaV3knoXdjAogO2SO8Xy5S1/AJ1GByiwZqXRXsYa2sHwqXowQk14AbEfiDkZ7ISO7tWVNs1yvhzbPlWpJ0DTPaXAL1AtOlgOcip6gsaw+0fJdtgriCgXZDk4QC/LET0R/egReTpghXfAVPpVKRrQKr3ZOYg+zP4IV+Xk2JFHWqh/9Bh0gnQ03Rvg4lhUb2Vp91JO7G815wCGBGuHMGBuQ+w3AQwC19r31ZTLuQILimtN4sBY42wvXWkOXtG0WwSRKhvuyK5DjVG4wMdxbY7sR5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by AM6PR0402MB3606.eurprd04.prod.outlook.com (2603:10a6:209:8::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5061.28; Thu, 17 Mar
 2022 06:44:01 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::2d29:445:cc37:a97f]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::2d29:445:cc37:a97f%5]) with mapi id 15.20.5061.022; Thu, 17 Mar 2022
 06:44:01 +0000
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [PATCH 2/3] Fix -Werror=array-bounds array subscript 0 is outside
 array bounds
Date: Thu, 17 Mar 2022 14:43:41 +0800
Message-ID: <20220317064342.25671-3-mchang@suse.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20220317064342.25671-1-mchang@suse.com>
References: <20220317064342.25671-1-mchang@suse.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: HK2PR03CA0043.apcprd03.prod.outlook.com
 (2603:1096:202:17::13) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d0bd60c4-7ecf-4bc0-3c47-08da07e1855b
X-MS-TrafficTypeDiagnostic: AM6PR0402MB3606:EE_
X-Microsoft-Antispam-PRVS: <AM6PR0402MB3606615249675C686E306B70AB129@AM6PR0402MB3606.eurprd04.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: V18N/dEzGafA7TEQoJF0AF0Jtx/xOjPEu5NSMvWFs0wAQibDIPCRsIhCECm/rAfMfx+RnFWOXxss3IhNqsLaEwQKpqRZ6/+EinaQdOS7zmlKGqtTl2m+feOwjXs1AVHk3svol3XGBL4aEReXP5CX+wAj1PulC1rMWPO7ZrLFT3yalnJjirnBlQ3P5ydwmtrT/YUS+w86GwRsDPzRXAZEl518pR42aKRq26NpJmCm+nVuzWQydDublziHOlZkyOdytnVHd37ihnDjIOVa1YIXu/OJUL5rldH+HY8VON8jcUgWhiaCYOtOJ6sp5zZLNbquwMJ5xqVxPJKxq92rYfn2KOJy2TDqv1zCgQrJXX7RvUUt0h2r57D3VcTpXL6hkeT8yP8YHfF89g2PF21huma20YmJ/4b5wuqb8VS1SiHI71pQP23LiF7mFY2YPxNAtrgskbKe1rTL2vcoLBjmNYC0ZuPafizpaAFptdztscy2HCW/S5F7zvoWBpCsIcBYbUT268Qxs7KV4h1KclQVmJBjr8K3YMPgZ1PPV39HmUG4TKDcOj4UBP8GBRRgIr/qstzf3Zz7hmxlF91rx2g1inLUQZ2LKPz/5KSxhYHuM7cy96xaEGFSLgzDU6wiAzreyl9fAhSMv0ZkJ+q1Osa4frOw2nVS86diLVArRq+PPJUtHiqFU206gL+7sZgEmEt/SHoee+64+FxckXdyTmlZjpeRqOCkEFpY1cmET4hvp3l7zLhTV5g26iFvhPLQdjApked5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(6916009)(316002)(36756003)(508600001)(8936002)(966005)(30864003)(66476007)(6486002)(5660300002)(2906002)(66946007)(38100700002)(8676002)(66556008)(86362001)(2616005)(6666004)(1076003)(6512007)(6506007)(83380400001)(186003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iNk8LELUdOhU3S1SJO8BMcZXVwwmfeC1BzWWfIWtTIAzqP9JddntWbfSPncu?=
 =?us-ascii?Q?aLqFXLWYBuFBRa6aeC351f+b5vWHQHWqg9uH7RkFrHtgN9Lm/kccca07FySu?=
 =?us-ascii?Q?EywGeCSi8+/4l/9bKBLVhx0JNMqkWY9o9X+YjP1yRmbVtJI5HrWdbPr3EY99?=
 =?us-ascii?Q?Pn7W/NquxVt4LdvOijETnq8B7NlNLuJ9DXym49mrl7g3EeIOYG+odyMy3ab9?=
 =?us-ascii?Q?otfqk1PpnaEMnTS+G36bY1QVIPXrTAPPiSA20u40cJsL3BQTOjKRiVUGMw/P?=
 =?us-ascii?Q?62JfZSn3o8Xwku59ByrDuWTRIAc/mQdQUYEOJL95h0B0h8FgY8AgvmUsyCTt?=
 =?us-ascii?Q?fokO9ESKgMA4wYwBKk3Jtx3ePD3wvFY3KXU6yqK2RGHKvZ6xoK5JOP1leK7/?=
 =?us-ascii?Q?fV/rMDQMdchUjQI6TgDBziQCqzWOQvu21Vd80N+B5SvA+D5KvHjuWKD4MT1a?=
 =?us-ascii?Q?gDwIu/mrHUi8xQDCIfroqVi0r9qLVeT89Ps6V2Rnb/uHtiuIZAwvMmvYXhUv?=
 =?us-ascii?Q?tlSveZiyVY8svQJko49viO3iSOENPK9Yp1FlL6scwUZ57uWWghAPr4ZUdFZP?=
 =?us-ascii?Q?8ks9vmN+YPFvxxliLK82zN4cd6Gs4EUjohBo17msTf2crnz5Z/eSbOHmP4n4?=
 =?us-ascii?Q?vrpmxvCB6NEVyZQtKqu2G4re7CugMo+zXBJbHIjkBu4u3y3OI8k0SLOEBfcN?=
 =?us-ascii?Q?yfvxPLhaL344OO1zFHhaV4D13EMsZSoLbQzCHhMCAp76CT0dRrn2kR+uyV9K?=
 =?us-ascii?Q?U7XdGTgvTJME5X7Jgracat3I+W8MUwwsSyFvtlX3Z2650hu7XUzK1l2WXDDn?=
 =?us-ascii?Q?QCPwkGVoSqNleJyE34rIZm7jHLXmFGBIBhGzYbies+ysvlMcfiHUWUPOohqv?=
 =?us-ascii?Q?H4bxTxNAV4euyXxugsBxLEbD5K194Nijrf8QBsNb/5HdM5fiMB613okMnFDX?=
 =?us-ascii?Q?S0fKoIwQBM+9qC/Yxm24u67liWX/tYlb3LfvIQM0X9a1PlU3BL8F4HNUwhll?=
 =?us-ascii?Q?SPUkCIhKHQ3VUlmIwPRUOzQCEKf0WLuWJY/v2VNn40PpwtR4hBJHmVAsgEaw?=
 =?us-ascii?Q?u+kYg6fDclJ5wQ+jJNstw0CBOljvIYzg+vlb4EZ97sbgt3SKWvZSMiWtJxnx?=
 =?us-ascii?Q?/Dc7mLEUoTfeSipX0eY+4uydC88E6vd6xvLU00kuyfLdUfR6eoNNJ32MWLoe?=
 =?us-ascii?Q?PTRRN5UGxOH0Rhxg3rHdSwTJPDPwsThWcUQHq0fMo+7p3MJ8cBo+2QJZqcaP?=
 =?us-ascii?Q?I8LVD5rQ9EJCqfbywc9N1xswgCG64qUowE/NCK2almFNd06ghAlmhAL2QuOb?=
 =?us-ascii?Q?IoNBkX02QiE3J9Kt4Y+2BLaJJN+SaiOXE6He/m9ow9I/pAP13i8/iro5n4hO?=
 =?us-ascii?Q?2vOZ3uGhVX1RylJwKk5k+44k/u8Ld7mf5yTLTmxMKEeGD8U5OfERhUf6IGgN?=
 =?us-ascii?Q?xuA2Ux7iwz1xCuSEknyITq8J1gWXa1DsFX5n3JaSlxy3of1Ks8wOvBVUyvoM?=
 =?us-ascii?Q?0U16PWJtTvX7O26OV90IkEtWAGr1CfvFdAIo?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0bd60c4-7ecf-4bc0-3c47-08da07e1855b
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Mar 2022 06:44:01.5855 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZsOm3nuqpZ48J6HwHBuWHMIGH/t8pt5F4BgUuKrfbeC3RCzehIRFD3flSJVX7X7s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR0402MB3606
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 17 Mar 2022 06:44:09 -0000

The grub is failing to build with gcc-12 in many places like this:

In function 'init_cbfsdisk',
    inlined from 'grub_mod_init' at ../../grub-core/fs/cbfs.c:391:3:
../../grub-core/fs/cbfs.c:345:7: error: array subscript 0 is outside array =
bounds of 'grub_uint32_t[0]' {aka 'unsigned int[]'} [-Werror=3Darray-bounds=
]
  345 |   ptr =3D *(grub_uint32_t *) 0xfffffffc;
      |   ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

This is caused by gcc regression in 11/12 [1]. In a nut shell, the
warning is about detected invalid accesses at non-zero offsets to null
pointers. Since hardwired constant address is treated as NULL plus an
offset in the same underlying code, the warning is therefore triggered.

Instead of inserting #pragma all over the places where literal pointers
are accessed to avoid diagnosing array-bounds, we can try to borrow the
idea from linux kernel that the absolute_pointer macro [2][3] is used to
disconnect a pointer using literal address from it's original object,
hence gcc won't be able to make assumptions on the boundary while doing
pointer arithmetic. With that we can greatly reduce the code we have to
cover up by making initial literal pointer assignment to use the new
wrapper but not having to track everywhere literal pointers are
accessed. This also makes code looks cleaner.

[1]
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D99578
[2]
https://elixir.bootlin.com/linux/v5.16.14/source/include/linux/compiler.h#L=
180
[3]
https://elixir.bootlin.com/linux/v5.16.14/source/include/linux/compiler-gcc=
.h#L31

Signed-off-by: Michael Chang <mchang@suse.com>
---
 grub-core/bus/cs5536.c                |  4 ++--
 grub-core/commands/acpi.c             |  4 ++--
 grub-core/commands/efi/loadbios.c     |  9 +++++----
 grub-core/commands/i386/pc/drivemap.c |  9 ++++++---
 grub-core/commands/i386/pc/sendkey.c  | 12 ++++++------
 grub-core/disk/i386/pc/biosdisk.c     |  4 ++--
 grub-core/fs/cbfs.c                   |  2 +-
 grub-core/kern/i386/pc/acpi.c         |  4 ++--
 grub-core/kern/i386/pc/mmap.c         |  2 +-
 grub-core/loader/i386/multiboot_mbi.c |  2 +-
 grub-core/loader/multiboot_mbi2.c     |  4 ++--
 grub-core/mmap/i386/pc/mmap.c         | 26 +++++++++++++-------------
 grub-core/net/drivers/i386/pc/pxe.c   | 12 ++++++------
 grub-core/term/i386/pc/console.c      |  5 ++---
 grub-core/term/i386/pc/vga_text.c     |  6 +++---
 grub-core/term/ns8250.c               |  7 ++++++-
 grub-core/video/i386/pc/vbe.c         |  6 +++---
 include/grub/compiler.h               | 11 +++++++++++
 18 files changed, 74 insertions(+), 55 deletions(-)

diff --git a/grub-core/bus/cs5536.c b/grub-core/bus/cs5536.c
index 8c90ed598d..1e51f62606 100644
--- a/grub-core/bus/cs5536.c
+++ b/grub-core/bus/cs5536.c
@@ -331,8 +331,8 @@ grub_cs5536_init_geode (grub_pci_device_t dev)
=20
   {
     volatile grub_uint32_t *oc;
-    oc =3D grub_pci_device_map_range (dev, 0x05022000,
-				    GRUB_CS5536_USB_OPTION_REGS_SIZE);
+    oc =3D grub_absolute_pointer (grub_pci_device_map_range (dev, 0x050220=
00,
+				    GRUB_CS5536_USB_OPTION_REGS_SIZE));
=20
     oc[GRUB_CS5536_USB_OPTION_REG_UOCMUX] =3D
       (oc[GRUB_CS5536_USB_OPTION_REG_UOCMUX]
diff --git a/grub-core/commands/acpi.c b/grub-core/commands/acpi.c
index 1215f2a62e..4721730b39 100644
--- a/grub-core/commands/acpi.c
+++ b/grub-core/commands/acpi.c
@@ -168,7 +168,7 @@ grub_acpi_create_ebda (void)
   struct grub_acpi_rsdp_v10 *v1;
   struct grub_acpi_rsdp_v20 *v2;
=20
-  ebda =3D (grub_uint8_t *) (grub_addr_t) ((*((grub_uint16_t *)0x40e)) << =
4);
+  ebda =3D (grub_uint8_t *) (grub_addr_t) ((*((grub_uint16_t *)grub_absolu=
te_pointer(0x40e))) << 4);
   grub_dprintf ("acpi", "EBDA @%p\n", ebda);
   if (ebda)
     ebda_kb_len =3D *(grub_uint16_t *) ebda;
@@ -298,7 +298,7 @@ grub_acpi_create_ebda (void)
       *target =3D 0;
=20
   grub_dprintf ("acpi", "Switching EBDA\n");
-  (*((grub_uint16_t *) 0x40e)) =3D ((grub_addr_t) targetebda) >> 4;
+  (*((grub_uint16_t *) grub_absolute_pointer(0x40e))) =3D ((grub_addr_t) t=
argetebda) >> 4;
   grub_dprintf ("acpi", "EBDA switched\n");
=20
   return GRUB_ERR_NONE;
diff --git a/grub-core/commands/efi/loadbios.c b/grub-core/commands/efi/loa=
dbios.c
index 5c7725f8bd..574e410466 100644
--- a/grub-core/commands/efi/loadbios.c
+++ b/grub-core/commands/efi/loadbios.c
@@ -46,7 +46,7 @@ enable_rom_area (void)
   grub_uint32_t *rom_ptr;
   grub_pci_device_t dev =3D { .bus =3D 0, .device =3D 0, .function =3D 0};
=20
-  rom_ptr =3D (grub_uint32_t *) VBIOS_ADDR;
+  rom_ptr =3D grub_absolute_pointer (VBIOS_ADDR);
   if (*rom_ptr !=3D BLANK_MEM)
     {
       grub_puts_ (N_("ROM image is present."));
@@ -96,8 +96,8 @@ fake_bios_data (int use_rom)
   void *acpi, *smbios;
   grub_uint16_t *ebda_seg_ptr, *low_mem_ptr;
=20
-  ebda_seg_ptr =3D (grub_uint16_t *) EBDA_SEG_ADDR;
-  low_mem_ptr =3D (grub_uint16_t *) LOW_MEM_ADDR;
+  ebda_seg_ptr =3D grub_absolute_pointer (EBDA_SEG_ADDR);
+  low_mem_ptr =3D grub_absolute_pointer (LOW_MEM_ADDR);
   if ((*ebda_seg_ptr) || (*low_mem_ptr))
     return;
=20
@@ -132,7 +132,8 @@ fake_bios_data (int use_rom)
   *ebda_seg_ptr =3D FAKE_EBDA_SEG;
   *low_mem_ptr =3D (FAKE_EBDA_SEG >> 6);
=20
-  *((grub_uint16_t *) (FAKE_EBDA_SEG << 4)) =3D 640 - *low_mem_ptr;
+  /* *((grub_uint16_t *) (FAKE_EBDA_SEG << 4)) =3D 640 - *low_mem_ptr; */
+  *((grub_uint16_t *) (grub_absolute_pointer (FAKE_EBDA_SEG << 4))) =3D 64=
0 - *low_mem_ptr;
=20
   if (acpi)
     grub_memcpy ((char *) ((FAKE_EBDA_SEG << 4) + 16), acpi, 1024 - 16);
diff --git a/grub-core/commands/i386/pc/drivemap.c b/grub-core/commands/i38=
6/pc/drivemap.c
index 3fb22dc460..5e13f82eb5 100644
--- a/grub-core/commands/i386/pc/drivemap.c
+++ b/grub-core/commands/i386/pc/drivemap.c
@@ -31,9 +31,6 @@
=20
 GRUB_MOD_LICENSE ("GPLv3+");
=20
-/* Real mode IVT slot (seg:off far pointer) for interrupt 0x13.  */
-static grub_uint32_t *const int13slot =3D (grub_uint32_t *) (4 * 0x13);
-
 /* Remember to update enum opt_idxs accordingly.  */
 static const struct grub_arg_option options[] =3D {
   /* TRANSLATORS: In this file "mapping" refers to a change GRUB makes so =
if
@@ -280,6 +277,9 @@ install_int13_handler (int noret __attribute__ ((unused=
)))
   grub_uint8_t *handler_base =3D 0;
   /* Address of the map within the deployed bundle.  */
   int13map_node_t *handler_map;
+  /* Real mode IVT slot (seg:off far pointer) for interrupt 0x13.  */
+  grub_uint32_t *int13slot =3D (grub_uint32_t *) grub_absolute_pointer (4 =
* 0x13);
+
=20
   int i;
   int entries =3D 0;
@@ -354,6 +354,9 @@ install_int13_handler (int noret __attribute__ ((unused=
)))
 static grub_err_t
 uninstall_int13_handler (void)
 {
+  /* Real mode IVT slot (seg:off far pointer) for interrupt 0x13.  */
+  grub_uint32_t *int13slot =3D (grub_uint32_t *) grub_absolute_pointer (4 =
* 0x13);
+
   if (! grub_drivemap_oldhandler)
     return GRUB_ERR_NONE;
=20
diff --git a/grub-core/commands/i386/pc/sendkey.c b/grub-core/commands/i386=
/pc/sendkey.c
index 184befabfb..282bb5d428 100644
--- a/grub-core/commands/i386/pc/sendkey.c
+++ b/grub-core/commands/i386/pc/sendkey.c
@@ -216,12 +216,12 @@ static grub_err_t
 grub_sendkey_postboot (void)
 {
   /* For convention: pointer to flags.  */
-  grub_uint32_t *flags =3D (grub_uint32_t *) 0x417;
+  grub_uint32_t *flags =3D grub_absolute_pointer (0x417);
=20
   *flags =3D oldflags;
=20
-  *((volatile char *) 0x41a) =3D 0x1e;
-  *((volatile char *) 0x41c) =3D 0x1e;
+  *((volatile char *) grub_absolute_pointer (0x41a)) =3D 0x1e;
+  *((volatile char *) grub_absolute_pointer (0x41c)) =3D 0x1e;
=20
   return GRUB_ERR_NONE;
 }
@@ -231,13 +231,13 @@ static grub_err_t
 grub_sendkey_preboot (int noret __attribute__ ((unused)))
 {
   /* For convention: pointer to flags.  */
-  grub_uint32_t *flags =3D (grub_uint32_t *) 0x417;
+  grub_uint32_t *flags =3D grub_absolute_pointer (0x417);
=20
   oldflags =3D *flags;
=20
   /* Set the sendkey.  */
-  *((volatile char *) 0x41a) =3D 0x1e;
-  *((volatile char *) 0x41c) =3D keylen + 0x1e;
+  *((volatile char *) grub_absolute_pointer (0x41a)) =3D 0x1e;
+  *((volatile char *) grub_absolute_pointer (0x41c)) =3D keylen + 0x1e;
   grub_memcpy ((char *) 0x41e, sendkey, 0x20);
=20
   /* Transform "any ctrl" to "right ctrl" flag.  */
diff --git a/grub-core/disk/i386/pc/biosdisk.c b/grub-core/disk/i386/pc/bio=
sdisk.c
index 81fd4e832c..49e4e8a14f 100644
--- a/grub-core/disk/i386/pc/biosdisk.c
+++ b/grub-core/disk/i386/pc/biosdisk.c
@@ -367,7 +367,7 @@ grub_biosdisk_open (const char *name, grub_disk_t disk)
       if (version)
 	{
 	  struct grub_biosdisk_drp *drp
-	    =3D (struct grub_biosdisk_drp *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+	    =3D (struct grub_biosdisk_drp *) grub_absolute_pointer (GRUB_MEMORY_M=
ACHINE_SCRATCH_ADDR);
=20
 	  /* Clear out the DRP.  */
 	  grub_memset (drp, 0, sizeof (*drp));
@@ -654,7 +654,7 @@ grub_disk_biosdisk_fini (void)
 GRUB_MOD_INIT(biosdisk)
 {
   struct grub_biosdisk_cdrp *cdrp
-    =3D (struct grub_biosdisk_cdrp *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+    =3D (struct grub_biosdisk_cdrp *) grub_absolute_pointer (GRUB_MEMORY_M=
ACHINE_SCRATCH_ADDR);
   grub_uint8_t boot_drive;
=20
   if (grub_disk_firmware_is_tainted)
diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
index 581215ef18..8ab7106afb 100644
--- a/grub-core/fs/cbfs.c
+++ b/grub-core/fs/cbfs.c
@@ -342,7 +342,7 @@ init_cbfsdisk (void)
   grub_uint32_t ptr;
   struct cbfs_header *head;
=20
-  ptr =3D *(grub_uint32_t *) 0xfffffffc;
+  ptr =3D *((grub_uint32_t *) grub_absolute_pointer (0xfffffffc));
   head =3D (struct cbfs_header *) (grub_addr_t) ptr;
   grub_dprintf ("cbfs", "head=3D%p\n", head);
=20
diff --git a/grub-core/kern/i386/pc/acpi.c b/grub-core/kern/i386/pc/acpi.c
index 297f5d05f3..0a69eba7b5 100644
--- a/grub-core/kern/i386/pc/acpi.c
+++ b/grub-core/kern/i386/pc/acpi.c
@@ -27,7 +27,7 @@ grub_machine_acpi_get_rsdpv1 (void)
   grub_uint8_t *ebda, *ptr;
=20
   grub_dprintf ("acpi", "Looking for RSDP. Scanning EBDA\n");
-  ebda =3D (grub_uint8_t *) ((* ((grub_uint16_t *) 0x40e)) << 4);
+  ebda =3D (grub_uint8_t *) ((* ((grub_uint16_t *) grub_absolute_pointer (=
0x40e))) << 4);
   ebda_len =3D * (grub_uint16_t *) ebda;
   if (! ebda_len) /* FIXME do we really need this check? */
     goto scan_bios;
@@ -55,7 +55,7 @@ grub_machine_acpi_get_rsdpv2 (void)
   grub_uint8_t *ebda, *ptr;
=20
   grub_dprintf ("acpi", "Looking for RSDP. Scanning EBDA\n");
-  ebda =3D (grub_uint8_t *) ((* ((grub_uint16_t *) 0x40e)) << 4);
+  ebda =3D (grub_uint8_t *) ((* ((grub_uint16_t *) grub_absolute_pointer (=
0x40e))) << 4);
   ebda_len =3D * (grub_uint16_t *) ebda;
   if (! ebda_len) /* FIXME do we really need this check? */
     goto scan_bios;
diff --git a/grub-core/kern/i386/pc/mmap.c b/grub-core/kern/i386/pc/mmap.c
index ef2faa2ab6..53fcf45af6 100644
--- a/grub-core/kern/i386/pc/mmap.c
+++ b/grub-core/kern/i386/pc/mmap.c
@@ -143,7 +143,7 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook, voi=
d *hook_data)
 {
   grub_uint32_t cont =3D 0;
   struct grub_machine_mmap_entry *entry
-    =3D (struct grub_machine_mmap_entry *) GRUB_MEMORY_MACHINE_SCRATCH_ADD=
R;
+    =3D (struct grub_machine_mmap_entry *) grub_absolute_pointer (GRUB_MEM=
ORY_MACHINE_SCRATCH_ADDR);
   int e820_works =3D 0;
=20
   while (1)
diff --git a/grub-core/loader/i386/multiboot_mbi.c b/grub-core/loader/i386/=
multiboot_mbi.c
index ff1a846af9..11a6e224ff 100644
--- a/grub-core/loader/i386/multiboot_mbi.c
+++ b/grub-core/loader/i386/multiboot_mbi.c
@@ -293,7 +293,7 @@ fill_vbe_info (struct multiboot_info *mbi, grub_uint8_t=
 *ptrorig,
   struct grub_vbe_mode_info_block *mode_info;
 #if GRUB_MACHINE_HAS_VBE
   grub_vbe_status_t status;
-  void *scratch =3D (void *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+  void *scratch =3D grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADD=
R);
=20
   status =3D grub_vbe_bios_get_controller_info (scratch);
   if (status !=3D GRUB_VBE_STATUS_OK)
diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader/multiboot=
_mbi2.c
index 6d680d6715..00a48413c0 100644
--- a/grub-core/loader/multiboot_mbi2.c
+++ b/grub-core/loader/multiboot_mbi2.c
@@ -504,7 +504,7 @@ static void
 fill_vbe_tag (struct multiboot_tag_vbe *tag)
 {
   grub_vbe_status_t status;
-  void *scratch =3D (void *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+  void *scratch =3D grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADD=
R);
=20
   tag->type =3D MULTIBOOT_TAG_TYPE_VBE;
   tag->size =3D 0;
@@ -577,7 +577,7 @@ retrieve_video_parameters (grub_properly_aligned_t **pt=
rorig)
 #if defined (GRUB_MACHINE_PCBIOS)
       {
 	grub_vbe_status_t status;
-	void *scratch =3D (void *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+	void *scratch =3D grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADDR=
);
 	status =3D grub_vbe_bios_get_mode (scratch);
 	vbe_mode =3D *(grub_uint32_t *) scratch;
 	if (status !=3D GRUB_VBE_STATUS_OK)
diff --git a/grub-core/mmap/i386/pc/mmap.c b/grub-core/mmap/i386/pc/mmap.c
index 6ab4f67309..b9c5b0a002 100644
--- a/grub-core/mmap/i386/pc/mmap.c
+++ b/grub-core/mmap/i386/pc/mmap.c
@@ -80,13 +80,13 @@ preboot (int noreturn __attribute__ ((unused)))
     =3D min (grub_mmap_get_post64 (), 0xfc000000ULL) >> 16;
=20
   /* Correct BDA. */
-  *((grub_uint16_t *) 0x413) =3D grub_mmap_get_lower () >> 10;
+  *((grub_uint16_t *) grub_absolute_pointer (0x413)) =3D grub_mmap_get_low=
er () >> 10;
=20
   /* Save old interrupt handlers. */
-  grub_machine_mmaphook_int12offset =3D *((grub_uint16_t *) 0x48);
-  grub_machine_mmaphook_int12segment =3D *((grub_uint16_t *) 0x4a);
-  grub_machine_mmaphook_int15offset =3D *((grub_uint16_t *) 0x54);
-  grub_machine_mmaphook_int15segment =3D *((grub_uint16_t *) 0x56);
+  grub_machine_mmaphook_int12offset =3D *((grub_uint16_t *) grub_absolute_=
pointer (0x48));
+  grub_machine_mmaphook_int12segment =3D *((grub_uint16_t *) grub_absolute=
_pointer (0x4a));
+  grub_machine_mmaphook_int15offset =3D *((grub_uint16_t *) grub_absolute_=
pointer (0x54));
+  grub_machine_mmaphook_int15segment =3D *((grub_uint16_t *) grub_absolute=
_pointer (0x56));
=20
   grub_dprintf ("mmap", "hooktarget =3D %p\n", hooktarget);
=20
@@ -94,11 +94,11 @@ preboot (int noreturn __attribute__ ((unused)))
   grub_memcpy (hooktarget, &grub_machine_mmaphook_start,
 	       &grub_machine_mmaphook_end - &grub_machine_mmaphook_start);
=20
-  *((grub_uint16_t *) 0x4a) =3D ((grub_addr_t) hooktarget) >> 4;
-  *((grub_uint16_t *) 0x56) =3D ((grub_addr_t) hooktarget) >> 4;
-  *((grub_uint16_t *) 0x48) =3D &grub_machine_mmaphook_int12
+  *((grub_uint16_t *) grub_absolute_pointer (0x4a)) =3D ((grub_addr_t) hoo=
ktarget) >> 4;
+  *((grub_uint16_t *) grub_absolute_pointer (0x56)) =3D ((grub_addr_t) hoo=
ktarget) >> 4;
+  *((grub_uint16_t *) grub_absolute_pointer (0x48)) =3D &grub_machine_mmap=
hook_int12
     - &grub_machine_mmaphook_start;
-  *((grub_uint16_t *) 0x54) =3D &grub_machine_mmaphook_int15
+  *((grub_uint16_t *) grub_absolute_pointer (0x54)) =3D &grub_machine_mmap=
hook_int15
     - &grub_machine_mmaphook_start;
=20
   return GRUB_ERR_NONE;
@@ -108,10 +108,10 @@ static grub_err_t
 preboot_rest (void)
 {
   /* Restore old interrupt handlers. */
-  *((grub_uint16_t *) 0x48) =3D grub_machine_mmaphook_int12offset;
-  *((grub_uint16_t *) 0x4a) =3D grub_machine_mmaphook_int12segment;
-  *((grub_uint16_t *) 0x54) =3D grub_machine_mmaphook_int15offset;
-  *((grub_uint16_t *) 0x56) =3D grub_machine_mmaphook_int15segment;
+  *((grub_uint16_t *) grub_absolute_pointer (0x48)) =3D grub_machine_mmaph=
ook_int12offset;
+  *((grub_uint16_t *) grub_absolute_pointer (0x4a)) =3D grub_machine_mmaph=
ook_int12segment;
+  *((grub_uint16_t *) grub_absolute_pointer (0x54)) =3D grub_machine_mmaph=
ook_int15offset;
+  *((grub_uint16_t *) grub_absolute_pointer (0x56)) =3D grub_machine_mmaph=
ook_int15segment;
=20
   return GRUB_ERR_NONE;
 }
diff --git a/grub-core/net/drivers/i386/pc/pxe.c b/grub-core/net/drivers/i3=
86/pc/pxe.c
index 997010cf15..db17186ee7 100644
--- a/grub-core/net/drivers/i386/pc/pxe.c
+++ b/grub-core/net/drivers/i386/pc/pxe.c
@@ -174,7 +174,7 @@ grub_pxe_recv (struct grub_net_card *dev __attribute__ =
((unused)))
   grub_uint8_t *ptr, *end;
   struct grub_net_buff *buf;
=20
-  isr =3D (void *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+  isr =3D (void *) grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADDR=
);
=20
   if (!in_progress)
     {
@@ -256,11 +256,11 @@ grub_pxe_send (struct grub_net_card *dev __attribute_=
_ ((unused)),
   struct grub_pxe_undi_tbd *tbd;
   char *buf;
=20
-  trans =3D (void *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+  trans =3D (void *) grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_AD=
DR);
   grub_memset (trans, 0, sizeof (*trans));
-  tbd =3D (void *) (GRUB_MEMORY_MACHINE_SCRATCH_ADDR + 128);
+  tbd =3D (void *) grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADDR=
 + 128);
   grub_memset (tbd, 0, sizeof (*tbd));
-  buf =3D (void *) (GRUB_MEMORY_MACHINE_SCRATCH_ADDR + 256);
+  buf =3D (void *) grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADDR=
 + 256);
   grub_memcpy (buf, pack->data, pack->tail - pack->data);
=20
   trans->tbd =3D SEGOFS ((grub_addr_t) tbd);
@@ -287,7 +287,7 @@ static grub_err_t
 grub_pxe_open (struct grub_net_card *dev __attribute__ ((unused)))
 {
   struct grub_pxe_undi_open *ou;
-  ou =3D (void *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+  ou =3D (void *) grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADDR)=
;
   grub_memset (ou, 0, sizeof (*ou));
   ou->pkt_filter =3D 4;
   grub_pxe_call (GRUB_PXENV_UNDI_OPEN, ou, pxe_rm_entry);
@@ -382,7 +382,7 @@ GRUB_MOD_INIT(pxe)
   if (! pxenv)
     return;
=20
-  ui =3D (void *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR;
+  ui =3D (void *) grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADDR)=
;
   grub_memset (ui, 0, sizeof (*ui));
   grub_pxe_call (GRUB_PXENV_UNDI_GET_INFORMATION, ui, pxe_rm_entry);
=20
diff --git a/grub-core/term/i386/pc/console.c b/grub-core/term/i386/pc/cons=
ole.c
index d44937c305..9403390f1f 100644
--- a/grub-core/term/i386/pc/console.c
+++ b/grub-core/term/i386/pc/console.c
@@ -238,12 +238,11 @@ grub_console_getkey (struct grub_term_input *term __a=
ttribute__ ((unused)))
   return (regs.eax & 0xff) + (('a' - 1) | GRUB_TERM_CTRL);
 }
=20
-static const struct grub_machine_bios_data_area *bios_data_area =3D
-  (struct grub_machine_bios_data_area *) GRUB_MEMORY_MACHINE_BIOS_DATA_ARE=
A_ADDR;
-
 static int
 grub_console_getkeystatus (struct grub_term_input *term __attribute__ ((un=
used)))
 {
+  const struct grub_machine_bios_data_area *bios_data_area =3D
+  (struct grub_machine_bios_data_area *) grub_absolute_pointer (GRUB_MEMOR=
Y_MACHINE_BIOS_DATA_AREA_ADDR);
   /* conveniently GRUB keystatus is modelled after BIOS one.  */
   return bios_data_area->keyboard_flag_lower & ~0x80;
 }
diff --git a/grub-core/term/i386/pc/vga_text.c b/grub-core/term/i386/pc/vga=
_text.c
index 88fecc5ea5..669d06fad7 100644
--- a/grub-core/term/i386/pc/vga_text.c
+++ b/grub-core/term/i386/pc/vga_text.c
@@ -45,15 +45,15 @@ GRUB_MOD_LICENSE ("GPLv3+");
 static struct grub_term_coordinate grub_curr_pos;
=20
 #ifdef __mips__
-#define VGA_TEXT_SCREEN		((grub_uint16_t *) 0xb00b8000)
+#define VGA_TEXT_SCREEN		((grub_uint16_t *) grub_absolute_pointer (0xb00b8=
000))
 #define cr_read grub_vga_cr_read
 #define cr_write grub_vga_cr_write
 #elif defined (MODE_MDA)
-#define VGA_TEXT_SCREEN		((grub_uint16_t *) 0xb0000)
+#define VGA_TEXT_SCREEN		((grub_uint16_t *) grub_absolute_pointer (0xb0000=
))
 #define cr_read grub_vga_cr_bw_read
 #define cr_write grub_vga_cr_bw_write
 #else
-#define VGA_TEXT_SCREEN		((grub_uint16_t *) 0xb8000)
+#define VGA_TEXT_SCREEN		((grub_uint16_t *) grub_absolute_pointer (0xb8000=
))
 #define cr_read grub_vga_cr_read
 #define cr_write grub_vga_cr_write
 #endif
diff --git a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c
index 59801839bd..83b25990c2 100644
--- a/grub-core/term/ns8250.c
+++ b/grub-core/term/ns8250.c
@@ -28,7 +28,6 @@
=20
 #ifdef GRUB_MACHINE_PCBIOS
 #include <grub/machine/memory.h>
-static const unsigned short *serial_hw_io_addr =3D (const unsigned short *=
) GRUB_MEMORY_MACHINE_BIOS_DATA_AREA_ADDR;
 #define GRUB_SERIAL_PORT_NUM 4
 #else
 #include <grub/machine/serial.h>
@@ -237,6 +236,9 @@ static struct grub_serial_port com_ports[GRUB_SERIAL_PO=
RT_NUM];
 void
 grub_ns8250_init (void)
 {
+#ifdef GRUB_MACHINE_PCBIOS
+  const unsigned short *serial_hw_io_addr =3D (const unsigned short *) gru=
b_absolute_pointer (GRUB_MEMORY_MACHINE_BIOS_DATA_AREA_ADDR);
+#endif
   unsigned i;
   for (i =3D 0; i < GRUB_SERIAL_PORT_NUM; i++)
     if (serial_hw_io_addr[i])
@@ -272,6 +274,9 @@ grub_ns8250_init (void)
 grub_port_t
 grub_ns8250_hw_get_port (const unsigned int unit)
 {
+#ifdef GRUB_MACHINE_PCBIOS
+  const unsigned short *serial_hw_io_addr =3D (const unsigned short *) gru=
b_absolute_pointer (GRUB_MEMORY_MACHINE_BIOS_DATA_AREA_ADDR);
+#endif
   if (unit < GRUB_SERIAL_PORT_NUM
       && !(dead_ports & (1 << unit)))
     return serial_hw_io_addr[unit];
diff --git a/grub-core/video/i386/pc/vbe.c b/grub-core/video/i386/pc/vbe.c
index 0e65b5206c..a0bb9af098 100644
--- a/grub-core/video/i386/pc/vbe.c
+++ b/grub-core/video/i386/pc/vbe.c
@@ -514,7 +514,7 @@ grub_vbe_probe (struct grub_vbe_info_block *info_block)
=20
       /* Use low memory scratch area as temporary storage
          for VESA BIOS call.  */
-      vbe_ib =3D (struct grub_vbe_info_block *) GRUB_MEMORY_MACHINE_SCRATC=
H_ADDR;
+      vbe_ib =3D (struct grub_vbe_info_block *) grub_absolute_pointer (GRU=
B_MEMORY_MACHINE_SCRATCH_ADDR);
=20
       /* Prepare info block.  */
       grub_memset (vbe_ib, 0, sizeof (*vbe_ib));
@@ -574,7 +574,7 @@ grub_vbe_get_preferred_mode (unsigned int *width, unsig=
ned int *height)
=20
   /* Use low memory scratch area as temporary storage for VESA BIOS calls.=
  */
   flat_panel_info =3D (struct grub_vbe_flat_panel_info *)
-    (GRUB_MEMORY_MACHINE_SCRATCH_ADDR + sizeof (struct grub_video_edid_inf=
o));
+    grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADDR + sizeof (stru=
ct grub_video_edid_info));
=20
   if (controller_info.version >=3D 0x200
       && (grub_vbe_bios_get_ddc_capabilities (&ddc_level) & 0xff)
@@ -676,7 +676,7 @@ grub_vbe_set_video_mode (grub_uint32_t vbe_mode,
 	  =3D=3D GRUB_VBE_MEMORY_MODEL_PACKED_PIXEL)
 	{
 	  struct grub_vbe_palette_data *palette
-	    =3D (struct grub_vbe_palette_data *) GRUB_MEMORY_MACHINE_SCRATCH_ADDR=
;
+	    =3D (struct grub_vbe_palette_data *) grub_absolute_pointer (GRUB_MEMO=
RY_MACHINE_SCRATCH_ADDR);
 	  unsigned i;
=20
 	  /* Make sure that the BIOS can reach the palette.  */
diff --git a/include/grub/compiler.h b/include/grub/compiler.h
index 8f3be3ae70..e159f0e292 100644
--- a/include/grub/compiler.h
+++ b/include/grub/compiler.h
@@ -56,4 +56,15 @@
 #  define CLANG_PREREQ(maj,min) 0
 #endif
=20
+#if defined(__GNUC__)
+#  define grub_absolute_pointer(val)					\
+({									\
+	unsigned long __ptr;						\
+	__asm__ ("" : "=3Dr"(__ptr) : "0"((void *)(val)));		\
+	(void *) (__ptr);						\
+})
+#else
+#  define grub_absolute_pointer(val) ((void *)(val))
+#endif
+
 #endif /* ! GRUB_COMPILER_HEADER */
--=20
2.34.1


