Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nYjNV-0001Wa-Sa
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2022 03:01:25 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33716)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1nYjNQ-0001Sx-8r
 for grub-devel@gnu.org; Mon, 28 Mar 2022 03:01:20 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:59119)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1nYjNM-0003YG-Oy
 for grub-devel@gnu.org; Mon, 28 Mar 2022 03:01:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1648450875;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=D2Cel2KI0qwNt4zuSg4h7i7BKIiBf/CUtI2iFCMurRw=;
 b=F/Wnwf/W1zx8OmWFvC0Si8J2lbFDA1P5rARLlOM6EHOsKWu7bWmHHry9o+Sub69C2R1CdC
 mOPDtI2Bk1VncejXH3GOkUnSYxJwvYYr9538zPkLOmZZ77/XewnTJf0rUIeP8+uHBpG+Rr
 3L4zokwjyKHSgLoYJKdXq0A0nge9qas=
Received: from EUR05-VI1-obe.outbound.protection.outlook.com
 (mail-vi1eur05lp2168.outbound.protection.outlook.com [104.47.17.168]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 de-mta-25-CUFc7MSvPqG4mo_YwiQanA-1; Mon, 28 Mar 2022 09:01:13 +0200
X-MC-Unique: CUFc7MSvPqG4mo_YwiQanA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dp3NVY7xEbBMIyKAn0IuuzipPeOU7GO4whnx7k6PFGBgonQqBm/skc2CP6NZcSd+UdOm2Qf0nmsyJ4ULUoufylp3InxTvR8pvDLZfnh/oCnd8BMdvrkbOOH/PVFdW3GvQ74ue2TRcQs4xqIZuSyKDdo+gVHa2SHNwIcBu06miBD1ofIZmo1kUpVuJoemdH8ivL2GMyOXDTq7dZ43BRgIcJYkHasCvmjlC8Tt/iclIxBcxrjwOUZv17Vx7mQ7BT7fctlNnX2i8RrIxxBpAXZ0ZuY9m1PqSlRGC+ur/EVly8B6bMwz36+xihIEZ18zu3fxd81bm4b0VI84e850DuOSnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qJsGMnlXCAnfBQ9P4DK5q4WvY/uGMPszlcwDgn+myQs=;
 b=avDPiXoUrpCSEl1mabxZBcB4U10fb3Qp2bm2FyCSLPxcHPI0jKlVDiaVHhchQrt0pSPGTxAhAxsUyPqoFI6xeRbpBVaQ6EaDyv1iOD95pbe1ePtUDOOvV59Vp5rRkmDMlX9q12oWkiF/dboevuIi2BCCrJOtu7OO6zckC9khvp0fghHhUjI0iHuXq8tjviJVBd6dPLZqmykhM+pVU63ZvWX1xj8T4uqaAQkmcWtaeNvDTn39jzQhanFeVSkD8i/foJLx75XTVVCwJibHiKI4Ayc7RtDrhGPAiSD1jOJNgxIizYtWXBouiyO6YmhOPB24E+ibDSmlYDjhTlNE2i6f2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by AS8PR04MB8978.eurprd04.prod.outlook.com (2603:10a6:20b:42d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5102.22; Mon, 28 Mar
 2022 07:01:11 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::2d29:445:cc37:a97f]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::2d29:445:cc37:a97f%4]) with mapi id 15.20.5102.022; Mon, 28 Mar 2022
 07:01:11 +0000
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 2/3] Fix -Werror=array-bounds array subscript 0 is outside
 array bounds
Date: Mon, 28 Mar 2022 15:00:53 +0800
Message-ID: <20220328070054.13497-3-mchang@suse.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20220328070054.13497-1-mchang@suse.com>
References: <20220328070054.13497-1-mchang@suse.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: HKAPR04CA0013.apcprd04.prod.outlook.com
 (2603:1096:203:d0::23) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 652e0e4b-1fcc-45bd-e7bc-08da1088bd9f
X-MS-TrafficTypeDiagnostic: AS8PR04MB8978:EE_
X-Microsoft-Antispam-PRVS: <AS8PR04MB89785219199F12F65C0A4055AB1D9@AS8PR04MB8978.eurprd04.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: CdsQFNV7tSdC4wtdMFIM1NATIUTtQBfP/y856JSuDZMngvC0EA0Fji+AkhO5Xl2RsCbxmgO3/y5+Qz1XStFygjsomfVabnMmTUX2PNE3PUFkRhz2H81v+Y13aR4Eubl4q5ZZm2RpImHf0oX8UiDTyKJi+tuootVtJ4OvRtFeOfA4J53ebDG7eRcRF4rr+02GQ4v6815pCehOGDHGrTqVaj1F874Gc/cPrVCg0PoIUT2X6iyFCHWdNT5YfeFok1/c/ypKkzS3GsBK8NG/6BuhLi+SEKNYR1ebUsDPWBbDETKUuX745asKQ15rHpn//W1k/BurvvFhH2ck+QZy1F2U4WM09AuOn1+4hl0C1Fd+SzmQ6nFModDmu3lBx4a7laCTCh1eVVJlPIWYdnkCdKpqDg8Hd0Ia9u6Tr223n6Zny9TNYzy6LIGw5JUR9b2PJ2HaGcePNeX3M2i92xDBnq/Xvli3aGHuOTfMhdm46t2GhcrPCNe5gwGvimvEcSdgP9j+Ey1O3ybgRHvC41ptn6w0RvV/Y4CdKkTV8gRN6t0CQn+tn7BvlKbFhEqb9HxcX2DAV874bBcm9uJ3+AcO5IFDkxSuJU//YPRBH5QQrIhzgpLf99C/prVOO3KjiJPwxNhLsNQqFznnYKfdJOLbzpi7pxmLGSSxP3WitZ8xofx6DJErH7QN+VKjcyRjIljTe2g6/+wQoKSt4ZzH7z3T9zhEcXuJshwodvx53CxtUjlM/KXV3p5biWtiIjZ/5y5I4BSEwviLkJj2CGIICV1c7W+KIQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(86362001)(6916009)(2906002)(30864003)(2616005)(38100700002)(36756003)(316002)(508600001)(66476007)(83380400001)(5660300002)(186003)(1076003)(6506007)(6512007)(8936002)(66556008)(8676002)(6666004)(6486002)(66946007)(966005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Uscwsw/+6MvvqYWY2k3FDXzNY5AOCxG10uyTXVWKh596TH451uA81JmWijZF?=
 =?us-ascii?Q?6dFs8d+UZ5P7Qb1N844z1t4dQFuvLtJpEZiDBTgFIj9GkXTvFJOeXlEt+F2j?=
 =?us-ascii?Q?1xZls51Ew7RhP2Lxp1peyp6nqYSEmM67XNozYNx777tAZ3To14FE+doEFIPG?=
 =?us-ascii?Q?sIRTzzOkx+2DL4cc9BJ5BwaF97czOdne+9xovCGyK2o2Wg215C87vi2ZnUKY?=
 =?us-ascii?Q?oA1tuG+HJqULJNBcXukj88Tc43RUWSNYIWDbH/VIZalxPsD5ZvQe/NYsBTSk?=
 =?us-ascii?Q?Pe5kbr/uoqHDzyzSW2laAulbJNzi3xgBrBRBkpbGNDDI1S2rSwz94RmySsBG?=
 =?us-ascii?Q?W+VWDIw5MX0kPwRqky3l7PvamSjzuFuSHi0ZBFo0ucC/2o4bDtE2w2tdujZh?=
 =?us-ascii?Q?dJDPaQ5KBZx4pm0vjTTbgfC4BcCic4iKdWxmRjTKFgWG5XV1tWsPOTpyd98C?=
 =?us-ascii?Q?4+HLCv/IDRTSmr2NQ7sGx8TVbt9c3A+whRrAgVS/UC6SOfrHLbTmQgLRBS58?=
 =?us-ascii?Q?fl23ORCVrjMWhYUuUXK/MR9m1Xg5hEU5qy3X6vvWgdmrAMXHqsAH1yguhj2t?=
 =?us-ascii?Q?zN5rrLQNOtnJBpNzK5YrphtgJ1LeZxC6lWMu8End1oMuVDFzwZXBqRjFcCwX?=
 =?us-ascii?Q?ZGBNVaVMwT5cx2nEIGTb0BKivL1dbOY+yNqZHUni8VyLxm/0DwJ/DX7ii9gj?=
 =?us-ascii?Q?PHt/lp51N8fCzMaZbG1p+0qYz/8xiU8w+UxkdG/GLcSUDCICaOnodqeEcXDZ?=
 =?us-ascii?Q?x9ZxZ1ppvCKTTNEVY8lCjq4F4wL39Px3e0UkklGEWf3BJQrFyI8LJruAbZz3?=
 =?us-ascii?Q?AGV2p2svcUHJrQp/pWPZwgpIRDcVjVLqMnhJyx+ewfO2YpLsA5eZ7cn1AZzx?=
 =?us-ascii?Q?sfwz7+XP7/0845caUTI37vUJ/AQpzMfSf2udHjUW+kt6KydDpnmZ7ankl7RQ?=
 =?us-ascii?Q?ZfYBSDUh3s6rVQvIB4VInIAhQPlnmrNz+heFuEWQAk3Y/yOKWgF3aCzcS5Ru?=
 =?us-ascii?Q?2Vk3G93ZJiDDA/5IWHIBNP+YZbYP5aTErUrjI3Do3tY4z+IfvWEFvjtDZDX4?=
 =?us-ascii?Q?tpWIIDIlTL3VMapa1dMKkKkHggJIS6VTtP6NW8ZIv09V9W1zxXSzwxFr6RAn?=
 =?us-ascii?Q?CKD0Py/PWyMLVZr963XiOfexXeRzVrqq8Y4L+o+GEdFmqHfa0XTqRjUX+v/t?=
 =?us-ascii?Q?6sJagaHpXNZWEuFF/MINttr2lZLPw6WW+yQH8Nx6Yc1HMJhLGO+AfVOoJSBC?=
 =?us-ascii?Q?dxAuziDTT40OdYpatVnKw+9eyoaya+ErlnSC5z0v9LF4/SZHF9CjNnkA5zzd?=
 =?us-ascii?Q?woR9+oIGpEl49a51c87xfZT2uWwNAAuRTPgAI6j91V7VEvRQitMiT6I2owHo?=
 =?us-ascii?Q?puspX1qDfl8EAU+Ny7GvT4yaue2hCfQEeZlSNe3NTimP4WKV1V/I8nvMbhCk?=
 =?us-ascii?Q?KRlT2jAHWpU6c+hZTGJEFlKbvbtCqI1HJjxbOHtLqSf74503G2X7y3rGAdND?=
 =?us-ascii?Q?PMDci+nXXy1r6R2hzMyeXFSyYuEi0rgcQ1yBPa7XGw2YheQeJKhgYA58nZDw?=
 =?us-ascii?Q?XBORJBi9UZL7QdUARWspoANe1br12sSP1ZT1w6/7hzKL+E6tl1n4I+dD24oA?=
 =?us-ascii?Q?nGh/YkrI1M3CQYlAQF5PD9BUHEbQleBlP32G6fPyN1piCX2PoMNQUT+S1hmH?=
 =?us-ascii?Q?oyGgm1SeqlW4Xr4Lfoz28OYOJHdEfEiCObJMOxEGWzx3YBmH6Fxqesz7NJJv?=
 =?us-ascii?Q?LlGvOmyMSXJdbf/xyePANcsqQVkU/pALvFM9WuY+y7Mex5Btv1I3cAFVTfFv?=
X-MS-Exchange-AntiSpam-MessageData-1: YPOkx33lFhjSoA==
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 652e0e4b-1fcc-45bd-e7bc-08da1088bd9f
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Mar 2022 07:01:11.2297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7HCrP34BcsNQKw2W/h09iZNWlp75GumAOJdIUFTlGJLLTOMBof/2I0kG/8mOemPp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8978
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
X-List-Received-Date: Mon, 28 Mar 2022 07:01:21 -0000

The grub is failing to build with gcc-12 in many places like this:

In function 'init_cbfsdisk',
    inlined from 'grub_mod_init' at ../../grub-core/fs/cbfs.c:391:3:
../../grub-core/fs/cbfs.c:345:7: error: array subscript 0 is outside array =
bounds of 'grub_uint32_t[0]' {aka 'unsigned int[]'} [-Werror=3Darray-bounds=
]
  345 |   ptr =3D *(grub_uint32_t *) 0xfffffffc;
      |   ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

This is caused by gcc regression in 11/12 [1]. In a nut shell, the
warning is about detected invalid accesses at non-zero offsets to NULL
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

Please note the absolute_pointer macro requires to be invoked in a
function as long as it is compound expression. Some global variables
with literal pointers has been changed to local ones in order to use
absolute_pointer to initialize it. The suffling is basically done in a
selective and careful way that the variable's scope doesn't matter being
local or global, for example, the global variable must not get modified
at run time throughout. For the record, here's the list of global
variables got shuffled in this patch.

 grub-core/commands/i386/pc/drivemap.c::int13slot
 grub-core/term/i386/pc/console.c::bios_data_area
 grub-core/term/ns8250.c::serial_hw_io_addr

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
 grub-core/commands/i386/pc/drivemap.c |  8 +++++---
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
 include/grub/types.h                  | 24 ++++++++++++++++++++++++
 18 files changed, 86 insertions(+), 55 deletions(-)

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
index 3fb22dc460..75e7b395d5 100644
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
@@ -280,6 +277,8 @@ install_int13_handler (int noret __attribute__ ((unused=
)))
   grub_uint8_t *handler_base =3D 0;
   /* Address of the map within the deployed bundle.  */
   int13map_node_t *handler_map;
+  /* Real mode IVT slot (seg:off far pointer) for interrupt 0x13.  */
+  grub_uint32_t *int13slot =3D (grub_uint32_t *) grub_absolute_pointer (4 =
* 0x13);
=20
   int i;
   int entries =3D 0;
@@ -354,6 +353,9 @@ install_int13_handler (int noret __attribute__ ((unused=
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
diff --git a/include/grub/types.h b/include/grub/types.h
index 0a3ff15913..a814ebd97a 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -340,4 +340,28 @@ static inline void grub_set_unaligned64 (void *ptr, gr=
ub_uint64_t val)
   dd->d =3D val;
 }
=20
+/*
+ * The grub_absolute_pointer macro borrows the idea from linux of using
+ * RELOC_HIDE macro to stop gcc from checking the result of pointer arithm=
etic
+ * and also it's conversion to be inside the symbol's boundary. [1] The ch=
eck
+ * is sometimes false positive, especially it is controverial to emit the =
array
+ * bounds [-Warray-bounds] warning on all hardwired literal pointers since=
 GCC
+ * 11/12. [2] Unless a good solution can be settled, for the time being we
+ * would be in favor of the macro instead of GCC Prgamas which cannot matc=
h the
+ * places the warning needs to be ignored in an exact way.
+ *
+ * [1] https://lists.linuxcoding.com/kernel/2006-q3/msg17979.html
+ * [2] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D99578
+ */
+#if defined(__GNUC__)
+#  define grub_absolute_pointer(val)					\
+({									\
+	grub_addr_t __ptr;						\
+	asm ("" : "=3Dr"(__ptr) : "0"((void *)(val)));			\
+	(void *) (__ptr);						\
+})
+#else
+#  define grub_absolute_pointer(val) ((void *)(val))
+#endif
+
 #endif /* ! GRUB_TYPES_HEADER */
--=20
2.34.1


