Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nn-0004ue-KN
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33894)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Nl-0004qP-Tt
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:29 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53730)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NY-000086-JB
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:29 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxZfD041464
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=HAmlwiGSPTG34+X0217YKoLkaoXDagn5SnYEqDwAQak=;
 b=X4+Cn4Bjl36I3yetdj94VX19/bOVXy9AO/uhondIWXFo+xDKjyYewFl1pxzD58UAtnVg
 DyuHVRhna3+0W5FhNFSe7dubvWb0g1cLPL8PxY0mcIaXD5rHxhMgRWp6w7FkcEybuni0
 DJ0OHOP7U9Rh2D9tacxR2dFyrHHywG7TNirUDBA4xP0/QuYKft28z3ddr/1VtKAeI6bU
 yh1vWlmmS9fBc80S05IaxmnX9Ym9ahgyL1dVaQeLU69zR98U2YcGyIS2ZXCgG3vf8rro
 kxr2xmpMTEFPlL7YYftkBvZGk55s29/fnnoAOUwSE4Ym4DG2TFsMh48r6hkqFfU3Fp0+ Ig== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2130.oracle.com with ESMTP id 36ybkb8r0v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:11 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0XUm067511
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:10 GMT
Received: from nam02-bl2-obe.outbound.protection.outlook.com
 (mail-bl2nam02lp2056.outbound.protection.outlook.com [104.47.38.56])
 by userp3020.oracle.com with ESMTP id 36yyuscdwv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nVucUQZyQprIhkXxi1u7x3veK0IgtYH+cmvl0KRTfVUiuMp5yXl91uM+Lal/DdBvgFi1wC5bzEfKNrE3/gA0FgE7vrIUDNpa3DO55FF6QdkajP0q4xdACHdP5Zhi5TQ7Kn/LpinZrHlG/KkVtQRL/oIS1ExlHxXT0YRVK7CYU/IVoqCQItDsXWlcLoQBF45CYiy+svuzjf9koZRlXHYLnoF+vbcNRbwE3f5zGm83suqt8WjwJ4ohMjQjGa3H3/4+EEukn9yVvpNmvpKXMsHygHR4Ad8Cg0oKCqu+FdzQKxT8eqdag9sv6XQTx0+xt7YpZCroZoUYOOnii/loI2tgRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HAmlwiGSPTG34+X0217YKoLkaoXDagn5SnYEqDwAQak=;
 b=nqQVIhMj/lHOSsGgnQZ3QVyNIxdL1qoFUjtjXTmeXd1sdJqQ7z4hvdtx0rIPpYptmhipmRtpnuaDsW6ygmbdcxjqxbrAMX2byzPyQvo9AAMKXvqRtb8g6Wd9WH2UwFQ8JcY4F43YL2FW3q6BZeb/YylZj8/fyHqwmpKBXhTwc2dMc4VgqeLJLFgaHbi5VoTKq+hskaZfIOC2C6ElxiBCKDvd4GBnQL89qIH8isnaSVRdjny3koUufXXGFF3eQ0158RUs8edJsDXwAZ65S6AT1o+crPHpges7C5kTpDMvKzp5oITe4uk02qk4XcXUh1mZLcro4DVsdBGzGwAUz1+7jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HAmlwiGSPTG34+X0217YKoLkaoXDagn5SnYEqDwAQak=;
 b=X76UUnybmP0s1ujo1QDnOMkGf72SEv2nBCOjcA5FKzoX4DmaK/sXtdLn6+RiJW31RcG+AOq7CXK/GBOwOUpJ/n89TB3L4TZ+jMo9jXqc4MseOXDdWta7z7M782LwvjA1xVihgCeTz7DsxbrdPgQSgaII9sksb05isrkghxLTjKk=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1937.namprd10.prod.outlook.com
 (2603:10b6:404:102::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:04:03 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:04:03 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 064/117] script/execute: Don't crash on a "for" loop
 with no items
Date: Tue,  2 Mar 2021 19:01:11 +0100
Message-Id: <20210302180204.23887-64-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:33 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c2389ca1-874e-4a9f-0b67-08d8dda57e9e
X-MS-TrafficTypeDiagnostic: BN6PR10MB1937:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1937F60EC282FBB3B076ED53E3999@BN6PR10MB1937.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5516;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 4ss38fKtF8qmsncscOCC93NH8eyFWiLV8egPnN6plFsAHlhj3ARYJnhdILS8YtUl+CkqaN4VigIskhAGzWapqAxhxWv5aul81ndavMV97Ururo/nlZkB9FK6IOxkhlLPntfmDJvuPmj3ypqvHBAV7kqQwFS6nAgMdD9ssM1EeRWy+FtbjRAnY5qOJZPoyO3SiRkJhXvk384AysjR7cwKMb8iPfWFI/JcV4cLGFqTuz0OfibyCtcSCyo9pL9pThxW9e3fQYk9FOLMGsWjyhPGPhKM2s61WvrjT6BefBU+u8vDpYEC8pYvxYIHgEhz3Lj4PXADGaJWQE6mLlOndtp5nqv2bUHvwalUUdIgvUbObWQTc/VH4Cpef1DIfaP9n3acVpPf1+8s6iae3tEnLy3KF/hJv9fXMv9IPF+y88xfRQR5OrxfYhblbizNbwJ9Wn+6gBfGX5wkSOlUq2BMeJ3alH+zJYd28mpTLCwRh6N0UVCODm9u2I6vaGwPCAbiSpqfhnqbMuhNgcPSX9yC01omKQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(396003)(346002)(39860400002)(366004)(376002)(8936002)(4744005)(5660300002)(6666004)(6506007)(186003)(66946007)(6486002)(66476007)(2616005)(66556008)(8676002)(6512007)(26005)(6916009)(1076003)(956004)(86362001)(44832011)(2906002)(16526019)(478600001)(36756003)(316002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Ct8oNQlZ38nW3xfClrEEDscQZR2k4GzoxqjkBC+booc/cgZJ8O2d2AFjbL60?=
 =?us-ascii?Q?A9h38zm4THQzUOu9FFACAvZRiEZiFfpURclFAwjTG/36e/gQIby7MWaJS5vh?=
 =?us-ascii?Q?4pVPqZ73MviSHaiLTTBUejjn/gHDr4zzMJBwGRmEyp+Nchdn+s0whJzOUrOc?=
 =?us-ascii?Q?5oimG/XYhcLLz+aLUdItB++Se7N5cYEix5tk8vx3LZQZjLPkILBCJBI+s7LX?=
 =?us-ascii?Q?EpCIgUXKMCMNMJ1uQ4zV3GoscmZw1r1PfRR5VwQ//NC1XARW0YcM1su0DOQw?=
 =?us-ascii?Q?vID7UOMk+d0vS8jH54JLS7id5+xxDBTbvMLgpcSwa6Y6H+VZrsVVnEWx2Kbl?=
 =?us-ascii?Q?kAPzyqyLkhwvuYXaSJ/wH+IN/woSyhMvHbvW3GvxUxZrvFxiDHLW++xHEr/a?=
 =?us-ascii?Q?hmM9H5mypZlgPiyhbU7AEex5xUjEBypZNl4/bCfv0gntzJl1JD69McMUa4f3?=
 =?us-ascii?Q?aPCQI4fytakLGersBFjSoTSLN2Cq7QwNWIu4Ut/MV43dQhWSpH5Ir7NkVbge?=
 =?us-ascii?Q?0C2LzmqCTID9/E5H4L1l5qZvsXaWED5iaxVx9NYOyAZjhxZjbSxh1GU9t9lG?=
 =?us-ascii?Q?b67WcHDNMwMmTYfaAOnHOYMTq9S0ef52HevcuFi27MqzTt51Q7LPJIlp671o?=
 =?us-ascii?Q?kgqI6OBCfMVLruHJlf0SVlwhXMKgijotRUcLJqdLcMseRPKdWrjaIZB/vU5w?=
 =?us-ascii?Q?NdVEBR0ISzuUVNxyk+Ngh3gpUODc2POh8GXsZfDav1IvfQd3sbNsXtRQZjlh?=
 =?us-ascii?Q?06r+mUN2V55NR4v7Io+Xt1Rei31NCJ/uikvwQ0zQRNyrF0y3sqaKpTBXgCya?=
 =?us-ascii?Q?g8uNR6eLTI7m/6WmCGtQoOg2i4nIAso9M6G8edV6I43AfjW+KjkAkvC2qVDl?=
 =?us-ascii?Q?ceuWNaDlV/spqPL394Xz90vK1sqSImOd0YVxHVwYRqCjfBEte5+k4BPDQkH+?=
 =?us-ascii?Q?XZJ5+40ml5jG9jmneWbcCKrZWo3rylZjPH/AJtusL4FV1NN0iGby8cW2OV74?=
 =?us-ascii?Q?PiESptb/I/TM80VIkq9TxZ9KgbqoVbSDW1FVqHDkb2+vrzsRDyX5xBr5ZSH6?=
 =?us-ascii?Q?Et/qV8lqfYKEj3hbj0UOXUcqAzVAwGrR6QpfOJ4hekVR6VKvV5iPM5dK5z/S?=
 =?us-ascii?Q?6wKq6aMcspgVbTJrL6DK+ZndnMIUzE8QmAWcRsGNiFBO42lYwRmNr/cypo1K?=
 =?us-ascii?Q?UnPh9UUKe/YIK6NKstio2rOspQLLDlGg/+C/74/Zgni6huxqQvW2scnqtLfo?=
 =?us-ascii?Q?YE0gvqSn/rHZ25biDQ8G/NoUhotn26jhA32SCUziYxOIEFpY0vma8ysuOulX?=
 =?us-ascii?Q?kBz+0OaLpdXt2+XPHw9CrHd8?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2389ca1-874e-4a9f-0b67-08d8dda57e9e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:33.8553 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z1oYI+uZ4ueJnPeKdxqSAGRnsk1YsVFYjmTo3F7iZF51fBlyH94u7Brwh5v8nN4YehbULWVlmOacxWFDrZdZxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1937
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:30 -0000

From: Daniel Axtens <dja@axtens.net>

The following crashes the parser:

  for x in; do
  0
  done

This is because grub_script_arglist_to_argv() doesn't consider the
possibility that arglist is NULL. Catch that explicitly.

This avoids a NULL pointer dereference.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/script/execute.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
index b88765f1d..25158407d 100644
--- a/grub-core/script/execute.c
+++ b/grub-core/script/execute.c
@@ -624,6 +624,9 @@ grub_script_arglist_to_argv (struct grub_script_arglist *arglist,
   struct grub_script_arg *arg = 0;
   struct grub_script_argv result = { 0, 0, 0 };
 
+  if (arglist == NULL)
+    return 1;
+
   for (; arglist && arglist->arg; arglist = arglist->next)
     {
       if (grub_script_argv_next (&result))
-- 
2.11.0


