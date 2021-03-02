Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nh-0004eB-G3
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33808)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Nd-0004WS-1G
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:21 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53670)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NN-000074-AV
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:19 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxOu9041391
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=8/YISLjPI26W3eFmJP7cwZmpolzJFikpq6Num1AWptU=;
 b=I1uBY7klhwHYMPAUF7HizA5OcgoPa5cGB5rmTtD4Eh9f/7CxwWNgBPpmXMPw8otv7jBA
 7g89b5Rtk67+Ahv1RS7YnccYqmA9nGrIHDro6MKwv9R915n3CEehj8yXkftf7X984KLt
 Da47n/z82TlIBozXu3N9oVf58Fa3FTVllagvXT9TKe+N20YQqmEDdj87SdfB1P70Pzvb
 cUNSJI/B5iH/6wiDZIXfE4t+L9PgOwElp6ZGxG9J21/7CGN0hZT1hMTBBjCow93oqOIR
 gXzpMbDGKMbbFCcz4zQJmO6z55XQ+QXbeyoCWeSKM+3JbKa4KZzX4nkhsGggB5DoBk1k Ew== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r0g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:03 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12s3173242
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:03 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2051.outbound.protection.outlook.com [104.47.38.51])
 by userp3030.oracle.com with ESMTP id 37000xc0px-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CYdD77KwyvjgvK90zCKN92G/NCykoVfE5pJoICNlM1GTF44JKDtJdBrkYgBnHveO1U0n8NtihMnunuJKVPZXFj7yurJY6DbtUqvtB9VW6C7mIL85YQiHcjMCmjd/+OPx1wY94QF9a2DOUqqG+nRcWt2HgKw3ly03Z0RfOVtEocZYQHpGv2nFSCaL292flEAyJKs+NHBPdl36YNthLCyRuHaT676mL+PavViJM/YLTdj4ihLYXpCclfoOohpp61tnTHzAT95lXrDTMKYxXN34lGrqi/nMwPfjTzaX6+5UXH8fTtEVkpJ+f5BJsRNzqOCml7MXemq/jmIvLW3iJzV2NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8/YISLjPI26W3eFmJP7cwZmpolzJFikpq6Num1AWptU=;
 b=jX3siByXDtAu9S9s2+TDpFpcfpDOHgIvulY3Vc+c6mF/surerRgazSuHzsLwHo1SGjeRUpWBm8DDlv9RukFzPTYgX0i1rkBI+FnpoSfqCighANDvbX5pQ1kUMXpBoM/gjvLnoKnj54lDvu564Ks9hi23c0rHd+86LX/CqDv6BtJlQNSlriWHsRqwVhuNvcVAdf79MOxUz1BPi6uRWHw9kZtPH0GRMORv+fJUHFTnUfilMexOehnuPFVgWuAzGefN8FXJYG4lpKMuAGHvc8Os5dQ+FKfikcEdjjr5l/KoKAKEu6YR6kbdUGabBWrEH4aUIB3D6zifAbDJ5FKUQHT6jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8/YISLjPI26W3eFmJP7cwZmpolzJFikpq6Num1AWptU=;
 b=I1gvfrHRF4LW5vKYJGEzmW6E8O9C2bO+Vb/OTAP1AEKtZHQeASCbwljoEgp8qMx6NLZs9UGcK1yyV5+8ISle+F9IzQFHu4hA6F20otaerBexDyEkbq531nOChfams6zW3/xLnybHKtQBKMrGtaCzaYDBB2C0rE5LyPtU1FdScU8=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:01 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:00 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 060/117] script/execute: Fix NULL dereference in
 grub_script_execute_cmdline()
Date: Tue,  2 Mar 2021 19:01:07 +0100
Message-Id: <20210302180204.23887-60-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:29 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: cb6f6715-af36-480f-a87a-08d8dda57c79
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB193746C53777A4BFC496FA44E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2958;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 3xntZEY86h+c2Um8zhA24Ob70bXqpiiT5TTrfuLZP47nYeRk2c2BNMftvUw2O1NQb7dOhYqOzIfRQFy6v/tETb+puK6zyq5DyljmIkON6tKlLY49jhpQESC6FbzxdeiquhIF7ERwWak4s2GnQbYTeAXsG2wF9f4VbDN9PvbdlzUgQqSIrD9Brx12jdxoNh+Xc3jfDEJlyLsakN7Q73WEetGPfXh+U5V8/PPftOn/JPFUNgoScllCp7CRNDbYIu4nuXjbYjeCM3e237n9BFbofLQuI1xzzYxqLC+iY3KbBjheA8NBjKO028abNDHSqYA+1lIeASNnR/K8SbJCEgKL7Fj7mqO3//CD+Lw9SBkYuDfpOQrhxP3NPlejg0eR9aoskF+ObHI5GlzdXSTw/rkETvlg/I5dJgDY3nKXkiAM1+Z5DQnmBtC9nafSzKiK7InhuQ3RBJqUWzWSwsKLR8LxjphfnVH29PjctURWHFdu0shLVCicXHliqPE+Rlq3AvQNPwZ35iBqBwWkref3ia21Ew==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(4744005)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(83380400001)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?QQE7BiuCIUYLm+uqRYwxWUXdDsHL4R95HvBIYiYeHT2lvPJHGONkZRedVHL/?=
 =?us-ascii?Q?reBE0PgSmCVpbp94EoJVvzonNNBfLFp8OyPyMaFYP3Vayg0WwiVu9+bmtbDQ?=
 =?us-ascii?Q?iTvInrfCsafbdqj1RHl4B9fUN7PFxiRs2Gh8nPAncK26qugVBHxBiLPfj9gf?=
 =?us-ascii?Q?0eVynIxrLu+7yngkMtNQxTxfOEc5l3anCeZLDQ2ZOaILj6PRzSknRwTYOFhn?=
 =?us-ascii?Q?fsjYyhzyY71uXWcIAiO+xvmiVUJuWp2X3BcH53aFw1xfgfp2cwKFbWE6w0Ng?=
 =?us-ascii?Q?U1exBGoSAqdoKMHtnRUFFGIrHMZnx8U8eOWaUr7+wjhZ498ehVpeEDvgZW54?=
 =?us-ascii?Q?MYL1EevxbDH5p5Ph0uHuvAM9mx+6wSQF9kbd3s3Mq8+TCVKz+mm+tfhs2W8E?=
 =?us-ascii?Q?zjXn4AHPzgGIt4dxuvi8XnyK93F0/pZ5Qx+0pzhLIiDwqI5S5F3cYhq19b5a?=
 =?us-ascii?Q?vj4LM7RCs3Fuq9eo7e+Q64doh2/yAkDL198h3PY2xAXxu7oubLvClQWK5iwu?=
 =?us-ascii?Q?PGXZC3pMIu25FgfeSVdIYS2uSYu3e4aqXi8hPiJNi3SDOyPTU3gMbivj2YRa?=
 =?us-ascii?Q?utvikUPVZA2v1BhpJiTs8bs6VtW4PQpS01QplZaU2HwR4prpujpph2uBSmBr?=
 =?us-ascii?Q?Lsc2Be2spw/ZnbSAsnDIl4MmJ3eRlz1DPbpjokjTKocMZzkjhIV1fhNa9RlD?=
 =?us-ascii?Q?B6YsDdFpraRXLzXMItUzKnUUiSkk4GBw8a/CT63Wt6fLPy8b+SJzNk+PEcL6?=
 =?us-ascii?Q?FzIhAi6Vse0ny4OgFB1ywtFZ1M4bDGBXQwq3X6+JQTFL9fUaP9UVaXfnLIe/?=
 =?us-ascii?Q?v9YI4v+vHLZFy9sx8HzROThMJtqrJnocKTEauRsEoims+dmemu/O7NUagmC8?=
 =?us-ascii?Q?fG8eExX/dzurceZoxn41d34gM6Ku6p0S5c7Y1+ecv3PDiUy8F5ZJb1hqizBn?=
 =?us-ascii?Q?/GmvmwtVfLNOu70izuxIy1ims5lKMBwzDKX6Mx/6d+x7b+9CcVhqWWIaQM3Z?=
 =?us-ascii?Q?yzW9j5tQEisLGgSayg+LkjZ6iz9XO7fVyjKBtx5L6Ted1OIAE+0KTrmKFZru?=
 =?us-ascii?Q?mXnAbexzNLspb2oRfQNCCX4xE3513gqppJhX+ViDD82Gf0vQyRqtFUy5TCE2?=
 =?us-ascii?Q?yrVVKSNcZEbQsSHzdocvBBvT1xTZgkQTzDWhZd/lEkrEuHbRd6RjLO2KV4kg?=
 =?us-ascii?Q?jOM3XnoBVj12ioUzNqb5QDx7H4yZMGWcT9e/3ZCaXc29ZMmmbjENGjxx5FqT?=
 =?us-ascii?Q?6r8v0F567uO4cpVCxC4GdsQvA1ha60fs6Ee6gQRfSOp9/vfOMvv0yYO1dlcD?=
 =?us-ascii?Q?vgIOuNaNzcZ9nyu0nFQnYaVf?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb6f6715-af36-480f-a87a-08d8dda57c79
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:30.2804 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oizCSLEKvPtvnzLgup4M7M34rmnNMdD5Mq5nFQqLOI58WoZITHGFUziaHLlcD/d0NGVgk8SMqsP1tsvSPzTLJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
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
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:23 -0000

From: Daniel Axtens <dja@axtens.net>

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/script/execute.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
index ce83edd4b..3ad468fce 100644
--- a/grub-core/script/execute.c
+++ b/grub-core/script/execute.c
@@ -940,7 +940,7 @@ grub_script_execute_cmdline (struct grub_script_cmd *cmd)
   struct grub_script_argv argv = { 0, 0, 0 };
 
   /* Lookup the command.  */
-  if (grub_script_arglist_to_argv (cmdline->arglist, &argv) || ! argv.args[0])
+  if (grub_script_arglist_to_argv (cmdline->arglist, &argv) || ! argv.args || ! argv.args[0])
     return grub_errno;
 
   for (i = 0; i < argv.argc; i++)
-- 
2.11.0


