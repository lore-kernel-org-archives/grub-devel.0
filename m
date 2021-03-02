Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PA-0006iU-7g
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34414)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oj-0006HK-VJ
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:29 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47372)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OS-0000G2-7o
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:29 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Ia2101934
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=22FTK8GFRqgHmpqyESMwkpBF0FAJJ3+MtcaQ4QelQ2k=;
 b=Y7XdtOfLiM4Ru6ghEAfvm1qEsvIzoS2aeBtOdBK1WvAq7uFWJ4Lk2w5q3e5bfjwhmADd
 2bYsunST5YnjhHRpE60nnz7Cr0Zgghqr2HT54GSxgZN7rNYdxIkUuJXxUtDJN44XBAQf
 bqbTWlJqg/VQxqJa10yNMsAr5n7FXnnw/W3ao2G2iPJSfIrW0/XOLd/mkVsoQBgd56a6
 /ecpRDEh/KJ3TQh6QNTaSKDQfi7/MVpdpt1qrTR4P4odeCoRVoOwBsysTXSwqS1avv66
 eYep3U3snAHfRHV9wB2AQDQmWI+DJTXT4ignG2o7sP8QtizQN+vBtsaIeZzWBQk9c6IQ ZA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kq0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRs067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:10 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-12
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aYFry/vksJCz0HfNju1IgzsAkf28CRYpDC+QOPweJV6nhRTRLVA09wC2vtDcgdzrnPghU5CUMKlRMjR5WGCCmz06JSrPAHyFWWeoaHE73zjWaNFicFNO1neqYUpdzlS6KhxZmGc+Y3nfa+tzBnaiqHsUpcXl4Uhp6BLBm0JVyhiL1SjsTAC0yAEtacG3Bn3ffJf9mSGjqXNQ5N8KZhomATWRFDI1F5GFy4HmT2lj5ammKB4j0r2fvSjIqGYTLyW24a69coBLM1Po9PNWIYlleHXyVq3J42iMxwqnSnRT70j+DGaac+LzI4C+3O0R/Vj5F1rnGlsPxzQhBVEw/6jJYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=22FTK8GFRqgHmpqyESMwkpBF0FAJJ3+MtcaQ4QelQ2k=;
 b=Hqq7cfsHyyhgf1Pokkw2at9AIs1QC/kmF+z3dVgxGsvcSPfjpvPe+ACQzE6oxNbacNLn+6ZMtfphcO9ZSZmRzh06HmfWFH+S2jAw2sOOhIWXelJnm34as7AeJRtBCo2p+z2xZej27X32uRlVrRGX8qjZyccTcl67VqKe3+bsAhRlbDUMqsX3aJQnU6Om8EcfA0se5DNXV33aLRlRN9VsA1JGj2Tbv/dI/74daY9A7g90s/61rBty7BARORRQacEH75uPPispxnpzpzANIhb60oPIs7AtUajjcetPpKO7iPDE038379jz/TEHjhQ8arE8+a/iZINXmudwHIOXnRRpNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=22FTK8GFRqgHmpqyESMwkpBF0FAJJ3+MtcaQ4QelQ2k=;
 b=v5hJ5gMpP9JNrulHUVaVxD1+bNF+tVW+Lmv6FeStWmAk4/j4p0aPJjijlXNnmMUCQpGn+buivOk0cfZou8I7A0aU5+rnu6n2vtdm1oqa/Sj5CM/Vt2b4Hly/4tVfQyEXUBqKBGvliHbpXC3CHYJJ0HZ2TY3+YsyIq22STSCucaw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:03 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:03 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 093/117] fs/btrfs: Validate the number of
 stripes/parities in RAID5/6
Date: Tue,  2 Mar 2021 19:01:40 +0100
Message-Id: <20210302180204.23887-93-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:00 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f6678a0d-3c5e-4d43-b171-08d8dda58e9f
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB50941046FEB1023E0F02B15DE3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3173;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: zBNrQVviT3t1jFD4b7VDv8lAjTP+op7MrOmbkDz9NA4O/roh9QYoXOr5gsPgUhj+KM52sF6k2zNUBUyr7d4FW6qZRow8V7QQtrYf9l18Jr8Koo+Fho4B/MQ2jx5cyF6GFLtnQS4d4p27bz+kVGoa8zAuDE1g+Rg5L8nqxbjc4KYXUhZattCKVrOLHI6zBfsKoJ4IpMvACL/dzPY5nYJ9EOjOGswj3cACJ8XuOSD80qpVTBfnvq87CfuV/xYfK5yVJ64+SnjmDkWby7tSG+eTW1IJLn3YVa73DHzismEeIxjd0EHptYcGbYGrg+2tDycJBvasuVoeCKZhbzOtI/zn8Xw8a17abjpKCUFg7MDiq7m2lx3s/EK5ZhjYdGHCPGw4lIsWeO2BU7eBYS6eceZwj/XNvkjfAkDMIhJf3gdmj9l3Lti6UHKNJFkFwL5+u2/kRzUbdXuLAaA7tP9LNQoKELn0Hd9Q2zyhN4I5oi74exDoiXMjGKSVnGRYLcIZl01gllWOwFZMZaSqe6s+9/kxBA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(4744005)(5660300002)(66476007)(6916009)(6486002)(36756003)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ku7YPzptzeVMfhW3+vc4MQmbKSWo05KM31aa4P0GaFnuuKnxMPBipU4YEfiJ?=
 =?us-ascii?Q?d353wwia0nKX7nN5pOGoixWMJ72e2ylXr1sJUCfCgvNMevNFIM7+9veqYDQ3?=
 =?us-ascii?Q?Rpb3CMg/WCoKPcZW+VCPnOgORXwfBiETq97pUfWpQPDKKO/vCWNvUjBpkW2C?=
 =?us-ascii?Q?1M0+WoOOXM8sYSpSN3NuI8jm/FIb2szzy7Q3RGPZxOvVwuZ4w5u35rLjzL1L?=
 =?us-ascii?Q?V9YHh0tv7B3KJeUD0VzuChq0Ry3SCWc9vb54mzgSXlb4OL3pQZpTqJBCmE83?=
 =?us-ascii?Q?/O6rlLYyMJeRKp75pD7zz1qFZFjuNqmLPwfRe3xZbVf6azoSvwhEp9ylPIij?=
 =?us-ascii?Q?ZLnwDU1I/m98Kf0a5qsFOoEwkGEpUO7ghKtp6VIhBmHTXfvhbk2vcYyLMfTa?=
 =?us-ascii?Q?napGH7ACkbMw6SvIqp51SvqmLQMXKNZYYM0FzdPl1s7ktOOy6Uc3NDrHTt/8?=
 =?us-ascii?Q?9Yo8ytMk56JNWg/ncD7s3Ukq8MwkaZbV6CrgQj14H1COkzFzMPPSrHJiE/CY?=
 =?us-ascii?Q?PzLSwGdDnefx9EE6v/IAea5SgtyUdW2/H0Cf7AkU77t9n69lqkwjsW3IFHr/?=
 =?us-ascii?Q?C+avcfp2wJrwuP04ylk8XMphbmGCInYhRYtkWHipF+FazXQ6/IO1nu4FHNTb?=
 =?us-ascii?Q?1YFb1d3HFjuReXO45eH+Q7T8vsvlscXEVqTLiw2xIgKsGnW3BrNOsj6pdKjT?=
 =?us-ascii?Q?OkTZ2jAoacdq1Ylif2Hc5IhBlA2iypeaeSjBQClcYXQRzlOJz7Slt8m5SEQt?=
 =?us-ascii?Q?5FZa+0/XiJg+YO4SEJhqKhOBrt+0Q+GEkQji5tc6It9D3bChGa8aezA4u4qF?=
 =?us-ascii?Q?bWBus1bmL3/J4urvzCcaGLi+ukt6wyrb/lZXEzFmzP9N0um2idW/vVji56ac?=
 =?us-ascii?Q?UQkVWVhr3zsZgKa4PmS8BwsHeLnxZoTAbnxH08DIoKr/Lh87GoiPis3QK0FF?=
 =?us-ascii?Q?b2gs7s8+V0iGd2cw5AlhZis3OvIH4e6DBDoeYk8EmgOoZ7SqLceLBumTw3C1?=
 =?us-ascii?Q?62ui6yfqUHvkOOka5r77XdbtuQh/RjUKAX+QuInp7exBagfElrxUFAi4crxA?=
 =?us-ascii?Q?44i3uBnXiYn+n5MyBI1XyOOYicoqxUg+zWhIDnVJ4at1rLtbHkJBdo+/J5dR?=
 =?us-ascii?Q?jutXMsghGTlUt1bXRGHuIdLb5YOMF+4tpt9n5Dt6QAmOy2WoydmnSwgBCu9C?=
 =?us-ascii?Q?rvC8J67rBZiQ+4xKEhwBDBlkH3g7PJ033f0fsxvwvRVMH2uepLTR5RPRVyj8?=
 =?us-ascii?Q?nwYOLI+ifgD4+o5tbt9vM96XZ5jqkNwuI0KzRdxgqBX5Pwb1bkq0Ds7c07IR?=
 =?us-ascii?Q?4rbNtuxAq0lzK0aZNaN72QAB?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6678a0d-3c5e-4d43-b171-08d8dda58e9f
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:00.7486 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sZgCbHJH5HFmss/Fi/MqGonf2tq2ZaynIUu6z6z8I8hkRGl3frZqHF2TTlrbnYM43eby0yfGi73wRem2JQarpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5094
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:30 -0000

From: Daniel Axtens <dja@axtens.net>

This prevents a divide by zero if nstripes == nparities, and
also prevents propagation of invalid values if nstripes ends up
less than nparities.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/btrfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 27339bdb3..c4ba5f110 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -1083,6 +1083,9 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	       * stripen is computed without the parities
 	       * (0 for A0, A1, A2, 1 for B0, B1, B2, etc.).
 	       */
+	      if (nparities >= nstripes)
+		return grub_error (GRUB_ERR_BAD_FS,
+				   "invalid RAID5/6: nparities >= nstripes");
 	      high = grub_divmod64 (stripe_nr, nstripes - nparities, &stripen);
 
 	      /*
-- 
2.11.0


