Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1leJ4E-00032V-Je
	for mharc-grub-devel@gnu.org; Wed, 05 May 2021 11:04:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59646)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1leJ49-0002zA-4t
 for grub-devel@gnu.org; Wed, 05 May 2021 11:03:57 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:38058)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1leJ46-0002mu-H7
 for grub-devel@gnu.org; Wed, 05 May 2021 11:03:56 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 145F0IQC093779;
 Wed, 5 May 2021 15:03:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=KKnGjhH2GcZgNT/SatIhrZtMjh27z6i5CHoEoJPYnL0=;
 b=NcOD8r1brnNjQhSo2xTYt5SAEVJL9O1StdFAFrA9X2fWhWS1aaIddulP+HYPe85wVvkb
 c0A33PdD2d1UU9GGhtIMihBeg1q7jXknPkde3RfCSrvkCqAH4CVsMJnX6iI9LMBNhxjw
 Bgd8uLtRytZGQecD6Ug/PO1VFujTCnG4NRmjPmPAj1MK5cB+hvofIYUgmEUXWCcu3LPu
 K1qkZpsghnyD17CLNuD3+KJ1b9lwPX5vqxtCXnWhanl2oDZ1goepGVlXKEMrm2gqPTI/
 075XGEe1qCSB1gaqLEaEj7LPqE7QbgfHvnGIbZkRk0wkyqFqo+bk03+oY1wA935Lbw45 Jw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 38beetj4nh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 May 2021 15:03:50 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 145F1SQL091163;
 Wed, 5 May 2021 15:03:50 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2047.outbound.protection.outlook.com [104.47.66.47])
 by aserp3030.oracle.com with ESMTP id 38bewqv172-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 May 2021 15:03:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=EFp3D2VfN3oS9JD8B/z48ZdS8qY/8pvZmZT6MwJJz3zvYZ8QZTumNILNR7QitbJ6+gWaPQRwP8cNCisQ8diXex36/xZApJcCs5D4Ns8S9vy03q6kVCLC8RAkPQ2FrO9Enhsjwga9yfVjF+oYKhKY6f8sxm2+kt1+/dj2wprV2HDY6AfOBr5e7m1PwbDSzyTOGiD/zbU+2UtlsFqqp3/aKpu/SM8IWCXO9CtAgcXKzCcRloD8pYBea6So1AM+uOSFGTS2wuJKTneE3R02OhqJSqtd4dr0QaqTFnDNdXlLhttFYXSgZQss2i7z/3EAN4wL+B7uxYZCScrar6JfGr0ufA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KKnGjhH2GcZgNT/SatIhrZtMjh27z6i5CHoEoJPYnL0=;
 b=GZT+jntYoRxmrVBb8X2fxzSMeDSv5pEsw0gRahnbExvW3F8usdS7g5KEU2fzinR5OKYKGlTeSZr0M8ttg+aKJ5LL6EnLrdwN3qSfnsVvjcHeSpwoD1xTt53kH+m16XQ836dwG7lD1CizOODL7hZhaAxu1O1zeJjpQWmlTBoAq+nrkz/wLc/QsKiLsSHGl+ZBshXBb/gubP5qBPBOn8Wm+vzNhd/YIxD9rvQM5V+R+Vkvj7xMKsuTVGnRq/HO5ciSPl8ZnxVZ1eor+qomorkrTVzG2oyXM+IZXcqE23FnY0klUGuo37UhDuINEitoXB0zufVR9US2vxDUTBwS1qy87w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KKnGjhH2GcZgNT/SatIhrZtMjh27z6i5CHoEoJPYnL0=;
 b=n9f9tN/oHwLYNqV87g6jUJe44gBzXmSGZX2C23Us3AG1k47Bd92HyWqeX8YSDOIHspUF5en1IfMkLfFiSVEQW+lwTgMPIFu4Layg+vA65g6GSbHs0gXQrHBYjQn0IeUTRqUTW2cuWwqw/jUj/Om8nD/mjfpqh5LpJtvb0iFaiNE=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4871.namprd10.prod.outlook.com
 (2603:10b6:408:128::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4087.35; Wed, 5 May
 2021 15:03:47 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4087.044; Wed, 5 May 2021
 15:03:47 +0000
Date: Wed, 5 May 2021 17:03:39 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Eric Sandeen <esandeen@redhat.com>,
 Carlos Maiolino <cmaiolino@redhat.com>
Subject: Re: [2.06 RELEASE PATCH 2/3] fs/xfs: Add bigtime incompat feature
 support
Message-ID: <20210505150339.2bjrmqjlnrbpp3pf@tomti.i.net-space.pl>
References: <20210505083233.332691-1-javierm@redhat.com>
 <20210505083233.332691-3-javierm@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210505083233.332691-3-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR04CA0029.eurprd04.prod.outlook.com
 (2603:10a6:20b:92::42) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR04CA0029.eurprd04.prod.outlook.com (2603:10a6:20b:92::42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4087.27 via Frontend Transport; Wed, 5 May 2021 15:03:46 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: e63c4f9f-246d-4b54-a541-08d90fd6fbf4
X-MS-TrafficTypeDiagnostic: BN0PR10MB4871:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4871096ED0089C3B5D5621E1E3599@BN0PR10MB4871.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:3383;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 18Idgyoh83qweOsGLZyWhoG2ixuf1ryGgOGnXTe7McQlKMVfYjLssYLDZMkM/VMNysXJkWqLf/oTY4dyikhF9PtFYo5zxOqz6aetag80hlAxqfh7Fj4KbXQxd0BQ/G8oK5MwuEdMcgGD2QPebH5a4KixHxBLKwx3vIES6N54nG1HV1DoSTgI0v/CAb2+2k24etf2SL7PusMlHMxhIAsfR6hlAf9P9X/5YRWu8csqmxKl0J/rPi5S6adfWRT1GgSz22jp3UJFLmyBCN1uDzQKOOmb5uAgggq530Gh5QvBN9nNJnXSX1jeibPBKKsKpvK10pGPRo86mLq2L2FcYx63Z01q2M7UetTl30fFw/ATuRvPtWbfRgjcItmnAp+W9c7xvt+QBTf1XwLxI1M6vhCOiddQqPNY/i0zx/ljl0B8kEK5/j+/5vV5X5jjJwCxdAUYr247IzP8goPfGyCsnW3CwJfKmmjgl5UNcT6jexMVV9pYNTQ5sc9jiNB65TdTqzDwFHVIZ+GxCCHJ6md98wlW1XIXzFWHT4Jy3HA8hq2drcQ1BENOVkIuS4tL5BaRnrOhqLRNKLjlMm8mGwQBDo3b/E2JY2okw7MohuvQGJ6L2y4M1xQlVp1j7Bwo3G/5IxdW5+aV1i8SRAcZ5JHa3kclAA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(136003)(346002)(376002)(366004)(54906003)(8936002)(316002)(6916009)(4326008)(1076003)(26005)(186003)(9686003)(86362001)(478600001)(6506007)(16526019)(5660300002)(38350700002)(55016002)(2906002)(7696005)(8676002)(52116002)(66476007)(66556008)(44832011)(38100700002)(83380400001)(956004)(6666004)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ej3S9gKUgEtyFe74/GOdyiqJgpgZCTZaiWv8KhjuCrBq9JpnabqdwzUBuobE?=
 =?us-ascii?Q?Wi2dE10xgfaOjDXRZF7OV8FtrwNifXPS0Owta5JTcsrColcmhhol/3aQChRC?=
 =?us-ascii?Q?bbtq/lMeiIK5xj3f2uMw9Kp5xUVNox2A7znJhgBn+adWALVMgUnzNVVjeT0u?=
 =?us-ascii?Q?j3vyu+rs5bXAJ4/fHjESYSvDxBha9FwjlWBVu1ggseYBDVFtcqW4OZ6zPV6F?=
 =?us-ascii?Q?v8X5iE9VRKwNIXezO8iM4X4X8PT7wTcETjE5gbR3QLQm1JKhiT38oz3qmml7?=
 =?us-ascii?Q?Z6VDotN/ynvBDqH0AqZeYOAT1xRk1cnbWdJO9bQLrfd5bp2u+91mxa7QbzyI?=
 =?us-ascii?Q?BWSMR8JoMFvBkHjJy14ot8B+fOMvrRMicLgYTC+zdvGA4HpXcykav5FIxMRN?=
 =?us-ascii?Q?1dxTlyaG3GwWIYSqimv7TphJqb8tFSjQO7fCZl2njBexrurlfDhRr7XY0fH0?=
 =?us-ascii?Q?m6SONnsDQwczwgp9NFQhd9aFQJ29FXI8cMLszfRE61FHWoCFB2e/X91fX1FO?=
 =?us-ascii?Q?YDRhDqkRRs+BNk2McjnGWWqEyZswsEhocik10d5dVC1mqcKh9dcX9/NaBuop?=
 =?us-ascii?Q?oiB7WHddM84L0yaUE5qqBry/QsLBUOrCt2k2CmZXoFWJSj5B/DDtsYj4/lE+?=
 =?us-ascii?Q?G+1RlZ60gDflrDzR0f+6K0T7WczSukcLiTZmK5JpogHwh9SvEcrBfrmae0uM?=
 =?us-ascii?Q?0rOT99ck4po21+yxM84Jjx6Bn3iEf23X3d3Hx572FlKr7CZXcWDgv69XZLtZ?=
 =?us-ascii?Q?va4I5CnIz8gnuZ1KryxYu3vBBML7HIJJoeOrLeNOG1+kx7C4PjQ9JqrK1CXX?=
 =?us-ascii?Q?y3vYYHldLeYJhvABVyFSd9CnZTzyBf/5cQFKrysKytZ0ud5sixTtdfZsau20?=
 =?us-ascii?Q?JPznw54NXR1FVT2YArNm0clQcPEuIlMALBxplQ/uGrtr0MSAgONZWhBrWS6S?=
 =?us-ascii?Q?/ZKoMG0WAXFtMW/zKLdQEmXYry3oRD+xNvF5vg0fuk2FW562h+ygsHITXBgh?=
 =?us-ascii?Q?tGCMe/xsZIp6GujOqlyf4Kb6R2gxdCzrKaphSWU06YRQmDRMeI2oPsdTiG8S?=
 =?us-ascii?Q?JQq7ABWBLy/UiS6aPlktLIBbqMUBRsy7mhLfUCtOaPJetSMe5RnZ6j2T1c6c?=
 =?us-ascii?Q?aZtXKyat20TpXk141ryKmj1LUeW3wssALKFYkzM89uBf8D3GfXQ7mqe52gvT?=
 =?us-ascii?Q?WXqZj+6eRLpYTiBHFGIVN/1/YUSJ74n5sB02WnX4cZwZowdyO2E++cPkdWAk?=
 =?us-ascii?Q?juPVw5TjK3FSUVbGYH5KAW3ntKcOQGrFnqESaAPL8a+OOpF4lIv1ef/IuIIp?=
 =?us-ascii?Q?GJx86Ai9WAbeAhv/pnr/DCiJ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e63c4f9f-246d-4b54-a541-08d90fd6fbf4
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 May 2021 15:03:47.7826 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yYgnDMXx/CFum351i9ABrYWToW9tqUZ8t99O7zo+Z9Lxa0FJhf4NIEWP4BcI4ANrX76tAgAiUMrezT2ub7pusA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4871
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9975
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0
 suspectscore=0 bulkscore=0 spamscore=0 adultscore=0 phishscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2105050110
X-Proofpoint-GUID: WXeobPnrAojee0o187jOOTM5MvVQzs1U
X-Proofpoint-ORIG-GUID: WXeobPnrAojee0o187jOOTM5MvVQzs1U
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9975
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 lowpriorityscore=0
 mlxscore=0 spamscore=0 adultscore=0 mlxlogscore=999 clxscore=1015
 suspectscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2105050110
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L4=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 05 May 2021 15:03:57 -0000

On Wed, May 05, 2021 at 10:32:32AM +0200, Javier Martinez Canillas wrote:
> From: Carlos Maiolino <cmaiolino@redhat.com>
>
> XFS filesystem now supports bigtime feature, to overcome y2038 problem.

s/XFS/The XFS/

> This patch makes grub able to support xfs filesystems with this feature

s/grub/the GRUB/
s/xfs/the XFS/

Same below please...

> enabled.
>
> xfs counter for bigtime enable timestamps starts on 0, which translates

s/enable/enabled/

> to INT32_MIN (Dec 31 20:45:52 UTC 1901) in the legacy timestamps. The

s/INT32_MIN/GRUB_INT32_MIN/

> conversion to unix timestamps is made before passing the value to
> grub-core.

s/grub-core/other GRUB functions/

> For this to work properly, grub requires to access flags2 field in the
> xfs ondisk inode, so, the grub_xfs_inode structure has been updated to

s/, so,/. So,/

> the full ondisk inode size.
>
> This patch is enough to make grub work properly with files with
> timestamps up to INT32_MAX (y2038), any file with timestamps bigger than
> this will overflow the counter, causing grub to show wrong timestamps
> (not really much difference on current situation).

I am not sure what you want say here...

> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Please drop this line...

> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  grub-core/fs/xfs.c | 69 ++++++++++++++++++++++++++++++++++++----------
>  1 file changed, 54 insertions(+), 15 deletions(-)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 43023e03fb3..2ce76ec70f9 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -75,10 +75,15 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  	 XFS_SB_VERSION2_PROJID32BIT | \
>  	 XFS_SB_VERSION2_FTYPE)
>
> +/* Inode flags2 flags */
> +#define XFS_DIFLAG2_BIGTIME_BIT	3
> +#define XFS_DIFLAG2_BIGTIME	(1 << XFS_DIFLAG2_BIGTIME_BIT)
> +
>  /* incompat feature flags */
> -#define XFS_SB_FEAT_INCOMPAT_FTYPE      (1 << 0)        /* filetype in dirent */
> -#define XFS_SB_FEAT_INCOMPAT_SPINODES   (1 << 1)        /* sparse inode chunks */
> -#define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID */
> +#define XFS_SB_FEAT_INCOMPAT_FTYPE	(1 << 0)	/* filetype in dirent */
> +#define XFS_SB_FEAT_INCOMPAT_SPINODES	(1 << 1)	/* sparse inode chunks */
> +#define XFS_SB_FEAT_INCOMPAT_META_UUID	(1 << 2)	/* metadata UUID */

I think this change requires comment in the commit message.

> +#define XFS_SB_FEAT_INCOMPAT_BIGTIME	(1 << 3)	/* large timestamps */
>
>  /*
>   * Directory entries with ftype are explicitly handled by GRUB code.
> @@ -92,7 +97,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define XFS_SB_FEAT_INCOMPAT_SUPPORTED \
>  	(XFS_SB_FEAT_INCOMPAT_FTYPE | \
>  	 XFS_SB_FEAT_INCOMPAT_SPINODES | \
> -	 XFS_SB_FEAT_INCOMPAT_META_UUID)
> +	 XFS_SB_FEAT_INCOMPAT_META_UUID | \
> +	 XFS_SB_FEAT_INCOMPAT_BIGTIME)
>
>  struct grub_xfs_sblock
>  {
> @@ -177,7 +183,7 @@ struct grub_xfs_btree_root
>    grub_uint64_t keys[1];
>  } GRUB_PACKED;
>
> -struct grub_xfs_time
> +struct grub_xfs_time_legacy
>  {
>    grub_uint32_t sec;
>    grub_uint32_t nanosec;
> @@ -190,20 +196,23 @@ struct grub_xfs_inode
>    grub_uint8_t version;
>    grub_uint8_t format;
>    grub_uint8_t unused2[26];
> -  struct grub_xfs_time atime;
> -  struct grub_xfs_time mtime;
> -  struct grub_xfs_time ctime;
> +  grub_uint64_t atime;
> +  grub_uint64_t mtime;
> +  grub_uint64_t ctime;
>    grub_uint64_t size;
>    grub_uint64_t nblocks;
>    grub_uint32_t extsize;
>    grub_uint32_t nextents;
>    grub_uint16_t unused3;
>    grub_uint8_t fork_offset;
> -  grub_uint8_t unused4[17];
> +  grub_uint8_t unused4[37];
> +  grub_uint64_t flags2;
> +  grub_uint8_t unused5[48];
>  } GRUB_PACKED;
>
> -#define XFS_V2_INODE_SIZE sizeof(struct grub_xfs_inode)
> -#define XFS_V3_INODE_SIZE (XFS_V2_INODE_SIZE + 76)
> +#define XFS_V3_INODE_SIZE sizeof(struct grub_xfs_inode)
> +/* Size of struct grub_xfs_inode until fork_offset (included)*/
> +#define XFS_V2_INODE_SIZE (XFS_V3_INODE_SIZE - 92)
>
>  struct grub_xfs_dirblock_tail
>  {
> @@ -233,8 +242,6 @@ struct grub_xfs_data
>
>  static grub_dl_t my_mod;
>
> -
> -

Please drop this change.

>  static int grub_xfs_sb_hascrc(struct grub_xfs_data *data)
>  {
>    return (data->sblock.version & grub_cpu_to_be16_compile_time(XFS_SB_VERSION_NUMBITS)) ==
> @@ -950,7 +957,6 @@ grub_xfs_mount (grub_disk_t disk)
>    return 0;
>  }
>
> -

Ditto...

>  /* Context for grub_xfs_dir.  */
>  struct grub_xfs_dir_ctx
>  {
> @@ -958,6 +964,39 @@ struct grub_xfs_dir_ctx
>    void *hook_data;
>  };
>
> +/* Bigtime inodes helpers */
> +

Please drop this empty line.

> +#define NSEC_PER_SEC 1000000000L

#define NSEC_PER_SEC ((grub_int64_t) 1000000000)

Should not we define this in include/grub/time.h?

> +#define XFS_BIGTIME_EPOCH_OFFSET (-(grub_int64_t)GRUB_INT32_MIN)

(-(grub_int64_t) GRUB_INT32_MIN)

Missing space...

> +static int grub_xfs_inode_has_bigtime(const struct grub_xfs_inode *inode)
> +{
> +  return inode->version >= 3 &&
> +	(inode->flags2 & grub_cpu_to_be64_compile_time(XFS_DIFLAG2_BIGTIME));

grub_cpu_to_be64_compile_time (XFS_DIFLAG2_BIGTIME)

Missing space... Please fix similar issues below...

> +}
> +
> +static grub_int64_t
> +grub_xfs_bigtime_to_unix(grub_uint64_t time)
> +{
> +  grub_uint64_t rem;
> +  grub_int64_t nsec = NSEC_PER_SEC;
> +  grub_int64_t seconds = grub_divmod64((grub_int64_t)time, nsec, &rem);
> +
> +  return seconds - XFS_BIGTIME_EPOCH_OFFSET;

return grub_divmod64 (time, NSEC_PER_SEC, NULL) - XFS_BIGTIME_EPOCH_OFFSET;

And you can drop the rest of the body of this function...

> +}
> +
> +static grub_int64_t
> +grub_xfs_get_inode_time(struct grub_xfs_inode *inode)
> +{
> +  struct grub_xfs_time_legacy *lts;
> +
> +  if (grub_xfs_inode_has_bigtime(inode))
> +    return grub_xfs_bigtime_to_unix(grub_be_to_cpu64(inode->mtime));
> +
> +  lts = (struct grub_xfs_time_legacy *)&inode->mtime;

lts = (struct grub_xfs_time_legacy *) &inode->mtime;

Missing space...

> +  return grub_be_to_cpu32(lts->sec);

Ditto...

> +}
> +
>  /* Helper for grub_xfs_dir.  */
>  static int
>  grub_xfs_dir_iter (const char *filename, enum grub_fshelp_filetype filetype,
> @@ -970,7 +1009,7 @@ grub_xfs_dir_iter (const char *filename, enum grub_fshelp_filetype filetype,
>    if (node->inode_read)
>      {
>        info.mtimeset = 1;
> -      info.mtime = grub_be_to_cpu32 (node->inode.mtime.sec);
> +      info.mtime = grub_xfs_get_inode_time(&node->inode);

Missing space...

Daniel

