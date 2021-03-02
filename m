Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PY-0007AC-Ay
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34978)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PT-0006wh-Iw
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:15 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54470)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PD-0000Oj-Th
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:15 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx4eo039732
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=JQhGlm9UUgVCjbNGTekAmF6UkmphN9TM3HC0GJ9CnsM=;
 b=hVT8/AqQbcn0zzkEpvno6woUT8XjH/wjJW/GAqXf6caRg51f1Q0P1jRTOETtfYEd8u2Y
 nq4dq2aQO3f3mauCnMJB1QalOSYFBKF2BbNhYn6ZHyrvQlYKEd7JN5DcjvWmK57oxrqp
 ZSNVQrsQwrQIOZSenfecwQZnEc2VE94JS0z05fw8nrIv1VySgI+luY9qW8N8234bjXpS
 /N2vUc8UKyhond1z8eS0xdx6OyxCd44x4a1OXsZL/sjbQanCernsnC8W1xgKkztQvLus
 +wKBJftbXycAztEPNBeg5+lf6gGbzMOCbRWdZ7erf2lqcWz65jRZauRFs8miA709UzPe ww== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r5n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:46 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zil067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:45 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-10
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RKEjvJJoMhBriSoQ6uTDZSpf0Ot8XddczGfwvHptfy+z7sjv0kw+E3hlRD1B5ZIW07Q2hOduQyIKOs1JLhE/cfYNTpc5qeExJl+hhT6SncEgaDLHJAAZZ44pD0Z7DtNI7Rk93xfLTLD/krINNG51kT5qwf+zGzCPjlPGeqY7/TevogP6y7raQG/yoW6tMDcW3Utt4f74QidsPqm5IUwPbqBb2QiZQtewP5jgCnmP4SyLEx5Mz5cBQRQIgA/EsB0LH4vgkPsq36uMNSx27/fMSZM5jxZzmeLkP7uCMFimQjR7HKJXxbVW1zV68nctIHhbB0Q+Clsr2eudTuBlTLJZcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JQhGlm9UUgVCjbNGTekAmF6UkmphN9TM3HC0GJ9CnsM=;
 b=I1YJHc0se94d/UdozbHyNiq8DpdZ3J6v+wUdZIGi6BzNKvlV7qC3dof0r+0Es61NRHkvEmv7jCaxoRVrSyjfFwkQ2jfnCmO3kQ39JhHZ4Q9yA0nJERzng6+A8cjoXLfj3CVRONBEhG6lgzydknrZ2eSYJxpbwiYqZaQUevdiaJk8IOX27eva4HvFZi39dKHlAunx7+2ix/GiRhYc5EDrOI0fT4Q5BGmR1VU3lsntfJDThSMT+QGlg5UzBg7UsFTOS+oFBEqb/4jCKpDMGgczRrM4dNXvx4Bl6Vsd4hm9L0uTt8B1XiB2Dmf5SkSIVGumupn6vQ0XI2JWHXdFV270Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JQhGlm9UUgVCjbNGTekAmF6UkmphN9TM3HC0GJ9CnsM=;
 b=FEcnegTW/4uI0IQhL6cX/vWG+SR9IK0NxmZpsCkDaHzWFR6PKxo9FFEGliyb1Gy1m+WDG1BuYAMHnoxXOIepgNykPP4j8q4Qqdn1Egn4xb6X9GLKuVMaA1Z7yfdWWCQ3ZyJ0awOTYyFqSSmOUQsqT4zN9+q45K/aEu9Oe/lkDO0=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:42 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:42 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 110/117] grub-install-common: Add --sbat option
Date: Tue,  2 Mar 2021 19:01:57 +0100
Message-Id: <20210302180204.23887-110-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:14 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 7c68f810-0eee-4e3d-2627-08d8dda59744
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4887BD70BBB484FCECA98881E3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:211;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UebqqHX1wXeOXQU5Z4Jt5mfnHUb4ry3ppyCG0X0s2d8MciU7SZIGC1qcBWf885YmRouR/UXBOyTjQPIPSExWZiyVgr8riQeGy89Wz3MRoCJQve8ExSChyKJjs25nYh8ZnujHTuSIjus0hmMxm7Yh3oDX9WmOKYdETEtYIjgcyhMbiB9AOHOaWSsKlWrmSM/MVPzGqz869cNtcerFg+ztlGQ1TxfNxqata+vJax/iPVeSbmKoRr3ogkPp0viozJK/zEj1UqwSdBzIfNTaqJucVfDRkZyTUpPbxOFyrQTuvQLR5E/zrdDp7m2yilqaxAPcZj10yjgVcBp6yGX84W96x9A6k0sxP1uQMEIyDqfDb5lPt8k92dmH17tavbXu5/ihRJCaHEdajk+F1MUh81r5WCgik7bVKsq+SW3rjgNmLc39g65Vwvj45kKdtfWaG3tWcsg3d2cnv1KxisEvjIVS5hFB/V9r2pFyEp+rw2NMkFMZfJ6aszop0B1iMZFOP2uydNCU3TJX6QLPcaXH1LUzoA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002)(15650500001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?UX4NptFe/N/yTnFjhaP7LxvUdqZn1Dkp3ndMxTIEjpU0xwuz1VXrknAEsoHm?=
 =?us-ascii?Q?oTk/cZ2vQ9Po9Ytc2VV5uqv0myscN8VW4zdovNoMnUIkTL6Fy1S7jih0jpjE?=
 =?us-ascii?Q?9NTI/Adu3fIyci8ZHEPIA0hyu+ZF0kwa3AmCF9VyDeVVFnyRZ4ID79CQOJFr?=
 =?us-ascii?Q?7DkkKpm9C4vI9EfAVGzsvI/ukTYZEY4eZIkNIG6bHIGS/ZNFZq/jlqFP6BhG?=
 =?us-ascii?Q?sTh17aq2AQIJZGkuyU4aoa/9AYgFXEDbE4lESSm/sjsLyR621yPlGOsixthn?=
 =?us-ascii?Q?kKtMq0rEPump391us2oXlx36LJFrtPKW+A/wekDWdKZlOxIrU40ySB6fJfKh?=
 =?us-ascii?Q?1oKRW9WSlZ/oFWouAsoXN2buZAjEmlv6y9PlcG7bsfKTnzgYIhoCyxxq7Rg/?=
 =?us-ascii?Q?C6ALhynUkkAp02yAAeOWUzT73uVnmF3nYhuPB72ZNqrlHvxT8NWGZg+UWIMy?=
 =?us-ascii?Q?ZAuTFqqaTWccAbCE3YXnaAZcNk8JxR8/M0w7Gc8FjGQBZpiGUm3M4REbkHQc?=
 =?us-ascii?Q?UWJ2Ci30L2oJ3En4sqbDFt8RI/MZ9Xq/aN9pwsscnCyS0e0ZI4w33KW2EGM4?=
 =?us-ascii?Q?y0cBaDxi5IxE4qOxvD+fZazE02NqZsr4YspxC78N7nffFDakA3rgZsi8gfwa?=
 =?us-ascii?Q?5gjJl1XJDNiSFaoR9cgTAK4RjeeI4P2e0X6EWm5bEMHWllEXqfOgsO7djb0F?=
 =?us-ascii?Q?JO+6L2F806s6fNA5OYa6MufyRGdiPFmH84pbkYbFRrmFyH4k8SyRpsYFNI/Z?=
 =?us-ascii?Q?LJGWJ1U8L7/16XYjMmulRZVF33qmtfxvTSY6TiXyb7vp9JFjhg8jdGhrhl7/?=
 =?us-ascii?Q?iFGMqMnxo0Wo8O13BB/ZLs6BTEQqcEOA+SO640iQmTUcNfpDRktKT87SNl1K?=
 =?us-ascii?Q?7XSHNpDhmtx1x/5NOheEidhAZHAhJXCdnnxGHy3s4ZHz237LLoxtxpT7Ro3B?=
 =?us-ascii?Q?Qie20yWIqbQVS6pUMxiTdrmNDLBR60UVjlZV2L05+NhqPPAQZew1SBx8/o0N?=
 =?us-ascii?Q?qOjERk4e1S4xIvv+y7+HF6sRtaOlzJ0k6FV6c36oBmesjYTK1qUok/QOUcrM?=
 =?us-ascii?Q?MdBhoQ/Suh5VlSQyVgFsHHMBbJZuYg3R8Q7I5uSSBWdxa7KmajwqeYVv+fQg?=
 =?us-ascii?Q?u9clrnCu9SRYgTOPUKAKqZnFKUUkuOgruzmgmaidaSK/lZU2R+xDtrqiPO1G?=
 =?us-ascii?Q?+y0mEXyP6GhTrMlodztyifd76thFGD0t75gPaovzFqHB4MCLT+Ur1WgyAx8w?=
 =?us-ascii?Q?ZtD4w8f73dWoH5VWjoDNPtJlQQ56oD3+J7IWeQGNq6apILR+OZf2FwZIYfcN?=
 =?us-ascii?Q?E6mir7SJGyM8jlAWgtvc5htI?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c68f810-0eee-4e3d-2627-08d8dda59744
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:15.1362 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XhRh5PHHIwgglxXqMKxURRtW9VDNLEquaeHEI9Pm8l9ThKpxrTYro7pYEMB5sJdDJf0u27DmCoMNWT2rKAmMcA==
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxscore=0 lowpriorityscore=0
 clxscore=1015 mlxlogscore=999 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:16 -0000

From: Dimitri John Ledkov <xnox@ubuntu.com>

Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 include/grub/util/install.h |  5 ++++-
 util/grub-install-common.c  | 12 ++++++++++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/include/grub/util/install.h b/include/grub/util/install.h
index 3736a16aa..c14985858 100644
--- a/include/grub/util/install.h
+++ b/include/grub/util/install.h
@@ -63,6 +63,8 @@
     /* TRANSLATORS: "embed" is a verb (command description).  "*/	\
   { "pubkey",   'k', N_("FILE"), 0,					\
       N_("embed FILE as public key for signature checking"), 0},	\
+  { "sbat", GRUB_INSTALL_OPTIONS_SBAT, N_("FILE"), 0,			\
+      N_("SBAT metadata"), 0 },						\
   { "verbose", 'v', 0, 0,						\
     N_("print verbose messages."), 1 }
 
@@ -122,7 +124,8 @@ enum grub_install_options {
   GRUB_INSTALL_OPTIONS_THEMES_DIRECTORY,
   GRUB_INSTALL_OPTIONS_GRUB_MKIMAGE,
   GRUB_INSTALL_OPTIONS_INSTALL_CORE_COMPRESS,
-  GRUB_INSTALL_OPTIONS_DTB
+  GRUB_INSTALL_OPTIONS_DTB,
+  GRUB_INSTALL_OPTIONS_SBAT
 };
 
 extern char *grub_install_source_directory;
diff --git a/util/grub-install-common.c b/util/grub-install-common.c
index 56dcb52bf..89af26c26 100644
--- a/util/grub-install-common.c
+++ b/util/grub-install-common.c
@@ -332,6 +332,7 @@ handle_install_list (struct install_list *il, const char *val,
 
 static char **pubkeys;
 static size_t npubkeys;
+static char *sbat;
 static grub_compression_t compression;
 
 int
@@ -362,6 +363,12 @@ grub_install_parse (int key, char *arg)
 			  * (npubkeys + 1));
       pubkeys[npubkeys++] = xstrdup (arg);
       return 1;
+    case GRUB_INSTALL_OPTIONS_SBAT:
+      if (sbat)
+	free (sbat);
+
+      sbat = xstrdup (arg);
+      return 1;
 
     case GRUB_INSTALL_OPTIONS_VERBOSITY:
       verbosity++;
@@ -523,9 +530,10 @@ grub_install_make_image_wrap_file (const char *dir, const char *prefix,
   grub_util_info ("grub-mkimage --directory '%s' --prefix '%s'"
 		  " --output '%s' "
 		  " --dtb '%s' "
+		  "--sbat '%s' "
 		  "--format '%s' --compression '%s' %s %s\n",
 		  dir, prefix,
-		  outname, dtb ? : "", mkimage_target,
+		  outname, dtb ? : "", sbat ? : "", mkimage_target,
 		  compnames[compression], note ? "--note" : "", s);
   free (s);
 
@@ -536,7 +544,7 @@ grub_install_make_image_wrap_file (const char *dir, const char *prefix,
   grub_install_generate_image (dir, prefix, fp, outname,
 			       modules.entries, memdisk_path,
 			       pubkeys, npubkeys, config_path, tgt,
-			       note, compression, dtb, NULL);
+			       note, compression, dtb, sbat);
   while (dc--)
     grub_install_pop_module ();
 }
-- 
2.11.0


