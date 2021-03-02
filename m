Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9NF-00046F-LN
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9ND-0003yV-EZ
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:55 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:56004)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9N7-0008UO-Bh
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:55 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Ld6181662
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=41pHEEF89k3qeuuQ8TZMIf/0C+wrSUUaTDYDGCBm+2Q=;
 b=C8WvSDKaGZTpJs5USECqF93DXLkKli3q+tIU6e7LKvlMyCjH8quQAnkQV53LF+gbvwTp
 lVqA0F3wTXsnwEyqiIZLyxB3Z5xEocF8S48dvyQTM9fxlmVa9ug0LLgALpbPQIxdRTyA
 Lx1DNSnBmvPN8qeSi5BZTAjxVvJT9vFqTwCS49YqTHhCiq7woli5oivFEJZLQ7xwI4PB
 mD9lHDYZcprOHKV6EN8G32IEiP9ppYGh58l8iMDMFt1UOkxfAhdTNCZBXbfFfhG/9+he
 7BXBHThjfjCZGk3X7+XxTsxhn1cx7lUVbPRI/fuKUKs0ll1opAMvMljdlJzcsTLaMluQ /w== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2130.oracle.com with ESMTP id 371hhc21nt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:48 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11u6177161
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:47 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1nam02lp2053.outbound.protection.outlook.com [104.47.36.53])
 by aserp3020.oracle.com with ESMTP id 3700007x9x-6
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=iMXGEKaCE74aXVGhr3+VsouSWmMkTHNEeKrdc/vKOxS6DQx2Treurx+zWCictQ8uvUDU/4PDJdKLQzqeOqaye1qGpNpOiONYKzX+vfWQ/ZbICDTZG7+9V4ZM2op9YCIkO6gyyvqcQonRsz/DjnZZUh9/KFWU15zBAylwErNcRI/8kYhWyhAAA3eTU3UJjVfQAmbeMd8JagG2MvQHIoHoFwKHLbHQ8t3NdtN83zl7+T/HUgCwerrmvL/hMg8qRT7eknWSYybJRsqffZZMRkbJXztxjMAsVv2JYTra4d3aYrW9/IkUa0yYYShcrHPiDqsKdWSzwOmIxn3Yux9gcg0a7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=41pHEEF89k3qeuuQ8TZMIf/0C+wrSUUaTDYDGCBm+2Q=;
 b=CwXizdhFi2+ezgoV3+zk5bZjVXEIe9dkPPjaJ86Bc5VfBVabsTDGWoSk+ytX8Bltufbu/9UtU57iDBkI4MkjPNRc/s2FBCWhpMZDrKC+6AeYF/PfveoAJAYBOw6kn4dNC011fR/6/rc/+jTo8Rwb9tpca1Xx+DDW8yH54G61ukNuIz94Ei2XZaaMiuc3uN9lsikmLZ60t+nMo0J9VyjNJZPPoxVLMThWT/D58mIbVDcFER5uDuwhzkRvgHTtOrYGasPgXH1PBIpu0Cptzj/GUJ4D1m47kXmlIQBcV2Zs6ZXflNIg9LgKInU6cMsjzh1CFjg104A/MtJEPDZ1DIYNSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=41pHEEF89k3qeuuQ8TZMIf/0C+wrSUUaTDYDGCBm+2Q=;
 b=VDc96T1hUouGedHZqlTMJT7IrqXN1XNweEgBKOuIB25rIYriTn7AwpzL6qmPTkOwjP9d7ilJDYAT429gXJjnMTWai3o3UmBiU3ghlY2Xq4DyA7DK8yTl7Eyo9Z1jlFS7IqsmJwVLvZpd+1YkH2eELXmBX10H//+8Kyobc5qn2yw=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5192.namprd10.prod.outlook.com
 (2603:10b6:408:115::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:45 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:45 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 046/117] commands/probe: Fix a resource leak when
 probing disks
Date: Tue,  2 Mar 2021 19:00:53 +0100
Message-Id: <20210302180204.23887-46-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:17 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2b76ab3c-f7ce-4f6d-cadd-08d8dda57545
X-MS-TrafficTypeDiagnostic: BN0PR10MB5192:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB51925498F8ADE324A6652C17E3999@BN0PR10MB5192.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 6OSwz/Q7p6oN9W7+LUkdWGPPKtbPpU7fYKsAPlW0pMnXAJYQn1pVrz0hC/xV5+meX6Ix/p2BJOGcjy4MJLL4662sUzjMTiuTqEMHfdaONaJ017zpn4sGAkZyDYyZ1g2/bAr2BNRgUBGoQy2M/elT5bbM5SamjcftEzu2ZkO64r/6LD3+asIFnhcBz/zqJ33yqqTYUzg/3ZF2Wvs8riMZXFOmK9ekRBh+xi5IFVlXtGCnZ29tN9G8l3kD3sUQBLYmh/iXtv7/1HK0mndIQTKVAgmEqcnHg0Bvr0V5GD9QUOXZ19cFghgDx8u41ibtvtkBZs9Xin1LKnjBUA1lSdqRQNtLx03btXWPTKEldiz/Q5WaCgiR8DthRLgeun0IVIiTQ9sC+wD0xqyOZLxrmF/qEevvik46ECnT4W5gyboXWlK14LNgtvQb2jLDQXC3o6QxxJ+JmvhLklxgdSM/gSlji26foMsN7VO+yJ4rWBakmycBuU97UfkBd3XpEwHtGAi00Kt42QyDnnR5KC0bzNHcIw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(346002)(396003)(39860400002)(6486002)(478600001)(2616005)(44832011)(956004)(186003)(1076003)(16526019)(5660300002)(6666004)(26005)(4744005)(36756003)(86362001)(8936002)(66556008)(2906002)(52116002)(6512007)(66946007)(83380400001)(6506007)(316002)(6916009)(8676002)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?mDwNbxvslVP5l1AIsksnC2cyX2gQpolTFgWsiuKpqdzIEKhpAGmGY5u5LPv6?=
 =?us-ascii?Q?w+uGIptt17DVqCqW+ITS5Px14HhtUlucAyFlp4tms6qbwe9FGoSA1LJIiE2+?=
 =?us-ascii?Q?deYoK3cc1WbY64kL9GgTyaF7TP/1cMtLbkvDC1+uOyV30VyVPlV9f2oXkkbm?=
 =?us-ascii?Q?wm7YijWpKCcHWzud9kp6s+yFt/dqZxhLCOVG/Z7tOft4xpzgm5TCJlODy57+?=
 =?us-ascii?Q?X2u8oiYbFPj0l53cmKNx22upNQTox6Y5YcEQVfYT3bf50M3wE1ohvdXqF1bU?=
 =?us-ascii?Q?qEbfbZ/JuJfbB20a0RVZ6gCebwi5vtfqT67rMAu9QaW+srUxGoQoRO/Dnw76?=
 =?us-ascii?Q?CNZkDCy8qS2ToHlN2a9e/7NG/S/HJ/NtA9DDzFgNwzWNAu8XzO5+WK7hrRlE?=
 =?us-ascii?Q?dGePY2i1NNDShJe37Ru45eRhkj92m9hyKkI+KAH3U+4E0rnUmobTq7qNMuql?=
 =?us-ascii?Q?audn1Wf9UCzv+QCsa/ngO0dP7OZjQjQQ2NLgG8Dxon/kCpFPEfDktT/PxWmx?=
 =?us-ascii?Q?K3YCX/ZcF5LcuYZGU5TLAOv/oBC/vTVUin6WdZiI9ueddSFETG2n2qmZcceM?=
 =?us-ascii?Q?FFbZtY97JPiQtrQkNflofpC5vF51FdYTfFvIP3WNBmQPb/hMTC/yFagekTfo?=
 =?us-ascii?Q?a8Oc39l0uDMO2l3slSZ4VBHHr8x8Y1DJ6buG+e7Qn8rAdjq4BtlHumRAf4T7?=
 =?us-ascii?Q?/ZNt/G19RMAggcwxT95QaNlr+nI89dE3fW3z/01/0gx3jF5ZtZqQBqTS5O6e?=
 =?us-ascii?Q?oHbNaMY6SztQ4feqzM4491nqOhc50XpGRherbMiY6SSawEY6ad4XPnjIzoQC?=
 =?us-ascii?Q?fDwD0WTf+p+Rwkj4NN6I+IMXKj4Ldr9wgKZo+W7fBxZf0d1+1OU3bAmdssxy?=
 =?us-ascii?Q?amralpeCGYZR7NRWaehjUTw0vYXzi9FRh8p1JihN6RAJ+Ok/IRtKn0o3Sz7q?=
 =?us-ascii?Q?ToFaLG2rbrQZ3a7ZmqPFndM6scJMsf6kk0YvtwQTMx11vIyLHHY+8Hydrg8l?=
 =?us-ascii?Q?d0HijlpZm+/lWAlNn5qUooCLd9dEuejgGfJ3yHFfLu0/EQFvW0XZ1qZDJTNV?=
 =?us-ascii?Q?i9FoORHx1zQ4zuxLfaFAbxRrlc9teDlhcxGBXWOhjkV546B4qDQaAMpLr10v?=
 =?us-ascii?Q?jYW5OC+9RPqdOaDbQZGP5JtddZpT1U7h4REjF95NmTUcFT/6naDWqOfzDsvG?=
 =?us-ascii?Q?oX9/clvRYndG0Uiv8iu9pPGxr/W6gZ1dwlgJWMDfNDVB/Q1CIOe1j+V8HtgN?=
 =?us-ascii?Q?G/Ur2uNzknypSXvcoGH+YX889gK9HD04ck9gb30DfI7Mfp6FtI85JGKVs/a5?=
 =?us-ascii?Q?MDzYJfcYdB1eU8PxZFzmXwzf?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b76ab3c-f7ce-4f6d-cadd-08d8dda57545
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:18.1764 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: laRmJeXgo+QId12sqgGYRJmAOK8m4txkoaQvSD5OAT7JZUOfBwhIuR+FPO66FuKczHmFNmBgp3XVbFc7E9t1cQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5192
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 mlxscore=0 spamscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:55 -0000

From: Darren Kenny <darren.kenny@oracle.com>

Every other return statement in this code is calling grub_device_close()
to clean up dev before returning. This one should do that too.

Fixes: CID 292443

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/probe.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
index 573bdf603..e53b61178 100644
--- a/grub-core/commands/probe.c
+++ b/grub-core/commands/probe.c
@@ -111,7 +111,11 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
 	  grub_disk_t disk = grub_disk_open(dev->disk->name);
 
 	  if (!disk)
-	    return grub_errno;
+	    {
+	      grub_device_close (dev);
+	      return grub_errno;
+	    }
+
 	  if (grub_strcmp(dev->disk->partition->partmap->name, "gpt") == 0)
 	    {
 	      struct grub_gpt_partentry entry;
-- 
2.11.0


