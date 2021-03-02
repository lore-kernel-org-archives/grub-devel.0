Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9OW-00060E-62
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34110)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OQ-0005xk-BI
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:10 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:47234)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9OK-0000EQ-Jc
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:10 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0lve102336
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Q9FkL7LV+kXkMDT2Pi9TRAP97eRdlrkWzSntRzOLZq0=;
 b=fcq8b6VMop5N4JD3cDdEwRKY6TBP4bWu10lHGGCli1JWgZm0n7qXuku5+EguYmARyPUR
 PkZKGUwzKCnvjNn8QK9wmV0tjB2+QYmCa6OGPUrJQNlpak1PQ5VyIqIiUFqWIXaiIYUf
 8UkefPTmuehsNo0Br6H6u2CXz0CoEUBEfygSZQXgSuQAZUgXfgbJxIx9YN8NAjVmSMd/
 v9J5jvO4UTBtxKtUVQHmPDtciZ3bPZlQxTlDE3h3waQcHJWbvKFSaDWIq0n4AXp94WEW
 lQOhV83QCBojheUgzSd7jo35bjjStkV+Khf/0rg7SR3oy02HYz+/a5Lc65NOUs8gk+C8 vg== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8knr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:01 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0YRX067554
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:00 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2050.outbound.protection.outlook.com [104.47.37.50])
 by userp3020.oracle.com with ESMTP id 36yyusceu7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Z2Lm0ZjL7AcIVNOUwUuFXpzAPmS5OHQuywsHfdgnaHW5R9EeMZ4AcdMeVIExUBJJP0eJkEtX9t/bYVGRhznvUMHrMROvvjLO3QfT+ZfLY0cdWqNWd568ExjdbDoHiJIwmI/Hr3whn6dX70GfvgLugpEIHG3WuKAyxR8phtNbXcXeFHZaN0OML9aopDx7WnM24Norc8Xo+jKcKFPfp77Pv7yu4Z4XAaSaEHgXhwxoGnkbyqK032qK9oNZgOzYsKqoZYssSRJ4Z/RCw3Hcb8CxVe1s+glB3y6ZzC+tDP008aL+c2p1z9/nPL9ZwFKkNgu84xOg/HPD7JPziFAkEXy/WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q9FkL7LV+kXkMDT2Pi9TRAP97eRdlrkWzSntRzOLZq0=;
 b=E0LZIU1T7pKdv/CZQCGSuE3jx7fV2A2iQC5GpEHSthdCsAF59K2ZI6VaCFB5CiMSuYRkVlVrNvjRExFF5SxAg54tWAupyPixzO4QonR2REtqh/4wFa+375Xo0CeXtH5zD/STg03Cx4inMcH39RtbaoDzZWOSwjpemDWswIy0E5l1RT0wI/X/+BvyoanQsn36NYJb+6cqRJ5OwqYWrB/F2CkOFoZl/1TXZeqvuxfTKlxCpd7s98DyUmpHCBE8Pt9J8wxlfJxB/n9qFYE23HndP5HZaHp6esro+8vnUnaWQmIUj0CoC+K3pq4FfcyyqLjW98Hu9ddWczhOjl0IBxEEBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q9FkL7LV+kXkMDT2Pi9TRAP97eRdlrkWzSntRzOLZq0=;
 b=nf7qQFaZmJFRdt2ythXxAL+Ef8tskMVBJeyye2mBpTXBaMQC5YFuhjkxQ1kbrUN95s9h8ThbT8wJyzGtL1mMQQQorcF7OG8jkt/L50JSmoe7aPjQEwsvwCFEtrTtnYVK2okFfig4aszMHqRROPcECIv9GMgQEi0rmWujfetXJe4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5094.namprd10.prod.outlook.com
 (2603:10b6:408:129::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:04:58 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:58 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 082/117] io/gzio: Bail if gzio->tl/td is NULL
Date: Tue,  2 Mar 2021 19:01:29 +0100
Message-Id: <20210302180204.23887-82-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:50 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d0ff6933-cbfd-4ff1-f99e-08d8dda588e2
X-MS-TrafficTypeDiagnostic: BN0PR10MB5094:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB50946AAB27C629DD93F32D02E3999@BN0PR10MB5094.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:486;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: sOiqCy+/nPx5T1Kvo8ZOeVb2EfhwW3TJKO4/k68Tnj9Uwgw5GFSZajZ08gJpA9mLsI1WgJZBp5t1gs8youF8DFaaOjRpmcK1S9tUYbjmN2k9J6ltlLZC2axwk1REnLOpwgXPwDWzGE7ix2cSLwX91gtzmoLTInTZ2GsDB/ondb/wpsiSmLcNT/Oab1k3LwPSGlWui89eK0JwDTgnIsS5i/OyymWkJf8+16HIlrw+nhDaw+uLnTr8nXe0FoGbgyqgYqXpMlwA5n3w6wJW6yET3TUFESCzd/G496cwmrqECPiYYtkyG/TwE8fbqO+OXWxdpa9qjEXOMZwCrPVE7qloIAEpQrB3Tu1BsOQe++o+ZdJtI6jveLyh0qDkX7C2B5gHq0TbD50aqiVCjhBjUJ/GueZN6nXF/XZYKeyAq0wr+n9Z0OjyyWW8feVIZi2CZAfqZVS+Hgt5BzIloRBAAojgFuPoT0fVJNVPbIsax1uolT4MENepgNuTeevb/nAIrIP+sOp6QYKYHMzftJKbilQbKQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(376002)(396003)(39860400002)(1076003)(2906002)(6512007)(478600001)(6666004)(66946007)(26005)(6506007)(66556008)(86362001)(5660300002)(66476007)(6916009)(6486002)(36756003)(83380400001)(8936002)(52116002)(8676002)(2616005)(44832011)(316002)(16526019)(186003)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?AmrJgAnbVwOEPGoA0YicqyDHFeylz1njpTB6zsENuyT1whi2J+6KJ1UfhGNw?=
 =?us-ascii?Q?tFV0BgvzuGKKMwdzZ3WD4FC7yT/fuaf2UBdmk0YvRqZrOAcB9cop9+Wdnnxx?=
 =?us-ascii?Q?DsC/k7jSiHhcaz/4P3xfqSGbIsotsaZqy7sE/sMxSAY1lUN3urpuMBIwQPtY?=
 =?us-ascii?Q?8tMmGgEjEJkOtMzrcXpgJarxN4GfKlG0X7KeEqDRUhA2ZZdzA49HHP4zpJic?=
 =?us-ascii?Q?SgGuKIyOpABHNwStloBLnvuaw7IOpK8iTJMqnfzQ9nbIAYALXhUwu5IxIU6t?=
 =?us-ascii?Q?Glje0BCrzOPpuV/qsxqDns/ICPWrd6q9cG9BjAK+ekL3UKDVPvjJlLPJdos9?=
 =?us-ascii?Q?bEuu/pT0vVEq0xONCehbW8U7X7iD/5AecSSM7PM4qUBM7BzRkhnoqbCPhNjd?=
 =?us-ascii?Q?X6mttiM72jkiXHPw0nmIea0u8MmcP97Iqau5PcO5nnV3motCipv7twGK/zwi?=
 =?us-ascii?Q?OIvrkuPEd28/qkXXlHpJjwglDCHTXTPwona1tkUmHSmBbBxk6PC5w0o9t+rP?=
 =?us-ascii?Q?1yAZydXS7se5L6N9bqOdS3fNdE7597tMy404/naiCMEEszUUzatuYuTdo6yc?=
 =?us-ascii?Q?BCbhd3dYrjKLcrab+8ak5uipck/dsAGnPG8XzFgBSI2rUPSGwPywhUKxkk1o?=
 =?us-ascii?Q?+3cB0ABElmZx4bpeM1bUmvCLeR3+/TvxG6YZdi6AX9hAI1VLG1QWHVOOpuaC?=
 =?us-ascii?Q?WfJyv1yjQe3lR+Nr2VOlOoefxTKLVMcZfHkc74RJGSI8vsCnsJT40C0lT69B?=
 =?us-ascii?Q?XV8ZGMkiceVc28sclgbDe181e5MnS+dbbgzd6hflCZplklKiEfMgMxt5ewix?=
 =?us-ascii?Q?b+8J9msdQ1JVKUNCNVutaWHm3uTePcJJFguwzNmOZmLyWiuPAHYjie+/JAnV?=
 =?us-ascii?Q?Up4C1EoFUpiIhK3tEx+c6Gsu8jy1HrsRSafkjJYwKRJzzdKm5vP1+9/YHz2z?=
 =?us-ascii?Q?3itSJqO4HxoqmMJF0PRCFnxou3AHlJH/xRxZFkRqbe9FNnwWsSMO993rqZ7V?=
 =?us-ascii?Q?7mGbzNDi5mXYYJjbT3ZbYCuvHHqWHoEHKcwWcUm2BbwRigwP6d5nHz1WOyNg?=
 =?us-ascii?Q?BtAm8mkvuR3lZi/Xc3Kq5VEFOHNUXeDrkjdBOcMRfQ3e3fRni8GOu8cB+6AE?=
 =?us-ascii?Q?oTYRWije7KUI7XRTKtHe5ERl/DmIri76lDmJIFWm2nDLmbEkth2lWzNlo493?=
 =?us-ascii?Q?mZJyjYoTsvifJxQIhWRNtUG8QV2Pz33dtm2NwD3PZt8plt/MqGD8HZh0YlVA?=
 =?us-ascii?Q?SDwy5BNcV/rpUuEv1tk56WHyga/5ND+D9kgezaAYHhhWszWscQbOQxPkP4Kw?=
 =?us-ascii?Q?Fw1uj3Z1DU3+tPt1pSuseVTj?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0ff6933-cbfd-4ff1-f99e-08d8dda588e2
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:50.9953 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r00x6taSN639APcyyvSPU7pBk17+3ETLGq7+QD762pwsGvkKtgwYEdvFImBsnPvM/Wk1EUCf/5CAs0BIhVPP1w==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:10 -0000

From: Daniel Axtens <dja@axtens.net>

This is an ugly fix that doesn't address why gzio->tl comes to be NULL.
However, it seems to be sufficient to patch up a bunch of NULL derefs.

It would be good to revisit this in future and see if we can have
a cleaner solution that addresses some of the causes of the unexpected
NULL pointers.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/io/gzio.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index 43d98a7bd..4a8eaeae2 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -669,6 +669,13 @@ inflate_codes_in_window (grub_gzio_t gzio)
     {
       if (! gzio->code_state)
 	{
+
+	  if (gzio->tl == NULL)
+	    {
+	      grub_error (GRUB_ERR_BAD_COMPRESSED_DATA, "NULL gzio->tl");
+	      return 1;
+	    }
+
 	  NEEDBITS ((unsigned) gzio->bl);
 	  if ((e = (t = gzio->tl + ((unsigned) b & ml))->e) > 16)
 	    do
@@ -707,6 +714,12 @@ inflate_codes_in_window (grub_gzio_t gzio)
 	      n = t->v.n + ((unsigned) b & mask_bits[e]);
 	      DUMPBITS (e);
 
+	      if (gzio->td == NULL)
+		{
+		  grub_error (GRUB_ERR_BAD_COMPRESSED_DATA, "NULL gzio->td");
+		  return 1;
+		}
+
 	      /* decode distance of block to copy */
 	      NEEDBITS ((unsigned) gzio->bd);
 	      if ((e = (t = gzio->td + ((unsigned) b & md))->e) > 16)
@@ -917,6 +930,13 @@ init_dynamic_block (grub_gzio_t gzio)
   n = nl + nd;
   m = mask_bits[gzio->bl];
   i = l = 0;
+
+  if (gzio->tl == NULL)
+    {
+      grub_error (GRUB_ERR_BAD_COMPRESSED_DATA, "NULL gzio->tl");
+      return;
+    }
+
   while ((unsigned) i < n)
     {
       NEEDBITS ((unsigned) gzio->bl);
-- 
2.11.0


