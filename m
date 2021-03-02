Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9M0-0001Vt-3s
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60842)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lx-0001QZ-Mu
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:37 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:54806)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lv-0008HN-HS
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:37 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxoaI180741
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=tu6cycnTTtEa/aZ/LMavk+UeP4TrWuxusMBq2yBZ1cw=;
 b=W+fp6KMsZWVFDefg9Hqq7sUm4pMBKFVz0R8KuyDmmNJn8flH2kYfeFrmkQFu30Gv4Amg
 9vgehM1ccpHRESmTg7yZCj0/6VPV329JLRgk6d8wIrSZ+qjb2ZyAvG02hkFFdJlQQ/7P
 Odd0xiTQNZfbygDv054lkp6XFvvr4VadWR/QwCnRTZlatbOJjpECyd244rP8AN1hVcHk
 AhpmOj4TnnKSAdV1/U8wnbvup7ECUozcViTuvQDI48k6eyrlPQL9ocIByqJzrJm+V1hb
 iSwF/Kp8g5v7o5hKARmCTj2QmKVMQeRZzBCTpyzjQPcD4Oic2OVzlLxSA9CV15C+ckAB dw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21j1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:34 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13xJ135258
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:33 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2043.outbound.protection.outlook.com [104.47.66.43])
 by aserp3030.oracle.com with ESMTP id 36yynpgmg6-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RUc8p71KavEY8Xj+oGkTAFT1XjZIkcOBMIYAm4n8A2Y3mylIoLV/qNFcYenHEXO0tEy+V4a/8WoeDdg5BQPCN0/cV8BY+BIOf39jSVyn+PLxJYeCCfQNVEQXTYVS+qyK0gQdGeS5zNXj1PKFM3TYBKJBaP8Upb6Vk2TxP1O2ki1AZ8FD2y0caol2orjnR9k4jwrzlM5J0CPugXwDMNxeyPkbMC++xVrdEMlGhO0E2Kx4NiLAviZVy3+s6fsdJDjp/G5Dfz4UTHaFctXYPXtou6+AkDzigkIbpf9deeS/1HFcjcVAvV1QbJR5Dm53NThhbq/IUXoOm1fkHQ5iwAzstg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tu6cycnTTtEa/aZ/LMavk+UeP4TrWuxusMBq2yBZ1cw=;
 b=ki6H4paF2+0apB4jLG6qGeuvVn7Y/8akdrE7am9ydm5kUgU5eJUb8teuMuJ2yMSq1KZlRKSzDPpjqLPpXyfibMD298INt4bMp3I/NMUKQHgcDuF94ui2/J/EUq44oNhFv+Zf5v0VRfQdMSgZ1A1S05D6HEaaCZML1sX0kskeQHNazVbXFgYUNL3nUbvMUpImkeq2Ka7mrl9uETRbUPZ7O8k4FcJi9mu7J7E2KlAXSgGqjVKCu2eN3XOjhwznzUjNEDVUgnnhycgXlluRQ36JCQcFyqWTSaZ5y+WFWLmEtw5pEwyNx2OjVWdwSSsczu7Vjj+mEiVM6YLd4xRshPLK/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tu6cycnTTtEa/aZ/LMavk+UeP4TrWuxusMBq2yBZ1cw=;
 b=UkVapwWlZYN+FTOdPJqfKOR8n0cz53qkJ3VlaTRNzC4g9kwEnrohoFQ+J6ZlFWdEZogv0/EEJ8poS3HS0MO3+HNJxJk38Js2O6D0pzuzclzavyI/8qyJp5r672a0eX4NCTO5tGJ6yKJI2tRIITJ8RnMlisWXwbBv38aAlkPZF18=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:30 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:30 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 009/117] commands: Restrict commands that can load
 BIOS or DT blobs when locked down
Date: Tue,  2 Mar 2021 19:00:16 +0100
Message-Id: <20210302180204.23887-9-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:30 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 17f0829a-5e69-4364-a4e1-08d8dda55909
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB2723FBEFA3B0E34038F8D75CE3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: xlmZ0VyrzJ8Ypj1z7G/dIju2P4HB8aWDj3/FEIKt33RHE+WKHncTuJPvTH/aH+qBbpQsFIuNs+H4pAMG6eI87uwHLMwqy46L0V5kCNqNF5gLIOnh/nCm1bIHX3egn0uOdHEuGedrMt4jq0YIkC/0+SL5q6z9FLKUNh+DA0jmsHDy48fvj5YiXy83//qGhGH61qBJD9fdAXzlclXnYfo7cg88qlBJJygrNfVDaE4TdCzqV4ORMtaM6947iqOPjJJA0n56pOJ/cw9M0KmeSzLSlL2Qf2SuJJny8EnEQMi8ytLvv+6yLQ7NZbn9Fm7RKOSbiWwgK5WrSkKdIb3VwnRGM+7Sv4OBu26p9ym0t9G7santX1BbYfRy76jLa01L2YcqBdKCuaPQ3dzcEoSXCp/WBTLQg4L/u5U2aAweqGbf0kAOhaJAMeaVYyZSvJEeeiE+rZWC8oCmG8VQcipqM1pGzw9ZMBy0spK3WA03bALQWdJrEaxLn6/DYmaxmqPzusNOKwb63cXkYFhzmw212O3cwA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(15650500001)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?zEJlFGQcT2fRF6pF6oqQaZAdGTQI+vcbYAoTWNAOhPtxUu8XBvTWepx8wzGM?=
 =?us-ascii?Q?jMaJB0AfqYghLi3kTjAaNvkK51Z7WXsczNlh+NqG+DySBflBiF2I09nCiUYR?=
 =?us-ascii?Q?wL+1CfuHnbl/EfEMyHSP2s6z3P58uaGt/Q4mWtxzyb7mulr0GtzZCVzsozqE?=
 =?us-ascii?Q?WNuy20vKw32WY2JyWCUthfqubRuA8EAmt9aV0GUfDQZozavGNjzcjljryUzg?=
 =?us-ascii?Q?cK/fIdq13CIejWycgZUvo7+VqHGmXHC2ldW8KeDs8PB8Zp624wWqxbnoX1BR?=
 =?us-ascii?Q?+03qPLTaqI4uzl/FJsy08pMHn030/e6oYhMejYq+dsaMZE08t9Tf+ns92a7+?=
 =?us-ascii?Q?3RjMeE3oJ7VAL2VhdtSsxUUFEdFu0RKulmOvkV3uBfZiOQjyYmktTyoukSWj?=
 =?us-ascii?Q?AzX4WTAX8/u+HXlTaeyhIk5Xlb9XqGIW2HFiRqypRBE8jaPj4Wj4UBu+xadd?=
 =?us-ascii?Q?NFAX/23sWoJX18p28UPa3SpsZwb3hwG84olITUSO3FfEfZo6ZHTulSKmXJUt?=
 =?us-ascii?Q?2movGxIpaCfZ6IRQ22SBaX7aS1UH52uyIg+MgWNJq+ycNswppBYO9OsfxsQK?=
 =?us-ascii?Q?WLG+6Bylc6i3zodnO3SOvt/dLmd7wxttn+gLPHzrsain+PnctzkJrNjQqwS6?=
 =?us-ascii?Q?N3kPCV5M/Cg4PyZ4Ops7j/La6slaFdOm2c3cvIjwKMSL3NV4cEpDurg+y0wa?=
 =?us-ascii?Q?m5jCOzNsHfTRGoK+qGoTdm+lYf+6yosiFz33cjzDUlt5ZgfXiEzfUdLeQtYt?=
 =?us-ascii?Q?UToyPkUB7d2pGlFvzmrwFfB7/7pNqkruond19vtgS/wXlLd+3mMIw0WynV+J?=
 =?us-ascii?Q?jAE3DZMDptQfUHAWgacPTHNrBCyEaXhuvIbvnfrnYCWq35vws3rGfEATIlTn?=
 =?us-ascii?Q?c8dvhqoGVOXFbBR1vs/+6w3pnVzlrC1Mf2ALUeGugFuZJQl5z+SsWgVdVfpr?=
 =?us-ascii?Q?1mlilhmmCMgvsEOUm7+WOKlQkLN5AW9ze9yf8/C6nMU311pfbodyW8havaqk?=
 =?us-ascii?Q?qOujs1SXQeCQRc0vTdIbfu6dawmhdDFY94kz/q9v3ecIpNgTaw1MhMyeJM1q?=
 =?us-ascii?Q?kcn6lHVi/j7lSTpQwmaBjQ0XTG32Ln+cPZpWyKg8SvCc1PWjey9D7ZAdeoti?=
 =?us-ascii?Q?t7da3nNgPWft10tHX2OsAGF0FpE8y9+4WrH7cuWf8EdeqvLgYtrxPBgxthY+?=
 =?us-ascii?Q?0KigL/yIsTcj2T5jQVUQ5VKOZEpB66PS8vSA29USod55CMRkxdkQeQRqUL24?=
 =?us-ascii?Q?Irg/tHQseZBBTFg+cAvPeKeHYRrMautS4PCHTDXo6gB0znvXdzBFe55bKtVP?=
 =?us-ascii?Q?2VIEAhaXvqJUEovO5dh4c/Qg?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17f0829a-5e69-4364-a4e1-08d8dda55909
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:30.7500 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7lm3HbEkiqIdE/sJnQRqhCWSPoePAxYLNp2NlD/1qMbhT6LK0LJeGZlM6AOehQ8qYg3ZEc5COqG3HclAN5wp0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2723
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:38 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

There are some more commands that should be restricted when the GRUB is
locked down. Following is the list of commands and reasons to restrict:

  * fakebios:   creates BIOS-like structures for backward compatibility with
                existing OSes. This should not be allowed when locked down.

  * loadbios:   reads a BIOS dump from storage and loads it. This action
                should not be allowed when locked down.

  * devicetree: loads a Device Tree blob and passes it to the OS. It replaces
                any Device Tree provided by the firmware. This also should
                not be allowed when locked down.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi                    |  3 +++
 grub-core/commands/efi/loadbios.c | 14 +++++++-------
 grub-core/loader/arm/linux.c      |  6 +++---
 grub-core/loader/efi/fdt.c        |  4 ++--
 4 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 5dbb02f1c..91666781b 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4324,6 +4324,9 @@ hour, minute, and second unchanged.
 Load a device tree blob (.dtb) from a filesystem, for later use by a Linux
 kernel. Does not perform merging with any device tree supplied by firmware,
 but rather replaces it completely.
+
+Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
+      This is done to prevent subverting various security mechanisms.
 @end deffn
 
 @node distrust
diff --git a/grub-core/commands/efi/loadbios.c b/grub-core/commands/efi/loadbios.c
index d41d521a4..5c7725f8b 100644
--- a/grub-core/commands/efi/loadbios.c
+++ b/grub-core/commands/efi/loadbios.c
@@ -205,14 +205,14 @@ static grub_command_t cmd_fakebios, cmd_loadbios;
 
 GRUB_MOD_INIT(loadbios)
 {
-  cmd_fakebios = grub_register_command ("fakebios", grub_cmd_fakebios,
-					0, N_("Create BIOS-like structures for"
-					      " backward compatibility with"
-					      " existing OS."));
+  cmd_fakebios = grub_register_command_lockdown ("fakebios", grub_cmd_fakebios,
+						 0, N_("Create BIOS-like structures for"
+						       " backward compatibility with"
+						       " existing OS."));
 
-  cmd_loadbios = grub_register_command ("loadbios", grub_cmd_loadbios,
-					N_("BIOS_DUMP [INT10_DUMP]"),
-					N_("Load BIOS dump."));
+  cmd_loadbios = grub_register_command_lockdown ("loadbios", grub_cmd_loadbios,
+						 N_("BIOS_DUMP [INT10_DUMP]"),
+						 N_("Load BIOS dump."));
 }
 
 GRUB_MOD_FINI(loadbios)
diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
index d70c17486..ed23dc71e 100644
--- a/grub-core/loader/arm/linux.c
+++ b/grub-core/loader/arm/linux.c
@@ -493,9 +493,9 @@ GRUB_MOD_INIT (linux)
 				     0, N_("Load Linux."));
   cmd_initrd = grub_register_command ("initrd", grub_cmd_initrd,
 				      0, N_("Load initrd."));
-  cmd_devicetree = grub_register_command ("devicetree", grub_cmd_devicetree,
-					  /* TRANSLATORS: DTB stands for device tree blob.  */
-					  0, N_("Load DTB file."));
+  cmd_devicetree = grub_register_command_lockdown ("devicetree", grub_cmd_devicetree,
+						   /* TRANSLATORS: DTB stands for device tree blob. */
+						   0, N_("Load DTB file."));
   my_mod = mod;
   current_fdt = (const void *) grub_arm_firmware_get_boot_data ();
   machine_type = grub_arm_firmware_get_machine_type ();
diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
index ee9c5592c..003d07cd8 100644
--- a/grub-core/loader/efi/fdt.c
+++ b/grub-core/loader/efi/fdt.c
@@ -165,8 +165,8 @@ static grub_command_t cmd_devicetree;
 GRUB_MOD_INIT (fdt)
 {
   cmd_devicetree =
-    grub_register_command ("devicetree", grub_cmd_devicetree, 0,
-			   N_("Load DTB file."));
+    grub_register_command_lockdown ("devicetree", grub_cmd_devicetree, 0,
+				    N_("Load DTB file."));
 }
 
 GRUB_MOD_FINI (fdt)
-- 
2.11.0


