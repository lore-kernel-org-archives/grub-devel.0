Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lWhlb-00060z-BS
	for mharc-grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33594)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lWhlW-00060M-4t
 for grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:18 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:49054)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lWhlR-0007iL-7j
 for grub-devel@gnu.org; Wed, 14 Apr 2021 11:49:18 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13EFZurc046211;
 Wed, 14 Apr 2021 15:49:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=7nA1ioYERwVX7/hn3V0RjjeZ2bj9xDWj7PBzC8T5Zqk=;
 b=F8ymeDb4jJffq7K/jdtx2V0j6rX/lueKPiN3wZjCLjI/pNYSwI38J/ppIvCnKXlj1Y5O
 //XHUWmCpHiFKGZcYq1E565noHLjKCgCfVFwDUmxUAk7kvYNlQzEOANuuhFyh7rlS/FR
 Qq2uGK+5RbxiVZPZNIwbm8NPbyU+nUvbORl1DiFd+2duMOznVapp0uUlIh6VvRbSghGF
 pg9VNOR99k6VHhYpwBe9cMDr+2za+vRM4SoxjQJ/EGJKlAzmKPPWQrZk+bAjvl1uZvkZ
 FGMBsnellCQRcvG0tf4miORsf+cCp0N+BxvWbOLOh3AcPCBmxCfxxmF6yKqqcN81TuHS EQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2130.oracle.com with ESMTP id 37u1hbk24f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Apr 2021 15:49:08 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13EFZi2q088450;
 Wed, 14 Apr 2021 15:49:07 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2169.outbound.protection.outlook.com [104.47.55.169])
 by aserp3020.oracle.com with ESMTP id 37unx1gtpj-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Apr 2021 15:49:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XWuFj5W5CcwGS+BZZSaWhAu+iCJEL5BZNcJdvqCZUQPfBK/iBg08AyP7dcL7CLD9J8/ICGcRwFwxpEtsFSv4mhRQQaelqWL68ESjLqXEkzkJK9Sy1bxTPm4bxPhTDG0SZM5QaarXMQNlgeek+w98F1Ig0WMRWzJ4EaGbyAwrpvGyf40f95G4Gf0P5C5iCP/hcAYGjKweQ403SGIBtTxhWqJQr45sYAp8nu5RXtzvD6tlxtE3Sy+3ebf4yV85XMBQktfBlV5oRtmFAs9y4bdvxf4BOHPuyz4YiPYmHfHT/8vhgdE4BGDbWovcP7gz43yWWLLVw4ZaTpuBg7H+AcDp0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7nA1ioYERwVX7/hn3V0RjjeZ2bj9xDWj7PBzC8T5Zqk=;
 b=GeKr7ShSvr/zAa9Xz1OITT/jDrzEM2MDrIDwtA4Xq7Nr9V8bQZ3ZkQZxMt0s6nppzrUIXedUER3HJ1GskoRaAKC2Z1q+re4vltvi0xPflrUOSgZ6s9sew0EumSTdNH6byHSFhjmIgptCSIv1X1NvjGruwJUJfGUSFxyprVr+BVOXXLGN3OUonPwKnOy8ocvJHTmbJNonQWU8eQkl/gle2b+EDqPS6upruh3ep1WKdKEF1JG6+ptMmk2m7+TwzcRvuMbbxuR/+C5MLbXc+kTo9IvdY/HFqx1uhxDqtQbt5/n/6wimtdebsghJMFDY5G3e+JFvMvf/pkcl9GhBR6TTUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7nA1ioYERwVX7/hn3V0RjjeZ2bj9xDWj7PBzC8T5Zqk=;
 b=rOrikcMQEvemsO3138kauzql9pqhdOESUfljR6TMQR8iiqSi1qdrTrA91y3YYykRiY1Q86dgiXJiKYiXXqM7A8LbMgmOwk2Hvw14qyKef1wzqe1gmm18bmxSWVHPaIRxu0iUbuBm2I/20hx7vzlVs1eeM/EfIYSuwTXiO53PcrA=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5319.namprd10.prod.outlook.com
 (2603:10b6:408:129::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4020.18; Wed, 14 Apr
 2021 15:49:06 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4020.022; Wed, 14 Apr 2021
 15:49:05 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: javierm@redhat.com, phcoder@gmail.com
Subject: [PATCH 2.06 RELEASE 2/3] i18n: Align N_() formatting with the rest of
 GRUB code
Date: Wed, 14 Apr 2021 17:48:12 +0200
Message-Id: <20210414154813.11103-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210414154813.11103-1-daniel.kiper@oracle.com>
References: <20210414154813.11103-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0101.eurprd04.prod.outlook.com
 (2603:10a6:20b:31e::16) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0101.eurprd04.prod.outlook.com (2603:10a6:20b:31e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4042.16 via Frontend
 Transport; Wed, 14 Apr 2021 15:49:04 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: da850c54-dfad-4cc2-47b1-08d8ff5cd57e
X-MS-TrafficTypeDiagnostic: BN0PR10MB5319:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5319D61531E7AD20BEE46F54E34E9@BN0PR10MB5319.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1013;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: xI/iYnTNEcT+Yqf0vlCwLd4Uy/BgBli6ctgcGNtFUtiVzvc6L6BPGa/3GJqE942ZueInUcWr2gAf7JGMXThjw8s42RzdxL7P76iRJsAzpLDSOc/QfMDyzo2jtIAm+HpJqvMXHShBXz8R9y9SSwgkYJf5yhcarghPjcmZHVWCfu2zfnEWe43c/jnV3Q1OHgDdlGqtzP5C5eoRnP0vhubXIJXeNIk1Gk2szlUFWyxu7ZThHEpe8KV0tfjtRIZIWNKKk7bocVp7Z6D+xd1MPuNqslSj/eHJUdMRG+3CzukC92jGQ+qIRhHSegqHBInd0qnx0goxsZPRQHub2tal8Qoj2esRt1jXDHqaolBQDHPufDOz8GKu3SPNvYLEVwV9X5tBejIU1SfaqVheDt3ybLPIbLiQ6NJ9DmRJNhdhRVTaJTTljfVN/JFm0XkVjD1uEfMcWWRFTzZhH/Cf/WPXem1IE4dNv8OY7uH5lv6CqxVSv/xUsxLfH4/ceJrcaoAOlFd5cg5971N97dJpLQVv2EuJT5ROljaxLhGu+AXks8YgzC7x7UbTjsQwHgd8XPg93eS9q9iIa+IHf4OqkkQ5xxcbkzrfPYWIZ7ayAkxBqvFqVsGq21m6C9FmXJDTDRPJW4ecKFNvDUJvC6WjGKgHibC/8w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(396003)(136003)(366004)(39860400002)(346002)(2906002)(52116002)(5660300002)(44832011)(16526019)(8936002)(1076003)(83380400001)(186003)(86362001)(4326008)(6512007)(6486002)(66556008)(6666004)(26005)(36756003)(38350700002)(38100700002)(478600001)(8676002)(6916009)(956004)(66476007)(2616005)(316002)(6506007)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?shL6k6Fze83KCKBDEhCRmfaWRCgwdzBENmY4nZMovwSWyf9YBfGNHZcRdHno?=
 =?us-ascii?Q?H6JifHsHyOkdCVeFy525s1VpQ7lKB4A9nSB+NgMaay1dTKCc953CT/KSJO8q?=
 =?us-ascii?Q?FtTwmEVoikAMHjaPclLbloba4Ko+kRjodu6pEc6zW4FzqajD1S+ho5qxEvCA?=
 =?us-ascii?Q?QVggejpJHsxBGhXO24EOkRrZEJPmRkU4nt2CFefj4IgOChWgJ8TMRL7wgm4w?=
 =?us-ascii?Q?+Q/8Mg9ho6sgRbPp4fNixQnYHT0fADyFgsvLPfvY9RZ6PL0mtmpN+/O5HlrA?=
 =?us-ascii?Q?3kK9AFQ7IzXWq5so3IgCspmKo7ioFqUWeXXkuIqWpyMI8BsoJA/IF0tb2m1I?=
 =?us-ascii?Q?SaPSh397Xy8VnxMFyB2WeYHB0IAWzb1u8ueC+d2sUxngC+MdOzSKXx1eokUs?=
 =?us-ascii?Q?qrinUp4Dw0Cmg7ycXy//KsOuj4psl7u54mlWrnh2ymItKBTUKHLDZ/gdlNO/?=
 =?us-ascii?Q?5LBGVRNIOuLkBwkAZ19Ix1R8kSl6mWQDEj1x94KdFgkRjO7VRbDj0C2KEtIX?=
 =?us-ascii?Q?NyTol+solzoOx5TUaWPc0AYpYOadkMddUqYUHf6wWl8wJ3YMaHcBbhBY6es/?=
 =?us-ascii?Q?6kJ7Xv82FnI3N7KFhOTWy7lLJ239EU9PjduErIG+bO1jVm7uQJvZVkGjVYAN?=
 =?us-ascii?Q?cJA9XrA1k18k9yA91PaSpgoXtasr66qpUozWgHzKSyvq9Nb0Z/V8AYP2ivdl?=
 =?us-ascii?Q?p6fUx8AV9XQ46ADAj7gmLnX0KCZOtLmyX3j9MNNCBaaXT23ruh5Fyo5gt/hn?=
 =?us-ascii?Q?lFk0GKRG/J6tMPDgtsDO2lIppGqvL36gFntjmKH3tL17/Eo3UoOjR2GHbBa/?=
 =?us-ascii?Q?KKcBEE1IX4lNgg/xotFPwiJwKCZ93TXjuw33w1KMORaZ0drpG40Ocy42dbqN?=
 =?us-ascii?Q?7EQwI+nduxc+24IuoXNmY16cR2GsSoKiOlkrx4jq54rsJr6ZDCfWhzMsL9Hr?=
 =?us-ascii?Q?T9WPuAATjPAJYkrZbs8esV0ef1b2wIHAdMV0GtfipzOJZFmBjkX8tsIwqxuy?=
 =?us-ascii?Q?tGt2thJ/5Zep6HbLHlt1frDXS36vx0iXCSrUz0G3uaRIJcRlmWp5cjCThJw4?=
 =?us-ascii?Q?6F1um2dF1aEUhoiJs9TSjgJwMBXbwj1Sfk8DjkfIJ5tNealSJErojPOMRR8T?=
 =?us-ascii?Q?bSNML65zuJIaZmFRtl8r5wvhONxR25UVY349H80dX9zG+yArX6CjZf3aCD8Q?=
 =?us-ascii?Q?wp+iFyIbzTrTJtunpPyl8342ut/brfKu6V9K28yG2s13Ivj91EJtw71IzPa8?=
 =?us-ascii?Q?vcsb9gz4pqU1wFDj/MihUsO/s4lverKNRdm5siMeRvhvTtjVEuy0i55G2+Q0?=
 =?us-ascii?Q?UxKgl4uf5gSnnfXCJHLogS46?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da850c54-dfad-4cc2-47b1-08d8ff5cd57e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Apr 2021 15:49:05.8641 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GGnHoPNAcRyQHBs0QlfdLTUb+d50NaBZjwy3hYmWEYEarYbYlnVj+DL27DrlHcnvnLTu7X0cNmFeVHKXpYWLvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5319
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9954
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 mlxscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2104140104
X-Proofpoint-GUID: JCiqa6Ar6pZ_gLrxtx3an_bT0StpFK3r
X-Proofpoint-ORIG-GUID: JCiqa6Ar6pZ_gLrxtx3an_bT0StpFK3r
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9954
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 priorityscore=1501
 clxscore=1015 adultscore=0 mlxlogscore=999 impostorscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104060000
 definitions=main-2104140104
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 14 Apr 2021 15:49:18 -0000

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/ls.c       |  2 +-
 grub-core/commands/terminal.c | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c
index 326d2d6b4..8e98c73cc 100644
--- a/grub-core/commands/ls.c
+++ b/grub-core/commands/ls.c
@@ -70,7 +70,7 @@ grub_ls_list_devices (int longlist)
     FOR_NET_APP_LEVEL (proto)
     {
       if (first)
-	grub_puts_ (N_ ("Network protocols:"));
+	grub_puts_ (N_("Network protocols:"));
       first = 0;
       grub_printf ("%s ", proto->name);
     }
diff --git a/grub-core/commands/terminal.c b/grub-core/commands/terminal.c
index 3002186d2..37e0ab8b1 100644
--- a/grub-core/commands/terminal.c
+++ b/grub-core/commands/terminal.c
@@ -87,7 +87,7 @@ handle_command (int argc, char **args, struct abstract_terminal **enabled,
     i++;
 
   if (i == argc)
-    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_ ("no terminal specified"));
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("no terminal specified"));
 
   for (; i < argc; i++)
     {
@@ -241,8 +241,8 @@ grub_cmd_terminal_input (grub_command_t cmd __attribute__ ((unused)),
 			 (struct abstract_terminal **) (void *) &grub_term_inputs,
 			 (struct abstract_terminal **) (void *) &grub_term_inputs_disabled,
 			 grub_term_input_autoload,
-			 N_ ("Active input terminals:"),
-			 N_ ("Available input terminals:"));
+			 N_("Active input terminals:"),
+			 N_("Available input terminals:"));
 }
 
 static grub_err_t
@@ -258,8 +258,8 @@ grub_cmd_terminal_output (grub_command_t cmd __attribute__ ((unused)),
 			 (struct abstract_terminal **) (void *) &grub_term_outputs,
 			 (struct abstract_terminal **) (void *) &grub_term_outputs_disabled,
 			 grub_term_output_autoload,
-			 N_ ("Active output terminals:"),
-			 N_ ("Available output terminals:"));
+			 N_("Active output terminals:"),
+			 N_("Available output terminals:"));
 }
 
 static grub_command_t cmd_terminal_input, cmd_terminal_output;
-- 
2.11.0


