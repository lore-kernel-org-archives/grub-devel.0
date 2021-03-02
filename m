Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MU-0001vZ-Sm
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32880)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MQ-0001nZ-TO
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:08 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55286)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MJ-0008M3-MP
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:06 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxx1K180788
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=bVhxZyLtDZ8k4ynUZoHrX46oSRak2VSAof3kBDmCseU=;
 b=RgmGcw8QHL7fWAmAPu9n66347juHFFsOtzcp4NaYGLW1sgI7oheo2DT5P7ffnTB3G/XA
 crMm9s948njJZWuexECKM0FMMrFiyk3osNk0WCaT6KW+jEOBgsmrVRAdwQPrVNOR6bzW
 oxibPbKD4dYsiRzkSaEFEdOSxp7fCm0AEqcRhV5aCkegh28YaAdYmoNbHd0XWdJwNO8O
 0dDlEeXq6hsFKz58GD52pPFK9zZrJrFRCHFDeQifA3+unrb7j5GfL+YUW0Li+Lk+MWmR
 Lqy1eYGQVRRyuYtkxPirIzhFJ5F8tiAmpr3LEGTsSb4PgCa144mvYpOVJ10Jhf24j8Zq mw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21k5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:57 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I140P135404
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:56 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2169.outbound.protection.outlook.com [104.47.57.169])
 by aserp3030.oracle.com with ESMTP id 36yynpgmxa-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FijJ5dx0eUEJ1pZHGU8BVC78j06ih3RkQKUSAQVVtj+6zu8MfrT+hS19yiPQzEU6sNDtBh0Mk1bY7mMrFIIefo9rH36B97vZ/nxBS8Dk0vQ2fpE6olLuWgapYkoLnm+qM2ufp0HWLTtrHUiRlPYBoh16E4i0jLwupCaQ5qiQMdclGLzJ0jwq3u1xOpgBU/xoScsR7HksB9zcu4MZ+jnNCiRaCUABq4MUXAqQJIBQecatQXl8H/LiPzSu7M2ankMxzWXhevRZU7hGWuQd7vuces+uR3zhMinpsiGN5rasqT+JyDhSJfkfW6cyqR60bYgcgPRbs3X9yIsQ72MXwOC/HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bVhxZyLtDZ8k4ynUZoHrX46oSRak2VSAof3kBDmCseU=;
 b=kD+J+Ai3xmF/5jedjsUsbPUA40/1z8z8ZQI+Qy75W+xENYKwQ3slXJNGb7uPGWRoCJskR3Gari139X5kaYvctKbGiCZJF0e9nxwgnF/QkZaHDNpe4rbxfCdIQBvIHyRHUHlOTn14jxuMl73gpJIhEUzwtpTg1PGF42+xsGK8aKlW63RfH9suKY2XCa7xamCJYIgdHRnxRwOoGdsn7JqPT94vd/lvjQRKeJaTTBG2tvKEnO5f6ZHW7is4Tqu/v6Aiiaf10vdhIGpru4zGo/m9XW9t5t5bNXOHphAAM0LiBXBLKYxPJchk1fwOV46UVSGWGZQDCYzk40wHEBSGxEXv2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bVhxZyLtDZ8k4ynUZoHrX46oSRak2VSAof3kBDmCseU=;
 b=dwVJNZ+Sra6ykZqCJiFZcxBG6xvbvKJyGk9adaIRokBUIzpw6KbMrsaGWkgfDkLfrXthzEIpZA0ilkFk0ByD4zqkFaWs10zUK5cWBJ63TKRPs/5b+VZy1m0w7XhUJL1EywFiKkgqhoTWgJiOsHZJrKfC2+xtcA1DWUP4aki1lqU=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:51 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:51 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 018/117] net/net: Fix possible dereference to of a
 NULL pointer
Date: Tue,  2 Mar 2021 19:00:25 +0100
Message-Id: <20210302180204.23887-18-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:49 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a2cfe3be-e67c-493b-1480-08d8dda56483
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB32825810E01DAE3637181966E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: TDMAq9BdnMOa2eaejtCq7HPvOBlBa+PpzAn/q3NKV7lWLfmTz4ucGitBgWAJvp0I6yrI6mT5PyjhNDV32LNDVb30s5qz2zl3GoHeeWB/c/0nGNFpE6iAbbyZxMH6jGL/g3C0+sSm5DRkg5ikICBA0WDuoHukOMmH92xQQMAzbGIdgjEcxCx3iSCurZZbGw1L4kp+XgMjMukL5/Qio4U5xzMQ0i2SWLG/sy36oNm+Z5ZNTekML8JrPE1elwmn2N6A/eLoHHldYZ2uOFHsCOoEtgxrMnFzCuIoADWVVTvmjb1+Ax9u5y5bXna7yROBCiBQ1t8edqrKA4YN9D09LKAFlrbxTSvNsDi4jwwO37MrVH810D/juTNL9Ip9UZH0eo75WTDuF++Uo9XGTMN61LiqTMVBbh/q9ZG00L/tbtB3YWut9Ti/Pe2N4xO45ng8vIZRjJF0j0Yz9LyUtJCJ3O4bt47ZZba2lI6FhPZ8hTmg9wJNPoscPxOOMtJkgapeE+3hjQm1SxsbfKbAFq++h7TaMw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?WkfzTfVRKvcbMNuYRnPISpu+pNy7XRV1z1aY/hxgD6QZjksOCgCHJ4ojXYcX?=
 =?us-ascii?Q?hEOgyZow18hdtsMFjv128wxENdZwowlmLW8XuC+Jh7fdxjJ50rMfRvEgYPSv?=
 =?us-ascii?Q?Er4srhQ0ZBk9ZNqDlNJDLn6OHvxBtTrAP7M2D/FmKlqZdHSFrwdRt3eiLXPd?=
 =?us-ascii?Q?2F5909iKMJfeJ+cMei4pIfO2X1SDGNqRfi1VWaMETaIXqqx4t4At5RkZa/XE?=
 =?us-ascii?Q?XsMrEKWGZlBAiCVcRMjU54dRc1qqDqVTOek4/4SSoyJAs/ZmR+9ShOXCi7wj?=
 =?us-ascii?Q?DL+LYAY0TdyFxVc2TKuhoT7lQIio6wiFcrA/iX26Dlqj4hnAeUI2eAqCGa3U?=
 =?us-ascii?Q?2DHcZiriFunNIuIAVzb6fYlBsB1CqWz8SirRrclmd1vEpmUBU6BiKTrNxfBf?=
 =?us-ascii?Q?DrOH/MwmZxQSSSxYs6CAy8UJ1eY+MIsba9g4bqyHAhwyZ3tZT5labCAJ/58u?=
 =?us-ascii?Q?SkAnuHTZgH5Er+X8opGDbfam9rvM8YcXnYvqgMZaWozrKIkBCdsjD8sUrvvt?=
 =?us-ascii?Q?5y1xeFK1oFvhelcSG/Lbvs0iiAePGBDbL/rOCSbtWJQwk5srrQJSUREkypnw?=
 =?us-ascii?Q?Qa1/hSk+x8CMT2h8OqWEG4MAYAcxvp39abqVGgsmAWq4ICVaUAMUSuHbszjP?=
 =?us-ascii?Q?W+OOMgdfK1r34Z81hBtKNmM5BVmnuvSwymMu0K7pkA7Tyyki4UFc7ShqaD07?=
 =?us-ascii?Q?6mR7KHrismB0nGRpsslrEs7OCrlLXurxEE5czSBBcS2uR+5gDZvn9JeW3+oe?=
 =?us-ascii?Q?15/cB6KS2vQOEYuJYh4mUY5dtpE6722JioAncw6DX3+BlfXm6AZN9QbQeuek?=
 =?us-ascii?Q?YjMskERnZunQhKI0b1ZYQZ2i92P7zKt3R0DCfY8t6cPNqCXFe4AMczVijjH1?=
 =?us-ascii?Q?/GrSkpysOF9bqcIWpnjsTGZfmKtjDMWDMEIf/RGCh/hSvskQBq/m9l5oZuMH?=
 =?us-ascii?Q?mT/XvnOWVu52y0Thhk8uWgrk8qaZ0ZV7CcpLhuWUI4+63xnu9YgwnvIRxH22?=
 =?us-ascii?Q?+n4kChL2eOlZXfMT9KXKsC9RPDJajIl8PllmWnjGIMTfpMFeqpa2nT2phSZT?=
 =?us-ascii?Q?zKPIlhDu5dQECtyyhSsM9atn3Pa+e6DG1msTHYDTD72Bfw2xVCKiHhd3SI/e?=
 =?us-ascii?Q?fbsK5VHBh83FIZ5dOCj+KPGpmFr9XJLgo22z/ce+Ge82JJsGYusiODmxG9tO?=
 =?us-ascii?Q?AypBrSgEN5wqtM79GKfWGy14tKr0O+cEwdln1jFnPSkey9i5ZjnwOz/fu4Ph?=
 =?us-ascii?Q?YgYE5vHG2oS2XhL2753Sn2kYJCk6zDgNVXq8rKoaGSuf99PKUimuXxRzh5M1?=
 =?us-ascii?Q?r9KXWODxYxw04xFt3FatX5Yx?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2cfe3be-e67c-493b-1480-08d8dda56483
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:50.7794 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CjvanyJM7BHucXB8ENYtELpYwbVi84HIhPq8ny5LcgYFVlO18hyKhct/cRhRo9m/6CXgdw6MPXD3NYFxBtChLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3282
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:08 -0000

From: Darren Kenny <darren.kenny@oracle.com>

It is always possible that grub_zalloc() could fail, so we should check for
a NULL return. Otherwise we run the risk of dereferencing a NULL pointer.

Fixes: CID 296221

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/net.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 04ad10682..4d3eb5c1a 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -86,8 +86,13 @@ grub_net_link_layer_add_address (struct grub_net_card *card,
 
   /* Add sender to cache table.  */
   if (card->link_layer_table == NULL)
-    card->link_layer_table = grub_zalloc (LINK_LAYER_CACHE_SIZE
-					  * sizeof (card->link_layer_table[0]));
+    {
+      card->link_layer_table = grub_zalloc (LINK_LAYER_CACHE_SIZE
+					    * sizeof (card->link_layer_table[0]));
+      if (card->link_layer_table == NULL)
+	return;
+    }
+
   entry = &(card->link_layer_table[card->new_ll_entry]);
   entry->avail = 1;
   grub_memcpy (&entry->ll_address, ll, sizeof (entry->ll_address));
-- 
2.11.0


