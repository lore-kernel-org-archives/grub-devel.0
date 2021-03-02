Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Ma-0002AN-6Q
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33028)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MX-00023M-Hq
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:13 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55448)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MT-0008OI-VC
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:13 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxbex180647
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=+CNolqM1Af3R054dTTEf95rasiXh7PigAkuz0E7sYwM=;
 b=pj8jTK4qVc5xhy42QTynNMRFIn/nZ2EJ3exi5fP7tFyK6Mc79bI2S38sZ9Fo1hn2/6Pw
 /kza7I2bLIlQwEQz1f6R4SdReTE9MHajNLoJtPueQR4l+mBjLyo0m0xLb/b6nmRQZ2i6
 i2JiD8Ff9vHsc4cFUGbNDvgAMBzl6dEjnrC6QQYQxiW1qz6O7ZOaQe30Bc25PCFomYa2
 Gvp17lPYTZL7pOlpiITSmDObYL8SNzHuG357edWUMJzZNKcZdi1Uvpro596geUNiPIoc
 caFJ73hhwNeTLNS44ny7Jwz8Ensd79Y1NKS/MjfUUns2ff+N70T49k3w9gWXFZfK43Kh rQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21m5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:08 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I14ll135306
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:08 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2046.outbound.protection.outlook.com [104.47.66.46])
 by aserp3030.oracle.com with ESMTP id 36yynpgn5q-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=E8ICVR9HZejUbd2MXYn3Z/Krwy1Tw1POYieDw/HVfOScSEzEKZdMR5b5uN6kythLK/ZlYUQ0vUtctD2nW/jph+xVGd6IiGu8qLDfEvy4g0cw3XOuZzhCvvoQ3XdZolfd5VxOkMpDKtc8dsgkrihhE02eijVl8bfXyHentAXwDc9hbuUtpI9ZoySC2iqrzt+n/wR+7XLLFU7Ge2dOUhtoOR/FsksIC1gEHQjJyNH8CAb8jobCsAe9BzIl2EOOunk8wxsD3mX2MF6oDexU7DbSf3eKPpQ9uM9qZdlW2uuiGvAb4dOqf+Bv5GfgEQC7GyxBaZuHVax6MiZ3RiRYuBmk3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+CNolqM1Af3R054dTTEf95rasiXh7PigAkuz0E7sYwM=;
 b=XFNzX4PYbd/I0N7k6+L8IrGuddCkZnl0fi4lYRMg90faEA04n02hBHURcITMN9P4eWKRSFptQ7x0wfnJSv0UmuSML9BEyImB6OInL3ZUa/uuXlAeztuv4soCKdb5fFvx8MdxCp1zARrcP5sqlGSrOEKlMHQU/qjnTiDsWfwU1G6OPv26Wdp4G+MpRRmaPRKo57Y/Y+DoLqkwy4pyJUp9XxeRmkACFsSbUcFo39jlMOrITzVxDJeb4GZssazsmohgkI8Xh2UthnNaa20FOZnsycuojmi5raCOJga/2Mw8ZrqTRkxPrHLQAelzfi1+sdiby+YqUQOY3M8mi4E71LGrUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+CNolqM1Af3R054dTTEf95rasiXh7PigAkuz0E7sYwM=;
 b=J9vAmUL477Wfrd4yU4WmfzyaWfFzfXVpVHguHfj93fw5HrPcWConR6ifvveIHCWTmeUiMJf9ug1dSgVY92kzYafkUwjRTf0qsXsDGSQRYHEiIU/U1pQrMkKNKt0cb3Mrixu+7zZvFJz/XJrpAnbbNzN8scHf3YzpT7Wl4kosDiQ=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:06 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:06 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 030/117] kern/partition: Check for NULL before
 dereferencing input string
Date: Tue,  2 Mar 2021 19:00:37 +0100
Message-Id: <20210302180204.23887-30-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:03 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 89250044-3280-493e-e380-08d8dda56cf6
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB27239170812E11612441DE9CE3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: m/E1qDAIK6IKNFDTzhXDiWCDhoVb3b8++vCe4k9wHZRl/xBcdIohkqE3wJe9Cl6FeQ1u+gQnWRdxl149Blh0ziGD9eCp1FFDNfLLf5ZM+XO/FK8sP7vLJeWYPwPj0LlftznJZZCD9QM6jsT0iwMKUOEz9Ysn6faxrP8K4hB2Zh0r0MlDA30otmSOwm2AxHSxguG7cGnz1g53hm/7FctiFuLYDJM2vtSe1+E4LsgSMPzgau3tXsCwuujTQxyA0fJ/oWUA1G/ljc2EtikROvxwuEI9/D6HrTGdJiSESPfm9A0l4qQLVuSe8GFgscPdPPuRv5CwZEJJYyDYN+X5TO4ldUBPewtO7rUnCR8CFHAJQRY71BXIrGXFdS/xWL4/EOK3AYB+RDkQ/PLiHVJp2dhzJtmom/7Fq1fYHdFrXKXz7/7sFId2ab9/GV1SH30SNMX2tqo1iK7IaeuZm6gHMLgB4yz6mDJxnu4kiMtvFEzhgy6nc1qXdqmxpTwLPHVwW3o23Bdsrb2At15cpDOPEDe7VA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?6wlPd9VpgjgKuAF/QFQwWNvlrQOPLpDYfpva0TOZVVAUekXKYYGNZwe+/GIg?=
 =?us-ascii?Q?gUjf7E+rnGmZu413cH7FHLetXbnZ5ghKUH1nQfdJS8a+hgRLVSh7N9Z5A/Mw?=
 =?us-ascii?Q?wWv8SfUwko+pownicvoqX5zu0xf6dM//4eKYEPHVmaHqNDFCa6JfDjikgI6t?=
 =?us-ascii?Q?gZs+cNeJ+MuJdl407xtjjyQW4qFuYLdcGWVudE9UzUwUNawTqck2jxGhbwB7?=
 =?us-ascii?Q?nlDHKLNI2c2+F8bEBlOxapVc0r4kThNIoPQ4XcnTFzvB+CfA685dc3ehaqNN?=
 =?us-ascii?Q?Sy2Qnw8Q516KigtyLutSVHoxfGG/pcFEPVPJnpPiErJsopyzW4voizeF4LTB?=
 =?us-ascii?Q?fy2Hj3IKXez9oOMvs6zoX3ic+uK4YV7/rjX8dUHmX4xj6ylRwaQ+Fr+PRX2p?=
 =?us-ascii?Q?/0a8E2rrjCm5f7cslPjONZstBjJEMO2SBO+WZdbL5hTDd7mn14Cy8ZJ+BeIu?=
 =?us-ascii?Q?uONt7tYsHO8h640Qvpu8Uoi+5IADV8qFic0bf0TOQqDFg75NNj2+lc3rZQn5?=
 =?us-ascii?Q?N8/Jur/C11KvrZG/pgndGorjnMPU2QzNo+sfrsUzVHQVp247nZC3F2pP3LC/?=
 =?us-ascii?Q?475Q5PKVx3YDfO8XtFm1RYR5c1yYlyuahfZJr3W+GsNAHCPb5GDAfQa6hwLf?=
 =?us-ascii?Q?NaR7bcGBMokvS0RYp0/strsdC6u0wcYb3J407R0Gy9RhtBun3zv2P/c3DiHq?=
 =?us-ascii?Q?w1O7LuQiJmp18kmt/6gYEa03zj8TP8bdjDyqVw2MDnxObJkqFDiBYcA2c0m0?=
 =?us-ascii?Q?5RHbcVDCJvLTgB9ptW9ekSeXaIp74UJLmjLyIKQULoMM2SiyYP6JFoXmWq4v?=
 =?us-ascii?Q?SfOeh5NiemzMAusdo7YlPQluUAZQVxa0DYQhhz9Yl1uqZbTBEW/f0TfYWT1q?=
 =?us-ascii?Q?kD52rHGKvvk3yIGiRTqcbXkLsG9VK60Zu8nLxScAAtR66n8c0c95CZIONFLL?=
 =?us-ascii?Q?NarjQGBHInYMI59Hu0efwLBZJS7QAA3sONrUMiffIBjRvdv/hDOmCpBzzk73?=
 =?us-ascii?Q?BFghWYcyNDayI/bbKq2wv+2WVRZFI5y/XcOad7lcp2MP7MZf/RKcoR/1rePU?=
 =?us-ascii?Q?rQgSp5C77qvuFzrxD1kWxp3vMKo48wMtQGTR3BIZoACezYgJAxDnUCaOhXBF?=
 =?us-ascii?Q?YhLK58RhP+YjwhJtFsXxvqAtv2x1KIg6K1JtJASKmEavnyP5YjQZe0WozTC9?=
 =?us-ascii?Q?Z8KhLBXj2q4n280v57WlAiPf5LoaT1ZhnFuwVDnheHtBTdkL0RZevXJLKOsi?=
 =?us-ascii?Q?r65kDf06AmvZXGfFvZ3t3lsupedczbQ0t1mXT8ONYFEmubFuQt39O5PU7x5V?=
 =?us-ascii?Q?WcYS5z/MoIcaZPE87MJ7Pwrl?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89250044-3280-493e-e380-08d8dda56cf6
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:04.2525 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gf0dMljeF+gTG2m01AfhkI126mc0yZG3IN1sv9hI+W7ex7SWEC0FRURzIsbuAE6o/V817uoGh/83xqChGfhDCw==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:14 -0000

From: Darren Kenny <darren.kenny@oracle.com>

There is the possibility that the value of str comes from an external
source and continuing to use it before ever checking its validity is
wrong. So, needs fixing.

Additionally, drop unneeded part initialization.

Fixes: CID 292444

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/partition.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/grub-core/kern/partition.c b/grub-core/kern/partition.c
index 2c401b866..3068c4dca 100644
--- a/grub-core/kern/partition.c
+++ b/grub-core/kern/partition.c
@@ -109,11 +109,14 @@ grub_partition_map_probe (const grub_partition_map_t partmap,
 grub_partition_t
 grub_partition_probe (struct grub_disk *disk, const char *str)
 {
-  grub_partition_t part = 0;
+  grub_partition_t part;
   grub_partition_t curpart = 0;
   grub_partition_t tail;
   const char *ptr;
 
+  if (str == NULL)
+    return 0;
+
   part = tail = disk->partition;
 
   for (ptr = str; *ptr;)
-- 
2.11.0


