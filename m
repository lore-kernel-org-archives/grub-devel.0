Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MN-0001lb-4U
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60898)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9M6-0001aI-6m
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:46 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46030)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lw-0008Hd-Ce
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:43 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0JWx101955
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=A3fvnmMpdml1ArbU4+1XKafqBdpGT7JkhVHPfKQt9CQ=;
 b=VJfMETmXXRjjs8OG22c6C4JRJkk2P0ALtUzzu7rF/s8pTqvhgBNaql6LxvlYvMkdmKCg
 AHn9B86ojL2wB/auZitrOKL/lCBSkc3WV75Rht8MGhxN1Gie+0ybGola7iFxHB8dPx/G
 ImcY5cqDcoRhjwWO/w5kg4zPQck9ZKoNFwDTovxmNuWYbyXhHQ4ZQWwp0TPOCM41qRPc
 eV/ZCaBnxj7VPj5AGZBcVmz6/6YGAf3cXAEOBJQU6NEWQCq6AAb5M2sFy+8+vBuVdBZY
 nl45O57Mp1DGZjWmbDFg/v2K770R20Aq369wsEpNa619eFjUj7hhyz/urq4j34vHrmbE 4Q== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kf7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:35 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Z5l067616
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:34 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2168.outbound.protection.outlook.com [104.47.57.168])
 by userp3020.oracle.com with ESMTP id 36yyuscc7s-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Bv6WHTQxPxStu7N42sxjWF0rC0QZuojpqCnQBPgYpaC7IvpUm6ArwDhv9wkOlmAZZ2vnacPlTZfBG8MenMwgyQbOlunc4KcCymLJ8AQHXi/Pj19WZpYDGYbwOr3TIpwcjcV1XK+VfX2dGYAgwKkn/MZsk/7h/dhT0fDlqNgp5/8mtzEOu5klfqzbiyn0JUVxoAOh9VjzVi8KLcxItCt991SiOz/qNKzEJder4o+rNuzW1A0TOMRW+3+azjRy3bTDiWtmPvtOmocI8bpee1mYJ/wD2M7rFlUGLFLFsPiEekfnpnlqmr5Ekog2eJDz/ED0tYzSr06HzhnBYoGp+L0Cqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A3fvnmMpdml1ArbU4+1XKafqBdpGT7JkhVHPfKQt9CQ=;
 b=RZUCvtGW9mQWc4Dcqj68tAIJuqNcpiwi8lTY4eyfV9Df2L48UiClcD+soOfP/fwvyF3brkcsC4gw1sk+inzdiLOk29B3cUml0ewF3jFOWmUSFBHwaD8WNcryDixKg5tLk6tCYhhzkG8McVd6uYz9DMGRUDokl+4uXwEVWy5Qst0sCepS6KXh31aL3bkUMHtKjr6aHufPUeJh/Zl8EPCGqO/bP/QWR+CGGW07XSrCDA0cuwEHJAvb4CCA7EP/QmBLsG7uZVrASkGsm/Wfi3137y8J1B/aG2srGBCnfUXB3393Zgi5r7DG430IhqksggFmK/nzxOQ1EAD17sAQajFA3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A3fvnmMpdml1ArbU4+1XKafqBdpGT7JkhVHPfKQt9CQ=;
 b=sOnRvcv6YpTh4gl9+I3FQSUegZvbMKMEPsfE3rXqrEOy24MINC/v9IYOkVbdoMJM742UngqCkBm2KEZEUJ6zLSGNYcY6lqYhCCMKZO4mHbmsNBcLm2sNREV+v3ZL0PH384F17uitOYWLmcoUEBZr9KIyQipseJhV/2pWPSBme2M=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:32 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:32 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 011/117] commands/hdparm: Restrict hdparm command
 when locked down
Date: Tue,  2 Mar 2021 19:00:18 +0100
Message-Id: <20210302180204.23887-11-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:32 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 4101fc47-fb24-4acd-0314-08d8dda55a45
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB32825DB5228808E5B65BC4FDE3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:400;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: u3AexzZSk9V5zkEo0F4Kan7ezDwqB/mvBAF6B8+kFahpckA1bRoCD+vvD9K7Enof62AuLSbjyPm59n4aMVgEuCQV8ljUpVXRU4HYDgNkYzUJ8OOAjD16JdvYxFT1n01JJbdSUrV4U6xCRnx0ougoAvDp0WWnsgcRYfEBYJogo2xvB8rE+jS6dCQouqhVol7fpuL2VvvJOEu5scG6uKRfn/qgzaKMGecaGfUvusGWqbFudqRF4hI4gczYteggGlz5dd8jGBzdY+/CjW9uY5LmoYKmw2bPm0E3yA9zER9WypV0Ev3FdZfHc24fkbPWTJyt0kSbvUO5zQqY5ZZblbt521gqEF8mG45M+wnpbG5tCaV3BnGun2ghqkFYhIQCGn7nwgVxRI+81iZxYn0icZipWkAVYmpyMixfyIxEVKgKuqae4ppcsXFl/wWIa5qvk7QbTlAcsKXSRIsyq0uzfqUTq7TECFlfuz4OHgdUFGr69vsJ9gqzgKQcmbTjY9NZO48eMuiii02q7tyP3Xt1CKRCrw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(6486002)(8676002)(66946007)(6666004)(66476007)(4744005)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?i1ZzfjN85C6KQYMx4K8wNgT/CNL0Ytb9R+P6o0A7Il4IXlBd6S4UE/VvkBRE?=
 =?us-ascii?Q?sJ9iB2SwJ88UWsyfmpEB5QQyxHZrLFA7Mbrv003EqplTodEgpUEHOhhLV8PL?=
 =?us-ascii?Q?ER4QB/m9xRvzyMbFUloL1atQtp6Ecyk7wCv3wUZOjiVjb5zT/2e2XCZ2Akf9?=
 =?us-ascii?Q?YaCGP80n2b1pdP5G+79dIssLNb2viOwh1FFaVRe/gv+P/oMK1HApPbTrmQJk?=
 =?us-ascii?Q?JpB/s/XyYsxcoIe94PVKEs/fj75cXIk5Gsr4rS6l6O4sHFlCX3CK+A1Ox/T/?=
 =?us-ascii?Q?LNwTl+cOuvK1PJi/+GFCN5KW50Ecc7tDnKWhktycoi45tZlx35y4Yz7aebGj?=
 =?us-ascii?Q?goFvepjeG1GG8Y4zYKyyTckeCoOZjFfi47j0u1TXPH2WM7cYSw1UIwVgh5d/?=
 =?us-ascii?Q?GjJ6fuGlPXuL/XQbX7Xrskuu1tKQAg8/wmcRqEg8YQZfK/QX6aqPoIllMFzb?=
 =?us-ascii?Q?buCogw2zRnt+Pkvyc6A1htWJLjh73gkdP2nw6ZuHLGe2eTZTWhRDBz+I2jbS?=
 =?us-ascii?Q?msKJIRa/2CbQAFMwg1SUdTPxXBKXhD5gOesb8YEn1KFbvabFOqlheC+F5Yxy?=
 =?us-ascii?Q?Amssn32P58IMFwZH7MQKkWoo3EqicSKL3gdK6BNElt+layNAGh1KWx1z77WK?=
 =?us-ascii?Q?kI29bIj2K/SApBBzT4wNvOPeZ/bf56ir4TR3+PvTIl5xEiXZpwVycvpjq1ej?=
 =?us-ascii?Q?MEfmzo5s77LGi4m+vQvib2tWRFYnV2pq4e9hXW/6ddutViZHgB/IRnjf7ukc?=
 =?us-ascii?Q?A6oALCdfsjaohfXD6rIZmDokxLT1Kushbf+XCAIhC5o5XKw4u9Xzf9wlTZTI?=
 =?us-ascii?Q?jT8z1e3LhT5eqfagGUYBcFUN/GX7TDsTkIgiYBoycEE6kL4F0LPRYTdXGiKo?=
 =?us-ascii?Q?wpJsDE0teTd2EZtXTalCh8QYTZ9b22e9iNNwBqRZyOtIkOei/gGJ8jMYeN3l?=
 =?us-ascii?Q?qsFg6XMKMMVG92W08Z0+NpjyRR2XBwPIjN43p0RGn5FXfUPHbbawNqSnooO0?=
 =?us-ascii?Q?HIb6PJmCrule2pKD4Yo3slzdai1zFxISxrOM0+zrpnarmwWV4XUNqgqNYWNa?=
 =?us-ascii?Q?V5+iugD/0c0C5UrqvrPC+7SCnP5iNEAXts4eQrNrhvtq76jH4EjHMiXhtvJp?=
 =?us-ascii?Q?cXhPRD6qq0Qv7ar+V9LCn4FKzx9YshtXwi6YfINT7WutXuvHlDtH/EQp+6le?=
 =?us-ascii?Q?GqCpRHJeAeGt7dXO8Vejgm8VfwNc+BFkoRGbdAvUYzKJXK5MRGko0VJyhk4H?=
 =?us-ascii?Q?KUQp2Osjeo0+PDaBgiKhUH6aWtH02WxfvwjdsWrStt7z0dbdfur/ijUbKkwL?=
 =?us-ascii?Q?u/qNUzO2ZCZ8IAQoUROHtqYP?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4101fc47-fb24-4acd-0314-08d8dda55a45
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:32.8778 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MFqMAO2TRR8DreTT2rEB6QbqAhiXpqbOgSedieHfr6CmJYpGmmmfsBrKSzR6Hg7YmI6fEIYJhqVGOu2CTq7fDw==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:47 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

The command can be used to get/set ATA disk parameters. Some of these can
be dangerous since change the disk behavior. Restrict it when locked down.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/hdparm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/commands/hdparm.c b/grub-core/commands/hdparm.c
index d3fa9661e..2e2319e64 100644
--- a/grub-core/commands/hdparm.c
+++ b/grub-core/commands/hdparm.c
@@ -436,9 +436,9 @@ static grub_extcmd_t cmd;
 
 GRUB_MOD_INIT(hdparm)
 {
-  cmd = grub_register_extcmd ("hdparm", grub_cmd_hdparm, 0,
-			      N_("[OPTIONS] DISK"),
-			      N_("Get/set ATA disk parameters."), options);
+  cmd = grub_register_extcmd_lockdown ("hdparm", grub_cmd_hdparm, 0,
+				       N_("[OPTIONS] DISK"),
+				       N_("Get/set ATA disk parameters."), options);
 }
 
 GRUB_MOD_FINI(hdparm)
-- 
2.11.0


