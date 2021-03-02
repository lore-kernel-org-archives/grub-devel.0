Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9M7-0001ag-Ak
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60870)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9M0-0001WN-78
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:43 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46020)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lw-0008HT-5T
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:39 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0I7F101943
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=w4CL4klxbWNq/4n8/7j5ASNnREI1AMCbZYPImCPcU4I=;
 b=EXJqJ99IJD0FjyFILWYqvEAo+GO6l2tJub+H289P/a9IZkxufpSZ+NuRXnob7jp59vpx
 fR7i0TAy/c85dVrp1g+2Ie5Z28zFJAQFqShTw2qpiNIY8GkBUQinMCsMKer/7tYf3Lcv
 66hDIkU+8GwwXPcZ4tjeKix9ZxD3fMj1oJq32RmKrWQffRhefFTPGSATc4Sq7Uzr4uDq
 fQjNwudFlbiedL3b6p11BbBRkykJkqE7ItEVVLCHIBOlQas12U9dxZ1L00ImcTH3qg4k
 3da+ybnkL6LjaMuMOoSU3nSwtfJTR/ISnkpkfCAaaamryD0eA/FH6QnzXqv20V1KywSV xA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 36ye1m8kf5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:34 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I0Z5k067616
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:34 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2168.outbound.protection.outlook.com [104.47.57.168])
 by userp3020.oracle.com with ESMTP id 36yyuscc7s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IK/uxWNkWJ/VVbErZk4n2PpX6O1MWVN4NR7zkwa8ohmRdum11a3r+eI5RM4Tz/aYujnj9XiKB+o3LNURqNfrPcm73ccRWPql2CVn2s1DH/kG73St4kK1ax+3VYwUNlIhIHWpZga0Kk9Ne1hYuCl+raty5Nr8rT3RHyJx5kfh3StjD/KIGusG5zkCiDfQXFF2TBJvhV//mQ2kkXoTSwp1/lJ3AiJHnOUzHL//YYjckDuGkxeCknG6QWuETB4bLuW55/7CNQPmRaZvEL5r5ejpTqq68GBLJT2D+hDIhkEUWZCH9zS/Kc0cZuUc1omvMA7UToMC6Re7qfKztRBzCcU0uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w4CL4klxbWNq/4n8/7j5ASNnREI1AMCbZYPImCPcU4I=;
 b=Re1+zTFQqbNZbcGmlvNejU67RUrEQ0AzzQ+fTfXwEthkXtxJ/SOtHTWWkYhiZG+yPd9v3ckYd36dgWgGhAOFJ3X61tBgVL0uPlbHvkc++H1er3nCluVLO+L/2ZuOI1u/NvIsuI+IiBwC3JPiGBZEUxXEl1setJNvvpd1SFqu+JJdrqLcOLHkCb1ExW5qFMCkoTLBZO/R408EfeAlVZ3Fg8uyf3DKwlChPa3FO+gjw036Hc3nU12jBpKGWazWuznRlLAfZMTs7TG8Yn7JBLiclc8PUoDAiTg6i8y+8nqxJnwbRnUaOntfqwdYc5YUn/amaWstMaDMYEREYLk5SMzgSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w4CL4klxbWNq/4n8/7j5ASNnREI1AMCbZYPImCPcU4I=;
 b=lkrlpGXLBg/T2FC0TZI8bBGyiwhkh9e2+maZ8Cx8t46J87TlOp4yELk1pU38yWOR3+Rf+WvHs39YHh4lxMe2h/5B+atktGTxHOisWpx3c133TFD5Tu/jRI/R2KED/kLnJPZB9hUm7J9zSIpczASBhUjFsxQqAhqHL1IiTVclhsI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:31 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:31 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 010/117] commands/setpci: Restrict setpci command
 when locked down
Date: Tue,  2 Mar 2021 19:00:17 +0100
Message-Id: <20210302180204.23887-10-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:30 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 8f95c71c-5ebe-4127-d883-08d8dda55986
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB3282297A31628559A403CEF3E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:291;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5BisHZ31P1tZriK16KHjEmK60SahzkWzU3ga2ImcMRfg55HR0F1vs7Vc4AY+KDs0npxFkW5h25Ev4ba9AynRl1HDyHs6ktGQXU5d4Mrru7j0AMQ18ndQmnVZ39bspUYhRcbFMtQlDKCfbcr1hQ3+vv1E1XmQahTKUJF4vOfd8gnfw+nuAO2ysYooFF8PVA/BRjRV1mtqShOuYVTwlo13SLZc3lOdFkIJjM2wLusc4he5znZgS2YLXZwaVzMdM99vN7rMOvuor8FciRbwdNbtUeh1CBdIH2h348aP4nP5pa5Hg75fG5+mMzVHSl+omxwmD81tN0P8EH1fyYrgG2CtaHsA+WGWuUdImsHdlPMeQB2/NbDIetH4RUdqAazFsDTuTKKhyW8BsWKllT6br5fQx8XIINBihqsLdNRt0vsq8zQ0kK8tVuQf7cRGcv7B3MkpOsMFN+cTkY1mz4tTnxtFOIBM2H5Za/hWoKkY6nR4nbMLMw/ayrajR/WWF7itihFtJQFsZwXH+abHQWk5k548Ow==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?jHWY0fS2FJ6x7PT4Fh8n/se9O9kV29rio6UJJiaNA2p6gy1S1Te4dINHlIrU?=
 =?us-ascii?Q?oyfAAFMn27nxmv+L2VN4Qaxs53OQyxTevw3IzGs1fwcv/8R6DjW+qCBkLwWu?=
 =?us-ascii?Q?E4g7yh6b24coytX8SjHZTXzCfIOZVPaMtbiwG3nYNM9Ldhh5KK0GdGc3iAMR?=
 =?us-ascii?Q?OiPhN6JqnLsjlvC3ouipbRzQ3z31WcmJisKdcsAD6SWh0yhqx428EKRNyhFV?=
 =?us-ascii?Q?c6cIyYUwNRbNJMWGUVypvwWrdlNsR5n9yQ9L+jQstTpZsEDUKWF8pzAq77oU?=
 =?us-ascii?Q?fQ6SkByt1uRW2YyX6y3kvqHudQznntLxG0QTVCdiJIwIhC2G4813WAMnIZdb?=
 =?us-ascii?Q?rkgVZ4SzNZ7PgqZ7jCNLEwWtejPbHG+2jRUe0UeNXG+X+CiJH1u3cgI0DBtA?=
 =?us-ascii?Q?UsBed2bJA2vcwCE5bkctJrrOCn/rQGZ0qMGfjN4u6ZgY2yj3nziMJh2bK2nO?=
 =?us-ascii?Q?qaQKF0KkkAdCa9eX4lnpcx9jsDAfgqqydJt9OkpI131jH55ek51w1twstH4b?=
 =?us-ascii?Q?/2+7vh4q/d49AAk2lq17UUZPjI6bN3D8l9wE5yu/TOkYtO4tVUnE8JrZs60n?=
 =?us-ascii?Q?y6rptqx+/S7JidyT2wmKSWiTtvdyBUxc/Jp4KGrZGUcRLR2MvV4CkefAJq4S?=
 =?us-ascii?Q?NCLyvDVvBYbPSiv2kHrQz/AII9c3aP92xG1dHfeVnP+pf5iEK/8AtlcnzWMT?=
 =?us-ascii?Q?bwfxzFm6kSZ1w1S+tawNzBpjlM/9Yl23diKmgmnnDkH9m4ItUk26Tq3Lw0JO?=
 =?us-ascii?Q?DVmMiEOL4bw8V/7F3knVrN3uYhFt+/PS0qqhJbl4vzTQ4mSR+zkVBSmZbJ10?=
 =?us-ascii?Q?YQw558ZRg67Ct4H/s7F59edWRoWVRU2BdpfCMhoOnJfJHHwyFeU5Y59r9daT?=
 =?us-ascii?Q?Fi/bt/kCUYI8vIww1ai5rLJ89zyLHwxfAiyoaMMjz6DO6U+xY1H1QRi2Rawx?=
 =?us-ascii?Q?iT28QXMvSkAh5SB2rwYxhKU/58BVhSauyNijoCub5qscQHEiSvfD5Fh8gFeN?=
 =?us-ascii?Q?fihSozA+MR5xtUTokIEPF7DnLK4Jhjjf+fHLGuMSZFmEM+VMX85z61aWgFg9?=
 =?us-ascii?Q?J5J6tZmH/RZS0o4qMoSzwNKm/KbwybYcxPllwGeXuRIP+NG8GQWeCjceNNl/?=
 =?us-ascii?Q?+PIHbtnqhz+2kcdnHt30ETXHa1CLCJHVxksVyfUEEUjFyJqmxuS5vVRral9F?=
 =?us-ascii?Q?RA3W1RPUZXuI0acimPLZe9+jF0ROCwEMwyW6bd02q2B888wMRER09br5TuMa?=
 =?us-ascii?Q?YGQ1Bw9h0cgR0EGPELx1mHrzdkQz7coiy9PVvztd8p8CH9j2wU7njmch+usm?=
 =?us-ascii?Q?9Fy2aHYpBxD3dkjOKQZaPoPM?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f95c71c-5ebe-4127-d883-08d8dda55986
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:31.6475 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1rJ7dh26zNXj2ipCWy2zASMVvbmZRqw9F9TPv/INoDZldrCQVGFJl9qtuT1p5tM6U8PEbdnaUGlMHauVajSCng==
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:43 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

This command can set PCI devices register values, which makes it dangerous
in a locked down configuration. Restrict it so can't be used on this setup.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/commands/setpci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/grub-core/commands/setpci.c b/grub-core/commands/setpci.c
index e966af080..8a0c91f02 100644
--- a/grub-core/commands/setpci.c
+++ b/grub-core/commands/setpci.c
@@ -328,10 +328,10 @@ static grub_extcmd_t cmd;
 
 GRUB_MOD_INIT(setpci)
 {
-  cmd = grub_register_extcmd ("setpci", grub_cmd_setpci, 0,
-			      N_("[-s POSITION] [-d DEVICE] [-v VAR] "
-				 "REGISTER[=VALUE[:MASK]]"),
-			      N_("Manipulate PCI devices."), options);
+  cmd = grub_register_extcmd_lockdown ("setpci", grub_cmd_setpci, 0,
+				       N_("[-s POSITION] [-d DEVICE] [-v VAR] "
+					  "REGISTER[=VALUE[:MASK]]"),
+				       N_("Manipulate PCI devices."), options);
 }
 
 GRUB_MOD_FINI(setpci)
-- 
2.11.0


