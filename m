Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbI-0007se-4f
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37456)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb6-0007hA-JJ
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:28 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:1864)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycay-0005R7-62
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:28 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F98FU014268
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=d9P8pGi9/uM6+FzDefcldHkrvgO2k08JZu8izskWlXY=;
 b=wpP+De/ZspoFZ4iuxacwTWiBwA8TPru3oT2uX/spF0vpGYOmx1eXSg03+WV7jnP6Lcm4
 jFfpzEDyT8DRr0DZwuxVKmCCm/88U8sT62U3EW0KweZQexamU7EnBN0Io58K+iVuR5q6
 EoKcWbVp8ruGjmjpCkhom6TnimvxO5bE/5Rr7FnghjFU6pD71ybzM8Q8pg0fFQFOMGI5
 avgbFE1DqLpG+zzqbSLcRVZ+eYqYhfrVUZTYGhZSi0UsgQLF83AAB6AjNtvWd6xbH0sH
 nEFvtwlnsNxLlXoKCzniBk4FPF8mqYJMKtgaG92DbpNDwoUxNQVXzGpYRbqJd+tz2qDz /A== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ggvxmvm0k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:17 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1uev026744
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:17 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2107.outbound.protection.outlook.com [104.47.70.107])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu37x86-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HSLMUC3AU4LODlWDoielIiWfVAlXTl2ss+6QWsVoU6vdPZ5cJWaW8ux1FxwZg4vi2VtzDRyQ8zyPxviblEUxWFz6y0sjI7uhASTIX4dkfdK0YqM7Md2Xp5V67LBeiqKUWmI3XofWmFVmKaUP63q0rrxd2Ewr+PVReJGeKej0tbpP6ACUReZI4eTgVCP/h3tgxKygcllXx7DssbqmMGwjI4O3ilDsOkGNzLaTbVad4Fx0WvGRD6sYiRnRL4f4NW/s7y276gJpTIUQbkohDk7dNS3AfwRKdHOkK3yJw3D/f6FxlAEmmxNCymXkhmWfVymS6p5Af31tHGd5+Yco5+5rZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d9P8pGi9/uM6+FzDefcldHkrvgO2k08JZu8izskWlXY=;
 b=AZa10qRX+XfJxen4FSzWvjectJysRFD3fpAV1N/fVvr7C87QwXjwAcJiuLTbkZe1TbV3NhxAL+PPQWmB35ZjSPgidOM5uGwiIVm2z9EWcPLKq2uzuN5Mi7pQosG49L430aApPa5fiyg8UhbTrNiDHlFMxW4KHxaySUyryeRQ1KCRibKTTn53LHlMq7XJeflRUxXoTMH1zI1m8ngESq0tafJP1eAdQGPeT9mAEGn9xPPE8EimEtIGjg3sYq2NmqSBeIjhwa+ol/TM2UV/wwwJndefKYi2RkxRXafBsm6HcvI97BTrNXFsuyQ2jdjFSLUZ078jcwd3OlPSZrGQ1TIXaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d9P8pGi9/uM6+FzDefcldHkrvgO2k08JZu8izskWlXY=;
 b=Ftou4bh6HK9eCRplCPDAFrK84/FJ8H78d2kdEfeL+DkVp61t5CLZKpWFfDgEH80tqDd6Z7qmAxtu0qPurqLZxrDnAiN1QAwWUs4NNYdLKOtP2FEqmwah9Z4JV4kJcIDtgzNyxf5KPGEqGtAf0FbwExC4g45Sl+9SzF679cAP1sA=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:04 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:04 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 03/30] loader/efi/chainloader: Use
 grub_loader_set_ex()
Date: Tue,  7 Jun 2022 19:01:12 +0200
Message-Id: <20220607170139.19968-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 980a9b32-45eb-4f6e-beb2-08da48a77253
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB4020725BF1F877333A4ABBEBE3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: jW1agDTFPvgy1++S6BVV0NVG9UDfPQYmTqEv/zgHveSUnIx6eu2ejtPQ4O4DsiY0mUOypK+wEi8t+mkGW1QIytUaXsc9LG+x5WOZVfwod2yhCO2s6wHb+zpIA/kY7hkyKeOwBecNABTuplLYEpnK4PYYgJAI/s+ANcwqfTUp2DIZiusgud8Hi4cxKR/P+xe9rN6SjMXjhwfF48yTyJWvCp6lrQ5Yfsm1xRs5OPkGzpi4E7XXUOaxPmnv2lyQtUHHyxigrjEc6JGpTUJX7lBc8CJdh4tF/RDAQB5dInFDoMdf9m/lSkduZHRb8LJiXIhsr4BL/62Izaza2wOUOpbP7ltTtm0wgcxk5hfO7FmH9llR/EKZ1WjssRuYY3tf9nBeVM3rDpGMwMDacUTye3+YZS00tlUH9Es9H5MmvpNG3r4dZPYwPXCKGvNvaDdVjrWaF+VDZm1nY9o1tIpzr9GotBHxt8BoezLIgotAkj/nuwEb8dhPu9V/ZMzxHgLMlgQ4dQHyyZAXxNVg0qYe5YYHqwnCvmCQSZiSIRa2OQd2QLEjJ00j/rGweMBKw7w4btUiM9pX5q+UFi+uZzoPnsiGqDi1ZVJ9DgjquqamwaGhsYBDLhrKxNyRJtDQCm2xaomn6grrz8WRYXWx9lTR021Mozwv34oflkBpisadEdR2CRuRHfsM9lN0czV9g+y3R4mAVwzCuGtt7yuadStQ2WjGrA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(1076003)(86362001)(6506007)(52116002)(6666004)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(186003)(36756003)(8676002)(83380400001)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?J2I5zvki0OUgOEHrz2IkYy8VVFy2KjvVE3ufX/j8MAsiE2RJeIiYmOOoDXnG?=
 =?us-ascii?Q?1bkVeVtMiq8NiN3X33I4H92V3TIGAgH4A8PZbzIsyDqT1Pquz7Lv1Eu+ioBS?=
 =?us-ascii?Q?AUE7avR5LlFdEBDrdhcMuABryb/cQFQ3DQrSiCSiVbA/i5s8msmagu5ezMCQ?=
 =?us-ascii?Q?SZkZ9bBuwSJZbKxBnz6ZIVy8/AzhyGgLK4c0sg7bBqxH5zxpPClZR3YTHW4v?=
 =?us-ascii?Q?pZqbgxSRjf/b3PzPZckkJ0aBJnSkcKw2nI6+oVLE6/RvxvJVQzrW3du4Sp0x?=
 =?us-ascii?Q?GGECfQHV0plezf9W89TMvSf9aDLATJmIrrcv+CvCeS2qhubkwz5EI8nnUUe+?=
 =?us-ascii?Q?3UuwjIIbBZSEJ30eD9apf5udGa9Fbn5uLqvbryIGEu67C6JH8JMCXlFd8e6N?=
 =?us-ascii?Q?NNicvkdC7IR3fpzaXG/vns6E7qUF+WRWRAcdsZm2XCIZsjjb6vZJwc7gEFXt?=
 =?us-ascii?Q?kNfvk7Y1pjPkSktvuuWOtAE+neE4bqJFuP8dcCXRzFhpfhhZoT5CT0LnZdro?=
 =?us-ascii?Q?tcf7HjvxHGKFqXw7eWQDfJF6HRhSakbClUPg6NU/y5KrvTQ7Czx2aEgaWibx?=
 =?us-ascii?Q?/8Ors6yZSyGQQBaKQZw6GXJw/eD8viZ9Fnz8aNhTBpTwC/Jyk1UqZmw8Grmf?=
 =?us-ascii?Q?agGD+YRBtVavMMg3sEuJA+w04b5oS9T0uU3Liy4OunzqaMr4U82ZWWKrkGgj?=
 =?us-ascii?Q?oOBF2J3Eq+RWteuwqwKVDHZ0bIl5gEvO31cDHd8JYR46bfOxOONK8p+NgVdD?=
 =?us-ascii?Q?I7SUtoEm5nT0WtpG/56G2w+LC3tUNbT8ztDSviey6dSRJBoneDISRWeGgBy0?=
 =?us-ascii?Q?3wybLoc+lUQ173V0LlMG4Op4NVFFA9KZtr279Jakbiv6Ws4x4AjP/qd+Bd/g?=
 =?us-ascii?Q?t/8Sb5w1Or8/YlKgX1SqMmRQZ3gIitNZ6yRFK9kaWCXk42mFtgEjVu6Kaa7F?=
 =?us-ascii?Q?H7ibCOKRSeamenYJ39rlKv/eGoXbmpR4uCEaytySifsnfyLkhT3H7OPuUTNw?=
 =?us-ascii?Q?7GKozR/C9CsXuQyz2D4bvoi/SnR17JCAWz+dx5IOCC0VFiWv75v5ixhYbiGe?=
 =?us-ascii?Q?ByHGhZToPTW6mlegs6v935D23YqSdrKcAIbSgWj5Sasu0nkKQXO6WzBM2pp1?=
 =?us-ascii?Q?E5mTtq+AWfHXyausb5qZwMlnmEmjyizEW5Wy6p4QmmhnEPuWj1QVeYaRJ7mS?=
 =?us-ascii?Q?5IRNy3YenQYKSTRiaQru1bPIZqW5rO7AdDrF9uQgcZPEzkyoc4V0nwpzALkG?=
 =?us-ascii?Q?s+rRZgcldvWZKdUZJaAABt+BHXVv0NCgrFt2ACyyoxJQoqvTJjTPlCd1x8DF?=
 =?us-ascii?Q?TmzSWjlATh9dfKZ8A9lzfgmPRf+Xlb555o7lVoaaENIgvdd/gFDb9I/iVXPO?=
 =?us-ascii?Q?RTu51kFDMkXkxqA0vOwevLILVKpFIWzTFQ3pJuFs3TWV6QpI0XFWcAwlQS/p?=
 =?us-ascii?Q?rhDR1JTJmBDuHuheK/ML5w8HFki8MRec9jYIVOKaDhT/0bxfPovtQey8BSDS?=
 =?us-ascii?Q?66go73V7OMwCJePEHIwUypiQBhToWZB5orSxx2NXi0UhZlF5+tGtN+HeatOx?=
 =?us-ascii?Q?kQYWvDL+6V7jPl/v0KLC0zCd/eIqEOd506sXwNSm8Bf9HciHaiUBk0Nho0K2?=
 =?us-ascii?Q?QKbAvB7oPSo2g+XBOeGEHvD7G473EaFSPWUKUOvc6BXpkjzk+vtoFMUTWfd/?=
 =?us-ascii?Q?MQOOPWaFqSIQW1X4tC0GY3zCprnVkkvaxYNjmaUwkJoZ5qXBJ786jIeniDpB?=
 =?us-ascii?Q?5WgmZOIp0A=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 980a9b32-45eb-4f6e-beb2-08da48a77253
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:04.2581 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OxP4WYbiHDvCrgQqFizzA3tichWp7C4XOb72lb0cjTkatm+7wQ8HVFTBy6vumUxYXTS2nm3XwtzGUKQvOGcHgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: MjDhc4iOtUIQSwjLL5gDg1ThywT7qKiV
X-Proofpoint-ORIG-GUID: MjDhc4iOtUIQSwjLL5gDg1ThywT7qKiV
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:28 -0000

From: Chris Coulson <chris.coulson@canonical.com>

This ports the EFI chainloader to use grub_loader_set_ex() in order to fix
a use-after-free bug that occurs when grub_cmd_chainloader() is executed
more than once before a boot attempt is performed.

Fixes: CVE-2022-28736

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/loader/efi/chainloader.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/grub-core/loader/efi/chainloader.c b/grub-core/loader/efi/chainloader.c
index d1602c89b..7557eb269 100644
--- a/grub-core/loader/efi/chainloader.c
+++ b/grub-core/loader/efi/chainloader.c
@@ -44,11 +44,10 @@ GRUB_MOD_LICENSE ("GPLv3+");
 
 static grub_dl_t my_mod;
 
-static grub_efi_handle_t image_handle;
-
 static grub_err_t
-grub_chainloader_unload (void)
+grub_chainloader_unload (void *context)
 {
+  grub_efi_handle_t image_handle = (grub_efi_handle_t) context;
   grub_efi_loaded_image_t *loaded_image;
   grub_efi_boot_services_t *b;
 
@@ -64,8 +63,9 @@ grub_chainloader_unload (void)
 }
 
 static grub_err_t
-grub_chainloader_boot (void)
+grub_chainloader_boot (void *context)
 {
+  grub_efi_handle_t image_handle = (grub_efi_handle_t) context;
   grub_efi_boot_services_t *b;
   grub_efi_status_t status;
   grub_efi_uintn_t exit_data_size;
@@ -225,6 +225,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
   grub_efi_physical_address_t address = 0;
   grub_efi_uintn_t pages = 0;
   grub_efi_char16_t *cmdline = NULL;
+  grub_efi_handle_t image_handle = NULL;
 
   if (argc == 0)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
@@ -405,7 +406,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
   efi_call_2 (b->free_pages, address, pages);
   grub_free (file_path);
 
-  grub_loader_set (grub_chainloader_boot, grub_chainloader_unload, 0);
+  grub_loader_set_ex (grub_chainloader_boot, grub_chainloader_unload, image_handle, 0);
   return 0;
 
  fail:
@@ -423,10 +424,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
     efi_call_2 (b->free_pages, address, pages);
 
   if (image_handle != NULL)
-    {
-      efi_call_1 (b->unload_image, image_handle);
-      image_handle = NULL;
-    }
+    efi_call_1 (b->unload_image, image_handle);
 
   grub_dl_unref (my_mod);
 
-- 
2.11.0


