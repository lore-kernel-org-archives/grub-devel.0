Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lie7o-0007vH-LX
	for mharc-grub-devel@gnu.org; Mon, 17 May 2021 10:21:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55006)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lie7l-0007uC-HV
 for grub-devel@gnu.org; Mon, 17 May 2021 10:21:37 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:48414)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lie7f-0002hZ-Ri
 for grub-devel@gnu.org; Mon, 17 May 2021 10:21:36 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14HEF1FD106955;
 Mon, 17 May 2021 14:21:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=9kHK7fdFps3V1p7tY3h+1+TqFp6nhU9dSvypaTHUbUw=;
 b=YjiV5tPis9J6pAE/3yvVvVfHFIfRC1HI52MjIcNPiKSAxO6/AyicRXe02ezlAC/e0aAx
 jmhbMkVmrr4q0ko74/NQ3lC8L6EdXVlm7aXc2TxfFwryT4OxZXABnkNhh6gNVwi6v3N9
 NeYUZvFkp1LGP1jRe25QgoLIUUUMTw0K3mWd+XXxn+tq5H1qOOkyR7fxl07Fpt8OgUni
 /B5PARH7EHQe6Dpkyg932K0u1sEYIoiF03WFjxT3s+HQDjv18t6wsUI0bPnuxnU4bz0V
 ttvLgthQk8RZS8AGww2x43ww4Fbr4F8uPSRqI8bnqpjEsxVPqE3AbxXPE1A5E1lIWlsM wA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2120.oracle.com with ESMTP id 38j6xnbar0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 May 2021 14:21:29 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14HEFBMW104395;
 Mon, 17 May 2021 14:21:28 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam08lp2045.outbound.protection.outlook.com [104.47.74.45])
 by aserp3020.oracle.com with ESMTP id 38j645n689-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 May 2021 14:21:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=l4YflYRp/0hFgjL16/8lg2n1FnFyxoMzH0qdBgKGHratV/ZBrpW+bwlLPKzTy7h6Wn0rq/tvqgYFylISGxqX29V/bIBr7NxtDTeyp7m+LoX5ZcqIrEVLRDAaUGeym2Nu+hW8589+Sg0P6/Or5zHnBok2LLdTo1JLvawmmQ71QwPEqWf73oPHGJWLjxVOxm+WmFY0rK6aILUmNeNNZxXDJg24Hc+3/ZlMFcriX0F5tnrM8aE00wXQhkOD8d5QpyarQBNfaLkYCgd6mTEd9oSk/5GyBPeXKOT4hWezhx/0uj6ZbRAETMlW7ykcnvYJEJqI1Le1ibRrYAIdmHoOOJVPlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9kHK7fdFps3V1p7tY3h+1+TqFp6nhU9dSvypaTHUbUw=;
 b=mu7MXj4RF0BiuZoM/qmI/TutRqBiQDkoxYQkyJQkVcaTB0h+kWCVWdMOa+YOf6L1SCPgC54U8kwTtMFQThMcklDhtKEi/jfoxAVIz0C/vQD+cW8OWSTNHyzIsxrD2xay/qq/YgTy3MEEgeisJiRhh683kk48ebb+cHGn1mn5UKC0Z3Wh+2nuCtiDUqNcgvKlSx58fNo6RfCfQRGWP3XW1w3KlHNgJdh17Ninul241rN+m4pSTaf6Jk+g5z44ZRWTavnp3fdNPoENtIFHQ5XfE1GPx3o1H5OoYxwGz20lN0Chn9Cs490j6KEJVgS/1GBrDMkFjG00sR6eL0TY3e9zBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9kHK7fdFps3V1p7tY3h+1+TqFp6nhU9dSvypaTHUbUw=;
 b=qdVnRg4PZwiZ+FJt1Gk5IOsmS8+IfD/k3R9a9AQVPXkqMtKhnLqTCea0hReVB/lr7VZXKHQgRkvrIUK4keQDfJ3V23ta4PLq7DKlBqO+Tz2Xgw0p6S2wTlL7FY4kCNRXQ6RVpazntJe3CwgrLUehZArmpSZN20JLA+kXzh9n2mE=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36) by CY4PR10MB1557.namprd10.prod.outlook.com
 (2603:10b6:903:23::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4129.28; Mon, 17 May
 2021 14:21:25 +0000
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::71d1:56f1:d7fb:bb8f]) by CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::71d1:56f1:d7fb:bb8f%7]) with mapi id 15.20.4065.039; Mon, 17 May 2021
 14:21:25 +0000
Date: Mon, 17 May 2021 16:21:18 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Carlos Maiolino <cmaiolino@redhat.com>,
 Eric Sandeen <esandeen@redhat.com>
Subject: Re: [2.06 RELEASE PATCH v2 4/4] fs/xfs: Add needsrepair incompat
 feature support
Message-ID: <20210517142118.i5puzwvmj72tcoi5@tomti.i.net-space.pl>
References: <20210512154616.998242-1-javierm@redhat.com>
 <20210512154616.998242-5-javierm@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210512154616.998242-5-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P195CA0100.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:209:86::41) To CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P195CA0100.EURP195.PROD.OUTLOOK.COM (2603:10a6:209:86::41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4108.25 via Frontend Transport; Mon, 17 May 2021 14:21:24 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f9c82f29-8a56-49e2-4bf8-08d9193f0ddf
X-MS-TrafficTypeDiagnostic: CY4PR10MB1557:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CY4PR10MB1557F38AF3EEDEA561447EF2E32D9@CY4PR10MB1557.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:514;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: PUNA9jHMEiKx3imTrkHIRUxtOlXr1B9kAFkOoPgpCuGfwH+4l/ZvpwgojpUm36Alib7FZWOPP/bFYRHA9RtthPo2/cHC2S/CC0/TBt14EreN+HMGKVw1WZlTdxA9klThCYaHDVaeDI2EZX7pN9xEVdm0wz/lWmkDCvNERb0HLJndO7Y2rV+H4/vpP1R1NrWzAghcUvH1TXk78zwhq8KBdRUwQgcXAgo8ztkXc1S5xcBondsaAKnye2dnYdEnJiOF89w6WIOZw9EfxXxgdHQ1OgGZI+M1wPZLxD0ChWz78fy/yZqCknRkPIFqXbfK/rGPlcCSaP96xrFRdZEIoizlSrqYwc69/1yDThMmi9hdYlRCrXeh72xIXAYywvoHpNxTQyoFPOIHHkIUmaEwc0dHGU1Zug0gMBa0Cm8MX6r7uhC0GueAl/alopDvw29oQKwZ5VfrjEYa1YCAwpiVgK0hGRUOhg9kcWuIz7ZOvzkL8n+UCv0OpUqQonVW/i86GTNGrFJj9ePAig8Adk+vBXfr/luaW2o2eZg9qg+rWANqC1ziMwzkeSDYjXBb5v08wjO/13Y0h2Ja3naUjCi9CzZO4H640nGnBnsAOxSvLge1CfL16dqe56+rLV3X0fa6/BfUziJ2pT3rFz8Qz78ezv1EKA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY4PR1001MB2230.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(346002)(39860400002)(396003)(376002)(136003)(478600001)(55016002)(4326008)(86362001)(316002)(8936002)(2906002)(83380400001)(9686003)(5660300002)(54906003)(6916009)(186003)(956004)(6506007)(66946007)(52116002)(7696005)(6666004)(38100700002)(66556008)(66476007)(38350700002)(8676002)(26005)(16526019)(1076003)(44832011);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?kmCbB7YcIAkxobaIbmQ88NLu2x0tf8pMnbxZysqyxOMFUKHmBvsE5FcMdaaX?=
 =?us-ascii?Q?vPeTl+n8g88m4ecJWmicprq01UDhFQ2vVxOFI+igIOiqR+jnDP3ULUY44gwg?=
 =?us-ascii?Q?JTNimHlH+1baACq/24reANNVhLWLYlF8LQ7S61z0eWiae68ldnrn/jpyeQOZ?=
 =?us-ascii?Q?rxX4QItXWPFM+UMGzmfZMMmqZdNheAb3kRsYIYzpmkYVyr2dRNotVmDZQCqk?=
 =?us-ascii?Q?3m1X8u37BhOecwWjsFVS86nKRHnjruQFtVT3uZrGUPmGOGGiHvLUf+zNyqKo?=
 =?us-ascii?Q?KUNBs3ZxYmM29jPCYVsm3G+aWLxZxlllvyDuqxQ5ZGPgcpkz4WMVNT6YO2lO?=
 =?us-ascii?Q?iNY4hbdPQq8nHzEFCqTmRgVB6UjGIZ+9SQSlObRBnOUS1lHTYcNBzo+GF7R1?=
 =?us-ascii?Q?fCFba+1pa97jSklVCWziin0+zwigaWIz2FwqKXfAc9uXviUwCcCdZT/yCDeb?=
 =?us-ascii?Q?2t3EP4d4zjpzPTtHUPOeA/VVZfx0UK2rZNGfkUHKI9orubEd8e+M2jrmGiTx?=
 =?us-ascii?Q?FcZ8kvEBzVDpMfaA6h2vHWGxKfwN0ifgFZWYjGpBE4Dk2kqXedgqvx1n2eMX?=
 =?us-ascii?Q?wmSanS2guct5O5L8qbuURQX+bcr4WE9MX9JgTabG3D8/4hpJju3EW5fQ9v5K?=
 =?us-ascii?Q?+GZ2MJ60SAJkna13h+Ok5MgoTo4hSqCUnb2I5Gcm8Fc/Sv63VCyBpERXiHNY?=
 =?us-ascii?Q?sOOHWa1RLveMc8EqE1eMG/Q6CdngENo6tF23FeeojTLLK43m+MKyzvxawNIh?=
 =?us-ascii?Q?mqeOQnrSQiqiMmLqWK2JKTiMscGgv2RqlWL237wLH62rXadvwMTychfNzlgd?=
 =?us-ascii?Q?Y4PFDYxK2cJDhbhSt5+jT8J67kiImNHp4Shc62iAzzWTLx4okDnR696qhPPF?=
 =?us-ascii?Q?3ImtMJ/G+F7yHDAlqD/GPAubZYxAWXfq9BTuBfrDqsBFIjJE+f8ISHYrmxOi?=
 =?us-ascii?Q?83tUM0FXEJs/lEtgeHOmwrmzozM02/E0WSa+Vnk/ocfEG/AblJHw8E9taDH2?=
 =?us-ascii?Q?/e7gNP2WFrRL+YdKLam10YJS3qbUgnPhrgJK/39dv15AajKK3TZ7xZ+ubBaC?=
 =?us-ascii?Q?Mi9iRT2T3kLUP5G6fq3YWQEch1TS+uXnn/4FTNQ4A5BAkNZ3e7JZtOJ45d1G?=
 =?us-ascii?Q?f1FmJh+EchxSZAUdlARjoBZCNTY5mM79X/H0pd+LVsgtrx4Ekk5/iKNlllCA?=
 =?us-ascii?Q?Ef2FHMq4RticfELVyLbUEBBGZxt8ysfTGrUl3fZo6PLVl+lksk3Aga7fWfnY?=
 =?us-ascii?Q?dez7afeWC5Q8839s3rpD5R3TDjkQQ0W18zIBcETu5NxQ/8vnirashrXc/rIw?=
 =?us-ascii?Q?HvMTqU/gsNIZW7PPis3UyopW?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9c82f29-8a56-49e2-4bf8-08d9193f0ddf
X-MS-Exchange-CrossTenant-AuthSource: CY4PR1001MB2230.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 May 2021 14:21:25.7889 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ep2KyE6s5pwJKcL/n7CDqLTnTmoHTS/2CgZQbi5LtSNH07ct5JVtXCag9N7LI14gT4kyNK+YQKeqc35eQxa7NQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR10MB1557
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9986
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 malwarescore=0
 bulkscore=0 mlxlogscore=999 phishscore=0 adultscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2105170101
X-Proofpoint-GUID: lK7BKMdITkNQhK1jA0Ms8zdm_uGacaHf
X-Proofpoint-ORIG-GUID: lK7BKMdITkNQhK1jA0Ms8zdm_uGacaHf
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9986
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 mlxscore=0
 mlxlogscore=999 adultscore=0 malwarescore=0 priorityscore=1501
 phishscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2105170101
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Mon, 17 May 2021 14:21:37 -0000

On Wed, May 12, 2021 at 05:46:16PM +0200, Javier Martinez Canillas wrote:
> The XFS now has an incompat feature flag to indicate that the filesystem
> needs to be repaired. The Linux kernel refuses to mount a filesystem that
> has it set and only the xfs_repair tool is able to clear that flag.
>
> The GRUB doesn't have the concept of mounting filesystems and just attempt

s/attempt/attempts/

> to read the files. But it does some sanity checking before attempting to
> read from a filesystem.
>
> Among the things which are tested, is if the super block only has set the
> incompatible features flags that are supported by GRUB. If it contains any
> flags that are not listed as supported, reading the XFS filesystem fails.
>
> Since the GRUB doesn't attempt to detect if the filesystem is inconsistent
> nor replays the journal, just ignore if a filesystem needs to be repaired.

This sentence does not parse well...

> For this reason, make it a best effort but print a debug message when the

s/but/and/

> XFS filesystem is accessed if should be repaired. That way, if the reading

s/is accessed if/accessed/

> or later booting fail, the user can figure out that may be related to this.

s/if the reading or later booting fail/if later reading or booting fails/

> Suggested-by: Eric Sandeen <esandeen@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
> Changes in v2:
> - Improve commit message of patch #4 (dkiper).
> - Fix typo in debug message of patch #4 (dkiper).
>
>  grub-core/fs/xfs.c | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index bcf281cf80d..6056bf44e32 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -84,6 +84,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define XFS_SB_FEAT_INCOMPAT_SPINODES   (1 << 1)        /* sparse inode chunks */
>  #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID */
>  #define XFS_SB_FEAT_INCOMPAT_BIGTIME    (1 << 3)        /* large timestamps */
> +#define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 << 4)       /* needs xfs_repair */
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
> +    grub_dprintf ("xfs", "XFS filesystem needs repair, can lead to failures\n");

s/can lead to failures/boot may fail/

Daniel

