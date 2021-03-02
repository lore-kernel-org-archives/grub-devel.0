Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nj-0004iw-4V
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33856)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Nh-0004fI-Qv
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:25 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41182)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NV-00007y-Rt
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:25 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hwu5r176919
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=ONumquZKAkQgc0vKQX9cwMsbeoQPx7f9BdvWSkxvs7Y=;
 b=n6UeB7AXAF4G9WcCjx6awW2noEqIi9qF6kLGO1MuskSl5NGBdlwj2LPQMH+5TLykpnCW
 VLgAyb4fd0qSZuZqZB4Ce4Lv6O8yDL6wK4Zrvs4qaITy/1kOaRlrvxM9hk1BLEoNU2Kh
 1Bsz2tsexlGgliPzYMHhIC7TOKv+C5vBsL3IkU5MERNLc0ymr41ewjOvm0iWCDLkWtDJ
 HjDAPUzkaBkohRlEDNMeFqXQNvZczQotOqvAGr7edV+3tcI9aZaI/AQ9IKWVlw0DdD6d
 840ZVdNjV0YBNwQZs8+0mtMb80SLiKIsuMu9AP0+JDmdT2aHgnDViFLu/Dmr5yTaOZwl wQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 36yeqn0jw5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:11 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I10F5172945
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:11 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2109.outbound.protection.outlook.com [104.47.55.109])
 by userp3030.oracle.com with ESMTP id 37000xc0wh-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hOtqCuyvroAjJc/K7Cez2qATTY7K2WTnA4wr7Kwm2/LetXGAp4U18vOZdOPh5b5rg4L58YOvMcsiNd/dibXsPuhsBlhRkXB6R3L+7uDeerNivqEg60r53vydaKAuQcHNlDRe2uoRdRg7f0MZ7ubKYxmolgYoXwmb8LGZpNbG/jbry8i80fEfypuGDiwCqOxAKxdLPis8kNqK8QWioac1wBJZmQwPt7VULW67RlhCFGXp8oD4GfpaJnNeNSXOFRSOst6os8B0JcBxokGnWt47PuwfhI1P0M7bvO1wKBVeR01QRnVjwB7oAoIbSAl24jKiCnWESIheIHm8ea6y2W+MGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ONumquZKAkQgc0vKQX9cwMsbeoQPx7f9BdvWSkxvs7Y=;
 b=HoIz3ZGNcfUY+ZZkP46yfzjgWXZQdHq2ogHJmQzFk5Ir8Eif7osArYsejtYHvZtGGzFrUvF82+Jbr9qfdGQe/W4Yi3MYI6rkhNX8pooHz6YHgqXk9zfO6POu2bjz3V0cxp24GEp+G8hkQvRLSt8CDXOnC4HJwDtk6h13siYg3j6Xf1j8NgK2Rb7QWEFOnCUOP85eaXlqrPhAAl/Ui48YqYnZdIu6TAn6qChywbuiQ1Wovw5sEvdcZp6ow/YaRUOPqD0L+vHlDv59iGlS34nx6L7FLTDtP4OrnpNl5280ay2g4ShoALEmJ2s5g5u32KskWBcrdvwc+SOR/YVW5WGIFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ONumquZKAkQgc0vKQX9cwMsbeoQPx7f9BdvWSkxvs7Y=;
 b=EcA4YUJMrStZLMJm5ggX84onNqmUmy75quQ9CaPJBRtXYwUhiSb8VCgkn9sE7t7TZ3cjBvoZ/JqmCMAK01Reuz1DThVrLNuXe6J+wb+pUalAWBxfGHAkaw9R6R0qfV3Dv/3KalteU09DLBQQ5b+rvyjhm0IaQt0UpiPpE8eQSUI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:04:09 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:09 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 066/117] kern/misc: Always set *end in grub_strtoull()
Date: Tue,  2 Mar 2021 19:01:13 +0100
Message-Id: <20210302180204.23887-66-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:35 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a8db69c9-85bf-4e46-0d50-08d8dda58025
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1314E50A33F431F63B618268E3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2733;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NhVplydxsxIWqaEzZYVGovhKb9RyWlUEG98uD0bU/JUbQ6iAZbcPDJJnBcHOQJ5TspZ3e0HBLjGRAAmKAfm0Um+AvK0MKwAI6wJS/3DQ2Cwe/fNVGslohI4nbByn6sOlWlRgeXnS/0HHw/Sj17dnOaVEX5WVv0rAFyvhFvNRF5nZVYVlj4EB92X6U6tA/H79YUPI1WGtqqazrU34NzFcGA0evOQrTxFBQTUWeGqdH83MyuW8r4mUgJb+pwZHzl9Yn9MAwjyrjN36rLvJVTd0jDYcvUabRQJUPGWpvj+ywhWF3eVeEJqs5dTCsaP2XkgDhmJdb7HVTlLuKmB3bmqpKeYnp9NrpclEWMyqjgq2lT0G5YYR81C273B9xrj3P0/w0Vo4mJTA86iAEBE3i7I84NGEDGxlrMHcNk5OSqhJn3MLX0+IwEP0DFbu7CBbu90Vtnpp39cjIFKH0oSXGnfUkO3auyNfzOq+ksxNcVfyzWkfC/zhULmNaLFd13MGZMkm+tw5KGMzkBBx6Iq7BRRu/Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(366004)(136003)(39860400002)(6916009)(26005)(52116002)(16526019)(316002)(8676002)(44832011)(186003)(8936002)(66476007)(2616005)(956004)(478600001)(66946007)(6512007)(86362001)(6666004)(1076003)(2906002)(6506007)(6486002)(83380400001)(66556008)(5660300002)(36756003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?j+cy4l31KJSA8BHs3+W0qGJF+U9HDUpUoen2R0YfcWJeQRfMKaChJViSDQdf?=
 =?us-ascii?Q?TIJEiGH31IIGwqrgq4h1h04XWJcFy5ifWbWcBcKK+sNB1fJaMlbGcIjxOtkR?=
 =?us-ascii?Q?btGy4ZgRKq2RSYQNsRbpm1O9qKgSkoYz8nhzuLlKjuvnfK4m9omWBenCMuuI?=
 =?us-ascii?Q?s1PW5EpO1pXchT5XO6ey3hvlGZwPMZjliFh9LevG1SECxVmRhd8fRzwGWXlZ?=
 =?us-ascii?Q?3Vh2VuJxvQIjTic/JrEoUW4AO3avQqVPqHchrKVSng20LYlnNwNLiVNQ2n5Y?=
 =?us-ascii?Q?/MucsexPJA/eiY+ty8PbhR3W2/QMSsJrn+It7eQUPeLUhE4Vvf6e8klMvdmn?=
 =?us-ascii?Q?vXM+2+WtQd1hzeu2teXvJpBQMw2IWCsWhRU9BqjKCLxD6ik6VzGXnN4Gwbko?=
 =?us-ascii?Q?543wtmk8UEOmvLVUkG0FzPoNFOxZYq7T+kKIK7FrUNK0PJzr6ZTDNnz6ZKEV?=
 =?us-ascii?Q?bH7ANAzYtbWv9mjv6uIhjKF/d3cLFgTjnXLIdApvpsgyrMspEU9Geo4VDajs?=
 =?us-ascii?Q?gA/cnPIkISokdCtKQwmt7TCX6A9o6WyEpDZexWZms6ynIGKtD2910Y+QKX9O?=
 =?us-ascii?Q?sqV23i9+x+sQt5jp6oos0LWbiwjT3yb3cSx8/xrmWsE0fSDE/VuyV7G50sOQ?=
 =?us-ascii?Q?LQd6kd0Gd3sd5rwQdzWEaSSduaDXXBAy1cltIyJObRmvLVmR98KdGdpDtopx?=
 =?us-ascii?Q?1pztWT2cfn68098HnAguGVEEzI0Fsvp+azi7Oaxuv02lG90gqFF1pBwr0VT/?=
 =?us-ascii?Q?5I1zkMitVdthpMq3xvnnRtIfkTO0sduBxV/jUaqrH/Us0yXnaJJ5LSEmQheF?=
 =?us-ascii?Q?jr7tnCK8yn/4nGLQgiL4VX6egPD6SUvkPTKg71ScrLed9WowqgEkQL5FlOWv?=
 =?us-ascii?Q?fxumP2jmjAtD55uZfoCxZc7YkJuSwmn3COFjA6eELHleXbnbEQzPbkxkL9Ab?=
 =?us-ascii?Q?EHRRdtkX7QVScKQEA3abWaE4+sw143Fosb+RDsRVR8pFaFborpfZayN+JfxE?=
 =?us-ascii?Q?MITI0w/l44S/zUZBhdrLMYex1QUnGlW8PrVW/B+xjUh8zUQwQdXRJsDx2hHv?=
 =?us-ascii?Q?/pUAFWbSDBrBTLDFyJwHiRNdiRHoB6gD8e9y5oZCAVCQNRLsae0Q4grqcTo5?=
 =?us-ascii?Q?wgPmUnWY5EM5pEo77oophKswxLMBj58n+Z1XYh8qRSuRHG7XcMtd/mR/bbl/?=
 =?us-ascii?Q?4H0YBl9nC29I1WYyDc5wAdIQVldtLSU5XQG/d14oO5iYrWHyGaWYjtv91bjl?=
 =?us-ascii?Q?EPxhfM79ExOCQbmTDD77LDgUm253RDA2eYs7AH+8sAiqd6cEN81mugI9ffHD?=
 =?us-ascii?Q?FXJy9WkQt77f7q3AIHmjJiHp?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8db69c9-85bf-4e46-0d50-08d8dda58025
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:36.4188 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hjH/J1SSGrqQeiS3TAO9CV518GdYFjpx1CFZCKYjIPO4BJ6fBRRw3ds1wR085OjMzX/GAIncJ7So1TcGPDY+Pg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:26 -0000

From: Daniel Axtens <dja@axtens.net>

Currently, if there is an error in grub_strtoull(), *end is not set.
This differs from the usual behavior of strtoull(), and also means that
some callers may use an uninitialized value for *end.

Set *end unconditionally.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/misc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index a278e069b..430e72340 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -419,6 +419,10 @@ grub_strtoull (const char * restrict str, const char ** const restrict end,
 	{
 	  grub_error (GRUB_ERR_OUT_OF_RANGE,
 		      N_("overflow is detected"));
+
+          if (end)
+            *end = (char *) str;
+
 	  return ~0ULL;
 	}
 
@@ -430,6 +434,10 @@ grub_strtoull (const char * restrict str, const char ** const restrict end,
     {
       grub_error (GRUB_ERR_BAD_NUMBER,
 		  N_("unrecognized number"));
+
+      if (end)
+        *end = (char *) str;
+
       return 0;
     }
 
-- 
2.11.0


