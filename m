Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oVTsB-0002M0-V0
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2022 04:23:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45642)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oVTs3-0002Jr-PR
 for grub-devel@gnu.org; Tue, 06 Sep 2022 04:23:47 -0400
Received: from mail-eopbgr130047.outbound.protection.outlook.com
 ([40.107.13.47]:15106 helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oVTrz-00037v-Od
 for grub-devel@gnu.org; Tue, 06 Sep 2022 04:23:47 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dT086iYFEV+XpvaIcO2+i8tLQgUUa3IxXr0FZ+c//2/BDJf4L4QV9j/znrsCyyzbmNpbjR0UfwsTah9M1nzxpxgO+n0HDxZLY9j1NJLXz7TSuIFFsNTpz+WkUIpqacihX25Z9cG/2ypAoT/QJASDzqJHwfqHvo0wQzI4cBCt+svUEpGrTVrIPv9hXhGFaSwn8HOitYV3GY33NUE/V329oXaVtjOOW5Mgr2cZZu1QuiMoPwf5VwDZz3mE6HIbvfRgkJ/IXW19NX0MNGiGLuVE52lD//kXBHdFVdmJPznz4rAvN4Fxm4nFQ6O1Ly5EYkZL8Cx/5EDtfjci5CQEwsz/tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h+psUmVRAYWRnD3oNdgz7eBc055RLZdkcPIZIAjaqNU=;
 b=GeycPqTYur376lNqe1v9wGGH/0QoFXqJH9CRp5fhxS3zZSOHOpWTlgZQ12dW1v1lb26LfhwsUqx5nTpLGKA0h6C6soD8zh8wbjmGNvzmodzgMWcfZGuDac77Qj2ZkzJgNR84bdGPiZBLv12dEDODNPZ0875jfIQbx20dzHvep7KwDNd3wz5Z8xrJlEUjIME5mFLnJ1TNjY9Xgy3wpDdwIpR5sEE8C6LPYU/BIpZ3KKCpbD6xNOgj0PYkFoT2gXjjOodY1AwGV3zW0kLUY+ENX0mEgk10nD5qDm/SGdt1Ec9fpAJ64WQXwyZdU6+zgBQL30RHPe0ZK4YBKvSK1sSJGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h+psUmVRAYWRnD3oNdgz7eBc055RLZdkcPIZIAjaqNU=;
 b=QxLLeJcfVd2rQ+xWJJb0Pc3itxiNgxqyo6lH/+jEcf8vxSMCAEJPrRByIlsVUS1u+zP30CSUSHOkrlFubiYMnJgCRVK2bro4bUv/ubd7m/+OfyHFZSFIxdeyyr9CbqTDBN819L/50dee6Jqbu2y4/N3CyPs3O/LLKNrjKHtP6eQU5KsyNZSGJH+lPdF4lYQc/KaO3q4FF99ElUuWRyU/M0+e7nsi8ZVlI5aD4qGRhibY9vKmfs9nlJWqHMqFhdd8DzCEN2NgMco1/KVmzhjKuDjQemb9IV/jfjZSKpFiutbxMCts2fABUFef7S5r+NbfmYCto6xzH7oHbZ93q4L7Jw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by PR3PR04MB7404.eurprd04.prod.outlook.com (2603:10a6:102:8f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5588.18; Tue, 6 Sep
 2022 08:23:04 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5588.018; Tue, 6 Sep 2022
 08:23:04 +0000
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 1/2] kern/efi/mm: Extract function to get the filtered memory
 map
Date: Tue,  6 Sep 2022 16:22:55 +0800
Message-Id: <20220906082256.1277-2-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20220906082256.1277-1-glin@suse.com>
References: <20220906082256.1277-1-glin@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0067.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::14) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d1c76678-78ad-441b-5859-08da8fe104eb
X-MS-TrafficTypeDiagnostic: PR3PR04MB7404:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: zoLsxXPHkhjo3wYEaPWWZ522ixFxqYimA7HJc51LtLWgfHN++9Wk9+WUfX53V6Q9Gj4w/EeetVEQi06H/MOQy/xhRRhQLoTOHE1R+Lq///c5YsZhoGkxdiNOI3XqAQeZ7ZzakoDZd7/lx9IUGinFaN5AyCQbobP0QjpQVnpY/pfZ37okn4e2Y2WM/Q6wXMtN1vGHixUjvYrejHRRi3PjPvuxj783fCBXzAv/FnYr7IRAOjK/qW3ebvVRr9p6tan8pvDpbXdwX3qRbeLhCYUxhLtJpzZbslhAWPIgRlVW3lOKCuRT+V5UDqB7ZXoI9Qa3TUkdB33Ni4E7U+xrr9nW98xi2o1ntbPtK3FMhVMBAg4PlgcpkhrxARkm/MeYToBnEEIcA9Ef0kr6CM4lWus4pxAfjLThCF68kcEu7xiiidskT3eUl2Suy8O0wzyHHFa9vuEguPe83GXOgOjZxEnwjcvULOgl+V28edX7DoGYULXEiCMnN4NA/kISDspL+M1BfjcMHwuLUkYx7HseusnewmOCyl+SHb8Wmqmuo9zUu+cQpPIM332SnLuXWAaIRMPtZEo/lZMfQxdsy6xld8rjkEAolUD5z/C2Hvhr3yrRwxz33LS4lFcx1ZHak9quwW2m8of0hYmXAnetT+/XaZ6BzBa5z+J5MxMKhMPbyOQP/KjLLrcNt0hPwX9iI8CTcjToLsg5pcpEjgnnvaB6O7V6H2mN4C2HnBfrp2scZqBNAa6LchdBsFPrjaOk3X4WG5IM
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(366004)(39860400002)(346002)(376002)(136003)(396003)(186003)(6916009)(1076003)(83380400001)(316002)(2616005)(26005)(6486002)(2906002)(8936002)(36756003)(478600001)(41300700001)(6512007)(5660300002)(8676002)(6506007)(38100700002)(66946007)(66476007)(86362001)(66556008)(6666004)(15583001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?h738Zjvd2xP+PrRgD6XVYy+PuwK38zOZi9CFOunOOPyDIlL9E35EFx0NhkNI?=
 =?us-ascii?Q?GogyZSebQB71ZIJZlhxus3GiKmWSEygCN4CyLADOc15iJR4NQBKHvCz8Pt+M?=
 =?us-ascii?Q?jwddIIIgBg12La2WyHTOy/4pLEXTE/RljcD+Q6WXBuaqZhlhij00x8tADgJK?=
 =?us-ascii?Q?dni8cjL6OtzpWbsaHoRZFIFyrzQyMRHVJwUcDbA0pT1XI4IayCt/5tQFxtA5?=
 =?us-ascii?Q?eO//xFLQH972cMRbKHMVVzM9Q+yQnDdvKTQcG54jCPpHpliPVTR7RpOr9dz9?=
 =?us-ascii?Q?5ipTdxo6NpxTv7B+dBczSRreEsUNp7FJg+v7hF1y2lsTGmHqcejsfZVS6JSB?=
 =?us-ascii?Q?3LOY3pl8pL6mQYjE3Q8rYuVVHpN/EN6VPUV3uVTtsoIpAEfSUG9QuZqJANI5?=
 =?us-ascii?Q?K0DXl/axbyGo4+IRWIG0/Qw0S+BPkyusfYCxGbgdFgrYcR81E5o+KFmO5i8m?=
 =?us-ascii?Q?uNVwdYrMOB93+Us27c+2+Pm5p9aEKYFRz8BuhSx0gCN8gVnTEPO/cbJOeAfY?=
 =?us-ascii?Q?Pn3RADpk2hGEGM1a8e5AK4296eunaPDj27OMLws8ESlafPUQH92FlmLFHcfQ?=
 =?us-ascii?Q?pActZzCNV9S2BxTwiBXuIHkiOMUmjr6TfeyYIV5jTTnY5jl8lGQzQ/J7JqRh?=
 =?us-ascii?Q?DXXE6KZJFs5oVyD2f7yMLL4voF5Rhv/6d3I8WAIeR/WzmDAX5e5PIeqQe078?=
 =?us-ascii?Q?6m8QqwhK34b6fB94ENudhOtv8llArIH/0PYBTyEDPhO17UW1uI4XSQUQS0Ij?=
 =?us-ascii?Q?KOhfexAHfPM4g3WcFWaoAnWZqG/8McaSJTXf888nQbmpx8AlGrD5drvUBrr1?=
 =?us-ascii?Q?RJAcjmtcbvlbZH8Wop5QQtbEILHnnB3esaMkgTRjuabgPKaBx8T0whffuz8f?=
 =?us-ascii?Q?NdIHJusNrsW/BIArTUTL/doRylmqxmp2BjFN1l+HkbbOFwgIAJyJqTq6FHRD?=
 =?us-ascii?Q?OQgfs74tD8DTVkt3voFxuVOvIP8yTXmvX5Ogw1Lxbg5xYwuaI/5kmwbviq2y?=
 =?us-ascii?Q?AYuzDZt/jaTvwM0NH8JLgOhGBYUQzQJ41Eh8X7XzZyvp5ROhjTMgS32Wlh81?=
 =?us-ascii?Q?/dj193kcKDd7zPCS33blUAUlXSYAdUA+lCu8So1/l8T1C0JZiW/aH1VApct0?=
 =?us-ascii?Q?0IoIoX74lGdh1CVQbims8UcWt9HbManhr5E4dtFtV7v3m7L5qHrH1ftmfDqj?=
 =?us-ascii?Q?16hX8J+PpV46e/LOvB/1jsfoTTH1vKSVmRqfH7sD9fpSYF21CjTvrUtCYHl/?=
 =?us-ascii?Q?7kLqWYc+xcUBOWgvLb3QuF5Wr2vAv2I20n3IDMhB7Dtqs/FFStFML+waS8KZ?=
 =?us-ascii?Q?fQcZ3/cv/yulflBeffuVk0g7DGa+S6PAnjLPk5vXRoksJUAX2TcUvLslg6Ct?=
 =?us-ascii?Q?hnK9sAIsJUNxYQ1exSueaTVdOCazDHRd87vhQ1D+9uIC/3z2pk7u8D0B43Zj?=
 =?us-ascii?Q?W/+CuN1UzTrK/+d9XOGN4rUUpaQJ/AaFk5s5VaUMg/YugEVquMMr7JUFCXCS?=
 =?us-ascii?Q?IWEFd6tt9H746gy7WNAw2WX2RbQggAY7Y4KvREd9oBWeyKqZBTrz2kk2PiJr?=
 =?us-ascii?Q?KP1ec1LCZl8EYoQSz6g=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1c76678-78ad-441b-5859-08da8fe104eb
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Sep 2022 08:23:04.1948 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c0jDjUd6I8BIN+SHo2i9r6sCgonHZGiFXzlpgo3vChBtVGWl0R/PEy1b2L+DNCY7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7404
Received-SPF: pass client-ip=40.107.13.47; envelope-from=GLin@suse.com;
 helo=EUR01-HE1-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Tue, 06 Sep 2022 08:23:51 -0000

In preparation for setting the default memory region size based on the
available memory, this patch extracts the logic to get the filtered
memory map from grub_efi_mm_add_regions() so that we can reuse it later.

Signed-off-by: Gary Lin <glin@suse.com>
---
 grub-core/kern/efi/mm.c | 53 ++++++++++++++++++++++++++---------------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index d290c9a76..8fd89b7d4 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -566,53 +566,68 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_map,
 #endif
 
 static grub_err_t
-grub_efi_mm_add_regions (grub_size_t required_bytes, unsigned int flags)
+get_filtered_memory_map (grub_efi_memory_descriptor_t **memory_map,
+                         grub_efi_memory_descriptor_t **filtered_memory_map,
+                         grub_efi_memory_descriptor_t **filtered_memory_map_end,
+                         grub_efi_uintn_t *desc_size)
 {
-  grub_efi_memory_descriptor_t *memory_map;
   grub_efi_memory_descriptor_t *memory_map_end;
-  grub_efi_memory_descriptor_t *filtered_memory_map;
-  grub_efi_memory_descriptor_t *filtered_memory_map_end;
   grub_efi_uintn_t map_size;
-  grub_efi_uintn_t desc_size;
-  grub_err_t err;
   int mm_status;
 
   /* Prepare a memory region to store two memory maps.  */
-  memory_map = grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
-  if (! memory_map)
+  *memory_map = grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
+  if (! *memory_map)
     return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory for memory map");
 
   /* Obtain descriptors for available memory.  */
   map_size = MEMORY_MAP_SIZE;
 
-  mm_status = grub_efi_get_memory_map (&map_size, memory_map, 0, &desc_size, 0);
+  mm_status = grub_efi_get_memory_map (&map_size, *memory_map, 0, desc_size, 0);
 
   if (mm_status == 0)
     {
       grub_efi_free_pages
-	((grub_efi_physical_address_t) ((grub_addr_t) memory_map),
+	((grub_efi_physical_address_t) ((grub_addr_t) *memory_map),
 	 2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
 
       /* Freeing/allocating operations may increase memory map size.  */
-      map_size += desc_size * 32;
+      map_size += *desc_size * 32;
 
-      memory_map = grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (map_size));
-      if (! memory_map)
+      *memory_map = grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (map_size));
+      if (! *memory_map)
 	return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory for new memory map");
 
-      mm_status = grub_efi_get_memory_map (&map_size, memory_map, 0,
-					   &desc_size, 0);
+      mm_status = grub_efi_get_memory_map (&map_size, *memory_map, 0,
+					   desc_size, 0);
     }
 
   if (mm_status < 0)
     return grub_error (GRUB_ERR_OUT_OF_MEMORY, "error fetching memory map from EFI");
 
-  memory_map_end = NEXT_MEMORY_DESCRIPTOR (memory_map, map_size);
+  memory_map_end = NEXT_MEMORY_DESCRIPTOR (*memory_map, map_size);
 
-  filtered_memory_map = memory_map_end;
+  *filtered_memory_map = memory_map_end;
+
+  *filtered_memory_map_end = filter_memory_map (*memory_map, *filtered_memory_map,
+					        *desc_size, memory_map_end);
+
+  return GRUB_ERR_NONE;
+}
 
-  filtered_memory_map_end = filter_memory_map (memory_map, filtered_memory_map,
-					       desc_size, memory_map_end);
+static grub_err_t
+grub_efi_mm_add_regions (grub_size_t required_bytes, unsigned int flags)
+{
+  grub_efi_memory_descriptor_t *memory_map = NULL;
+  grub_efi_memory_descriptor_t *filtered_memory_map = NULL;
+  grub_efi_memory_descriptor_t *filtered_memory_map_end = NULL;
+  grub_efi_uintn_t desc_size = 0;
+  grub_err_t err;
+
+  err = get_filtered_memory_map (&memory_map, &filtered_memory_map,
+                                 &filtered_memory_map_end, &desc_size);
+  if (err != GRUB_ERR_NONE)
+    return err;
 
   /* Sort the filtered descriptors, so that GRUB can allocate pages
      from smaller regions.  */
-- 
2.35.3


