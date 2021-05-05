Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1leJQM-0005ww-9J
	for mharc-grub-devel@gnu.org; Wed, 05 May 2021 11:26:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37302)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1leJQI-0005ub-TU
 for grub-devel@gnu.org; Wed, 05 May 2021 11:26:51 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:34586)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1leJQG-0002mZ-DA
 for grub-devel@gnu.org; Wed, 05 May 2021 11:26:50 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
 by aserp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 145FFlWP139872;
 Wed, 5 May 2021 15:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=0DJhUJM6Lc+Sde/pVfIp9Ha+FH9YB5r5sAGhIEGbuA0=;
 b=kvLwIwGTj0f2zt7sk+79uMk5ZANJl7CEXmlN0KwamFQxHb0S/HJbGQpLP+rxQuqS2zcH
 Gv4xaUI+c/MMiAsjXZXR/oUEnskvDj/AwDYCWTSvM8oZP+hLcyBjQ2RN/1mh0oJkDCAP
 UlraBcwFPaA30KkCaCT9VBn5nVxKdJI/AuMtEBVYZUPY0OTEalLVUM1pSMzlAnyzjmog
 NdiNSKTSUDenaRe+Bk8RwS7JF9w2toda05ckXv0dX5MaOo02KxqL1A36vxRECE4n6D42
 7Ix96gIq4XRejKbQcbqODyuVCajLTHRVDFwRn4o2qC3eNnCmcQ0a6iGFrl+0rGdl5X+O 9Q== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2130.oracle.com with ESMTP id 38begja6s6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 May 2021 15:26:46 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 145FFG3g030486;
 Wed, 5 May 2021 15:26:45 GMT
Received: from nam02-cy1-obe.outbound.protection.outlook.com
 (mail-cys01nam02lp2054.outbound.protection.outlook.com [104.47.37.54])
 by userp3030.oracle.com with ESMTP id 38bebtnh9v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 05 May 2021 15:26:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jWNBPD61mLB0LyDaL/ZRfMeA3lveygVYpVt3+mYyiQhe1HorSIvPvFbjszuKLYgsHm9TXgIZkkWaB/pOm7o0e6bv6p9WstSZr35uisycOMN2ApIfyffmfZtVfpv3WjLTSlp+yPXAMA0GLD7EB+zqe0MUNYPQ/8Xdqh1M4wJ7HG/rrYtiqbMIfzeIbTV18lqnSPVT1S1143xoXWTMy/lP8weJknT92UlpfKo4+0PLMvAg3SORxzeu+/bFNidG/XDRR2wvn8M7wTtqeGKkhyGmigWRYAEnqWLR6xHZqyHH0G9B0RKdfeoW93Q3qe7qe8nWwvvBPyMHoSysn60SAPCAJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0DJhUJM6Lc+Sde/pVfIp9Ha+FH9YB5r5sAGhIEGbuA0=;
 b=a9IwYTFCyr2/vwf8G3CIXgxN8nvtOYr2AJxBoqqHz1q/mtblifxXjUkf2/1mLORD+8R/NAq89fJTXhonO4EEXFN2m9/VMs6aqIJSLTUDi7mk1e/p4UwjsZa99JetJcyzvo6BbDK4Xn70qQf62PsMy6FCUzgZtYUFyj45TwRLQ6o4gDqA5ZrMpU6fa/47pEODPmidYPw0aSE0FGsJsW4PlByTBf4bDAL2O7u1JVGluGADnWRNxMUXSakVYdkrG3LN/7eBpOckxj0e3YgMt5MxdAnLL1pG2Fj78R2UMtC28vq/DFKeB5OxPcM0GXaAzi3Y7Lx0tkNzEV8hn7ki642BzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0DJhUJM6Lc+Sde/pVfIp9Ha+FH9YB5r5sAGhIEGbuA0=;
 b=P5axo8LG/sj/7dNQYfyNYURUXZpSvR6LhC3Ck4glClQbhhhtbtL4fml2UOO+lRWO6oLLmrDNFl80D+sNob2Wtv1Q00YE01+SMg6+PvOA4b0QbkLZBxdFsAclgrD/Pavtw7bicbKzWI93tNpxpDaS9TBMgTwSyltfOnBFzOT7SfI=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4965.namprd10.prod.outlook.com
 (2603:10b6:408:126::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4108.25; Wed, 5 May
 2021 15:26:42 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4087.044; Wed, 5 May 2021
 15:26:42 +0000
Date: Wed, 5 May 2021 17:26:35 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Eric Sandeen <esandeen@redhat.com>,
 Carlos Maiolino <cmaiolino@redhat.com>
Subject: Re: [2.06 RELEASE PATCH 3/3] fs/xfs: Add needsrepair incompat
 feature support
Message-ID: <20210505152635.axcxti7dqcs7yg2s@tomti.i.net-space.pl>
References: <20210505083233.332691-1-javierm@redhat.com>
 <20210505083233.332691-4-javierm@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210505083233.332691-4-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: BE0P281CA0035.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:14::22) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 BE0P281CA0035.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:14::22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4108.8 via Frontend Transport; Wed, 5 May 2021 15:26:41 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 10a4e3a6-8df7-4d6e-93e6-08d90fda2f74
X-MS-TrafficTypeDiagnostic: BN0PR10MB4965:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4965B4B1D39E9B4A096659B3E3599@BN0PR10MB4965.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1051;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: EUm4FiqTxgM7Q8Kv1Ngw9uMGN2e73xr7NdNYCGt7NUhNPwP9riyZBdIeQVlZvPbaMjkfRomZmIIF4IOEVpRgfINWfS+JGnS6EsJn5rcFvRqRRa7DbLohPL7kZO090X9wfPU73NZvb2nDbOnlxKTek66ZAGzcjyTftLRISENf8z53q2q3elb2D00Z/Lpi4xsgyU/zNFAt1WjhXDgojwfqvufWUA1QkC6LZCl8JPhrimNPvZiXa/7/A974AroscyQXkqmwrSXO6g0BU0/KsVn8acyMSwMucGDvysLwT1PKniN7z2Y/S1CpMHb7t4daOTYs9a9svJ0v1wr1LOdsC38ueVehbMozHuwkzroMhIoRk9vLi+6GP/544y4FUymLnj0DuOk7cYsIU9D1cVjXhhq4rSHWCi3FdUHCIs3LiQwj3u47McwwgAbeJFKAaZi6ltD6moTjRKtDqx+H4jMvlo5a0Bg+tJM58W/K2XBZsbcAOn4h8KraB8PaHuOUz77PsJqhApKbP+qf5mB3fajJ7r9gOM+yum1R1v6nZBXiqmSNssSlLj/z4MA09f9X7fcjA78N/Rmo8D4RDGDizeHmQiOmC/POkCR9R1NYcQrOekai7w3SKoSUiJxzqToskFcTCA1hrEricGklpky9rJ4njbELBg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(346002)(39860400002)(396003)(376002)(136003)(44832011)(8936002)(16526019)(4326008)(38350700002)(38100700002)(66946007)(26005)(186003)(1076003)(52116002)(8676002)(6506007)(478600001)(6666004)(2906002)(9686003)(83380400001)(7696005)(956004)(6916009)(54906003)(5660300002)(66476007)(66556008)(316002)(86362001)(55016002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?27G4bFvEoNr1HrtvLJHnFBMrJg+ZR3luEYJUQ7AvN6m17QQrwvhl4y35r3dy?=
 =?us-ascii?Q?d2yUALfPURWFGfhbTY556WQk0PWe5uufYdVLNRDqnuuvy7MToA+nW7KufkZ6?=
 =?us-ascii?Q?qoJTmuppu7sBi955RKUr++5W6KCeEmG1C1LJMUOtUJTz9vv66EEMBwOapOXC?=
 =?us-ascii?Q?gAXxlMYFslO5GkAmyexMAkdhRnz7WPAKBM1d4MMJgvjDg6qBTb4mqNr6xwwh?=
 =?us-ascii?Q?tp4iCmVnnksRZJ/wxqDfh+F7rscBDBrccaw64ik1njBaF18i3zHIKe2nx29X?=
 =?us-ascii?Q?ICn6MUUrRARtALf4YeVEm/5q2wXN7lEl853VcyKEbJ6tI18I4Wfz54bcMMnj?=
 =?us-ascii?Q?woF+QYmilGbs53T46q2hvvwmnqL4TrZtpEPSOwH75saoERd83ydQHucxfqmP?=
 =?us-ascii?Q?mg0TzjtC9v+KJWodnONBHm3U44MC5Drn7VT8mlSGEURtPTDT25G/tDwJtPBY?=
 =?us-ascii?Q?L2OBR4kDL0bqyh79TBh21s4vXhfW5859OZg1SgrNdBxpN/PF//Jgb7779g6o?=
 =?us-ascii?Q?pu6YmzP+8TOyQh2SZcOXKWhNxsIhtaBaK4sFLfEuW2YlKxoWXta2smNcZW8p?=
 =?us-ascii?Q?afr++SxE48Ix7fU5NJNty9WaeS0yrBehzXhkbFGcLKR/EFyjOBAloc9+1Ogg?=
 =?us-ascii?Q?kySNwc1dm7GWp+oXh27VehKvoaZyO7Wo83p2JEPCZV4kt0qqf4QbZ0frM1CC?=
 =?us-ascii?Q?I8Nj9BbgmcPNkA+9iCh/CVQmMtNJt/Ds+fTlZgau6GmP3iv0FOsoT34sF0rw?=
 =?us-ascii?Q?He4+Bp9XWsWU5V3jOVZmzKJ8PdoTLfKoaZdRWXic1g1epvqm1ZSKccbFJQM/?=
 =?us-ascii?Q?EBDUZM4sU3KcTa9JuUlYmkUV8NyFnbNHtAOVO8gSRpn7AGF97q5o5GZgh8kd?=
 =?us-ascii?Q?0j4nhhio5ThRfSa5P2DCT1v3olosL3sX4Gz9U1wXDC14gct3wXqULv1GGH+1?=
 =?us-ascii?Q?oKNMBE5GGdw/dIA0QKfC3j1yiztkKhc7xM/jyRi66AbCYQmsg+iVWO/+fCN/?=
 =?us-ascii?Q?EBhcdmSaRoyST12zA0EAovx0fu5xuFJ1a3Vjf9NzFDRpO2kUbFOknqcsbV0b?=
 =?us-ascii?Q?qpIB/XwS0iWWso8Iuf+4dbx1v3EgaxqG6OTHtrGgYN9z3FTq/a/N/Z0d/XdB?=
 =?us-ascii?Q?eBm1092D86KyHU0u3rsoXaJtpsTNqpFmVYFY4RkiBjlErobLlBzwkmSafSos?=
 =?us-ascii?Q?IQJgTX46Gh0aBIxvkKDY3Vw4tA7GN8X2S/tvHsEmmDLs7pCsOSoOQtiqb3JM?=
 =?us-ascii?Q?o8eJs7qAClBIgVqEt9zdaGrEq52H9iJGCRk/aHECwXPeYkqXfj0wOsBmaHVe?=
 =?us-ascii?Q?i2B8w9ILy7I3CTasIG90M0Xv?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10a4e3a6-8df7-4d6e-93e6-08d90fda2f74
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 May 2021 15:26:42.4151 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Nw+v09Wn14hw/PmYH5pfFZomEcJqcpYWzbbRbLXj9QHmr9Xgk5k66++FNiH0VeojpRddIaWzsW9NwO/h2fd2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4965
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9975
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0
 phishscore=0 mlxlogscore=999 suspectscore=0 spamscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2105050111
X-Proofpoint-GUID: OZOq977D74LkOhecD2liQ87fxkS4giMz
X-Proofpoint-ORIG-GUID: OZOq977D74LkOhecD2liQ87fxkS4giMz
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9975
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 impostorscore=0 priorityscore=1501 suspectscore=0 mlxscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104060000
 definitions=main-2105050111
Received-SPF: pass client-ip=141.146.126.79;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 05 May 2021 15:26:51 -0000

On Wed, May 05, 2021 at 10:32:33AM +0200, Javier Martinez Canillas wrote:
> XFS now has an incompat feature flag to indicate that the filesystem needs

s/XFS/The XFS/

> to be repaired. The Linux kernel refuses to mount a filesystem that has it
> set and only the xfs_repair tool is able to clear that flag.
>
> The GRUB doesn't have the concept of mounting filesystems and just attempt
> to read the files. But it does some sanity checking, before attempting to

s/,//

> read from a filesystem.
>
> Among the things that are tested, is if the super block only has set the

s/that are/which are/
s/,//

> incompatible features flags that are supported by GRUB. If it contains any
> flags that are not listed as supported, reading the XFS filesystem fails.
>
> Since GRUB doesn't attempt to detect if the filesystem is inconsistent nor

s/GRUB/the GRUB/

> replays the journal, just ignore if a filesystem needs to be repaired too.
>
> But print a message if grub_xfs_mount() fails, to give more information to
> the user about why that could had been the case.

This statement is not inline with the logic of the code.

> Suggested-by: Eric Sandeen <esandeen@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  grub-core/fs/xfs.c | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 2ce76ec70f9..9e290a144a0 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -84,6 +84,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define XFS_SB_FEAT_INCOMPAT_SPINODES	(1 << 1)	/* sparse inode chunks */
>  #define XFS_SB_FEAT_INCOMPAT_META_UUID	(1 << 2)	/* metadata UUID */
>  #define XFS_SB_FEAT_INCOMPAT_BIGTIME	(1 << 3)	/* large timestamps */
> +#define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 << 4)	/* needs xfs_repair */
>
>  /*
>   * Directory entries with ftype are explicitly handled by GRUB code.
> @@ -98,7 +99,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  	(XFS_SB_FEAT_INCOMPAT_FTYPE | \
>  	 XFS_SB_FEAT_INCOMPAT_SPINODES | \
>  	 XFS_SB_FEAT_INCOMPAT_META_UUID | \
> -	 XFS_SB_FEAT_INCOMPAT_BIGTIME)
> +	 XFS_SB_FEAT_INCOMPAT_BIGTIME | \
> +	 XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR)
>
>  struct grub_xfs_sblock
>  {
> @@ -307,6 +309,16 @@ static int grub_xfs_sb_valid(struct grub_xfs_data *data)
>    return 0;
>  }
>
> +static int
> +grub_xfs_sb_needs_repair (struct grub_xfs_data *data)
> +{
> +  return ((data->sblock.version &
> +           grub_cpu_to_be16_compile_time (XFS_SB_VERSION_NUMBITS)) ==
> +          grub_cpu_to_be16_compile_time (XFS_SB_VERSION_5) &&
> +          (data->sblock.sb_features_incompat &
> +           grub_cpu_to_be32_compile_time (XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR)));
> +}
> +
>  /* Filetype information as used in inodes.  */
>  #define FILETYPE_INO_MASK	0170000
>  #define FILETYPE_INO_REG	0100000
> @@ -922,6 +934,9 @@ grub_xfs_mount (grub_disk_t disk)
>    if (!grub_xfs_sb_valid(data))
>      goto fail;
>
> +  if (grub_xfs_sb_needs_repair (data))
> +    grub_dprintf ("xfs", "Filesystem needs repair, could cause reads to fail\n");

s/Filesystem/XFS filesystem/

Daniel

