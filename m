Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PX-00077H-Cj
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34912)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PN-0006te-Ay
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:09 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47624)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P3-0000Ku-TM
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:09 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Toi102175
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=QXZj9yo2qr+SpOtIRAgQBUZl/2km7HB8Gu7iaAGOxeg=;
 b=AGrb6QPWYfkwrNk9X1zFKMOvyP8DHzrUD1zK2YLDotge0/1h3c5B3xSmVNlhFKyqLKyN
 cDoK8cRedic1TIbp7ZQHj2X3AfaWfUEDvVvWP8MDxenDhdBNw/PaVuSwViy5GAJ/j27U
 sNhsmW+rehspTLxfXnLIpz+46d/D84rWQuw6GhwTqFRgD7dxpdOquxPXDYdZzWovNkMQ
 QfweXfoiXUMo3zJP7bncI9i04l3SpUPqWER+MPPdUy4AK9tqUDGXpsnA3VBxlqlyeDiR
 zEOWbFZEZXky+dmxJzu+p+aEwjucB467CJt87KpzfLyZnqOnEcms+2B2N2z93p8KMbQv 4A== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8krp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:43 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zih067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:42 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-6
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=frylL8qin/2xWxMzFPVdsf5I0McWV5n8h6GzzsXoKu6/J2LoFcpjb+4XFzrrcCB35wvk0pra/XROx1ULsocbRKoUoyLVhti8PIIzvW6KA6PSykUlpyIRfQE/MZl9Q7umUDwv3346qtm1/AxspWxOHHN3aoAuW719W08O8VhSCVBMmGXSUhgJGbHc5ik2joHiaObb+ONKHHRJckLVVUGmWLncCIAGfYDGnmDAc3VbfgfHzqSpJEIGMAPWK8Ayp9D+uilW1knufxzpXMcFuQUgoSaiZ5y1eusjAfmcHDCe51BeBxgk44FJPzqh3vbKY8hD6K/rsGkFuLNRmOt23SyNyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QXZj9yo2qr+SpOtIRAgQBUZl/2km7HB8Gu7iaAGOxeg=;
 b=eRVOnRxZ8Td4M9zFqDkqIMbDlZChDRoEaQVrtsZxN+mVAQQVjB6rF8qEtra4VhcnOtElTfxmY1DHP18hfJnuPCzgvx6KE+TXaJ3xMmkfylXSf7aKB2rWTeqZUbOVZtpDtH+y/CHdpmTC+6LxYF8Qcewy5kmeQnQ8UHi1s3XESNbw3gTwJU2elnSd49nWorTe35A2dQPbvs90SHxPXLhJcd5/gy8E9/kHddG8D0mbxhYsCuEf3tt2vwzR4tQHfssdtRLFGqJs7bEABAYTsOK3QHWwj74wahjGTXQ9SjJECEUK54LQu5eKep5o3CHFyrYUBVILxqIOTR0acnvpnzfTsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QXZj9yo2qr+SpOtIRAgQBUZl/2km7HB8Gu7iaAGOxeg=;
 b=shYDySeKH+kF+r0186dwNqGdbEWBdE9ZqRny/uJRaUt9pBD4unHhMznEWC2ooTf7/DzON1nRizAoEPPQrRvqcfFwtY52r4YKm12ulsMNloDvqwCmNC3/O47dWOW04HXaSUuoCrj0vtWYWfgAvi8fiOaR8mOataMICYq8c4QEY3k=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:40 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:40 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 106/117] util/mkimage: Reorder PE optional header
 fields set-up
Date: Tue,  2 Mar 2021 19:01:53 +0100
Message-Id: <20210302180204.23887-106-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:04:11 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 6c32a88a-f510-4d3a-e8e8-08d8dda59531
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB48873AAC862F8ACA7E10955FE3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:207;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: dOJV75QcTuhkgoXfciKVKmb8VaQVoul+jc78J8iEsvJLsLucLdMUU29+R2+0UycfHjAzMkFAu7kcn2qnD710Tj1JXNJ6XXNwVOJJmBN+xZ/uYKBf5JkbZOUl1Dr04Ept0kmjor8SaF4NS18SNpS/FNtHPo8mGJwUFTbPQ4reDAm71acZ4dXEgBAY7DlouVF9Vzs3I4dcdEynu4OZTHsZGaHvyDZSNVGe9+BbV5uINGK+PHv/PNTPSG5CUW0nrfCM+JIiskWYXZ8nxtvTOJOepm1oZwV3q8ISq/oQYJ9jAtE45GAgmxiADPzaP0wWam2CiZ3VCnHUXL48NAw9c5pnWNNyohGoa2inihyn1f0rzlshiRxou1l+l3JPqzyVWxWFaqR2N+V7Y3XIfXANoKEqq72m9l8DrtHbonMVkKqgcugzAYxVNmbnTyi0TIlstkhgS87oZO8bz995A6IZQzMfh8bZnmD9gI9iV+cSAf9+M6qYQUXWAre8zuHjKuvhkbO996I4LuI8mCM6SD4M9uK34A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?LVrX12GJN1BWbAU1YVnC7uef+5oCbSAmZ2RdeuqtljlMAvX3m78TL/zU/wuU?=
 =?us-ascii?Q?PznLSZ72gR9VP4wr0pprgN3CWH5J+O/vr40+QSvdsQVU7kI+Zf38SQtm8qQq?=
 =?us-ascii?Q?MTl0EaqD229KVWXKDZw3xH+wok57W9zMlk+mWCduCa5DymTMeQvJdhj2kecd?=
 =?us-ascii?Q?Mo+MPxp/o9TfnrnO3TBcL6AeCKfyHXXUKJedRRC/+Sv5SQiuJbo4Ub7CyGXF?=
 =?us-ascii?Q?FTy6fEx6RmEgi1B9GWrsvk7opS9mwr1h5CzIXWdk7PxKZNp++bD2Pm79MPjt?=
 =?us-ascii?Q?032KVDOisirUUyckIi+XuRI1iGtkd4iuoHiq8gyWNWakD2Uudpw4BdcEydtm?=
 =?us-ascii?Q?wePwdzj6u09RVt8YdoCnofpVI1mFdK7Pj1lmE4yLeorsFrFHt6F4enSL+3Iy?=
 =?us-ascii?Q?VvSpguegGT9t1u70g0lCEDOPHhQmgaDj8Dl49ua+uehIfmpaBqIZTxzDIkwf?=
 =?us-ascii?Q?sylRjcIVOlNQgvy6f5+a1RakMZ4ihVjigDPYa9dg3H5FYorXTrv3RGluO1B2?=
 =?us-ascii?Q?c92heYhaKwawCj2xX09EOmC2I8AiiT8GeAU5OOfVHxdcUOciUy23whD8bMgn?=
 =?us-ascii?Q?yV21/mXxu9X4eRM7wsQEkd5ju1LKG8PI39QF9Sq944kUT1gE/FXyyUMO5ALu?=
 =?us-ascii?Q?zUtXUNjfZWqP5+cAgieXQ6865PXR1ZIUk1DpBLAU2EYzorKXz7nRgvOrS1xR?=
 =?us-ascii?Q?Fs1jTAvPbuVLxLHM7xpQlTqV/Btl50yGnsN8/ZCbbUdGg0TAoE8HLnoC6mhP?=
 =?us-ascii?Q?G9i5tvyJINdLWxPvLj0Glivz3dvQ+MjMWSSnRQII87tXKRL8K/+H6hEtRPa9?=
 =?us-ascii?Q?9FjbzJI6kO3ZxJUe7xrUm4U6yCF1U3hOrskpCIttpmq/eKAiFQ2lqqWmyTFI?=
 =?us-ascii?Q?0M41MUAJTKgPjKpFInXPKFOHfUsxolyDzrtjNOdvZm92knHIJee7v4+XsXu6?=
 =?us-ascii?Q?OYdDnLUy5fk+B0txQOlKsem0SPTAPCpkyxmKMsx3SM4jLEtuveFzDzMesrTL?=
 =?us-ascii?Q?4SW+UA9rr/UfQJB0gkcrMJ8HNO0OXTtn5G/YSVQx2Tgrrdgs7QwtOk6pHEsA?=
 =?us-ascii?Q?LWcqNCEnwTQ9monIvDDQ63v6DhvzGXdSZ939WHdAI4fEm5+s6olhor9rP/WW?=
 =?us-ascii?Q?RGpqh4+QU5+u3kQReJ+hHzcByCKJmDlTr1ttyE4auriBMir6nhk3MWjCYpTa?=
 =?us-ascii?Q?294vhYYQU9XJU13YNkgx3LPSCwQqrM0AqlkuE/eFsq3E4mRKQ3/dJvEd7g66?=
 =?us-ascii?Q?CopaNElwrdZfud0XdS23spLroZ2OBn1RaHYHFOYZk+rmDBJ0UeLxl5l36aRS?=
 =?us-ascii?Q?HTk4UbJL05ch3XmorH9EmXK8?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c32a88a-f510-4d3a-e8e8-08d8dda59531
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:11.6652 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jhvAc5KrQobRMOLXL+hphStFzxokarkylP0S1bVC/f7Z+mYVBQtyIUjuQlgENZ5gnDCfy7AziUubg/NOYN7TZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4887
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 suspectscore=0 adultscore=0 malwarescore=0
 mlxscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Mar 2021 18:06:11 -0000

From: Peter Jones <pjones@redhat.com>

This makes the PE32 and PE32+ header fields set-up easier to follow by
setting them closer to the initialization of their related sections.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/mkimage.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/util/mkimage.c b/util/mkimage.c
index a039039db..deaef5666 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -1332,16 +1332,12 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	    sections = o64 + 1;
 	  }
 
-	PE_OHDR (o32, o64, code_size) = grub_host_to_target32 (layout.exec_size);
-	PE_OHDR (o32, o64, data_size) = grub_host_to_target32 (reloc_addr - layout.exec_size - header_size);
+	PE_OHDR (o32, o64, header_size) = grub_host_to_target32 (header_size);
 	PE_OHDR (o32, o64, entry_addr) = grub_host_to_target32 (layout.start_address);
-	PE_OHDR (o32, o64, code_base) = grub_host_to_target32 (header_size);
-
 	PE_OHDR (o32, o64, image_base) = 0;
+	PE_OHDR (o32, o64, image_size) = grub_host_to_target32 (pe_size);
 	PE_OHDR (o32, o64, section_alignment) = grub_host_to_target32 (image_target->section_align);
 	PE_OHDR (o32, o64, file_alignment) = grub_host_to_target32 (GRUB_PE32_FILE_ALIGNMENT);
-	PE_OHDR (o32, o64, image_size) = grub_host_to_target32 (pe_size);
-	PE_OHDR (o32, o64, header_size) = grub_host_to_target32 (header_size);
 	PE_OHDR (o32, o64, subsystem) = grub_host_to_target16 (GRUB_PE32_SUBSYSTEM_EFI_APPLICATION);
 
 	/* Do these really matter? */
@@ -1351,10 +1347,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	PE_OHDR (o32, o64, heap_commit_size) = grub_host_to_target32 (0x10000);
 
 	PE_OHDR (o32, o64, num_data_directories) = grub_host_to_target32 (GRUB_PE32_NUM_DATA_DIRECTORIES);
-	PE_OHDR (o32, o64, base_relocation_table.rva) = grub_host_to_target32 (reloc_addr);
-	PE_OHDR (o32, o64, base_relocation_table.size) = grub_host_to_target32 (layout.reloc_size);
 
 	/* The sections.  */
+	PE_OHDR (o32, o64, code_base) = grub_host_to_target32 (header_size);
+	PE_OHDR (o32, o64, code_size) = grub_host_to_target32 (layout.exec_size);
 	text_section = sections;
 	strcpy (text_section->name, ".text");
 	text_section->virtual_size = grub_host_to_target32 (layout.exec_size);
@@ -1366,6 +1362,8 @@ grub_install_generate_image (const char *dir, const char *prefix,
 						| GRUB_PE32_SCN_MEM_EXECUTE
 						| GRUB_PE32_SCN_MEM_READ);
 
+	PE_OHDR (o32, o64, data_size) = grub_host_to_target32 (reloc_addr - layout.exec_size - header_size);
+
 	data_section = text_section + 1;
 	strcpy (data_section->name, ".data");
 	data_section->virtual_size = grub_host_to_target32 (layout.kernel_size - layout.exec_size);
@@ -1388,6 +1386,8 @@ grub_install_generate_image (const char *dir, const char *prefix,
 			      | GRUB_PE32_SCN_MEM_READ
 			      | GRUB_PE32_SCN_MEM_WRITE);
 
+	PE_OHDR (o32, o64, base_relocation_table.rva) = grub_host_to_target32 (reloc_addr);
+	PE_OHDR (o32, o64, base_relocation_table.size) = grub_host_to_target32 (layout.reloc_size);
 	reloc_section = mods_section + 1;
 	strcpy (reloc_section->name, ".reloc");
 	reloc_section->virtual_size = grub_host_to_target32 (layout.reloc_size);
-- 
2.11.0


