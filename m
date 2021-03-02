Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9Mh-0002Vq-Je
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33178)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Md-0002Iq-DD
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:19 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40706)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9Ma-0008Ps-LQ
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:19 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122HwpaC176868
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=mLSPYzmiZTBSDY+gaSXBOfCV7M3WvB2ryeiZWjmj+XQ=;
 b=BLvjavAM/SyLY+EO/S2qY4vmiHEVNH7QPegd8DMemPxYAmHLtYli9z3TbSobh6RkYttl
 CYFXkuZp/XpyAZAQWRGH/emF4xcgVd80u71WTBO8wkUJYfaY2BwOlk0o6Uh3sESedYCX
 qxWhakjodWvITd65VHrL0Uh6pyPh3mJzf/CAXG6Pb1xG8BRKjL4C+tEI3c43odLIKndC
 oJz2qdCcGoZ1qoUvmFb5AdBAnXoueoxDZS7e+sUzG81dOOYIvEltqWaLvys12HIf63x9
 5Y+OMuoFTep9rB6rO7MB5SJUJBjF8xO9PcR575HLOJenQ0uzbaHnxF7cWW1latCmT9lS Ig== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 36yeqn0jt6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:15 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I13DT135214
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:14 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2107.outbound.protection.outlook.com [104.47.58.107])
 by aserp3030.oracle.com with ESMTP id 36yynpgna0-5
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:03:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PpRafkFwIUE0ntpkX+EWRWEFNvEkR3ePI6zGczmk8iHdZaLS+HsgKElF+hkNL+lkuQLbnAVTjwt32IRXEjl22Vh/xBnyuSoTcZiIO+OHF7jtWPiKSV5/ujkcGK168wq187TuYFH8A2/LLaLjVdXf+HpPQEkyHeN2jjtNP9lWno7ZcqYrhr8MtNmJVpFmHeofd1guM06Il62vYq2/k3ucxPLLzWQ5Ozg7rzbwYIz+xZGw+w0OSpnSfzwkZSHBWNUpmmdMaEq6TtHlTWmNU2oUMXLfmA4j5ieHpbNf+pvL6SvV5vOWNJ4XRcGi2sxERpTrIUqKWTWMrRhigz/ExlWkvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mLSPYzmiZTBSDY+gaSXBOfCV7M3WvB2ryeiZWjmj+XQ=;
 b=ASHUWNy3K3f1BJZvg407/ulAoAcR35J76gIryRCewE8OLxAnkyL5PJgpleLlud4Zl5iMbnfxrtZnxc4bRGQJUOUbNMYuxgt6Ps1+BoL0Oz4xSNA9YX1XfThL75QswBbMjmGbhrgGUcG0HeRjHlM6r/m+3TiaK8m40EV3Kie96saAfkSuDBm0QEqasJekpp/MR7GXdqBYabhUyhyO8Kc3CiWG7YJI/juLlkEq0PmfRAoT29suUgvJHiL7EEHdX58zo96tv/JQVZSoLUlW6YYCrkZReeLgieBAle5nsBigDqqxFtS+sNN5ckVqgt8rGsmuaEuNDjEPNeUHXsbGmoagIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mLSPYzmiZTBSDY+gaSXBOfCV7M3WvB2ryeiZWjmj+XQ=;
 b=G7MKQX65IQD5QW04o6kiO5Rst0IwhFr44WTXUs3YlCQqXAZL2U3JiUmZBFHl2RO1Xkvwv1YSKFBwvyqX2iGhgXW0eQtlqz26v+l4SB5uGJjpmQVJyIs8VyWn0YwOkBtS3A9t8ul1OFebKNc/hb13vOFJX5B7XITYagqtCkVP+NY=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1380.namprd10.prod.outlook.com
 (2603:10b6:404:45::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:03:11 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:03:11 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 038/117] zfs: Fix possible integer overflows
Date: Tue,  2 Mar 2021 19:00:45 +0100
Message-Id: <20210302180204.23887-38-daniel.kiper@oracle.com>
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
 Transport; Tue, 2 Mar 2021 18:03:10 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 635c8fc9-88c9-4280-2d42-08d8dda57128
X-MS-TrafficTypeDiagnostic: BN6PR10MB1380:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1380CC524F7D0109ACF92F59E3999@BN6PR10MB1380.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:416;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: AbFQsxJTrFq8gHVnuNbsrnpmsuCyd2Q66ZGsLq1vGte1FvuxqLWXA+dCxIO/CIMz5WR+j42GD4I4vxparorBz4lP/IYrT/UbqJxwy9zUkNzEQhHJnuxJKCSE/yqGEkBAMYdNomLAxwte550L7N+2axx8if/p0/VyCX5gE6Y7UqjhIpTg0jPlqIkTgU2XYBqTnkd83DAOsn40guANyMO20TtsMXXf0Oxb9cnS8RkrV2r3YRw7LwqKQnoEIkX4yHOH5yQSJJyTfylCF/2RI6s0aXz4ICYY2qPs66ZP87r95JXZxOQktE8OPNRZBk2qPgNsHbh/XC0Tx9V3zOap+2oCu7nv20Bo3YaHqsrcJ2nr8rxwC1CY8iluOZ6Odqfm1y/W6qFpw9NUhUJUB40hcn/T2ruBPM0TG3SPn/kQp++y+KtOc3I2NDQV0Jy3dZHQe7ovFThQROCLvp3nZ+jgqIrQSgQuSr+i1tcKImHe8F+/0YxCSo3K3HZAvEZsvRrbXiCW0EfZFai1ieFrJLrX+oHHWw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(396003)(376002)(136003)(39860400002)(366004)(956004)(6486002)(6666004)(2616005)(16526019)(86362001)(6512007)(186003)(83380400001)(6506007)(26005)(52116002)(44832011)(478600001)(6916009)(316002)(8676002)(66946007)(36756003)(1076003)(5660300002)(66556008)(66476007)(8936002)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?qYIH49mwsUPP1Fal2hkkuPQCDiKbuDt5mAMa9eXBKlU/oqPnLX0/qbpsKZi8?=
 =?us-ascii?Q?nZirI46bVyRKWaqfTMwWSbDCzKq/6o/mNQtvfm5AIyZ6iSEi7dBKWTEo/ByG?=
 =?us-ascii?Q?gvK7cLQdXevxW5bMUyUQnDhaZu9oxB1xyWTKOsGLtJ7IXXAGKRgvq+X+Wya/?=
 =?us-ascii?Q?WuF74IHwJegSJC6TP9ami3XOA8iFYaYZqnljIyKbMoLj8mXogci0pijqEOMl?=
 =?us-ascii?Q?PRDDnzw0xqgK7UHadCic1AKDhbml8mM8+zd1Z/GiBPQUxGNDom+hwW7XoxUt?=
 =?us-ascii?Q?iYWCRS4rd+QnZhdBGxcmXjtuLD/KZKFOBwonj9Z54w67Ow/2AVDxZm9hqVl+?=
 =?us-ascii?Q?BLe3fmNbka8jHtPVVIKyo2jIesWDw7O8Z5VUyo/brChX2x8gKzzKTsZgKjww?=
 =?us-ascii?Q?7TdsIU4AlFyk/esBHQVB2W5n5KalRbxHxxXc+Hpyo6D8JQioZVUc+NYcSOQN?=
 =?us-ascii?Q?/Xvi6Ac/p5uJ0mtI1hF8bFc05t6BJ/DjRjz935jjW3uYKKA9mBVlGv+dSa4k?=
 =?us-ascii?Q?HPHyPRwlKWNLIpcElMDssGu9wykeZh7w0xwPFimcqY+67cAmi8l3pQ59hheV?=
 =?us-ascii?Q?/FqtCPHPG28hE0Nrl5YlC6besROcI2BRy6dbXQ+fXD3gNQbHUUYg2XjZco0D?=
 =?us-ascii?Q?rl3jxAzeckG3Ll2VzOjBIfWkKfZNra5qU6T1LpAWgxXVaO5WDcTiedP7M2st?=
 =?us-ascii?Q?R3+phaa8YS+/rBhK97e/6Z60KqHFRbcGzWTBkvYnYsN+k0eseBuLLoMIaUzl?=
 =?us-ascii?Q?ZIs9jM/du9tM/dTY/UZ8C+AfbZdpTUg9N9msFdsW3i37IDdMU/XiZIlgsBl9?=
 =?us-ascii?Q?r5KETROR2Y1lFGMsJ7/SjLJIa8S08LsbjiB9dHfzsLcYK51RVoKxTpGmTlxj?=
 =?us-ascii?Q?SQkoRFN5IHL7kZFbojXsDfpjSGFAQQVxl4BWHobLqEJvh1vjbO4tG0Fwm0Nd?=
 =?us-ascii?Q?MmAKu7is5fciCkbfTMwjC8DyAUx3X3HyTFzIVVfdW//ccctb2jV/cA4zCBZk?=
 =?us-ascii?Q?i8hyTlqxzJH2AyrE1eqwiHlRc9UIy90cTqid0YFQF+Z2P20RLUIrP82KBrJ+?=
 =?us-ascii?Q?Q2wqJ3bUJgYcWZ2X11v+sf6mbMp1JX1D+QsfXxRQQCe/LALijrIRb+iTuG0L?=
 =?us-ascii?Q?N0AEnsf1yabN8+EjU5ugyJwuaO1Us7llTmwhjgmRgFsy5FNr5Dh+oUB1Zo5K?=
 =?us-ascii?Q?cCjjqOlA0rpZiO87mlzeyDqvw32CCFb8CD1OOho/0BvLJDn6CN4JOxGvePCa?=
 =?us-ascii?Q?ieIFvxdUPXKm3OKNZBrJKj5XRdEAfhFOqyaovv/6J4XJv9E9tY1oD+VbTOkY?=
 =?us-ascii?Q?wvbdF4QKLzwlkPsdVz4/ydT7?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 635c8fc9-88c9-4280-2d42-08d8dda57128
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:03:11.2205 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xtYIvBhatADN2cWjLFfZTXbjCstNGvgcP0uzTWhWAuFgLlGx9jwCfPXxjsZQpdMbFUcbnV8LuhpnJXJFxNPE8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1380
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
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
X-List-Received-Date: Tue, 02 Mar 2021 18:03:19 -0000

From: Darren Kenny <darren.kenny@oracle.com>

In all cases the problem is that the value being acted upon by
a left-shift is a 32-bit number which is then being used in the
context of a 64-bit number.

To avoid overflow we ensure that the number being shifted is 64-bit
before the shift is done.

Fixes: CID 73684, CID 73695, CID 73764

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/zfs/zfs.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index ca82eb878..9ef2fd61a 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -567,7 +567,7 @@ find_bestub (uberblock_phys_t * ub_array,
       ubptr = (uberblock_phys_t *) ((grub_properly_aligned_t *) ub_array
 				    + ((i << ub_shift)
 				       / sizeof (grub_properly_aligned_t)));
-      err = uberblock_verify (ubptr, offset, 1 << ub_shift);
+      err = uberblock_verify (ubptr, offset, (grub_size_t) 1 << ub_shift);
       if (err)
 	{
 	  grub_errno = GRUB_ERR_NONE;
@@ -1546,7 +1546,7 @@ read_device (grub_uint64_t offset, struct grub_zfs_device_desc *desc,
 
 	    high = grub_divmod64 ((offset >> desc->ashift) + c,
 				  desc->n_children, &devn);
-	    csize = bsize << desc->ashift;
+	    csize = (grub_size_t) bsize << desc->ashift;
 	    if (csize > len)
 	      csize = len;
 
@@ -1638,8 +1638,8 @@ read_device (grub_uint64_t offset, struct grub_zfs_device_desc *desc,
 
 	    while (len > 0)
 	      {
-		grub_size_t csize;
-		csize = ((s / (desc->n_children - desc->nparity))
+		grub_size_t csize = s;
+		csize = ((csize / (desc->n_children - desc->nparity))
 			 << desc->ashift);
 		if (csize > len)
 		  csize = len;
-- 
2.11.0


