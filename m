Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NV-0004UM-Ur
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33632)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NN-0004QE-Ko
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:05 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46762)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NJ-00006L-QH
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:05 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0OSf101979
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=mRcy8/ZntUWmuWe944WCLeiZkyfN2UH4EC1PwbRnnE8=;
 b=BmXH2sMXA2D8p8cpH8Omhvo/l6pvYDKE8utGQZ7OimKwGId7d55xzzj8dqThKwFMb3/u
 MFShJ+9H1YD6XCR9s4MfsDBOXqh3CjPX2gJ8RLYz0UKrktHvkmrOwCQPPA8Yw5fPc0oD
 YJfnR2slTFSlytpj2jPCkXrp5Nr3DoW2AvhGKyqS7FpXdgdzWRqunf7ctJLAx9/Gr9c2
 7KdSbEgnoGFd4RQAJlsuJZvhg4nKGBUj2jIz+UZmbiGKE2l0ZwHkqeMAdG8l4X6zCmJ7
 0BMSuC78XBNqmPinhbSLaeE1alim4a3OxUfY3sPlNesFPt7tcYinkfb/o5BW19U0f0CY ng== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kkd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:00 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12ip177258
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:00 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2104.outbound.protection.outlook.com [104.47.55.104])
 by aserp3020.oracle.com with ESMTP id 3700007xmb-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QeAARoVeiFgXu+QuJ/mKeI7dQ51AgdHkBlbwE+BojSGomqVT3CSarjrXCY5BiDUuipBZU/wW8bfw26c+s1hRTA6u+J/7XoltLZJSCXBj4svHZmXXK5Ps18NtvEYZsBifwi5MkQ9/mAM/iQeA0Th+q6LbbcKhOqbkc2LrYzvefpY/iRGVGT2zKjKWThsNEnlsDoKRoR49UWPM2w5gdVULzzAx4nU/L3nr+cYr0AuZc79iw8u+SYsZ9SgR2fcfYCd4OmMiEchOwfto89SKRBGdaMz0dUbtFgamua3TgVtc9WQ0UVh7lG3XbZJ9D02BXR3Mg7DNUE42N9sNKVcSJtPYDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mRcy8/ZntUWmuWe944WCLeiZkyfN2UH4EC1PwbRnnE8=;
 b=UCPImbIs/ON7nKaV/CRUe5K2eJswTQD4zd7WQMGkEncJKEbJtYygg3IXudZOqcY55ZM0We9Lxtuq4TSATCYxTqvk7pvn7ZS0dPY9D2fMCAlB+col9z3b9aSgNSiNKhJS3dwslYGtPG3xvXEMhFHJpi+atEJ3KbNESNSctmLJ/w/+VvmMcIfN41AeX8G7s7LvslDqQX25BwRaiIxj6OlZRCbFdfqWrnvGubQgqQ8cx56iULgmzgocSHL/e1Z1ql1xjKQXgjINR8oIURbmR59gLX8nJujqjxDtAPAfiyMWJwopQXZyu3DUx7aNdxodJSQ/A57b9ym9nIiyyzkrQgpBxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mRcy8/ZntUWmuWe944WCLeiZkyfN2UH4EC1PwbRnnE8=;
 b=FNbioma4N4/dOVyDrU2fjbZ5YFt9W5dY4ASTaZ3WvF005MdAnALTHmdgE5LHzXm4OYaFqD5LUsTBfzIF0BlyWF5yo8AA+7lM6s1fcbP7qsOBQKUXRfrJ0VoJ63ZW8Rug9Qag+QfOucha/CJ+/xb0/gOFvyjxOz2JcqHy0lG8jsU=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:03:58 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:58 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 056/117] loader/xnu: Check if pointer is NULL before
 using it
Date: Tue,  2 Mar 2021 19:01:03 +0100
Message-Id: <20210302180204.23887-56-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:26 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 48530ebd-d67a-4542-339d-08d8dda57a5d
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1314A4D5F8F520EEDB598B95E3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1227;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: tdKXUi9Pu4hefu81ITIv72zCBuy8cqkG/BHdvDTY2idzItlQNdlTQgjynpdBVrneNXcO4C9alsdZTP1p9q/Rbdg6ZdVG5BsV8iNfMJMqGuwxI3PUmpWtN+7oyhmpVaxdQTuJaqLN0fPczuKvJLjv5raWIlE87Bh/4jC9qzTbI4HnSIXpJOs9dmlvR7cja91WMsjzNDRrmBQ6a4nb0RB3OH7YNmnNKyXXj7DAey+zl8AbW5xqMPeZklCYwi1SR978Z0V5joj93lCabZpXkKQx2Y/Tqb/vLjpTX+NEYq7iMIwtVHJPtpYxZ5p6y3kySembwUcokp+vqDYobxxnlTqenuMksy64dbqDJrSkLMLN5+cqpm3loS9b8LQL3x6/3wNQroodeVGP0a6bs+ehOJlPpMGyUCbUoisi9bGrD3TOp+dBg03upJy5JDrsBMoIMSxnsGEtcrnpVxMKyiWdQ5bFd4LSKkh9LqkiCpF4UlOz4tlLoZeityAS5hgJPAPAZzieN6Yi1d4yOF9p16VvMJUpRQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(376002)(39860400002)(396003)(346002)(6666004)(86362001)(6512007)(66946007)(478600001)(83380400001)(5660300002)(36756003)(66556008)(1076003)(6506007)(6486002)(2906002)(44832011)(316002)(8936002)(186003)(52116002)(6916009)(26005)(16526019)(8676002)(2616005)(66476007)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?DIgj1VNdtReq6by//1XrkLPwbKa4QWe6rEl5S00yXj0qSnY1qNIDLRkE1YGr?=
 =?us-ascii?Q?5A1QC+W0vCLcmdtS16cmVauGQvWbN0dceRzGKahoLnJE/1BY0IFkPQSIXidU?=
 =?us-ascii?Q?nYWkfDYQGqQb0BPe5lL0x/E69y0QzMTgJhZuCqIGnPQm/35R4DGJpBefKlE8?=
 =?us-ascii?Q?zB/Ey7w3hsqAffPjRGGYcXZ+TVr0fVicQ2IfjaqI8KKU1ZOMREb3tFP8/9J4?=
 =?us-ascii?Q?sbNEO6KtCNZSnIpiDjBM+BK1iPyg/2AvXthdMFaD/GsxgGOgFruNGNtWMxdO?=
 =?us-ascii?Q?zMuASSSGEjBig0YLCUDDfSaDeB/tSYm/2LXAF7Qv4jUlMPZiBkCzn+ihwSOf?=
 =?us-ascii?Q?OiBeU7lvUjSO5mjsLhBs+SBY+I7uGscfOg3+/rs6QszCGVOru2R+dDXElzLY?=
 =?us-ascii?Q?bcS/o/q/BA9/Ha4tP7WH62tdee8rrOIh1aV/aDgdi7J4lnbRfAwcpQPK34M0?=
 =?us-ascii?Q?s6S4XWMOnmfxKkPrDfOQ7mW9pGPy1UpyobyO0dAz+pkEYs6oFo7VYsvMWaRQ?=
 =?us-ascii?Q?fnOol1095y15oBVTjc1EHAduEovRwFsXZrm461FOAKuw8lMh7tQpseyeTBNa?=
 =?us-ascii?Q?SyxNCl5ZFk9XfI0gfjMkvjPujzNdmm8ws66D7QlCmgCWuZ4So91+Ki8hO0dI?=
 =?us-ascii?Q?VkXBik8OGLiaHppzepbkseTaf2f3eL86lCcKL3cfRy6mpCYixvk1K5owF/A5?=
 =?us-ascii?Q?VXSW0+8e5CxHT5AB2Zml4ZdwS/i/u2HA564ZeIE27XYjLFrDkdIrSIwnfN3X?=
 =?us-ascii?Q?sd9JdjCH2eP6nWFb5cIqPr9bVgsYU0zBKvhPNR/OF20dDKxh79e/fH3uDsc8?=
 =?us-ascii?Q?WhQ4E94C6Ojl/4Jkv0mT0kBlLQ1jdN31J0Y2wNn/eA+TYRP869MEFB87IbXN?=
 =?us-ascii?Q?X/6hen8Y53y59DHPh2iztF5xPNyF0lsV7iUInka6j7ISZjM0kvUcpEgRQHZf?=
 =?us-ascii?Q?Oq84yEtWIEHjtXy1uqRvgmfuM5TF6rHLypa+FHHmTIdnqT3nshvCffhatuEF?=
 =?us-ascii?Q?+r/Ya2mZIfWzO+65wsjSFt+GoS8E9qNmOZtgnTEfwKEuI2RKuLFSIA9Y/nA0?=
 =?us-ascii?Q?rWFTdKf2+QoWqZ3sMbvn+EZHfcGhHPOixyxuZx+mvDg5ehaZrOBvE8WFXvPa?=
 =?us-ascii?Q?RHsGJ2pij3047SxWR7TfaavEMCP91wVnvJYth2oZ+4+Ywy7UBCS0Hx2HnXqW?=
 =?us-ascii?Q?1fjGeaIELTV1X1sTeLGj3MwfilICOI/c4yP2nq/BU8U3U9lQvwcLzuOv3Ztc?=
 =?us-ascii?Q?2JXnn5aj4Rm8ylJtqolwDKNPPg3an5i+CGamQeAXjGTi3R673X/Phloa2kzE?=
 =?us-ascii?Q?H1DNAQkVAkwhGyKTt/eufkN0?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48530ebd-d67a-4542-339d-08d8dda57a5d
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:26.7274 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KiT0HY1tHk0u9kDp+NGs8UheJm6d0CCGCGK83qvyapw98Py7d22oXASUHDy8xs98BqP1TzMhxib3Q/2JS/YQQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:06 -0000

From: Paulo Flabiano Smorigo <pfsmorigo@canonical.com>

Fixes: CID 73654

Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/loader/xnu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/grub-core/loader/xnu.c b/grub-core/loader/xnu.c
index 1a590dbc0..1c0cf6a43 100644
--- a/grub-core/loader/xnu.c
+++ b/grub-core/loader/xnu.c
@@ -670,6 +670,9 @@ grub_xnu_load_driver (char *infoplistname, grub_file_t binaryfile,
   char *name, *nameend;
   int namelen;
 
+  if (infoplistname == NULL)
+    return grub_error (GRUB_ERR_BAD_FILENAME, N_("missing p-list filename"));
+
   name = get_name_ptr (infoplistname);
   nameend = grub_strchr (name, '/');
 
@@ -701,10 +704,7 @@ grub_xnu_load_driver (char *infoplistname, grub_file_t binaryfile,
   else
     macho = 0;
 
-  if (infoplistname)
-    infoplist = grub_file_open (infoplistname, GRUB_FILE_TYPE_XNU_INFO_PLIST);
-  else
-    infoplist = 0;
+  infoplist = grub_file_open (infoplistname, GRUB_FILE_TYPE_XNU_INFO_PLIST);
   grub_errno = GRUB_ERR_NONE;
   if (infoplist)
     {
-- 
2.11.0


