Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Nf-0004YL-LP
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33660)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NP-0004T0-SM
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:08 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:56222)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9NL-00006Z-5V
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:04:07 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxoaM180741
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=7orQ7d6yGYSe0nlnVUPKin7QDKNWih0Uw2O2gyDUHrU=;
 b=fw1bKj/zKkvmyqIybaiO/hBhIXWJJ3DIDuLXyVnWzKGl+hPjMNXKyGK58JUdYmOgivtA
 ZbFhfRroQI2kzmv1KzXGCGLWOpEAgOKbeNgfSbGQ0/bEGcb61Xdm5D4ziGvNivP+H8x+
 iLf7vcBecTwSdW0nkMcaiVWQIVC60QLaxMdHPT83XywuF2MDUgdipuNNeZP99Dfl9YNn
 jr6ZLbjJ+6CJLxY4F79jr17RSjz7+gqp3Gi8uTAzZw6tH9FyEMWsen45e0frOmuR3bol
 7QsK4teldCIi0gZdhSrT49y8UdTE0Cz3MpPkIHIC9M3ju3sCfa5mOCwI1XuPltej5bqb Kw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2130.oracle.com with ESMTP id 371hhc21ps-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:01 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I12iq177258
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:04:01 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2104.outbound.protection.outlook.com [104.47.55.104])
 by aserp3020.oracle.com with ESMTP id 3700007xmb-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:04:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=makqQ5NqP1STcUlAtYXHyItdyLjXiuEozo08ewzuciBC3C1IxDdrnUvx67hHDTYut3l5lb5fUJysiLaOSsH8zbn7+zsSxNNUex2zTl2gXwlXQMJm/mCJ6OvmZRaJFs4kikLUvQfPst49u1zC8G1GcUC7SJMeowcxqp1yOVeEOlMoXC/lu+WWGXyNz41S6jTQSdbhCkYGJhy0BUwxhGUu/qaRwKNU6AKFSKJa+2iOmDqBX9dueUmzQkUQGawPmPOZdGD+5+czDP56wM7WO6+FfvxibiwEEiBuHy5DDPOqnq9qMjOAYPWWOVvzzOER1kUjWHVS/Gd8msGVMTWM/tkM3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7orQ7d6yGYSe0nlnVUPKin7QDKNWih0Uw2O2gyDUHrU=;
 b=WBMMLqA3c2WOZBf7jD6hxCWikZmGiU2klaX7pUtO7SAe3lctKk+TKM1K+Fe6jmmku9PFGaSZP/J66s7N4NU1iVhjAp8PzgRH4nRqM0+TAmU7+FWGEnf92a5KUDTBe/g8/nBf2tpTqgh8D1UwQF1IReHR/KFWUXkIiCx6x3VZvmL6jZYNjIHaqXVnIzauRvQ9jFIdboIBQGq4KDBnTzZ8C3m4LUb0s5/vmFdI/q3xr1IgT03Bow195HUIXlc1kjhbKnzkad7a8Nc2/JxAbRFPb23CsagIxdXw1cPA4VKuG+Xw1pzeFrRxiFwlDTgMT4egmouy3XRfVYPBIs8xctbfBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7orQ7d6yGYSe0nlnVUPKin7QDKNWih0Uw2O2gyDUHrU=;
 b=fOVWncqnRTxJYK8D+JkCnvI56zQvlfBzNwuT6ma7Mjb1yqqxDWiwC+bdw8GsK+DXr3ZqqfHZ55jQRgWb+PuY4VSmzmba6WdyUOQRVS9fP8D2vwF3UhKtRJurM0ZO4ask696CxTm1zJSJw0P0VwuhSW0BUHDQRxTdmvPtM78QeEs=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1314.namprd10.prod.outlook.com
 (2603:10b6:404:45::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.23; Tue, 2 Mar
 2021 18:03:58 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:58 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 057/117] util/grub-install: Fix NULL pointer
 dereferences
Date: Tue,  2 Mar 2021 19:01:04 +0100
Message-Id: <20210302180204.23887-57-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:26 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a0873436-57a8-451a-0b10-08d8dda57ae9
X-MS-TrafficTypeDiagnostic: BN6PR10MB1314:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1314E8A5B9674289985FD99BE3999@BN6PR10MB1314.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:364;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 8s5XmS2sEd5lfEUl/pB7G21Tw2JYQrXcPnAE+guStiYr+uqZWjUw4RPgAu9csFj3OP7npODFy4tOqpeO7NRJaqapRBDH5tw8094dpbj5Ztxzy7pafJtahvGBK1996AYvNof1YN1VCCJ+SuC61fobYdGhnNPcjgxZfXZFUJo4j1SRRw7a9DR+yqqYp/xhLk9PGfmiLQwal/RtYtXlSgoi7wQvZwG0d9nFRQ75pdLzNn/FFYhoDPAUEEXJ4xzXJCPuD0Utev5e8fdKk6XKC7h4i21zP/lUXlze8g0+Jq29YzO+CB0ZCzcO6Tb1fyv8up9XMzPH7TJKr090IM7h1egZ86yvosQWcaenri1w/I4n+zO71uVLX2ggHnSH2u05L52xpDpbJ2V0F0QD1u81Nlv8DwI01RnGKwWI2xVZhb98QIY7UMHkhUUBOnehPcXTK50/TgIB4J6+gBoXaVTMvEoHYnxnlzLsb2OjWt7989uTnPHt+0+1h4K+r2zxQSeKmJatrHD77GbjO2j1EONpV+tWTw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(366004)(136003)(39860400002)(6916009)(26005)(52116002)(16526019)(316002)(8676002)(44832011)(186003)(8936002)(66476007)(2616005)(956004)(478600001)(4744005)(66946007)(6512007)(86362001)(6666004)(1076003)(2906002)(6506007)(6486002)(83380400001)(66556008)(5660300002)(15650500001)(36756003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?izG5Er1540TAr/97EoX1GMEBqV+BWUiJz2vIeO3+xpBosG9kC2F4rQfB6BdW?=
 =?us-ascii?Q?tvQTO4jNk+spchOxoKm+YOQSWBzulB9b7KsHO+7v3aVJfFxFd1hShXPBTlaP?=
 =?us-ascii?Q?LsyxhAv0bvPBxVR2+j3/+jHNm3i/KkbTebQASMjEdDEPtT2jPGovCXRIax7E?=
 =?us-ascii?Q?58xz7n1V18Z9d8F0zWPpbTPcV5luXcS+E9A28zpY+iDUpJuc4vZdrdYBJgrK?=
 =?us-ascii?Q?JBycAp+M6s2K7j4ZFA19T3KkvR61XkQMsDa/SyMLf0Eob2SRO2G2V37ZZ0Md?=
 =?us-ascii?Q?6Lh6ZD3DHwBBs8myAujQHOez4tfqWoIofDQhWQsLIYp9FnBanPvqu3FsDPWS?=
 =?us-ascii?Q?YqxVgrkSAmbpGKs1LxPeT9C72bYfDzXU7UL5H8izkviW93+Wn5JB24osMTfk?=
 =?us-ascii?Q?Hy1p0OxBAIaN4weR9Q7UNrpYhbtUXcSr0dn2kvtZ58+uhVBfd/v/BE54pQl8?=
 =?us-ascii?Q?KPI5PswivLMRHkFkm1iCCznuDD5yY0GUaMTkwwAoRT+p414nSbKgAu0wuoBM?=
 =?us-ascii?Q?ejBQqpvLMF0vJB0ByvFGy3eY47q2lCifBeiLMNjTVcX8WMKDOxqKh6u4EAk3?=
 =?us-ascii?Q?ym1TbiL5ZjbUlwdxG6t3Ey1z0evBsBqzIYDXYZ0ZMFZ0vqRFqsGuL+s6/8Qy?=
 =?us-ascii?Q?qlckIs8QAERZz3cZqBIF3WVMjJc1NbeC/mjTK/oi8FpsfEXe0i/X8K/NGd5m?=
 =?us-ascii?Q?rOF+nJoL1LeXlBL/FZdiRawlF4/v3jLpXjPmBpB4ChfILQHE+4UUVQFZ+rvC?=
 =?us-ascii?Q?sNVubJtw1Po8Jkofl56kSv2eraPlq+iFZAr4sK0EBtaIwwzgqPbxElDZHUOd?=
 =?us-ascii?Q?7WAZ/ISbSprEI5f76NK7UenJwEZoLfUjYvoWSurcOEWJtZNeERecFrCBghgM?=
 =?us-ascii?Q?/ln0Gj3okPyAOSuH9BUMgeRDO8bEOZaBIlnIY9setTN/jXtglj1yrpVYmbAY?=
 =?us-ascii?Q?58pTDvcyrnwisxHyF2ANpvbclx+CDzYuXwh10RhD6hlKLkhO9WCycY3USizr?=
 =?us-ascii?Q?FRJmGYSWZRNXV6VAAqH/MYSKd3+1kygfao9BbMgPg6xhIM5qZBv4nNoDjdAl?=
 =?us-ascii?Q?Te9wgtcK7fEiO5vGJljUmrI9v1SYejEQEqCrcMzF4X5XEoVrX9uCuYY83ZL4?=
 =?us-ascii?Q?Sz7ugaqa8D52fgChM+LuBViuCz9W0gRARwCoodwwfcPEXNsU3M+gc5ogymE0?=
 =?us-ascii?Q?x6Z1vR64DiMbzW1Mag9zhESy4m47DjjsP9Vn8x0wQml3ZXt6Ro3dbIj+jRul?=
 =?us-ascii?Q?iHdIvjCTcGjviui5edSQDNt8Vv6dzGoWYB7UBZMi8X8wsj526N95D2Y5EsFH?=
 =?us-ascii?Q?dB5nL5V6UE/FJWIf2O9wVZIQ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0873436-57a8-451a-0b10-08d8dda57ae9
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:27.6619 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k+ZpMThXwui2v0ordTKjlLIH4j5dzYRRCFTIMfJ8WzOD729YBFtlaPooQJaTaTI7IVc/rZK9k3aWUE8rwGUZOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1314
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=971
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
X-List-Received-Date: Tue, 02 Mar 2021 18:04:09 -0000

Two grub_device_open() calls does not have associated NULL checks
for returned values. Fix that and appease the Coverity.

Fixes: CID 314583

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
---
 util/grub-install.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/util/grub-install.c b/util/grub-install.c
index 79fc4b937..a0babe3ef 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -1784,6 +1784,8 @@ main (int argc, char *argv[])
 	  fill_core_services (core_services);
 
 	  ins_dev = grub_device_open (install_drive);
+	  if (ins_dev == NULL)
+	    grub_util_error ("%s", grub_errmsg);
 
 	  bless (ins_dev, core_services, 0);
 
@@ -1884,6 +1886,8 @@ main (int argc, char *argv[])
 	  fill_core_services(core_services);
 
 	  ins_dev = grub_device_open (install_drive);
+	  if (ins_dev == NULL)
+	    grub_util_error ("%s", grub_errmsg);
 
 	  bless (ins_dev, boot_efi, 1);
 	  if (!removable && update_nvram)
-- 
2.11.0


