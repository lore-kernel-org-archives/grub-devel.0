Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nh-0004fX-UO
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33828)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ng-0004Zq-5H
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:24 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53672)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NN-000077-Nn
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:23 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxLBx041384
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=pZoOnMdjm55Ftxhq6TaSimXssgfaJRPY5cIy68XY6WI=;
 b=Klnl8wEk89U/MiymABhVJ8t7O9reJ7wfvbSrdeRz86saVCt1fh3YRsu/QfjnhWJCdr7Q
 /Jd71lyv88mGg2naAGk5YCTeRzs9EvgxlMDGuPfjVhFZrAEUr45IUv3lvoWyfHzkSKfG
 RP5RWSa6887LutLQl5nFBSZQzZXou0a+Z7/7XytcQdUYN5yqBkYsEGtVx9FH8KyQva+v
 zi7pm3e9osOFrNxSO02Tdh+IHgL6hKjC81AgVIfbtfWxyQipOafm/AIfKtUZM/1XVpwh
 T0ky10JdSxmnsjrnWdmdLAzmb0EOAjLBjrFK0JOthPI/QHIP5EP2fFNWZqd2giIwHcjT iw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r0j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:04 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12s4173242
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:03 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2051.outbound.protection.outlook.com [104.47.38.51])
 by userp3030.oracle.com with ESMTP id 37000xc0px-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=COo+ZMeb4xOPC4ku/dGCtiLKahrvxSfHAGp1SS55rUMY4dMm/HsmBvTGbUsxaQAJe/A/8Ccw2LbslSjeY+HgSA8AqGJ/+3C0RPdCYZbT3fDk2K5YJaRQi5oB8/23/iziN7EX1BIEjCLQjKuAnP52Aa3u4tjYbyJZXzzCjBy8jlaeHEsPTmrVLLBEDEDEdqp7wfr5Sdd7XaD7MxfU7zykt+YVWeF7yIQgoMooSY+tJwvFuHVMR+FkCRTvDkfLqQzLtYOunYviXsFkyD5bOCYPhpm2hIkpXs8i/XbulLu1AUbCUZNcjMqVcWP7DYvRm5yC9yTL85up0uhmNuUbB7SOxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pZoOnMdjm55Ftxhq6TaSimXssgfaJRPY5cIy68XY6WI=;
 b=UuqrJBE7llFCi1l9mLLRb/Puo5Cdyw/BG+CRq6zr5xIGvvkvjl1JvFN747qVWcYdwJElMosOFzYtBOMFa0oc4Q/k4DrCt+frP7OCiYe3Yo/+uVavaFXGt0aQjH6vWCZ0C65HKXS1jeSul6B81Ua8Nn3SF2BQlE5yIenBI5ytCk2/JPrPehuyiG0gwd5hOFRyKZTN0Yu+zqmzIBeuB0PEuM2XF0Y733iVGMwNRyiYMo19ebYd+GMPrt7J3WgVUliZ3TAkjShdCpJfJK8Ovn90ZkqLAJJ0FTiiZ9tXNTuAhsH1tnSEoG+gtpgLR99NcLayTQcVwGNZIRHEKTWqtpf+xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pZoOnMdjm55Ftxhq6TaSimXssgfaJRPY5cIy68XY6WI=;
 b=uj6A/h3b9wqEvnRNOOUAf04VmN0CYm1hzxhRxfmwkX4cFB8irK8hmbvKkXRC0e+ilbx06zw8H8YE/KWR75HN1UYwV+Sq9s0GW4VsSLWKf8AALtJhbswoGjfdqvvnqX2UixTb99AkzzWRc0SJrLjwvyj6mvJwIG5FQYg4642cFdY=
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
 18:04:01 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 061/117] commands/ls: Require device_name is not NULL
 before printing
Date: Tue,  2 Mar 2021 19:01:08 +0100
Message-Id: <20210302180204.23887-61-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:30 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f44dddef-e029-4202-3acf-08d8dda57d01
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1937783517FDE4DE84B626E2E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4941;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: vQnyI+LvxK/UN2R/dGpAvynTTRC214KglonqGiZP1u6RRewXno+nP8pSkbmIZE3KZjwXAHFXfoC2VDEtG3rsIecWP+ZUtc1huaqjk63oGIWFfMu/6WMH6klTgfsQVcVxs30SG7y1oKa61LVojulvehp27Qt88lBjaYpcWoe/Qj6X8U/ej6G8ViDPGBaXT+ZSWfB9dioLQqXIUGfVMe15CvOJ/9N4akUllK3Secy02kqfjA6v4AbEy0evAKJD+dLec0T97fG2xyPKurk/7vnX20yqCW2f3/RKu1XthLHfSNXTPxEfZ9tSXm9dWJXGp5aieNQlpj4L1axeJT5cDAR+2tsvYDkJiJQMZH26MstkvabCWyOPTBCSnaGLrKZIs78mYVxDU4HLOzh8hlg61XN1yz4sz+2XGjD1X7RMa5+rmdkaCTIIWGvzTqOUEK5paiRk77Fc/A4qQX2Jj7TF/XYhj8cgtl6HUtem0R1rXUl/XzO4voFC2UjeuknBrNeHIzQNuWOTDTQy4ZHnEt+QusyWcw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(4744005)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(83380400001)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Aazxd9cPNbckJD/n/enryF2jSFeYqE6oslq/p4NIZmyxWF3T0OcxbxL7kqg8?=
 =?us-ascii?Q?B3egUPLavicaeaOB590eNzNyfogojVw39LNYEzMmapyRc206Uqf5+RxKY+lK?=
 =?us-ascii?Q?0RTfC/eB0+64nRPfyilotRpnBg1ceZ6j/kiHlPs42zwOVBeRdI3I2GLslfsi?=
 =?us-ascii?Q?Ug0rY6wu+hFdF99GQ39V5buYF4oPuiQinrXSiCnBSpa5peQw1ukqfoWNfd6+?=
 =?us-ascii?Q?KrcASJgnswNiSkXyAWww3yQEVqJOr220KDfgo0FIPxU5ICEe3VFu4gbwqTl3?=
 =?us-ascii?Q?je+KdNss2Ll9tZv1EYgky07DbFkdXuajDSd1OM8ozT+i1hePRaIO8JRG25Y9?=
 =?us-ascii?Q?ga4JU1Dtlyt1FI2h9w0IlvACu4Hbtpt9l8sZq/eTnJFsT+oN5MfojNWxJvwl?=
 =?us-ascii?Q?S0lHzpbkBl6z3lsrEpsKLklAbDygK1VRSgS0VcAzC0aQD2WeXIOlRVYRYJZH?=
 =?us-ascii?Q?MFk2LccJjlXcmNvZjkJx5kxRxM+OnpNkBVn1yIesMrbk5iADZOwjF2ns965S?=
 =?us-ascii?Q?YhC9G2qFs9gynpr31J0ypYR0jUatJEQ7AfjeB/+JNdJwC8B10X+3bqLDVlwd?=
 =?us-ascii?Q?4hBGDIjIE3/ZR4nsP1Mey2MMSyuQRVq1aFnUqu26fH7e9ryk4xPt+g6Ndmey?=
 =?us-ascii?Q?H+7h/FARCvdeL4T5AM4FBr2aw2amqkXv6i16pBVBcmzpWIoUQ7JsXHBTwJxq?=
 =?us-ascii?Q?jimOAYVE4u9u7dQZsYrsuV4XH3sRtgGWWHLhbWdrhuJH/VtTBgxmSHyrn8Y2?=
 =?us-ascii?Q?d9+EWIUBVoHXirgAaGmToUhAyowOXpTGwA5/v//aB8AXUCkCTC+45Hot9yab?=
 =?us-ascii?Q?DKHKn/0PxHrsIBGvJqGYX0guWp9xshKJincs9xbY4ioU1zxlVoN00MWaAz6u?=
 =?us-ascii?Q?bja0ivw1HRNO/3d0+tOAPMirJfaPvUXqTuG0vZRdTRvumaktOhXpHQkYBhuQ?=
 =?us-ascii?Q?lHdxZSA0zZ+CxkcqUXYtHXtdgXpX2BDMF0EvcobvgyQPSjCPfkFQdKN8DL70?=
 =?us-ascii?Q?v5GwmjwdKrFPbfbjIb+EOkAjgPKV43Gx+Ya78Z5oi4dLzrLwgtWFmBR4aiS/?=
 =?us-ascii?Q?pH0EmyNFXxWGuCbbQQfAphApB1DfzKmCzwvVLcKeCE0o3/gu+8TdjfTZBKjL?=
 =?us-ascii?Q?PgZoKeiG1qXyPZ9xZhJN9tkAFWDqtjUXOvg7ig2tIReMyK+rlTAsKxpIua9s?=
 =?us-ascii?Q?ocbdc74mVip0hdtY4HW0PKs6nBN4pSWoimfOm9iDXFtdPdYW1hDc0XBY5fmh?=
 =?us-ascii?Q?7N9Gl7dqaB6O0Bu5GYX9hScRJEzi582ujDZCrxpL5KA0YDKDLkvWoPGFjYjk?=
 =?us-ascii?Q?CKeUTPwsDXn8cG1deElpFR+2?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f44dddef-e029-4202-3acf-08d8dda57d01
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:31.1538 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B1m++ILDaajr3RdGdTgWBXib5WZaS+U8oqevlsMCbAWi+C24Ckei1aR//PXncZznRVs1SQkjEwZcoO+CfpdQkA==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:24 -0000

From: Daniel Axtens <dja@axtens.net>

This can be triggered with:
  ls -l (0 0*)
and causes a NULL deref in grub_normal_print_device_info().

I'm not sure if there's any implication with the IEEE 1275 platform.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/ls.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c
index 5b7491aa4..326d2d6b4 100644
--- a/grub-core/commands/ls.c
+++ b/grub-core/commands/ls.c
@@ -196,7 +196,7 @@ grub_ls_list_files (char *dirname, int longlist, int all, int human)
       goto fail;
     }
 
-  if (! *path)
+  if (! *path && device_name)
     {
       if (grub_errno == GRUB_ERR_UNKNOWN_FS)
 	grub_errno = GRUB_ERR_NONE;
-- 
2.11.0


