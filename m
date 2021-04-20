Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYqkg-0004tK-6T
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 09:49:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45772)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lYqkd-0004qJ-T8
 for grub-devel@gnu.org; Tue, 20 Apr 2021 09:49:16 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:36902)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lYqkb-00060u-82
 for grub-devel@gnu.org; Tue, 20 Apr 2021 09:49:15 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13KDiBDB141070;
 Tue, 20 Apr 2021 13:49:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=FzlvJaPJvzxl7d7XjH29YfyT63ESorkaoY2D0ztdv48=;
 b=bZSiMPoo4HjLJ+9Xr89m3IrN3tMO/yUoRhRH0up02O1hxeh8HTsr0JzyRMzMYsbGH/7P
 Q4lBdUO/ewxYspvECXt6sH29lIskqQEM2MR/Sx7v6cvVaqvcZ1AIZfVPOjzE9M6yr4g0
 fU0USfdd7oYXzx4tZMxrL2yKqcTt8T159wz4Skn84EOFFgOnREDYMeuD037cBDx/FZsS
 rxmjRMcxrTlDUP20eI7nXfWPybj2kDRq1gIaf9PW6IXQtAJjqrGnws4HOAYC2vQph1GD
 zIauMeZnM3AKMXEW90460nv+1um/YuyzWNKyM75jrtYj1Uk86LVWpyYFaDDNZxtLdv0J 4A== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 37yveaev6b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 Apr 2021 13:49:09 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 13KDe02T149994;
 Tue, 20 Apr 2021 13:49:09 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2104.outbound.protection.outlook.com [104.47.70.104])
 by userp3020.oracle.com with ESMTP id 3809esnrvp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 Apr 2021 13:49:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RgL+e5SuFQTVQsEyCrFemvHE9xNAIOmi5lMxn5WmQSVvd+XV0d8DX83aVdlCheegYpsTXWssg2zKg91xUITHAu21TvYmaOzaytMrqqQs3/ZRzD8qoYwsL5Te6tVWkQ10QNmhPZVrcIEZ0zLeY4g3TJWGNkKdEj9lu7X9B9QQeAQzJ7Cewb16Lqjm/CzYcMbaFMt6Fb14xj5XeH8couR8ueK50DnfJdFx8DvwI/6S9ts3Y9rZTrmLqDoXe6RDA/tAGj5Akv5qsyZTVr8hY7/HQGMgJZO+Rxu5UoFPucZSSzVNQP0WMH3u8xNaYCVdnxwlUM4BNUOGd9BbbjXl7mEdaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FzlvJaPJvzxl7d7XjH29YfyT63ESorkaoY2D0ztdv48=;
 b=nESYwdoLU0FuH7IasnjAJR78pBzxIN1kd7HLK/2bizxtrMJWS/n3iQbEESf6zHZNsB7j1hiFjpefmbLigzwN71232nqvWamYPxjZEScKU1la+cs5F3CWVAUpnVK+ScrFn9rFp97//OFwQp58vcUkqVka7YOiJdDKDCkMNFDq4p1XPSX+OWQaMGbaGh2TQjemKXJIwlYuwpjF1oiIcuAY4TQXh/u6fH1JfjKZU5ufS5MnHPcO4DfB6hffKE33s6sZ16ovu2MLgTnMu0hsjETt2LrjHD6k0QzI64tBwkaDAuLqAJs776SxgvyNSje7kObR40wfdMGhZ44TZtY+wqGE8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FzlvJaPJvzxl7d7XjH29YfyT63ESorkaoY2D0ztdv48=;
 b=ygS/Hz6CnZUWEERwmUmroZAw8Qeej41JqhlFNHTkzzdmnb0Dce9gW63hIoST4vGQUonZego4AFNCwOq/sMTKuSzQbNvlcnKJGUijvrfGLoXWC5TnqHAbFE6rGd8YueFDBExx7nHzIhaiS6RH5ssnWTpeUnnrMHp44clGQug5Mv0=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3506.namprd10.prod.outlook.com
 (2603:10b6:408:ad::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4042.18; Tue, 20 Apr
 2021 13:49:07 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::c003:2f44:564c:5bf4%3]) with mapi id 15.20.4042.024; Tue, 20 Apr 2021
 13:49:07 +0000
Date: Tue, 20 Apr 2021 15:49:00 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Eric Sandeen <esandeen@redhat.com>,
 Carlos Maiolino <cmaiolino@redhat.com>
Subject: Re: [PATCH] xfs: Print a warning if the filesystem needs to be
 repaired
Message-ID: <20210420134900.ff6p2urawxlaqimm@tomti.i.net-space.pl>
References: <20210419151650.207380-1-javierm@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210419151650.207380-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR10CA0064.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:80::41) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR10CA0064.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:80::41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4065.20 via Frontend Transport; Tue, 20 Apr 2021 13:49:06 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 04c0d37e-cc86-4f8d-8d98-08d90403115e
X-MS-TrafficTypeDiagnostic: BN8PR10MB3506:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB35065C76DE794AF496565DE3E3489@BN8PR10MB3506.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: BfyMVv2t4J0mYvQRTrcYFtPnjWySfQOTJTJ50uXt3eADPPT2Guv9Byw2JfX/zippIXUaA7FxrhkOToJzfSHlioIQlbtbQJ1hUyT3ajns9KI7MQ6zFtFLNZkNJaKj32Kb8AWndHfZ3pya/p3FOCeDoRVfU1+7Sfa1/cD+CQMllvE1FOZ+amcY1f9opUhHkwDipRxSiTxX7H39lFBWFuOh0paBp2JQicmES1o58zPVFDPOym9dywPGyuWIanCEWemhNCQENWmRfMPnSv2ywVYmtchbeDJ25NZcqRo0pQmtO226bF/8xUhU8c7n5S15TslBcB6wX2tV+QZ9a9Upm41NHsHDOwLD1yBigdY/vF1ENBnY+tSa/HeKhHTAqz5orT86sxNLyZpE03RC0+ptm7HB8e79oT0ZbremnzZQeI7WRus4OggOwW9BRe19xBMj2st0U0P5Gq7TPyJHJJzM/fyRiKbSMo2yxK+6G26V/Uqp6QM6aptFHRkVFS9NcTmL2vNiSqcteC2keEBhaC3JOb6Nrzy6PF/ZVHRq8rT/ib1mbIoR8joFIJhi7DqJ53NfRna/SGZxxX63AEGxCERhMiG9+obUbzn0hOigaRUXDYhJ+9twRQAiNWv2/x5QskLre9UVcRNoN5pANMC781vAGmZlaA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(366004)(346002)(376002)(396003)(136003)(54906003)(52116002)(9686003)(16526019)(7696005)(44832011)(86362001)(83380400001)(956004)(66946007)(55016002)(186003)(66476007)(6666004)(66556008)(5660300002)(4326008)(316002)(6916009)(2906002)(38350700002)(8676002)(8936002)(6506007)(38100700002)(478600001)(1076003)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?mDFAyvlPcEOMiod4wm0ty7UF2vbnzDwNf1C9YOCz5/INHGJ8K+f1QwTvwPW/?=
 =?us-ascii?Q?iWJPyDKJXMH1prmYbV2xOXsXaiZAQZwmsf0pym/sD+B79yL+P3m5uILKhalm?=
 =?us-ascii?Q?D8Vzkp/t0H21NVTFuotOpjMMPUoo0I2YMka5jPMmAuPiJ2SveQEKmTnuozLn?=
 =?us-ascii?Q?ZKOwNIhDb8HCqsFBnLU8BRDUjTnbEJqqNrWZxKiqHzvL1uQHtbDWGfggRCBm?=
 =?us-ascii?Q?83V3eFWB9cfDtjZjcvWLWJJr5MrD6jd56WLCCJXVu9A1RAtzmaleOMw+CQHA?=
 =?us-ascii?Q?poyfLhB8L2bJNih8rOxsZuaW/U78vBV4IyqwCWOUDzsG/YfnA5IWbaMALZYa?=
 =?us-ascii?Q?zkD/PbgCe7AiyWSQr1XlfMfgKz2InFN0NinKQFHMDncWXhGiZNEzFpeGZp4T?=
 =?us-ascii?Q?yTbeZPis6LHZstI1mEghhExDp1lSpbiSaGkASGfYj8FqjWmPNVu32xHQO6Ep?=
 =?us-ascii?Q?CdYFsoNwK6aDcBk7dtdqyEHa2PPGYISKe3XnrKb7p6usTsEBV1VepD766vkm?=
 =?us-ascii?Q?Pj8Jl1jEQIMKdMC1GBb3k78X/JVjHBET7RZp788NBGocCd8Z3d7nSOJ6w1eo?=
 =?us-ascii?Q?MpyyhHmACOQQW2Pk7tHMET2jo60u1+22SK/wFwI79O7N1vBN8jGqe2GpP8Wl?=
 =?us-ascii?Q?oovxcQD+FdBUFuheGKRHmYmla/x8Nl3uFoQ7wxRjwtDlS9GE7Y6gvO3t49mK?=
 =?us-ascii?Q?eRwLJHN5xXIkN3/sS0+dd5PhACSagrqreMVdxMaOxWFDpgcTkaMCrvU9Ejc4?=
 =?us-ascii?Q?i33oK3hKNYy4Z76VyOSpfw874c+ZxVQcjpqqyeIYgUZ5cds2yRvLsjNuWCVs?=
 =?us-ascii?Q?KxNbUJhc88q4Ku1FbnRZ4zjIacPKOVq6thF+50MkNw2tsG/L5dS2SASaADs6?=
 =?us-ascii?Q?5By9mfjb4bOACXk3iqWXN5Xc7S4OkyZY86fcxiyyc0AN1+9OlXID32515U1W?=
 =?us-ascii?Q?KYejvix7KPixmkZ2swe9wax4/M0Mk59qbBjQVNbDifbxSJOL+Lae+sDd56DZ?=
 =?us-ascii?Q?KPKLrRSRNRWkhKy4uDuCcyOMJPivuZGB7J/o1qCARFZlXlcHfhFtWpdYU2+m?=
 =?us-ascii?Q?rx8Xyb1yfhrAcvZL62pUi0czck5exQ6lZNe9ClbaOiBaVQCyc/3NUiOgaC+a?=
 =?us-ascii?Q?8eTLbF67vHxpDDOfUxtgZY6jdfzCoOMo1285wDb6raaWXRv6w08krOw1jFv6?=
 =?us-ascii?Q?qPHRMZ5/a+cwnrVjq0RNazkbacmgAIDMK6jrZS5EpmEqxkS0qqzHFFS0GqPm?=
 =?us-ascii?Q?tJoFIkbGzYxrT7fP+7TQidXLscWJFh82QEWn3oJhifd68iU3oLOver7W8JyO?=
 =?us-ascii?Q?k683ZF769Aju+D8WTxSsMMVF?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04c0d37e-cc86-4f8d-8d98-08d90403115e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Apr 2021 13:49:07.4047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sVzcbYL5KfXjnEtgvnTy6PLY8gsud88/JO/JIZIzMLVIFE2vHLwtNfF/hQmMZs9Mx7jTSO69A71TIY4DYpQJmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3506
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9960
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxscore=0
 mlxlogscore=999 malwarescore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104060000 definitions=main-2104200103
X-Proofpoint-GUID: 19znNXu7Qdr7GQJm9rKfkKBqiKNi0dA3
X-Proofpoint-ORIG-GUID: 19znNXu7Qdr7GQJm9rKfkKBqiKNi0dA3
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9960
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 phishscore=0 mlxscore=0
 suspectscore=0 lowpriorityscore=0 mlxlogscore=999 spamscore=0 bulkscore=0
 adultscore=0 malwarescore=0 clxscore=1011 priorityscore=1501
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104060000
 definitions=main-2104200103
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 20 Apr 2021 13:49:16 -0000

On Mon, Apr 19, 2021 at 05:16:50PM +0200, Javier Martinez Canillas wrote:
> XFS now has an incompat feature flag to indicate that the filesystem needs
> to be repaired. The Linux kernel refuses to mount a filesystem that has it
> set and only the xfs_repair tool is able to clear that flag.
>
> One option is to make the GRUB behaviour consistent with the Linux kernel,
> and don't allow to mount a XFS filesystem that needs to be repaired. But
> that will prevent to even boot to a rescue environment for the OS in order
> to repair the filesystem.
>
> To prevent this situation, let's GRUB attempt to mount the filesystem even
> when needs to be repaired. Since after all, it currently attempts to mount
> even if is in an inconsistent state without trying to replay the jornal.
>
> For this reason, make it a best effort but print an error message when the
> filesystem is mounted if needs to be repaired. That way, if booting fails

s/filesystem is mounted if needs to be repaired/filesystem is mounted and should be repaired/

> later due the inconsistencies when traversing the filesystem, the user can
> understand why that and take any needed action.

s/that/that happened/

> Suggested-by: Eric Sandeen <esandeen@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  grub-core/fs/xfs.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 43023e03fb3..22e7e61d574 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -79,6 +79,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define XFS_SB_FEAT_INCOMPAT_FTYPE      (1 << 0)        /* filetype in dirent */
>  #define XFS_SB_FEAT_INCOMPAT_SPINODES   (1 << 1)        /* sparse inode chunks */
>  #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID */
> +#define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 << 4)        /* needs xfs_repair */

s/XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR/XFS_SB_FEAT_INCOMPAT_NEEDS_REPAIR/

>  /*
>   * Directory entries with ftype are explicitly handled by GRUB code.
> @@ -300,6 +301,16 @@ static int grub_xfs_sb_valid(struct grub_xfs_data *data)
>    return 0;
>  }
>
> +static int
> +grub_xfs_sb_needsrepair(struct grub_xfs_data *data)

s/grub_xfs_sb_needsrepair/xfs_sb_needs_repair/

> +{
> +  return ((data->sblock.version &
> +           grub_cpu_to_be16_compile_time(XFS_SB_VERSION_NUMBITS)) ==

Missing space before "(" and below...

> +          grub_cpu_to_be16_compile_time(XFS_SB_VERSION_5) &&

Hmmm... Is XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR flag available for
XFS_SB_VERSION_5 only? Should not we use ">=" instead of "=="?
Does not older XFS versions support this flag?

> +          data->sblock.sb_features_incompat &
> +          grub_cpu_to_be32_compile_time(XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR));

I would add more parenthesis here...

> +}
> +
>  /* Filetype information as used in inodes.  */
>  #define FILETYPE_INO_MASK	0170000
>  #define FILETYPE_INO_REG	0100000
> @@ -915,6 +926,11 @@ grub_xfs_mount (grub_disk_t disk)
>    if (!grub_xfs_sb_valid(data))
>      goto fail;
>
> +  if (grub_xfs_sb_needsrepair(data))
> +    {
> +      grub_printf (N_("Filesystem needs repair. Please run a XFS repair tool"));
> +    }

Please drop these curly brackets here...

Daniel

