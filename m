Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycba-00083b-OF
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37404)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb2-0007fd-Sm
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:26 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:64904)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycay-0005R5-6L
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:24 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F99kw006877
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=qXYnXedJRsj0dD9BHoBtoe7vg8nQlPFrklub8oS38No=;
 b=n34wqiuZ8c64rDBv//yuUS2ve64xVeNmtJImDDmyA6QgwH6e2rljPUdsKCAJ4SPVxKFy
 5n5TWoMYkvI8AC1M9mv8+NX/9d+vudz8lQBr4hRl9tGW82Cb8tDNdiVmN5q4JMTqzWId
 +xD6ioVNBizjAotK9UzpZvAxlXVvWb3srlxuZWBd/kNi2l456IBQ59bnUKZF1kIKGarl
 yy7EYzJWxLLz74j/VTDPA6V5JUh9VXProdAJdloqUC5AsydbGj7kTReWOdOnUXj67ine
 HNRZks+C+W1cVkQbmmNZb/WGU19JPOq96mZ6bRYCfGCz9mrgZPu6I/YI3wDFOiHAiqNK xg== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghexebrtt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:18 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0Ri8012583
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:16 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2042.outbound.protection.outlook.com [104.47.66.42])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2py57-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RzjzoM5+rTT3ARYRqx3FNOJ1DQ+exukhTemoCCH0C7wOpNsSNatqzA+5uwHVhSRj0xBvcpy036jlYnRnr+ozoHUE0EC0arQ2wiz4avkb4F1kGEuabLdr8RXgHb4ah/SFcWFG5hXanktlY0Lm58BVRRUOIQIJe6svvHuLY5SxJZfvmE4hivSaFrRz4IN4ANeG97TMGKriEbwDNmRN0DTE9OlDu2XkuWH+6rSjsztudPQikJmjsLX9+UncP6OhPsfAAAkHskAeSAeY+ZhugiBfUuow3P20pwXfVTcohuCLHcObVEL90eMWs+oHKaO4tip2cGVnIvlyX/VQ48xKEdDCuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qXYnXedJRsj0dD9BHoBtoe7vg8nQlPFrklub8oS38No=;
 b=lcQb0Kp8FzejAsba1w3Hwvhs3m6/tTsqG9QSCf/R+QICPePvknFDpOsBSWZT5+nv4i0eHXw87gheLP+iVS6qh/6saBCaMJ/XWQ5LU7Ao7WH6zay+qdZMbuOPl8PuGsejHzSt6wnHXsSUOgeDcaVvs8+JuoZA5V14oEd8qLkZ8ITvf32B/MomgmKIcaVDWh9Q+qYNVnWD8LDr+17ViE6PQrsXSr2AhkU976iAItmaBxvwbjE4RW/VQ+9nFOz4gU/MEqj9h59hdQCiOCxb7wuS35HhlqTjs4ZpG1VgUo4UJc/M3k12avLFXpE4IP1lQbHd/Cs1/W4lDu7VJYGKwpaY0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qXYnXedJRsj0dD9BHoBtoe7vg8nQlPFrklub8oS38No=;
 b=a4KL15F89U544wcOil1CWGHSWnv5ELwCdBZwyjMnCSReGHJSeBU2GhdGMUU4AEtyjbxVlrCh6E0LQQRPA0DmOoqc3mBbIw+U6KCfkPO9ye7V2vE9dQIRk8hNivkLo+srRpmeg1Q3JjnP72+omaH/EW2wNg6RkxR5ZQYpiiEeSVc=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5787.namprd10.prod.outlook.com (2603:10b6:a03:3dd::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.12; Tue, 7 Jun
 2022 17:02:15 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:15 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 15/30] normal/charset: Fix array out-of-bounds
 formatting unicode for display
Date: Tue,  7 Jun 2022 19:01:24 +0200
Message-Id: <20220607170139.19968-15-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ffa8010a-8cd6-4d39-749d-08da48a778b8
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5787:EE_
X-Microsoft-Antispam-PRVS: <SJ0PR10MB57874A48B57A1A50D957E7A7E3A59@SJ0PR10MB5787.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: C2OaQEezRgEbOgU66bA3xQadB5ML67UyLqMWYmr6uTAClgAQCLyRGUUvTOrt9jRp4Mlw9s3xDZO5orLir7jTPPQxnIebuHNGB6ta1HRxzevVlHg/qySUqHrD69mmAZeeUh1lz7OdnsMAz0PqNjYT2f9dMXwh8XFs7iDw8R2/2AWczt6L5YkcJjaLHnYWkzfhEWcd4RoZj3Wq8asnqaA28L9dMadoKJ/vtvw9ErKVW6GVu/3LuGGHrJgDusUhL1e4zWxEs3FqlxnkCCyVkvMkv4ThdZR1UIAiW7eAmoPFGe+9NSYKekTsvSW5KrXAt0amr/JbQIaBHR6CkBrobEaCWHXDdBVyXuIQTcZ99TlqJTBzYhIgDFdL14IOVggZFsrTd/i1/RAlTUj7j5ScVXVH5obxbtInGpoF+LsqnVzYO1OKKhk6jWnG1bO7QO4DltfiagMpgv7421STwZsXFCoXZwerKhi0rWoAov38XzNoNlZ/q4zIvp/3vGymYaH+Cpwn/b7Ch5yzhP4mpfiNTwcBgWwyvLT7B68SuKU0j1dE3j8FsNyQJFyhchllFj/FZ4r4PvYYiJytTJst2ceMgi8UEXTMnmvhr5EZpRf3fwxfket2R5Lgwc2CP2zVIoCkab707bBCg0eGBgw6xLjO92C8Y5MSOm8JLOB/szGe9xfZirKRbA7AzG1BlCZywbuiYZvuVXNC97LoL2A4LJ25YrnLog==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(8936002)(8676002)(2906002)(36756003)(5660300002)(44832011)(38100700002)(38350700002)(66946007)(66476007)(66556008)(316002)(6666004)(86362001)(508600001)(6486002)(52116002)(6916009)(6506007)(6512007)(26005)(1076003)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?G/Ea98kNHibOVMz0dEv81Z1cqMHB6yFU4xd0yf8djyuKb/lOYcEJEmmAtlxi?=
 =?us-ascii?Q?ikSYESaX+XFQYUvkP4b+dkzq2yNX39AN1HhVUTdul2yX9WTQpqbKNnOyiNJR?=
 =?us-ascii?Q?6VviYxf70yrz/oVN3RpCOhGeFL9ZCq3jpNsUqhl6FMwuPLky08B1bUtHPe9G?=
 =?us-ascii?Q?K206OR+NyEfqXXSEQg6Ov8XkzbNGbx3k800L7s7qLkHMxogS355px3KSbbbh?=
 =?us-ascii?Q?ERx1/ksNM18Par1p3JoNHu7PxswxCHSz0NpPhpaT4YXY1mKR+n68t9sbAwF+?=
 =?us-ascii?Q?rl5SLiRNr6gC9sqkpzGF4UsYnljwgS8L8WLyV0awy8L+jM269S03QuQ0AbHv?=
 =?us-ascii?Q?zn7w1L4Lbf9repPSGhSkM11Xi+SZEmxvx7NXPqOMv6CKcjk/YBcyx+1ssFh2?=
 =?us-ascii?Q?dN7B+vTPOKngZF5nDg7Fu1bBEoxXb4Z+Pw5bxSWCMFMFT0sIf7Z/Vq3xsJWf?=
 =?us-ascii?Q?znnneDAdloe+/o/1kEVCl5v4zK21KJUgvZ8ZnvWXM2ZK8kgFco+PjmYg5mJu?=
 =?us-ascii?Q?7dgBlVymSEarkCqeUulYZ+Oyq6WiddsVDUW3J2pC8TrhtFDEGfaj/HlP2LKM?=
 =?us-ascii?Q?djiAoCt+6XNp786JKTcJK/PAvEqLLR1J/aOC/nmfD5J5lu9Qj/AIj0BIUz+D?=
 =?us-ascii?Q?Q92BRlio4+In8jNW8pIDD5WZu7HzUHtpFKv6uVZPryWpkukpl4X6+fQA/tLu?=
 =?us-ascii?Q?IjG97oeAgFqypIO6czFn9yskK03Us5aBjv+uDAFJXEMPkHqQWeaFfdRFFJY+?=
 =?us-ascii?Q?RgoIMptZc3K9u4/UlTNQ3FgJK9vHS9m/dHo6Jx8iQ++ta+QRtxAESqUsmwMJ?=
 =?us-ascii?Q?U0lRu9Co2BXDu9DB6iNGYw9F1UCu3cbI43pLmag5UAWlnFW67jQzbpKnseyv?=
 =?us-ascii?Q?4bl5/JbXNJdvG1X/Gj/of6Z4HhCcWGAkIKl7NlfQJod6k+JMMZxO+l5nDL+7?=
 =?us-ascii?Q?KBlyGlgJYRGHQZfEP2RMpY3xqUSVE/IrRS8bAzKXQpEiy5Al7zS+KIKYmf6w?=
 =?us-ascii?Q?CIgIPPBKF/yiSsEcx5LbvBzIoVSjwamZCRtY8vRl8p+0HIEV4pAu1zpK/kuD?=
 =?us-ascii?Q?rKq7sK/+BUh72+ISzkfdFSX/38JmlO7hCkorHF3c66/ocXRZfN9PiR+G3acf?=
 =?us-ascii?Q?3zO6C8MCgMjt8FXyFKVe4dPhGzEfULpxWki5EEpfkx4+AAh34AyyFDxI19YL?=
 =?us-ascii?Q?5fRs+EuPo+/qWJ/77+caE34QTbGRfwlkDosGSM837TREe6Qt1PgpvUwst/TG?=
 =?us-ascii?Q?oQNkANaY/CItW63V6TCBqbqN3gza1Ipe+VweoR8JYLViLgrQYUbs9BfSAKol?=
 =?us-ascii?Q?TgHzRYArJ0rD0fLLAxnjVHcyIn7K04BbF25kmrKoKpNt9i8XqDDC9w3mdKx2?=
 =?us-ascii?Q?CogVdbDuQRGT9jb+enYVgh/F/BSh5bZyMxErnHwQrwilTdsXu6LMOO/trkIA?=
 =?us-ascii?Q?Y/9BBEYeZmX2h1eFynunaMehHVz3dTQZHdkNZl7vwKHe+P+yZZ4UdtOQr9M7?=
 =?us-ascii?Q?9ehPvRMy73ji7NNgi7SkK+OzGgvgf+6f7AV+bXAKvH6Xx6kTgumuGGtBrKdz?=
 =?us-ascii?Q?vpHe0W6kg8UmzggazS38sAXoX1zc1m4hw4RCOfITfH9lSFwHWK6+3YynqeNr?=
 =?us-ascii?Q?xdZ6prhvwUijmlV3BfgX8tAneVY58Jnx2jGzoRB1jzZ/PhTiKYJlhRHsJP7p?=
 =?us-ascii?Q?8CY62Epdqm6TpaXL27CdrSCH8tI8y8+fdgv/eJeXw5DJuCHXFLoZzDl663eb?=
 =?us-ascii?Q?1C9xvIRah2LFTShLffvQ6aYIhg1/wX0=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffa8010a-8cd6-4d39-749d-08da48a778b8
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:15.1094 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e1ZO0tJup9/lKREgZfC6i2J41Vbb/TTKofCDdbTxmNEEmpTs4n+gNgeer9wHnjH8HFX+qp72EARjpOmJe06yUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5787
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 phishscore=0 mlxscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: dH5-hJiWSEAZOa9Nv507TZhJAcJFpv4L
X-Proofpoint-ORIG-GUID: dH5-hJiWSEAZOa9Nv507TZhJAcJFpv4L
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:26 -0000
X-List-Received-Date: Tue, 07 Jun 2022 17:02:26 -0000

From: Daniel Axtens <dja@axtens.net>

In some cases attempting to display arbitrary binary strings leads
to ASAN splats reading the widthspec array out of bounds.

Check the index. If it would be out of bounds, return a width of 1.
I don't know if that's strictly correct, but we're not really expecting
great display of arbitrary binary data, and it's certainly not worse than
an OOB read.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/normal/charset.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/normal/charset.c b/grub-core/normal/charset.c
index 7778f1a99..000e687bd 100644
--- a/grub-core/normal/charset.c
+++ b/grub-core/normal/charset.c
@@ -395,6 +395,8 @@ grub_unicode_estimate_width (const struct grub_unicode_glyph *c)
 {
   if (grub_unicode_get_comb_type (c->base))
     return 0;
+  if (((unsigned long) (c->base >> 3)) >= ARRAY_SIZE (widthspec))
+    return 1;
   if (widthspec[c->base >> 3] & (1 << (c->base & 7)))
     return 2;
   else
-- 
2.11.0


