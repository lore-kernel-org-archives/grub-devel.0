Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycax-0007c7-9t
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37300)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycau-0007an-V1
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:17 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:64990)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycam-0005Q8-5m
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:16 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9e8s010480
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=tO0cAYfsrTnMDnKpzhFmGJi+fVtPEFzuJLo1pzLMuy8=;
 b=Yd5P0q3olcuty5X6kso+otUXJc3X/iubqG0HwuNX3oAK5jFaYfp4SwTbBRSVXNeMlai8
 qWHcu5iEfFYHnIFXmWyaaku+PM7Dun4s3r+Ypcfqsbb/jx0ri/vXH56Kobau4tVXzXqG
 KF1PYEsZ2shP8P426wcI9wn2Zaw+7o4CfCjEu/1olhZAaxlIvPW5BnX0WZe+MdDqL9Wu
 /SuTdbI5sL6q7BzPrtGRAnmvg8W12k0ioG+RY/JrQ90XbKqb0hHXCjpfxjwbCb1/WLao
 TKxiK9hSONxo8KaviZR5RZt3GIZxXp0Jy0j8Gn3hljJKxNe93UvpLKkhPcEWmstJ6UZ5 0g== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyxsegdc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:06 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1npe030103
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:04 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2108.outbound.protection.outlook.com [104.47.70.108])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu8u85t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Dk3HM0Uhq1V7XmFncdYWClf37E0a5YWIpU63SS7LHvcggB/1zCSXCSjeVawCqnWDoBO3OYNFjBKlYo/p/1oc4QoXr2AKR0c7pC26keN957DP2n4Wo6X2+b9iNxwptHvpJA+QF3PIgyJBvSKI8MPKNSEotahlm7a/75NaIX7QdEk959Cyfvc3XPssJuaFy8nLr5fFnMhAJB/a5bHnhf0s4ixYSO7e+x/rjWmhfH3xldWDH9Lh3hIE/Ku0or3wInIgO0Mbw/9GkcQP8jedWrWBPxDBjP6MhAers4v3zHTw4qzT4H/ZKmC1y+qmJiwRb56Fx3cJwi3bp/EvxJLNw1/XlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tO0cAYfsrTnMDnKpzhFmGJi+fVtPEFzuJLo1pzLMuy8=;
 b=g9MAkTDD4aGyDpTktBlwrSByUNyfvEOju6RhY52mAPuZNxeyvx+jR92FeDSefN0tnRE30xgdUT/woAzrRbodv3h5w/0lojH4QYBBW7VaylnTCip5dQhl4Z6scSNs9706hbOmuYr0t4aUtZpzcLp3j3IxL6A0v8Vf704USBo7Chk2wbBaYfvdwi9A9FACRiKuc4uHI20FKA2aHRchb/tSEN639ujo7aelEgp/0z6ZP/Ckm+zW431dwL4RwkZrE6Mlne6Z+GGjEw6WpYjujmVrrUxgEmxeW+mPmM1KVsXcN1KctC2w0K6uOxd3RnqjPm1gJCON+LLca32fskJeDza68g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tO0cAYfsrTnMDnKpzhFmGJi+fVtPEFzuJLo1pzLMuy8=;
 b=GWj7vrutH0wNkyBg+pAWh/RFzprUy8mnChFvANA5SE+19bamBqS/7YqEzLWS1+IxywjAFWtGM0VrVIXHpWTrsDZwcibWacVxfe5hWFIhaIgfcWuk4zOyOk3IaIzXJYikx+MqwbfPnvfMJLyF5hAOewDqe9l/oyYKFm6ZMkyj0+g=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:02 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:02 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 01/30] loader/efi/chainloader: Simplify the loader
 state
Date: Tue,  7 Jun 2022 19:01:10 +0200
Message-Id: <20220607170139.19968-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 164a0ade-905e-490c-d99b-08da48a7715a
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB4020F7DFD94D3FC5A0282CF2E3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UMXTSBeNo7qMijFNwvt9HHZklYrEbWDrWEx/619Wfp6DAA8t1lKnqadXQ8b7LWLowAs6EHz81YNfI+DOuk24QvHIg1SHnBOBt6peMfGR5OdDdvvPHmM5i/m8yoX1UoklDBa68m014d1DGnn6nXHW2D9bOlJp1SH1uGFLS5YeFrAIGMk+bDpsXwFKUDxby6eaDqxcWV4GqY7OI6qsAIkd4pnlrVa3+JbKfWmnyFtSYtdEXW4asmU8bK7OyyHAXlcYdKMcZ01EH3XVZpqVbRQiTlyZq7+z0MqWVG2kQgBhiejvANbF7Cd+s4sSVQzyn5g1BGLxAPMWkg12ViazL9loHqFYUWYZ4wtXlvJ2HSRztFoLnSyHqQLODlWWB08E+lfS7/q+nbZTuzSF4v41yV1KsUkk96BP9uIZ1P+3/mILtbpeGu+aqieJve4W2FjS6tzssSBZdeARETjUm0Rn+rZqeWHnX+6H2wYVG+Ag2z6K6Ei96vOnWXB9LaoFUYnlowh/E0D2d+qWYrkBBf1IgxpAUKgZ0BI9u1Eynb3A9kWbrulQYTmM048Gzf8Mb8tSvcgXdgO8XkyNfNBAOX7Y1CQO7jnoPdQQu4BiSi2uQqotXIUZf1Lg83VKZuwE0GFckyzYxPeZuMQ/XeAuy5pOg0kJzhdcRdc/YXBzxwAT2Qbln/aSRZuNYX25LSIZocDO7dEa5/c4kAw5Pxpy2iKpkFsymA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(1076003)(86362001)(6506007)(52116002)(6666004)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(186003)(36756003)(8676002)(83380400001)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?36N93uJtv12E4CRn+8ZmkPK09MpywhdgMYvIZIg1ctMuCObgUbhyiEQ1NbVB?=
 =?us-ascii?Q?lLqJoV3tIrQQaI/zOOIsUZrjJyc3U7T69Mv+FT/SxHvnmuMep04Nm1LGpOUt?=
 =?us-ascii?Q?x3+SCW/fIQKiezKV1JNjlGmScpmvbMZlqn4ZrOrszzWXs8FL0Z6omRVFqST3?=
 =?us-ascii?Q?pj+n2kLKtFWy2J4+nxfP2es7ds4TWz4IvX1xG830hx4wwgik9PmxSEKBe+dP?=
 =?us-ascii?Q?MblmNSI+jVGZyGGXM3FWdg8FUEXyvmQB9OLn3gXGMlXDL207FnYE9um23+Ij?=
 =?us-ascii?Q?OuqPP0cZalPUQDSrNwx3xSbHXKKBLPXxCjkEUNvehiJbNBEUf9ukdCvSKDoA?=
 =?us-ascii?Q?joPKIZ9dyMgyWc5hwZZhH5SUfkuBJhV2CS7WU/922uWCFVTLpR7ZYjKwsZwN?=
 =?us-ascii?Q?wOdicLPf3r2NMATuCmzwZcvvGnpvlURE6RXUEsasJOcJy95iECFk2pehld+F?=
 =?us-ascii?Q?ZRsE1bEpV9UDwyoRUu375nEVBntnKJpthZ3qY7gU1ed50dazCLctnBPfRk9O?=
 =?us-ascii?Q?C+AG2yhywiUfndSf7iFMjKTvPlg01hJdSqAB5PuH0RijBd3P/vF4uBWGy9Qd?=
 =?us-ascii?Q?QZgpA4kf1UBOvC2haW83ABeh2P2X85Da1dZkvZQuYQAFMrYO5l26jZ4YtpJE?=
 =?us-ascii?Q?jl1O9fgCy+2VK6V6xV+3RbPsWrOAS0m1HBkLpTiMS2dxoZu/4di8LBysVkYy?=
 =?us-ascii?Q?AbXWlXvMhgg/HZFY+tGMtmkmxDIomr5L1NvaRg72Ln/ZrVZPyluJSil+STDY?=
 =?us-ascii?Q?V9bGc/4TWHDL9mk4q6dgFwBvRsRcYXLczJZ9wNI8YfHYP4yrTJP+TaXJ9KCj?=
 =?us-ascii?Q?q7tN8GtHDfxW3JEqAhmfU7p8Wb+YtPcGzw1xa9pKkviE6ZlXmrxxnaYXGL8v?=
 =?us-ascii?Q?f+GiLObWEityavHj3wKbPfKShV+AB3i9yKoKdKhg3F8XZK8zg4H3g+qXbUb+?=
 =?us-ascii?Q?4egrGp5nfT4+faf2DTOLtFYJplvY4qMc/fTl04VyPgEUP3hHh1rPGoC071/x?=
 =?us-ascii?Q?7IS/dEZzMfvJzjD2gSuZLkAM3q07s8LTIurspa06C398NoH+mY4JsqTV3mED?=
 =?us-ascii?Q?6LDfYHL1LLyQ05Hxa6HbBtkOk6Sc5gznfW8GBnGi9ZfBxkFxiyk3kUN2rhvz?=
 =?us-ascii?Q?iAIt8/88dxUvT9fwBUHjvOI7ikRwNbJKREaVQ11yb3V+Y0g+t2/+SQH67kJ0?=
 =?us-ascii?Q?bZVwzq6hR/JOyjFSBooN9T26PDMhJF3cXJISJn86AZbRWbjs4qUgTTNDCtTz?=
 =?us-ascii?Q?OJlFkQknf642+5WPgF4pxVrnJBySPI5dd6jN8Rh+r7pFTRWU2P3QPKbHYZD7?=
 =?us-ascii?Q?XTbVM9c25hCkS/gMLjXSMNSmY59FNTg97xv5xi+eMKWh/rpX5o1oP/CATdWI?=
 =?us-ascii?Q?hv/CXFOgZ5HrDIjMUPaI+Ja+JjPVx+ChYUxUp2vrk9GM4aPplEZYqfDpSlTA?=
 =?us-ascii?Q?Hwf2GTRVERir2a1fJNRapfOe9iDR1c/vB+KJJsWlPB/xpRfmfPE6dMP4Q44t?=
 =?us-ascii?Q?icfs42yHVm9kyFcXWbYfABBBicgmltCttvEUzLVpQZKQb8ZbxMOjjyPxvaJn?=
 =?us-ascii?Q?s0fflMV5j7cVS5gGbJpIXyjUwN5SPV/JFhMJwljiGJLm2TtHo+Cvoc1Akf+i?=
 =?us-ascii?Q?2Ri6BiQjw7ma7j2GYCNIM57RtRlE9AZb6cou8ZmiPnmIv85eYV3qiY5VNTlp?=
 =?us-ascii?Q?JBwUlGQRyINKT6a6pr93oQKGrIL8KZ9HVHzoKmrbEC7duzOev/qcsNNFIj0y?=
 =?us-ascii?Q?2qTT8JRi5w=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 164a0ade-905e-490c-d99b-08da48a7715a
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:02.6426 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MrjEQqFodsJnw/42KON5kFjGJSlVcM57H5P2fDbpzO5eEgaGftyFCWOGhCyxmP9mOtB+Ldh9cC4uqtNIAnyeHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 adultscore=0 bulkscore=0 mlxscore=0 suspectscore=0 malwarescore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-ORIG-GUID: K9t5nP_mrTdWK0Us6dXBoDWcsnL51tJR
X-Proofpoint-GUID: K9t5nP_mrTdWK0Us6dXBoDWcsnL51tJR
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:17 -0000

From: Chris Coulson <chris.coulson@canonical.com>

The chainloader command retains the source buffer and device path passed
to LoadImage(), requiring the unload hook passed to grub_loader_set() to
free them. It isn't required to retain this state though - they aren't
required by StartImage() or anything else in the boot hook, so clean them
up before grub_cmd_chainloader() finishes.

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/loader/efi/chainloader.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/grub-core/loader/efi/chainloader.c b/grub-core/loader/efi/chainloader.c
index 2bd80f4db..d1602c89b 100644
--- a/grub-core/loader/efi/chainloader.c
+++ b/grub-core/loader/efi/chainloader.c
@@ -44,25 +44,20 @@ GRUB_MOD_LICENSE ("GPLv3+");
 
 static grub_dl_t my_mod;
 
-static grub_efi_physical_address_t address;
-static grub_efi_uintn_t pages;
-static grub_efi_device_path_t *file_path;
 static grub_efi_handle_t image_handle;
-static grub_efi_char16_t *cmdline;
 
 static grub_err_t
 grub_chainloader_unload (void)
 {
+  grub_efi_loaded_image_t *loaded_image;
   grub_efi_boot_services_t *b;
 
+  loaded_image = grub_efi_get_loaded_image (image_handle);
+  if (loaded_image != NULL)
+    grub_free (loaded_image->load_options);
+
   b = grub_efi_system_table->boot_services;
   efi_call_1 (b->unload_image, image_handle);
-  efi_call_2 (b->free_pages, address, pages);
-
-  grub_free (file_path);
-  grub_free (cmdline);
-  cmdline = 0;
-  file_path = 0;
 
   grub_dl_unref (my_mod);
   return GRUB_ERR_NONE;
@@ -140,7 +135,7 @@ make_file_path (grub_efi_device_path_t *dp, const char *filename)
   char *dir_start;
   char *dir_end;
   grub_size_t size;
-  grub_efi_device_path_t *d;
+  grub_efi_device_path_t *d, *file_path;
 
   dir_start = grub_strchr (filename, ')');
   if (! dir_start)
@@ -222,11 +217,14 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
   grub_efi_status_t status;
   grub_efi_boot_services_t *b;
   grub_device_t dev = 0;
-  grub_efi_device_path_t *dp = 0;
+  grub_efi_device_path_t *dp = NULL, *file_path = NULL;
   grub_efi_loaded_image_t *loaded_image;
   char *filename;
   void *boot_image = 0;
   grub_efi_handle_t dev_handle = 0;
+  grub_efi_physical_address_t address = 0;
+  grub_efi_uintn_t pages = 0;
+  grub_efi_char16_t *cmdline = NULL;
 
   if (argc == 0)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
@@ -234,11 +232,6 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
 
   grub_dl_ref (my_mod);
 
-  /* Initialize some global variables.  */
-  address = 0;
-  image_handle = 0;
-  file_path = 0;
-
   b = grub_efi_system_table->boot_services;
 
   file = grub_file_open (filename, GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE);
@@ -408,6 +401,10 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
   grub_file_close (file);
   grub_device_close (dev);
 
+  /* We're finished with the source image buffer and file path now. */
+  efi_call_2 (b->free_pages, address, pages);
+  grub_free (file_path);
+
   grub_loader_set (grub_chainloader_boot, grub_chainloader_unload, 0);
   return 0;
 
@@ -419,11 +416,18 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
   if (file)
     grub_file_close (file);
 
+  grub_free (cmdline);
   grub_free (file_path);
 
   if (address)
     efi_call_2 (b->free_pages, address, pages);
 
+  if (image_handle != NULL)
+    {
+      efi_call_1 (b->unload_image, image_handle);
+      image_handle = NULL;
+    }
+
   grub_dl_unref (my_mod);
 
   return grub_errno;
-- 
2.11.0


