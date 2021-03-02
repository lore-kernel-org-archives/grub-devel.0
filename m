Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MC-0001fS-EN
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60892)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9M3-0001XF-MS
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:43 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:52740)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lx-0008Ho-8V
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:41 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxWkM041447
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=sa1XhAphgIn3Su6klJd8vU1UWUMW8jFneYafTg9Q5Ro=;
 b=kfZTZJVRQ+IThPZHQcwhUoRRWR87f43M7kCtl7hQSs1gLgJILus7MjjhjtdG3d2VRtJ2
 oiV2JUcponxVn8/HmRNYfPtqqaI3VQKkZoCzw1845zSLUZiJg7bKUlB1AaFPMmxPrC5j
 9jpP9H5jTaYBy6SDQQC4UzWmJF6Ujz7x/IaR3udlSc0ak5ndeJB0DBr5YrUPpa7ZZXsO
 q4Yh8Dj2eSVdZNiK75IcasyrepljhKRVoUkuU0ZgNh3JMatWvlWjgwkO7jhZPcwoEiTj
 /pA9vIwo19KKOr7n7t1mzbgt7touQFh+UeWlsK+kta1rUpnOlmT7mMLaV9Drl+SmDH3J aA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8qu4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:35 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Z5m067616
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:35 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2168.outbound.protection.outlook.com [104.47.57.168])
 by userp3020.oracle.com with ESMTP id 36yyuscc7s-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Y9VfC8Fun5nQKSUpNc/DDsPXk2p9EunB8FuF3Czd/rQ2i+2d6q+tJpQNOMhUjvz1EIzGIZL4JKjyCBlm0J2P9rXFcEj4BbgFPTPEE4tiDOkqor7eH/XiAuB975W+gG+/R6iWtN6qVXCXL+T/5a5s9gM1m7wpmeOfiOiKNejDE9Dqp1wL2mWc4iy5uU2WEE2xnY23YQcUiyuajpumQoQYvO+0xLyoo1YY2iZNk//qbIYSrrfJOswAFXT9Z4+I3D8s++0+1ZmVbajf4gPYZ2Vi/TzkmFOlxnuEGYt8E3ubLQVUtSmhJTMNrr4nzj87WHH1TbL13blmUGjohZz9iolEng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sa1XhAphgIn3Su6klJd8vU1UWUMW8jFneYafTg9Q5Ro=;
 b=n8v9gq9q6i0quYbeZGZ0YCGWITqNguP6Do+HoPo/AjlIxS+AnSJPWocuE7YAdd49+4xrXdVOcYysjsADct79JUBVlsVMCw7t0jba9CoWWTJcrkzF3k0Eqxklu+4iZhKEebnQIza+ZXNlB2xsNlBC4+6vzFjwsg1fM343R4Frvx2dloNaP5wI15vGRYJDQdhHED0yI6ISn1KS1WCvFunaxTGbktpObCzo7nwf84/wK2LNo4RvUatHOoQQki12sMK3TMVe/4g2YYK0RSr4aRQUcO6Ur9U9uxwCtRG83nP9CqKeHKILWVgXMEM75zwOuU1lzGvhwi11FW4jPKxrLe6hSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sa1XhAphgIn3Su6klJd8vU1UWUMW8jFneYafTg9Q5Ro=;
 b=DWg+U0Kjd/VyDAbxMix0j0LeF5EwmiBMojdoXI2z4VmO8gyjncY+hqgrfh6tphE3iyVDRTX9VxWsABiHXUwbXUX0YY0HJKeMB1WfhmzopYKg2scqjEB33Q8YQ/o2aeQzf9ZeE4o3tPjsxWq80KiwB06D/OxiyWbGX9E7cnZnHK4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:33 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:33 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 012/117] gdb: Restrict GDB access when locked down
Date: Tue,  2 Mar 2021 19:00:19 +0100
Message-Id: <20210302180204.23887-12-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:33 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 16293174-08ee-443f-d23d-08d8dda55acb
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB32825EC78068848729DA9C16E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2887;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NMTehltD3p2tq1k9Gge+dMCdKdlEENVvpzNGavd1CjOyOSW6Gzar452+oq416duczwBtCXiYlA90qDEErDv2IVRCM+jGEhzmd4UHbxJ20jOliJhnRtsOzCJWRf5Fzm942IsYvL25+LhCGbUAfVoWpO9somPAFehSwSG17Q4UoomyFuRLtzSlTNw7gAd5kjUJh3RHjgV0Yo7egr6fo2L3oX78/HI+OIcF+OOHJ3CXF4N80KTObSkigOYLphUsV1D1SCBOW3jzzU5QxYmarDsdjcMzQ3YI2k1fAU1Ek6A4rE9KRanZPCVJh2U+IS70fI1G09H0ZWHcTIrSik12LD3vwXzo8FeziqEknSRBxscB83TWqIyU/5CivMi/RriOTZs3xAoTIgMocz9t7w9nkdu24P8ZplA0WJT307X4ZqfLhMpwA8OE8xckOxfWRqt45rnRKkM45ST3rjjkyxk5e+G1veBJ01oUfvG2sV1VhwKoUqzGP04Adh1bmDOmFXbUqb4YzjjAdYNQADdsa3XHri/Xjw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?kQu/CTp536BFWcDKJRSqm2Lz9BXCUCwpjcbKUdexmHW41lzq74o5mfZlN6tY?=
 =?us-ascii?Q?OoZLMH2gYDtg+Mp0wRb7p0SiuOonV7u90nfCUdzBAOfvbE7zrj7Yc1zotzWp?=
 =?us-ascii?Q?hxPzhpCLp0TmDk6wJboU2o9AhYofwOm7LkqPzn4fDYk0iFYQyq24/JrSXBAB?=
 =?us-ascii?Q?KTWOXT5r3B874cn1ec2JxB6QKkQ1s1fY+ozUYVVMKQeZj3QZTdRVMekRmvLR?=
 =?us-ascii?Q?Xd67TXzWt7b02Zqzx45k6Ba0eHDnpjHkO1Iz0eLcXgEhoKIdiTWAsBAT8dYI?=
 =?us-ascii?Q?0xh7DsxS50S8nfOm2OSjvTzMHec9bFCPx/LYOMeTtJAbjSkPVP1MTwhifsJb?=
 =?us-ascii?Q?DBylx0vsNfBFdA6Tn7xIT1EyGcsd6TKwHjvIJ44/e1DwzjXP/mV5PhMmJ9nM?=
 =?us-ascii?Q?rzppgHb9KC0TmOL++zOlkx/UPhozkJWXVsv4x39eXzk82FYz5+E15Rg3DkF7?=
 =?us-ascii?Q?WudINwo0QKxn+BXKSirx99LUpFIQcNf2Tq7js82YjQlpnnQr0d3scFLdAzVk?=
 =?us-ascii?Q?QV7FoOpm30pO2vImmlmd1xdWSa6xHopIXqigpsy1+gYvprcLq1H3niCJdgW7?=
 =?us-ascii?Q?IOCOwTn47XNFnknLoqZPcgdwUvoC9+FBLscjCw6CnM9kwARXHVLozjJGMU6K?=
 =?us-ascii?Q?QdPVaQrKPA/eRWpRVP2/4JXMtQdVVvngXC3QytCPWu8xRQ++rsKeHUBbO84z?=
 =?us-ascii?Q?1F6TeI6GwYWR6B/HfF8LtUQQHFDEBIWsQigHj50PsZIqBqlDrUoFxCWRLOk/?=
 =?us-ascii?Q?bcxBHLgfT9V4fse8/C4s5WJY63DW2PFVedWAn2mrl05nr0MfPdtgZOdj4Eok?=
 =?us-ascii?Q?CNDexoTGTZSxMZspCFYlf6DHnPBgUSR4VpDs00Am2dQoS1HnX/JmdnjyLmj/?=
 =?us-ascii?Q?aghuu9iXPIhD8Y28Qdeu6r2f6y9MbRPXfx7btiY9RNHG5nuyDzVUvfNKHIhK?=
 =?us-ascii?Q?VT/oM2i9ZeN+09BhUgitwoYE9OIOThMO9ET8A4ix25ibKwO4ZgiwzIrZ6ufk?=
 =?us-ascii?Q?FjaeR/oCQJuJ6BW7ZGzYt9wITB55POjf/BEFp2DqM84JqijmFvp8wcoUcMqU?=
 =?us-ascii?Q?dJX/dBL347RsiNHewocaWUyUTvMgE2vO3zc03E3q9AXpKY2Vav3JLi6jekJM?=
 =?us-ascii?Q?PvS8z1lQphbGsUIOXEmKcTX8s2EiQFycykKyFuVBSc9kVjm62t2GDVfOGYOa?=
 =?us-ascii?Q?HVDahwCUaQNSZpQfw+bKdRsYsFkiLq+ixocQ/P0ryBrhKF8FpDN03bcBHy1C?=
 =?us-ascii?Q?anppki64RZsG3PhTTIlnjVtjhAs34CoEgscvXJUy8fe+9CkUUgKUGD5YUBOx?=
 =?us-ascii?Q?QsYinfvn8P/lhpzNh2Lm2D8X?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16293174-08ee-443f-d23d-08d8dda55acb
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:33.6783 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hmF2HI4Wwsqn7J8zVZu6Dmk82oqHVOMXvL0mIm1qDug7KMHpLeKIla1oIqNAaxcfIygJ6d9lEzyk/wJhp/dLYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3282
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:44 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

The gdbstub* commands allow to start and control a GDB stub running on
local host that can be used to connect from a remote debugger. Restrict
this functionality when the GRUB is locked down.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/gdb/gdb.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/grub-core/gdb/gdb.c b/grub-core/gdb/gdb.c
index 847a1e1e3..1818cb6f8 100644
--- a/grub-core/gdb/gdb.c
+++ b/grub-core/gdb/gdb.c
@@ -75,20 +75,24 @@ static grub_command_t cmd, cmd_stop, cmd_break;
 GRUB_MOD_INIT (gdb)
 {
   grub_gdb_idtinit ();
-  cmd = grub_register_command ("gdbstub", grub_cmd_gdbstub,
-			       N_("PORT"), 
-			       /* TRANSLATORS: GDB stub is a small part of
-				  GDB functionality running on local host
-				  which allows remote debugger to
-				  connect to it.  */
-			       N_("Start GDB stub on given port"));
-  cmd_break = grub_register_command ("gdbstub_break", grub_cmd_gdb_break,
-				     /* TRANSLATORS: this refers to triggering
-					a breakpoint so that the user will land
-					into GDB.  */
-				     0, N_("Break into GDB"));
-  cmd_stop = grub_register_command ("gdbstub_stop", grub_cmd_gdbstop,
-				    0, N_("Stop GDB stub"));
+  cmd = grub_register_command_lockdown ("gdbstub", grub_cmd_gdbstub,
+					N_("PORT"),
+					/*
+					 * TRANSLATORS: GDB stub is a small part of
+					 * GDB functionality running on local host
+					 * which allows remote debugger to
+					 * connect to it.
+					 */
+					N_("Start GDB stub on given port"));
+  cmd_break = grub_register_command_lockdown ("gdbstub_break", grub_cmd_gdb_break,
+					      /*
+					       * TRANSLATORS: this refers to triggering
+					       * a breakpoint so that the user will land
+					       * into GDB.
+					       */
+					      0, N_("Break into GDB"));
+  cmd_stop = grub_register_command_lockdown ("gdbstub_stop", grub_cmd_gdbstop,
+					     0, N_("Stop GDB stub"));
 }
 
 GRUB_MOD_FINI (gdb)
-- 
2.11.0


