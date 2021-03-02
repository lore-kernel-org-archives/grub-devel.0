Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PW-00075m-St
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34720)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P6-0006e4-0S
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:52 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:41890)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Oy-0000Js-1M
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:05:51 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxfb8188305
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=NcrIcO7c8SX+qa85PT9ZxxI0rcY2mv6Y5hwRSXuKm6o=;
 b=U5a2eqG2YYs69bzgwaUkwEHTLi1w9O6KE2Hc9ukL5mcTRvoxhe96aM6WrsYmazQw/gHl
 +WWK39Jq7e8ofELCmaalKg5lrQsd0UxyTtQYy+Qz5qZOBPABcai8Zc/HDBSO1Xlb3Yy0
 AHIHp1dgjBgQLPsjEsqlFsANPwux1nszU4582dn2BlDTrSOnKi6W93hDpCp70vgOGSQf
 0IFp3LfV++b4EjE4SX4l/09Dk5cS5NmpEdxWURRCUjOCKpFQDPiIjyvaaxiRKrtSk/yz
 4PMePB+0F+JOJ26wwMF2cEa37rrpKNRmtn4lgen8DT0pvM1bD5ySudXHpTfGiVnzwP65 gA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36yeqn0k25-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:42 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Zif067592
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:41 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3020.oracle.com with ESMTP id 36yyuscfuj-4
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TZXuEmU7RNtmdnEGKfmnPZ8r5DwI/afkUcGmJafIxJ3Tci2wvDNP+KoyeG9BGS8+IBRMxhh+f6hBZDmfUbA9VgzaJJgrcMFVuTEabVhqFFw7cwINZQPUx45VHUMfkxZ6huGImV4CMgZQn0F4ZVCQBSBh6br+TDF6Z89UalK4o0vNBrIQmBsxuRUbhq8rz4jmEgrgTazH1NmTIIBvYsjP38KfMFPUAyXjxKsHcUiffcuoLRaPHTbC0Y+UYdOTHhK3nec1Fa2tdZuR/+y3pfMe8z/drrF1yVHP0HiDtWC3uLLNmTiMON3bsjov+b8/4x/IX9e9CsENQznUJ+KUkInHyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NcrIcO7c8SX+qa85PT9ZxxI0rcY2mv6Y5hwRSXuKm6o=;
 b=jVD9jYs6Y72Lez/nY4n1POHUljAJrrNZmE0cax76iT/Lm1Gw/26e06urRUCa6KZMgQqlvngbhaMeTS1g52LWJ9sCzX7smgzJK0ZqIMwjKWh/+i8I2QFgkrq/vkHvfdDvHSXvHVdQM+VNY+f8DIhUlBComJde0yO4+uRWcPdziLxyoNgVnNJE8ZGRR6rSF1wTEY9w4EwNW8k2J3P+eGGbnUA5kpLsNk7IluyYlbHCQFVGgV6TZeOjGvCAFA+SduMIgyOh7VTKqx6UwAZt5jADN2LJq76lmDWE8C2kcIS+6UtYkIJNRvOib9JkYTFxRw1w+tGlDb4/H2U+P8ss/0QuUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NcrIcO7c8SX+qa85PT9ZxxI0rcY2mv6Y5hwRSXuKm6o=;
 b=fY4b2EkAB8ZAtnzHBbFm22yfLBqZ24+5JJ/a9GHzpUriBFiUhcs4BnJ45NqDC++ZG8tuM5PGqYOu0ASp3nfMUqFsKqGBKFBv3FnZlY+fRDBmcnRNxEvOUTZWonLChtGsTMYBZNYtWnT8Etnm244L30w2lDwo5PLncF5K7by7s6U=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Tue, 2 Mar
 2021 18:05:39 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:39 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 104/117] util/mkimage: Always use
 grub_host_to_target32() to initialize PE stack and heap stuff
Date: Tue,  2 Mar 2021 19:01:51 +0100
Message-Id: <20210302180204.23887-104-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:09 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3e54f3c2-d002-4aa7-ae78-08d8dda59423
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB48872931F00F9946ED01BDADE3999@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:267;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: jrh73c35tgDDSduNKznft60rFbaYptmJ2SfbaJzc6zmbzY+9aM8iMRAJiHXU9aPNVdMkYr2fj4I3Vo0laFyPAnlxTndb++7693K/cGSYIiWsAtF9/7j8CE0OGEidL4iaVt9o8oy6uhm2XLuV/zYqrWWXDBQnOt3Bsx8sfNyl0+J2VTaVfZan5ll5S8pvcZb1oFUbeygM0AyRuZOgS6z7awSopuq/rvdNLPAc9KeNvix7sOmdJTFJhLnu7CSyp1gnBZM7dJUwvetV8zm7wwRdhBsWzqnp6gFwqqWId8bMDVz4MZ1sE+h84+Ty7h/J1VJdgkFzf3luN5aZyKBrPyo61Y/qaulpYw/Qi0JVQcCI3zfilbv+com4m7vOM3grWf3Ld8ADVKUpy2JnA/AgM9y+OL8boCocsXolpup7Mk6mLABuxFoYejqdyPjM7Rb2HPB2CErOI+s1BjoITBaORJAFGpgK/BXgWvT6HFgQBRVVIg6OjaOvPldDQ5kmuUrUFRez6o1N7jIrVkvRxY8VLsVGNw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(366004)(39860400002)(376002)(396003)(346002)(44832011)(478600001)(83380400001)(66946007)(956004)(66556008)(16526019)(2616005)(26005)(6916009)(52116002)(66476007)(1076003)(186003)(6506007)(316002)(6512007)(6486002)(36756003)(5660300002)(86362001)(6666004)(8936002)(2906002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?2ShmerX8HMhbYf2Ku3Owh7piVWaYpPyXI9fanRmtNdlI5nMZKP/ySRfu44B8?=
 =?us-ascii?Q?qWCFFinpp4MtVRH8OhaUW2Nj6c3JEhbxyVDv4DFneAAWonGT8OI7b1nEuJI3?=
 =?us-ascii?Q?VNE5zR0i2aG2g+TCOU+U2CQOEiw1xVirW9MI7TH8lW5ugjRjowFnxWNF9Afs?=
 =?us-ascii?Q?VFEtPDXshwfeNdL4s8sqdcfiHgtOja4dLNJv/wXFksBOMtjQggo2AM11qE4H?=
 =?us-ascii?Q?n42PCP8r50BgIduNsXr0D1IY9ovFWzWZwPvq+t8lGK64LjkF65Elj7Xr5B+g?=
 =?us-ascii?Q?RMSaTfjOdtrSjHmD1Zs6QLUREzX64NVwMOnRzMH6bCzXRZB0jIrFWSoPQeHw?=
 =?us-ascii?Q?47+bQPnfDsQwT/YQ/L6mfJvPEa5ftpjwQZWzdj/rx9kmHJi89Fou9La3jh/G?=
 =?us-ascii?Q?UopBCjysvthaY+mgeFrvJt5l+VbKJIMqSbI9hjbPevkBqS2t9pRKtLc011q2?=
 =?us-ascii?Q?VcXvOI/Vkk/A6c/4QfYQe34lLrBNO6JBRregiKXf5Im5kttOH850i87hzei1?=
 =?us-ascii?Q?unnhubPOwz45l9/dKxbafDIZnYdISX1ngGr1pVOQ+dRjyftN12w96urOt3lT?=
 =?us-ascii?Q?taP3V9EtBNBVZ91EAzHuNoNoQovy+CBsROQ3G2cea4XaTs7P/Mk84UVMwuEB?=
 =?us-ascii?Q?1Cj0h1M5csyB4LKxzlS8AySiP8MmhX5e9M/3spODpZSfBnF1K1abwpANwYCv?=
 =?us-ascii?Q?AGtqn4fdrm+DezlA4rpxvfbOe++H/MF8WKSVsk5dMqnIhRje0VV5J0KCZoQo?=
 =?us-ascii?Q?wQlEKGIOv967oJMhrjsV2iAQZAjwCXBxMyW70Hb2Sw4q0dON8YIJCOaMavoy?=
 =?us-ascii?Q?A1TdlCFgP+jeDK6U/MncHWt0zqrK3yue0h2bgQIlbyFSVBXsLaw3Ie0h48AP?=
 =?us-ascii?Q?77U5be2giZ72e0EIylrX9fOuwBuLdhVhHj3vCKsAJAic+eKDly3xiI47jVc8?=
 =?us-ascii?Q?D4DKkwyd5fuQ7kZOnDWSkzgOHoFSXlN+yWovHFixZrsO5gGqV4ZGYvFqj+f4?=
 =?us-ascii?Q?vXeZdCp5ZxyDAq/yjboW1Xf/5TSi+FHHrAnjzUmJpOiw7fOKmNDdhQTNtSCy?=
 =?us-ascii?Q?lO2lFF44qNX61qBo9sQRQVIJ1Mfh+trU95KVsUAhffFuEx7C5Ft6VuSmzEC4?=
 =?us-ascii?Q?AensyOQHGDImzNhlpanqMrQrSTKuYiI8FInEwXxykBzXhFeJH3DdFnJwKj+M?=
 =?us-ascii?Q?/ErkWNTRKwIMM/too/az92/LSmD7T6jrL59NcGNdhBhdRSXnGSk5gOZpO3g3?=
 =?us-ascii?Q?uUurNDd0hkeLzlNfFBQZ6ijkUsFEqYDnD4nGCOnh8P5CE05jGFRVocoN+cPB?=
 =?us-ascii?Q?xY9Kb9mmr6li1mFl0dzt1A3m?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e54f3c2-d002-4aa7-ae78-08d8dda59423
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:10.0022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KwLq6JNPtp20pcMIZg1x377P6p57whmGhtaLm2e5gebxiGn49HeNmFzCxl/QrCdqQcaaUBGpOrCU8osshBF1Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4887
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:05:53 -0000

From: Peter Jones <pjones@redhat.com>

This change does not impact final result of initialization itself.
However, it eases PE code unification in subsequent patches.

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 util/mkimage.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/util/mkimage.c b/util/mkimage.c
index 02944f28e..b94bfb781 100644
--- a/util/mkimage.c
+++ b/util/mkimage.c
@@ -1351,10 +1351,10 @@ grub_install_generate_image (const char *dir, const char *prefix,
 	    o->subsystem = grub_host_to_target16 (GRUB_PE32_SUBSYSTEM_EFI_APPLICATION);
 
 	    /* Do these really matter? */
-	    o->stack_reserve_size = grub_host_to_target64 (0x10000);
-	    o->stack_commit_size = grub_host_to_target64 (0x10000);
-	    o->heap_reserve_size = grub_host_to_target64 (0x10000);
-	    o->heap_commit_size = grub_host_to_target64 (0x10000);
+	    o->stack_reserve_size = grub_host_to_target32 (0x10000);
+	    o->stack_commit_size = grub_host_to_target32 (0x10000);
+	    o->heap_reserve_size = grub_host_to_target32 (0x10000);
+	    o->heap_commit_size = grub_host_to_target32 (0x10000);
     
 	    o->num_data_directories
 	      = grub_host_to_target32 (GRUB_PE32_NUM_DATA_DIRECTORIES);
-- 
2.11.0


