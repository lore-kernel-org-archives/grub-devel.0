Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MU-0001tI-67
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60910)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9M8-0001c2-El
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:48 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:54832)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Lz-0008I4-9E
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:02:47 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HxaSq180623
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=Y3ceoKVAghNWTRLNlibavSVs+evd1xvDYaw8dvJjzTo=;
 b=ox3ARy72qd+58NCovSmnVtJqBRhR68SuuzU6SU/+vZb3V5JP7E87861WK2imRayGWWSd
 3PLulVn8W5Q1aflmVRNhZWih332piGKHSgcxdntbIBLAW62veODkqkCvuXQimeZFswEe
 oOwYBJ4qbEBWQc7M2jxADT2ap+/0kWx12GuVwN3lbdDeUkzh1bcNpOepSOZ4oE5OmjZN
 2gwwwfvZAHr5xuitvGyS2BZ8YIQuBtZcOWxICbq9mQyEkC094M037EvKvYuQGxrcVfYP
 s4VYFHHc/qJJDtmxRM6FoV9V+NJPU9aUvHui9w6DdwH+/8Hnzr0xzQGBmsBE02w6fHUQ rw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 371hhc21j7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:38 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11Yx173072
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:37 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2168.outbound.protection.outlook.com [104.47.57.168])
 by userp3030.oracle.com with ESMTP id 37000xby8s-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fOpkbwMOgKlcSRiW1kGku2TBV4e4UcaQlPYQzmwdhaEM7NP5FAy9QJoBJhRbRSAy1lL8kDOAlrzPv+HP7CtQysFm9O4NDgLgphy6AwRmm5FMYYBUISaEJxdG02sZzINZVDIjTl6ln5g38ygstrKUJDKf9bT2pi/A3osg/YSuSG0WHmMr9uQtz2EUArhlMnS90Qn027sp+hEoyJvrKgnxiZUCSxIzQsde7k0Ix2FgpThsYBedkXRIlFW7BTQiq+VCvNsg0iPe9x/I5fMR0lacam3nQdJCw83q4Jd0l6LrrQ83oQ5jtvkblfPcoBrjm4OKVdFXd5Q3zLjCupJy4R5mug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y3ceoKVAghNWTRLNlibavSVs+evd1xvDYaw8dvJjzTo=;
 b=OjEx6j6imEfw+XwhERW2leJ4xu5rirgsdf/orC2Du3JN/ZK4hUzLzmnYsWEWxbja7yRnQ90Xajb57CsgaeYDOAWvnlUbx/VsHtUbgkBxW82ZzrDzQV8VtrvxLL63XCHZWOxkoa++yQEoEKppIt0tTbNx7OlpugvhxAWrJMMsjJXsc4eb961B6C/kVx/fo3T9ErqcPLsRM73IzwpFcFKMjb928dONpn+0Xw2y28TsWtOKFBXaZz4NVVren0dEkwGxQSkdhjZ4Et0oMYvZopUyDe05JkoQ2w8oiTCKYfQT+E2ii+qzNjq/aoMy+f3RaPIEpkLXQVijti0w4a7AdsWRxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y3ceoKVAghNWTRLNlibavSVs+evd1xvDYaw8dvJjzTo=;
 b=lIAVzW21ejDVeQzcJO2ePewkSCRN0+VEw1qpyhbw2VaWf1xliM6xW5DKWwBT10Ux92Wb1Ixh+qtFJ+aO6SC14H0ZrmP8h92/+DNWZcZ13nO1dibhE60MluBeCLjiPyV8dXayaqXptU1lgEAlSPIjKQQsxrIP45ONXilOegu8XYs=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3282.namprd10.prod.outlook.com
 (2603:10b6:408:d2::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.26; Tue, 2 Mar
 2021 18:02:35 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:35 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 014/117] docs: Document the cutmem command
Date: Tue,  2 Mar 2021 19:00:21 +0100
Message-Id: <20210302180204.23887-14-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:02:34 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3d4f493f-465f-42a5-f6e3-08d8dda55bda
X-MS-TrafficTypeDiagnostic: BN8PR10MB3282:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB32828DF1BF9A3B5736BA5AD0E3999@BN8PR10MB3282.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: EdsAEXoZoSYPgHenQWVBxnxxXimg9t5F9/lRGiWlnVqS5BYAEG7k2pa4mRvUyC+9sZuFXkgNCE5faqR2/KT5kFEb5Gk8NqhedmV2eIUZBD9VFMlrdG0hhiUfGGeNo2yl5JaSt5ZtphaaNKvmrvmll6hAPYToAK8jyF65c79awyluJtfAfTp8ptawzHicGEwUcIvUKt8Oot8B1eNd/7QR1ZXwLC7R2wpiJfHUmn+MjB3Hwg/WfDHUtQ+ZDLwtzqwSUTIUdhYJueezzl+bot6c+g7X25fALT/c5CVHBdpM6+xQGjbnsdvuLlgT3OUdNr68KIE6UhCncazSy7ufIxn2XCCsJQC0cGcRFqQpRv67Du5YSLBYA06Azjxx3EYG397X2Tq564FEUKBM6k0MQbv8vwGXUJJdlhxfhoZyeSZnlAzsUChyvSasY3OKEUkxmth3oiQjvaUsEqDJpPg+2WifCC/jRjtbZg0TBv/EisGrfXofWR3zREmrQX/DEJC9TC1YRGo08YQ8giX8kmc6cfMPqQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(136003)(346002)(396003)(39860400002)(2906002)(6512007)(52116002)(36756003)(6506007)(86362001)(15650500001)(6486002)(8676002)(66946007)(6666004)(66476007)(2616005)(26005)(316002)(186003)(1076003)(8936002)(66556008)(83380400001)(16526019)(5660300002)(44832011)(956004)(6916009)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?Js0wXBitKXrYFJJYLxfWrgS1b2qGDhZ1LcVLivzXfWbU/vJmiLeG6vX6yvWz?=
 =?us-ascii?Q?67FAnmRWQh2bUVXLdrgR3mfOMTOg5x9J71Yo5UYvuAEj2mQIidMk7IpTanu3?=
 =?us-ascii?Q?VnJvkNQq6k8RU5w75SnslCcChV/NgrRxBJrxRkoVidADF9NPI+woalU+8x5m?=
 =?us-ascii?Q?Om2Wwn7qaM0JaJYovKdPy5BVOJT0PFpgEESrKkBdRJr3p1z2CK3OR2B4tb/L?=
 =?us-ascii?Q?UcxO10jeU07sf0z1JDPMvXnzYqLwsD1rZsI0IfOgvNTznsmZ/Ds5YDY3UIUp?=
 =?us-ascii?Q?kpllp/1j4hdFkB9/Vqff91KQoV73Pf7L+CK7JpST9AhxuQwSlXkPHkXwDJ6S?=
 =?us-ascii?Q?VkC5rQ3tT+pDPMpjyqyjOO5mR4BfdkJ4d+/ePLIYx/ACxwFLOp7awOhNSMCe?=
 =?us-ascii?Q?fW1ygDSYo7xEW8LQdcGp6WCx/oRq2QvJziEhqMAuQFFf6FvQ4uNtZuCLy5/e?=
 =?us-ascii?Q?JGGj308IbjLYM5M4SZqZ3IWsr8J6VqgbBK6h2DL+TEZBLZPmwq7MqnBvJc+9?=
 =?us-ascii?Q?IAFVXNFu/+1/dcNW8ClYCbZcupxDoPFs7koCWXm0j9lI+v/OdV8oUfYwt52t?=
 =?us-ascii?Q?6r6J+z3ARk4+dmm/iCZLwMmSMhXi1SE1otCuF4bFi8v9uq3pmLqlWMM5j997?=
 =?us-ascii?Q?pkdED4np4tCks0STORz74SW8jZAPA0Al7HTI0cuAB+KByoZUN5JMz0ub4e/L?=
 =?us-ascii?Q?xGJLNu6E5l8c1F9UeucqOlgorVJRLzG8I5hWRJXf3PwEgRNNW/jIl2qMETFZ?=
 =?us-ascii?Q?O9IqBP8b9RuaxDP1XUVe9Av7jAeEfGvIPNRz/CVlQjAgJzTFtFPhIyeTFV7D?=
 =?us-ascii?Q?J7f+vLAzUywQ7lcBKasKV2balgqqRIgXFqickIL1vQGxfQHHy2ilknj9htma?=
 =?us-ascii?Q?0T3amOh2DugA0tmqsmq/CIftMSLc/XdeAeQbc3qSsLg9hJQ6BAKImveqFKZ8?=
 =?us-ascii?Q?n5aOQ+0slR5EECvWf0eer1rbGvzk7Jo4z5OklBGUCHIvo7zbuLv5xcmGl3wJ?=
 =?us-ascii?Q?nGYAiA4u0kv2/oGOvs6zlyRgbHNdZwAKUKEyDGilp2c/4kyRRmbuCJv5ZZkM?=
 =?us-ascii?Q?tyTRGUNE6hdGapIa2hRxtSfGOU3GMCEYX2WSNdyxai39td+XOStg8RbfuQyG?=
 =?us-ascii?Q?qsQMRN/ltkP4/hmd9+J8LWUT77vV/pp5141+H1+aiVU2iHkjpMh+pq3CuhlV?=
 =?us-ascii?Q?jOFPGvZGeh1GqbjYpztl2F94kIdI0QV4LjV5KNjQHEwT1w3b7sl4GVeicOgC?=
 =?us-ascii?Q?SCflEB2RrMQXGk7gXAscwALHMeb8/smXUv13Ku+jTeYEBzzCaDqaBG8aVORp?=
 =?us-ascii?Q?vHQwmLtZgSCsa5frltwib52E?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d4f493f-465f-42a5-f6e3-08d8dda55bda
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:35.4613 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lhw0A2vcpZ40qmJCMJVRefgqqKNpbuVr1E7QFH/cGLBN8BUf/cJz4Zs7mR0+g7K2kNOL8JXrccXIZQLuQ70Ryg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3282
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:02:49 -0000

From: Javier Martinez Canillas <javierm@redhat.com>

The command is not present in the docs/grub.texi user documentation.

Reported-by: Daniel Kiper <daniel.kiper@oracle.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
---
 docs/grub.texi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/docs/grub.texi b/docs/grub.texi
index 91666781b..c5fc3904f 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -3981,6 +3981,7 @@ you forget a command, you can run the command @command{help}
 * cpuid::                       Check for CPU features
 * crc::                         Compute or check CRC32 checksums
 * cryptomount::                 Mount a crypto device
+* cutmem::                      Remove memory regions
 * date::                        Display or set current date and time
 * devicetree::                  Load a device tree blob
 * distrust::                    Remove a pubkey from trusted keys
@@ -4139,6 +4140,8 @@ this page is to be filtered.  This syntax makes it easy to represent patterns
 that are often result of memory damage, due to physical distribution of memory
 cells.
 
+The command is similar to @command{cutmem} command.
+
 Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
       This prevents removing EFI memory regions to potentially subvert the
       security mechanisms provided by the UEFI secure boot.
@@ -4303,6 +4306,24 @@ modules (@var{luks}, @var{luks2} and @var{geli}) have to be loaded manually
 before this command can be used.
 @end deffn
 
+@node cutmem
+@subsection cutmem
+
+@deffn Command cutmem from[K|M|G] to[K|M|G]
+Remove any memory regions in specified range.
+@end deffn
+
+This command notifies the memory manager that specified regions of RAM ought to
+be filtered out. This remains in effect after a payload kernel has been loaded
+by GRUB, as long as the loaded kernel obtains its memory map from GRUB. Kernels
+that support this include Linux, GNU Mach, the kernel of FreeBSD and Multiboot
+kernels in general.
+
+The command is similar to @command{badram} command.
+
+Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
+      This prevents removing EFI memory regions to potentially subvert the
+      security mechanisms provided by the UEFI secure boot.
 
 @node date
 @subsection date
-- 
2.11.0


