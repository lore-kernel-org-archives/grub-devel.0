Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9PX-00078i-T4
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34948)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9PR-0006vJ-DK
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:14 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57736)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9P3-0000Pi-Ry
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:06:13 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxaS2180637
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=nY/9S5snqtajxRu30yS85tcS3pAxtfoNKrQJFHxebWA=;
 b=SyOajTygbgSM6znxEQsvQHb3G6vHwQ3yBk+dX2rzA9DP5oByYhrnInil0g5L9j9heMov
 VrC/8QQE0ckfPdVM9nUiOdMz/KlJp0jZmFLrWXaduB70o4+niW8bMyzzyiv/L697S/bH
 evVR+3Hxrf+ozcvZEftswn6VAnujnxOhw3dMKVqWIazAaWTza0RKenCQfdjzKYwQ1sbo
 PEO/U+kF5ngY3pvltB3Rqs9J29CcHPfmHY1EG3ypAqrrkYOpaXhI4bC/t+MCzoT+SNGQ
 0dasDjA3RZaEnPd/FHXVM9HSQLxME/toEkBMSxeIPS6JGWkfqSySFynrzBNHjVKTj37M og== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 371hhc21v2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:47 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I524i189571
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:05:46 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by userp3030.oracle.com with ESMTP id 37000xc33r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:05:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Y2Vq4HzJMqMwEUT//YWIXYxKtT9jkG+CIamxpmTi1OppSUXf2tILiR+iF3Jv2HoLrV3K8nld+WpWZpQGNBnAMLE9Mqd684Hnb8zgVm8/z285/vvcvJp7eLjz7RMS3/Vclhn7Mjrftm3GEYsBkE2ucoaomETvL8wHRD4y7jbOcdQ5VJFipU2YMPlH0riABdagLcCgAyTanDNdtTmDj2Gd8jTcKujXKPk3s4jAJFSjSia/F7viCgTa79bo8a7NFcz8jDTsoLSWYoO/0tlpTi9cZkIHpcb02S3252xta2M+piMlHGNZyktPrYprjYsCswTALU080kFbby2LoM8oj3sM+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nY/9S5snqtajxRu30yS85tcS3pAxtfoNKrQJFHxebWA=;
 b=ajJDW1x/TXat805Z6UjGl6asOGFcsCcbfZSaEL0jFDRzAbhAsEvHGL5j+M0CVyGd8x5vcblN+/Q2/z9ezMp+zwMrnrLVpPMa2MGSwwsv8f35PqiYG3vAmTxI2/ecIpN1yFIVklB3ttwgL/9/mjYnhWHhyHb0AFbarRSCf5UILXlyruziE56oKZUrrvNrhKW18d+jLVBmTZjJF3gsz4i2gYSmpTXbGAajPeo0pwDA3+AmVkPvtOaDMlQpafW83J8X8fBILQ/5Z6j7MqGvSUc8YlOTDKiVG9fAwVfkoBkagJWOzhythpXaa+80CQlHTDC/ZPA8hx3hNKPv+BdRyvh7sQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nY/9S5snqtajxRu30yS85tcS3pAxtfoNKrQJFHxebWA=;
 b=Tbno9uuVipexhEM6tltsio7BuiExbWXeQAM+N9DJTNXv0a36BtKp9FAiXAZdQvPQw3b/4N5lO75eGzY4qxFX+BJwKoMw3Gm2R53y+foiEQ6GAR7hvwaGmUmJUmFUFw3WMEXUgwLUgYkVkzm9c8Szv4CB2kn+SDGVCJy2/OSPZF4=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5253.namprd10.prod.outlook.com
 (2603:10b6:408:12f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:05:44 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:05:44 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 116/117] templates: Disable the os-prober by default
Date: Tue,  2 Mar 2021 19:02:03 +0100
Message-Id: <20210302180204.23887-116-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:04:19 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 8032bf12-991a-4aee-9d17-08d8dda59a6d
X-MS-TrafficTypeDiagnostic: BN0PR10MB5253:
X-MS-Exchange-MinimumUrlDomainAge: twitter.com#7711
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5253DD98DB97226FA287DA04E3999@BN0PR10MB5253.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: JtdMIidcOEpUK/naXCIxIEasKnk/Mz+B5idLYUCtNJtbjfVcwdMq0ua95IRevLbuVwZL3c9yEBuGZFJs92LcBzQd7+adVLR3h3sEruSebuRq6TWJXoDtDotIvuKhhjKT3Vr0tdVIrOFJktAxxP66h6SFRYol7jH5cR6GrVYP26moO4gRqgfvUwbuQu+AmUr8hQ9xwjVcTco7qBxTHBYgf40W0zAZVWOamu/4+GRp4cXdUj7xhbdpOAOIP8HLcICafZbWLflye1Bcjcu69aPRoUPEnFOkK71alDBX5vdq7fcYzPvmgZPSIWWpFjE3bkP13NHTE+KWHGx7sWN77/P0bsAHjQqAT+J+VV/k4vm95d16jm9T0YH42cdsNgkRaBf/yDXfRC3q2MxLEBHGnaI/J+Phafd5CmR+3oO8oFOyoq0qUKCk//8D9X1djfEmtjB+icrAaYm+5gaMHTrOqKm2OgZpXj/IJcVEmkX3b+5H7N52vJciH7D4gpo9fTgawV35fLMWJpS873yESruMXan2aNCkxW935/wNzf9cGnaxnYPvvdl3NH54Pu78v94IQvCTRHwZOinwLncQjt+c+NpqdWgmwjfHh5Yrdi7cUfehWtg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(376002)(136003)(366004)(346002)(39860400002)(6916009)(52116002)(6486002)(316002)(83380400001)(8676002)(966005)(6506007)(478600001)(8936002)(1076003)(6666004)(15650500001)(44832011)(2906002)(5660300002)(86362001)(956004)(36756003)(6512007)(66946007)(66476007)(66556008)(26005)(2616005)(16526019)(186003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?lduhK3BidzHk6k0sMQ0h5SaIhxABBom+ywEcwjnGSLZzEDoaG8mUMMPrKB97?=
 =?us-ascii?Q?AHm4P3Gt3GPj+4yf6rcCtn3ALhi2buQ74ra66JAFAIsFum5D8znG1x7u3Ffv?=
 =?us-ascii?Q?3ugNzTUGQY/Gi92UNP6g2OxdEoWud94QDHzift9xhz9Nh5djgs2Or+zxASYl?=
 =?us-ascii?Q?DVT28hSE1IlN1RNLSr8PfsiM1lm4jm8b6QF8T99zm2evdReqHgoGPfKKA+Tf?=
 =?us-ascii?Q?6y3cl0w8UFHxQS4N66L2T1tOTafi0idpgo9Jlc7vos8WgDsM8fAmxahsu/Ad?=
 =?us-ascii?Q?DeJ+OA3ZiyoQEAamnqpaUesJdO8ouTnq87MIxlO2fvpvdh8POdYhS4FRIp5L?=
 =?us-ascii?Q?+5CjqVdiuSN78zXBAYcj2dzpIx1z8muB5AuZwRds/OpZ1gu5+upUNbiw4Krm?=
 =?us-ascii?Q?teJ1BD51kLe3k3JFkzje8gF3EmMq/9t7IBQ5Fo2BqaUJm4yEYbc3qxvXm5cy?=
 =?us-ascii?Q?/zupRjiNElHq3AeHQqi35TCInlI6FIPugezjCksCg1OEcTEVjg0vRkZoTtVh?=
 =?us-ascii?Q?mTPKEV8pYcIA4yMTFX41GCYVYCahc6i1JQgUrJPAo3brOvk3hDHJvnyNo19h?=
 =?us-ascii?Q?w5Mrno8xIltM/qQCWXGsG7IpEztmg83/DPcisLtAJEMu9Ohlpknd0n8VVH6S?=
 =?us-ascii?Q?yug16fFdlr8dFmvJn+bSW7J4z5yO6ltoAmqDs2b/gv72KRsOwmM0Or7FtU1V?=
 =?us-ascii?Q?+scNxzHCVEtNAMiEGPD/o7rl+yUkyM/ffW1eeIM43OrZYoFyqQZaxrNipHmD?=
 =?us-ascii?Q?HmabwEUb250RUEJmY58EoRGM3BkPKK/RJU8s3+fBS9bcFYeFB5Mq9SzH8xCH?=
 =?us-ascii?Q?+ojvzhk1Ba2CqFJlNuHzaPIg8QO7Q1h84z5YOcFziGeriQe5d0Lf6UPhz8rE?=
 =?us-ascii?Q?5zDoXLfBuAq+9SLNZ+wpWgVFBfgCYaJOpYJ4vkR50QZ7If6VfYEEpgTwNMfY?=
 =?us-ascii?Q?yF+bKN0tMEqzhL8bWa9u0U6CYb9wynXy40VYfqWBo60/2ehAkEf+2HwRdDnQ?=
 =?us-ascii?Q?HrNmpqfNbLDWLXVPCG6WyWH+m3DlejlkmOGaOF/0KMCMhPsWrE/DXtfZKdC0?=
 =?us-ascii?Q?e8SuhKs+ijLWKNO0S22a4OqqErVGqa3FdRPg0jW2AfUEUQ0gzFP+CP6MzJ+r?=
 =?us-ascii?Q?uRb57ToWtJheVveX7qnUCfLJrrH/GiqYjb5/WjCBX+gW8I0v8atQyHrUp4Da?=
 =?us-ascii?Q?sU79j+BQsGKxl99eJU3xudePgpUoqIdkPs2LfSBW413qnYirfkfdgu0n8i/H?=
 =?us-ascii?Q?J0RoS5tsC2ZrGJW3bFTxg2uh4W/045LqVw8fYQMm71VMbwGQTlUC3F8/0xAK?=
 =?us-ascii?Q?IZVLqBB4qBJaXTuBSiZwdn57?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8032bf12-991a-4aee-9d17-08d8dda59a6d
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:04:20.4351 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CZVPQ0entc80yw5+jzr1pBNXxZL96yPKWtej21QFKdGfPGTv5rf4yexGgs7kyDBIT9Ex5ZneB8msGAXltSTsrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5253
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020141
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
X-List-Received-Date: Tue, 02 Mar 2021 18:06:15 -0000

From: Alex Burmashev <alexander.burmashev@oracle.com>

The os-prober is enabled by default what may lead to potentially
dangerous use cases and borderline opening attack vectors. This
patch disables the os-prober, adds warning messages and updates
GRUB_DISABLE_OS_PROBER configuration option documentation. This
way we make it clear that the os-prober usage is not recommended.

Simplistic nature of this change allows downstream vendors, who
really want os-prober to be enabled out of the box in their
relevant products, easily revert to it's old behavior.

Reported-by: NyankoSec (<nyanko@10x.moe>, https://twitter.com/NyankoSec),
             working with SSD Secure Disclosure
Signed-off-by: Alex Burmashev <alexander.burmashev@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 docs/grub.texi              | 18 ++++++++++--------
 util/grub.d/30_os-prober.in |  5 ++++-
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 2f2ae2228..cb5fe6e08 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1519,10 +1519,13 @@ boot sequence.  If you have problems, set this option to @samp{text} and
 GRUB will tell Linux to boot in normal text mode.
 
 @item GRUB_DISABLE_OS_PROBER
-Normally, @command{grub-mkconfig} will try to use the external
-@command{os-prober} program, if installed, to discover other operating
-systems installed on the same system and generate appropriate menu entries
-for them.  Set this option to @samp{true} to disable this.
+The @command{grub-mkconfig} has a feature to use the external
+@command{os-prober} program to discover other operating systems installed on
+the same machine and generate appropriate menu entries for them. It is disabled
+by default since automatic and silent execution of @command{os-prober}, and
+creating boot entries based on that data, is a potential attack vector. Set
+this option to @samp{false} to enable this feature in the
+@command{grub-mkconfig} command.
 
 @item GRUB_OS_PROBER_SKIP_LIST
 List of space-separated FS UUIDs of filesystems to be ignored from os-prober
@@ -1850,10 +1853,9 @@ than zero; otherwise 0.
 @section Multi-boot manual config
 
 Currently autogenerating config files for multi-boot environments depends on
-os-prober and has several shortcomings. While fixing it is scheduled for the
-next release, meanwhile you can make use of the power of GRUB syntax and do it
-yourself. A possible configuration is detailed here, feel free to adjust to your
-needs.
+os-prober and has several shortcomings. Due to that it is disabled by default.
+It is advised to use the power of GRUB syntax and do it yourself. A possible
+configuration is detailed here, feel free to adjust to your needs.
 
 First create a separate GRUB partition, big enough to hold GRUB. Some of the
 following entries show how to load OS installer images from this same partition,
diff --git a/util/grub.d/30_os-prober.in b/util/grub.d/30_os-prober.in
index 1b91c102f..80685b15f 100644
--- a/util/grub.d/30_os-prober.in
+++ b/util/grub.d/30_os-prober.in
@@ -26,7 +26,8 @@ export TEXTDOMAINDIR="@localedir@"
 
 . "$pkgdatadir/grub-mkconfig_lib"
 
-if [ "x${GRUB_DISABLE_OS_PROBER}" = "xtrue" ]; then
+if [ "x${GRUB_DISABLE_OS_PROBER}" = "xfalse" ]; then
+  gettext_printf "os-prober will not be executed to detect other bootable partitions.\nSystems on them will not be added to the GRUB boot configuration.\nCheck GRUB_DISABLE_OS_PROBER documentation entry.\n"
   exit 0
 fi
 
@@ -39,6 +40,8 @@ OSPROBED="`os-prober | tr ' ' '^' | paste -s -d ' '`"
 if [ -z "${OSPROBED}" ] ; then
   # empty os-prober output, nothing doing
   exit 0
+else
+  grub_warn "$(gettext_printf "os-prober was executed to detect other bootable partitions.\nIt's output will be used to detect bootable binaries on them and create new boot entries.")"
 fi
 
 osx_entry() {
-- 
2.11.0


