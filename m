Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PB-0006kc-UW
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34528)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oo-0006T5-Rg
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:36 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54166)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oa-0000FU-7V
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:34 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hx8eF041314
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=0R70srzrUoOt4n1qlQdeS9V/w5oBdIahB9hvq2TB9DM=;
 b=H6/KClLOGsVt42DFVK/SLXs/14sCLtH/R5MYP/7PFGPbBsrUtIHM/MAabCnKsDItVVcM
 khbrs2qmujfkTMcJX25gzhs1MAHmHzdgmACfoHlCNB8mkqLhx56uxV5MbHRp+c47OVxR
 ZyepLwZveebjsqi8SaRjDh7pjsxj8VV9J3Q2Y9i/BemSgrc+hJ1xaz6htV/Mri2Yr8T/
 KJNTgCQBr642G1a2TWEkV0M1owuLocrx0tclOI7xaETHoxUYigz4MsOJWUWlGVw6fhIA
 rkWU9BhjVFdyYKpwzFUJplWj7KO3SmYeJP/m0VMzRYXa0haQyaWWIoMnDjflR4Qxndkd iQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r3p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:08 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I54Tl151176
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:08 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by aserp3030.oracle.com with ESMTP id 36yynpgqhh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mT21NygtPtzezg1QsSLvqxO6wXZ9WXfTb4kOsFu4ELB72zXdyFGVhaCa4XFay6duqj/crW4Ch8HeYzoC2Gn6hSN8TONB/1GtVjcxL8FKXs4ShWWEF2K7yxuTYxwJCtANeoXC4jXpxPHAwVZ45Oqe+Ny/JyNHQA1PHyUDxo9CE2tNlWGdpXoH6wOnEUqE+TCVl65Krt3kmlSav3AdUTEq61Z38DyYOVMRJcfnEpzU3k2NQlpwuZ7KZYdkqGes/DenRdBsN13YCy6KOZhVRBRC/qei+dsyO7zKN67Q2q+cilMRep3XRKFwHO/5GGs4tZzePiEEDUaEryCcd7X0emZVIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0R70srzrUoOt4n1qlQdeS9V/w5oBdIahB9hvq2TB9DM=;
 b=XS743PrC5uRL76io+p0VdHYVsHxwDzeNff8M0qaok8f7EPJ7ZPgqwQQ7VbFELZrVHID5vU8br4Pl7tKo8i0z+/7FufQBwLkOMJVJBBbUJ1f8RwRLIkNnbM9z4f7hqa4zGzV6D0PCv0WEegaAX0jDMcWTaD+chPlomnSZ4AaPuptRMYYW/qADRInfuGDPfPxRY05vZWlZM/xBJbHJxLBYrv8nmCtt1yMrml9/bZZYSKhtEG1vhvyLpyovqopCKrp+vdwGwVLfv81AvnCLDLF4/YsnkXBaIwy5e5wBNuWx900oaAM6DGyB9jLt7zGfTQW7hQ5Qu8bTzN3bu0gW2UXceA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0R70srzrUoOt4n1qlQdeS9V/w5oBdIahB9hvq2TB9DM=;
 b=LE6CKPMzsOIREc71xBiCdpzpizFib27tvhvYkdef25rbZZ/OGQ6MIvwcrnqcNc+Fp+1qDm+3rTvxxFZuMhqpuSLcFictm3OlRctH1wwgAo1ZTLyIgi3Es6DEvFkwsyC+IafysZj37QMaUx4zwZ3RXBI9eHWhGddgwqV/9MWJqjQ=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5256.namprd10.prod.outlook.com
 (2603:10b6:408:12f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:05:04 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:04 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 095/117] kern/parser: Fix a memory leak
Date: Tue,  2 Mar 2021 19:01:42 +0100
Message-Id: <20210302180204.23887-95-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:01 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9924f54f-f29d-4f46-41a4-08d8dda58fbc
X-MS-TrafficTypeDiagnostic: BN0PR10MB5256:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB52561ADF7B6FD916AF08748AE3999@BN0PR10MB5256.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 8zSb9gCIiyWEe7t4zga8htAtzC81rDRcl/WS6NIPAkfoueUA+5eirMeZHejHGIrGORoC4PgOn23O3mpWCQzezYClijU6b0qj8t9YetLH6+sY2rk7V83BqI/solpO6BDh/UwxHSlTAkMaYkcT1SMqoqzTFWKyj3RrMe6Gyl0kyMyd7y7yQvx/u8NJsNvORLV6PVWZP30HGwFAzxKoHJet/Iu/ylkWtHebN6gUD6w6Z9utT17yar1awPxliYC/NrhiQB+VvIX1GjfoapvA47O8PONFqtzH/V4Gt/dccx3f04EnEqoyFZo2Ga+icR/8bpTJBU+VtTchwx3eWCz0wuwr5ZHyWY5rkjTzUmEWfx7j+WPxefmwf//B06iCZ92Avqp5zgrwyJBX4oPBr7ys3vLvEPn5r08HHFJHhsIeqvniWSyXNEJhiJqIYjbIqAFVQzZMjExW3xEt6G467fdFa552aj0eLJzcRAfzQFzV5NudXPZ8PPLMuxzSvraxrzZJdt+Ri5YKae3sHuRpbKcOSbhyUw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(346002)(396003)(39860400002)(136003)(5660300002)(6666004)(2906002)(52116002)(83380400001)(36756003)(6916009)(316002)(6506007)(1076003)(86362001)(6486002)(8936002)(66556008)(26005)(8676002)(6512007)(2616005)(956004)(186003)(478600001)(66476007)(44832011)(66946007)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?rbewuechACwjryOyHyuZ820Yv0bwVnR5KGjl7fkLmHwxMcMYMALQtHxuGFl2?=
 =?us-ascii?Q?+mpAWlA1/RNpL/qv/LT/fxZM/f+rbge+toEP7cqDNBXrYPxEaV9RRIgFEGZw?=
 =?us-ascii?Q?5AGQ8Ch7++pnONvJTKKXVe1wMftP3jA0CF+OjQebzzD1l2PGFqXPgPzBSNqZ?=
 =?us-ascii?Q?cUkMB8+crzUV1odjJlay1oEczWGoHEWsKF11NSR5LsTgLnktyd/+BGFpmD5M?=
 =?us-ascii?Q?Nz7CpT4p2U1RQyo9LFyUtSe/K/pV3U7lxeF0v9XPXN00u3YCBlK8lNqZOKHd?=
 =?us-ascii?Q?9JOIjjiVWPtezxUmv+G21/mFDRc7ps9LAYdvkTLhPo4AvuTwiC/tEKXTm83d?=
 =?us-ascii?Q?26WiXy1n04CeNBxHtnhwnagR/YV9zT3u7jjm+cBqZJNREGnb74YcT5hTIsT9?=
 =?us-ascii?Q?JsdtoBje+dfAKcEmkzhl/xPIqk/L6z4QE+thh+Y6BAykS4mcRjW8sHBrAuAL?=
 =?us-ascii?Q?RnvgL/OyCuEhx9mCHk/t0ZcXeDuKj5KfcFurCXQ9x5i/akKNUt7XwNy0uh/8?=
 =?us-ascii?Q?WxkJorIc+Lh9WwbWN/Lbab48YxNJ0DYrDNKrXyIdyraemlSThyj9G7wX7dvS?=
 =?us-ascii?Q?wFPXKQ5suI7GzOCEDRyUPqqxevcSFUAX2y7pkz9JKtlQOOfYSQ77xsH1sgDo?=
 =?us-ascii?Q?UHLysAxmRsvuVa9A+PCTacvF/yprKnPVffkxN47YZg2QGrD/KR7fDzjEET5X?=
 =?us-ascii?Q?HfWGoFxRzIXUhE6uWR6IqLlF4SZY7xy858lymdMQBVvL71vtQa4C7VbqLFkE?=
 =?us-ascii?Q?wafeV3lS+FWKqDf/ZrZkSuC9g3XqfDCeKmeuGhPVrp37TIommt0G1aOPIVGf?=
 =?us-ascii?Q?iMxmZzXbPjLA57wf8e2HiPuGksA4h6b6I5+6pUb/BRoEvVksajwzKnc6Ahfh?=
 =?us-ascii?Q?Z5C0nDn777EBPPQYpu61byXHCrAlN2R872iScqrqQxZFGhCqUC3i6hkU6Ahk?=
 =?us-ascii?Q?+DU7r/Gya3ly1+VYGCSkhipXqJmr6C17czIsIK1AQFZbDtBVuXUqUhXyQsIA?=
 =?us-ascii?Q?YYChllQ/5nQjDmQ/eG20XcYByjTdJa6oBI+n9dp9OzIU3Db9MqatK9tfn/iD?=
 =?us-ascii?Q?UvXcX1XtM8TiTbMqZwgIT5G44yN5CfzUGTVZLNI3AStr7NmNmGiNfK7mmwgi?=
 =?us-ascii?Q?cmgR1MiMs6es/BDHnemzE+oYucDp8EYYBtJiAETcKLpkwVZ3I3pfoFgJE+8m?=
 =?us-ascii?Q?Z5y4CDvx9kqbNw8HtzkEk1GJkFxSMTvwdvY/Bm2Ca9a6gnZ0xLTFiu1cVvU+?=
 =?us-ascii?Q?xRsy+zqFuy1tAZyt3jtuy3+Fcg3xx7MlhDaUqQuVCRCt3f969ezxreUZYff6?=
 =?us-ascii?Q?JzJVbz2p3eJYB/LNUavpUdVK?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9924f54f-f29d-4f46-41a4-08d8dda58fbc
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:02.4846 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AybWtEmgxnbFLIRhhySVeWFuk3EBSAiw5B7JZf4LwRX+sbZmzdUwdVU/aAk3Gx6WagqSwIUx5+BLfXImvrI/bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5256
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:36 -0000

From: Chris Coulson <chris.coulson@canonical.com>

The getline() function supplied to grub_parser_split_cmdline() returns
a newly allocated buffer and can be called multiple times, but the
returned buffer is never freed.

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/parser.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
index d1cf061ad..39e4df65b 100644
--- a/grub-core/kern/parser.c
+++ b/grub-core/kern/parser.c
@@ -140,6 +140,7 @@ grub_parser_split_cmdline (const char *cmdline,
   char buffer[1024];
   char *bp = buffer;
   char *rd = (char *) cmdline;
+  char *rp = rd;
   char varname[200];
   char *vp = varname;
   char *args;
@@ -149,10 +150,18 @@ grub_parser_split_cmdline (const char *cmdline,
   *argv = NULL;
   do
     {
-      if (!rd || !*rd)
+      if (rp == NULL || *rp == '\0')
 	{
+	  if (rd != cmdline)
+	    {
+	      grub_free (rd);
+	      rd = rp = NULL;
+	    }
 	  if (getline)
-	    getline (&rd, 1, getline_data);
+	    {
+	      getline (&rd, 1, getline_data);
+	      rp = rd;
+	    }
 	  else
 	    break;
 	}
@@ -160,12 +169,12 @@ grub_parser_split_cmdline (const char *cmdline,
       if (!rd)
 	break;
 
-      for (; *rd; rd++)
+      for (; *rp != '\0'; rp++)
 	{
 	  grub_parser_state_t newstate;
 	  char use;
 
-	  newstate = grub_parser_cmdline_state (state, *rd, &use);
+	  newstate = grub_parser_cmdline_state (state, *rp, &use);
 
 	  /* If a variable was being processed and this character does
 	     not describe the variable anymore, write the variable to
@@ -198,6 +207,9 @@ grub_parser_split_cmdline (const char *cmdline,
     }
   while (state != GRUB_PARSER_STATE_TEXT && !check_varstate (state));
 
+  if (rd != cmdline)
+    grub_free (rd);
+
   /* A special case for when the last character was part of a
      variable.  */
   add_var (varname, &bp, &vp, state, GRUB_PARSER_STATE_TEXT);
-- 
2.11.0


