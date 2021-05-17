Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lidwk-0002pg-Ep
	for mharc-grub-devel@gnu.org; Mon, 17 May 2021 10:10:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52782)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lidwi-0002lh-9f
 for grub-devel@gnu.org; Mon, 17 May 2021 10:10:12 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:53406)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lidwe-00045k-SS
 for grub-devel@gnu.org; Mon, 17 May 2021 10:10:11 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14HE0o3m129567;
 Mon, 17 May 2021 14:10:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=xFNmTuLbvoDGsOpQPZdyETyAaZ9qRg9GyYraeHqJ6YQ=;
 b=gzorjPl/+Pvx4Ax2zgNJ93cSdHMp++oghi4S3Corrap742qaLB2eGHmDZsrcnbrX1iT5
 StALi1+wFzu/RQlWV0kJc3W25MIEzTuByzBOdjGw4jp0fLddzmW8Uc0QiHvpEurMm0bA
 xgtp7X/of7CYi+GX8+PQx4dpYRiSGB55jSIOFHFbbtkqhOeHcHnmFhAcW5JQvB89waep
 N1QBz6aSfHhuyY6IXqL5c7aOXkQVS4i5y9Z3eJ8P6MJ6fvllcRg9DW6/cZtMVl0DfL9D
 suysn3f0kEuhvN7vnSwk3xJiNx9r6l+bP1kfYhw8cRWB/mdevaV7BCqxAO+5h/ji6i3L Ig== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2120.oracle.com with ESMTP id 38j68mbart-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 May 2021 14:10:03 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14HE00Dm178391;
 Mon, 17 May 2021 14:10:03 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2172.outbound.protection.outlook.com [104.47.58.172])
 by userp3030.oracle.com with ESMTP id 38j3dtc7r4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 May 2021 14:10:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nAPmcNSmXm9xw2xBTZMvsa9bZCX1oneIBrrUX03BFrIzb3dYrghe1ykT5EJ94Jrdt6leMhrZvBITmej0vIeaE5un2LSdYVvQa9LzmY7a7i6rO4G7v+8vds10spJRrV8hIg3rZU+JlCoo1FYiKUpTqkMyCEkVG67m5d9msYmd3EuquCAaKZJ6KqczvizE2c2pFcUHeeGQXwZ8lKmdblCwrE+pvXUpiTHQiy9RfdmVTsXtRkjkacetsASLFyMZxr0kXVpmVn3aYvNpJyuGm++6CAyBl+SijEtlx7ErD9WHKSlw9dKnS38bB963TKZx2ROJ294A7oB8SFNRyc45o6mffg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xFNmTuLbvoDGsOpQPZdyETyAaZ9qRg9GyYraeHqJ6YQ=;
 b=lbUDXMtyAwn+qm5de7ULtZ9Q0Jlqq+eOtcWBgsFA+qaOQr+n+m/epmXlrdMuKwf86Utuy+mtvum+KNcI88i1tDI8AKWF83M+iEcqXCGcIWWuowj5m0h9CFMm0gWeuxAD61sGADXbrECaCXD9RzEJq0EWmTlxfgcTvP5Y9/FtIs/1ax7iCquGN3tT/JcPPZApR77R92QiCWuPf8JZxuG/ci1YHEk7oMSCTWitr5yxE4teky5bIYdvarbkxaZBkJgz6Lhc6XMVsJ8XDLWc8e/ROsTtGHb12ch/uMFOKQ24ZLJ0uLvq/BfC8scZHYt/B0jhfHLNqXYgckWPDMorcTlqOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xFNmTuLbvoDGsOpQPZdyETyAaZ9qRg9GyYraeHqJ6YQ=;
 b=r0bQjimG3xbGvvWVn0d7e20lPSmEVQcsk6ct43spdoYie289HjWq+cpqYbxd1lxOVWt3EUiQuQ5J+MYwg7uQekq2yCWmOJ+OAcEsBlwDcShk0ewVnYCVrH02JACdZX9lMm/9/MezrEBoHQBEybpwdHOxgBitLYYz54plFsIT3Kw=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36) by CY4PR1001MB2088.namprd10.prod.outlook.com
 (2603:10b6:910:40::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4129.31; Mon, 17 May
 2021 14:10:00 +0000
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::71d1:56f1:d7fb:bb8f]) by CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::71d1:56f1:d7fb:bb8f%7]) with mapi id 15.20.4065.039; Mon, 17 May 2021
 14:10:00 +0000
Date: Mon, 17 May 2021 16:09:52 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Carlos Maiolino <cmaiolino@redhat.com>,
 Eric Sandeen <esandeen@redhat.com>
Subject: Re: [2.06 RELEASE PATCH v2 3/4] fs/xfs: Add bigtime incompat feature
 support
Message-ID: <20210517140952.6fqyjzikhkmneshr@tomti.i.net-space.pl>
References: <20210512154616.998242-1-javierm@redhat.com>
 <20210512154616.998242-4-javierm@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210512154616.998242-4-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P191CA0019.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:8b::32) To CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P191CA0019.EURP191.PROD.OUTLOOK.COM (2603:10a6:209:8b::32) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4108.25 via Frontend Transport; Mon, 17 May 2021 14:09:58 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f78c49b1-6a01-49bf-9851-08d9193d7514
X-MS-TrafficTypeDiagnostic: CY4PR1001MB2088:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CY4PR1001MB2088E487D52CE23B874E2F4EE32D9@CY4PR1001MB2088.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:2150;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: seGCcKlMg2oOqScaR1j/RIlPmN1SqzF8Ej8GnILT+WrxC+9gsDsnJ/GBPw7aHw2HvwS6WnQKLK4W/Rz0MdqEpJS5Ip4HRAnBDXM6NT3fRQ9XnOnizcFQ9aVEGJ3jca28CXKrq09uSgxQ7YdpNFf/jgLLuXSo5dxxFcRbV9VSH6tUDFSjfycSEoWus7NNOu3QWok1RZH2AmXY0fHSt4ihbikSsu8Erm+A0fFq7pbDPW19BRVb17KUuwEu5TUIs+615qFSFs46BxIDI/qBNKWEbKPq+DfrOHLeI8mwSc7jxpZtEqWekGb5hTP9JW06iBrnlpXRGvgr0lC/4HDvR/jRA7WeEkfbrQ3YEWGgmbzoFIn8m4wcTt+5KPsVTx1K80+DJHcM8ELMvzqcwgfWgQQEJZ0YX9ovpndQ7tDjSpF+8hHP9EfgTyNK7vqUfjP4AtwYUFrKFVGWkKdK4Q4x43arWCoaXGTr9bV/bdZ8LRmivTi8G/N8ftWDXvrUkHRkcu+gyr7k98GRnbNc9q5m1zM1WyPR1AkvK/l49AeF8OpbqoWDasTRcNJh98RvDIFbILHocFEhrwhvEU7JKDAGVHGtW4NpSC8XgodlfGSpwGnrzpeY0BVhoCVkoaVU/bmUJNAJFiGGZjUrrv0CzLVUggfcLg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY4PR1001MB2230.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(376002)(136003)(39860400002)(346002)(396003)(478600001)(186003)(16526019)(6506007)(83380400001)(5660300002)(6916009)(6666004)(7696005)(1076003)(38350700002)(2906002)(44832011)(956004)(86362001)(4326008)(8676002)(55016002)(8936002)(316002)(66556008)(26005)(54906003)(66476007)(66946007)(52116002)(9686003)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?8KKDvuqW8ix+tyB17KgxEOrJJ2SPaJW4DiCoNMei1LFfjV6Wy+LQwg9NaFtR?=
 =?us-ascii?Q?RgnCf/3ukoaZ+xntng942sPS/hVWOa9HGJN6BRI9iNhvtZh9MuYCDItcEpIZ?=
 =?us-ascii?Q?zm8DAde2ItzGJjl8w5HDiq5OvGng2Tn8fbwcvZ10athQfv8+ftxD6hkfMIrx?=
 =?us-ascii?Q?84fVCyrkRX7hrJ4MfnYGnhI2pDexwNSg4jEC4T9jmuuVxiOgCJDZTZKcYb95?=
 =?us-ascii?Q?7XPUkXA0D/oDWnf32CUNvtvYQay8GJUAS3Rc0rtlknYf/PudDed9Gg+Kb42K?=
 =?us-ascii?Q?KhSwLReRcHHlBGd4mZopWb/Zof/XH0HkKqj7HVv8ziRy22OEmKRSzVIFX/HQ?=
 =?us-ascii?Q?WMhgNigwjH+lB2AB470X/34i1YhxhPgt9JWAICpfYHlV5kwWvSt6zQHQv9N0?=
 =?us-ascii?Q?xjjHxOePAl4uFiKJqZVv2NNSILJCj23ZFEQLuma20BE4iyXC5bzQKz0Cx8dd?=
 =?us-ascii?Q?6qKpcX4kplvxyCFoALPtC5CibRq7FRCqB8BMy/dUzSvzmzbUPSjNK3nbcZE4?=
 =?us-ascii?Q?0o3pOAsUAf4fu7ZBRlsKUtc0J3smMtC86x3eTDhwH6o9KB49uQBVcT8lctNG?=
 =?us-ascii?Q?p3+nebUWCYETkm+umvborJREbe0xtjST9KiokYKFdN525pVZH/U6PRnvj6G4?=
 =?us-ascii?Q?gp0Nx/daPZlanXVd2jTgU+R/b5Mq0wrY/yPXybtPhUWhnV4mPNbBl1VG4tjg?=
 =?us-ascii?Q?WEgW5gN5D6QVMq9PXIO1Rm4qPVKwwRuBma29ZIu6k9KLDqDoRjoz0CYLpQ0v?=
 =?us-ascii?Q?44JULOz3wQ2hCsMdTQVmSQLhWIa22vk3U3CYMwcEdVdMsvsvcn+m3pgVOX7I?=
 =?us-ascii?Q?bY+fdbqwbuIdKHbyriFjSs/OjOXsWS5BWJEgC4/k8exUaYi999tO8jovEVFz?=
 =?us-ascii?Q?phyc5tNYs4hsBaB462HT90RP4D0xEpwfsRQoM7KeEoU00NS08eORPo9etLgC?=
 =?us-ascii?Q?6fVee4J4XEueowDV08Khg9lKpDMFDoh7MplxIrmhcMvd7MOKF3lUMqCgCp/C?=
 =?us-ascii?Q?dHNQHvOue8+SPRaxbTTVEnVHSzn4nQUKu+K5RsDW9NBAoO6uEVY54JRzq8ft?=
 =?us-ascii?Q?n6yhJyxv9j7oPldFBmBQJFOF/RMBwwjZ1mnhjVax08ypc8I57MqXc1TwscXy?=
 =?us-ascii?Q?O7Yza3BwDnRg4yLl2+SvF3bdubpeUUvqL5I9HmtoNqqkQ2p3RESoOKbI6KVr?=
 =?us-ascii?Q?Ps1oPiB/k33V0wLXUyHo8OE1Cbro0wSVzmGbKK/ilmgGVqmteqLCaMlvE8r0?=
 =?us-ascii?Q?Zxz2j6UUrb8HlRzzjRgl7MsxY2CdrU9SQJTTarGhHFBjDs+I0npIGbI14HA4?=
 =?us-ascii?Q?B2i3S9PreHTntZHWS9+naGe+?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f78c49b1-6a01-49bf-9851-08d9193d7514
X-MS-Exchange-CrossTenant-AuthSource: CY4PR1001MB2230.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 May 2021 14:09:59.9615 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eYfkVJPouzPI86RAddFvZe3qo1BTAseB4sLMG9VnmlWjiovzl0LDEbkX6hccvSATBCImYD4rZQk/EJI7yT+bBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR1001MB2088
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9986
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=999
 mlxscore=0 adultscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2105170100
X-Proofpoint-ORIG-GUID: hopmYXkDHhuOgVhOpTDImWl_7LkgmOIn
X-Proofpoint-GUID: hopmYXkDHhuOgVhOpTDImWl_7LkgmOIn
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9986
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999
 priorityscore=1501 impostorscore=0 suspectscore=0 clxscore=1015
 adultscore=0 bulkscore=0 phishscore=0 spamscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2105170100
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Mon, 17 May 2021 14:10:12 -0000

On Wed, May 12, 2021 at 05:46:15PM +0200, Javier Martinez Canillas wrote:
> From: Carlos Maiolino <cmaiolino@redhat.com>
>
> The XFS filesystem supports a bigtime feature to overcome y2038 problem.
> This patch makes the GRUB able to support the XFS filesystems with this
> feature enabled.
>
> The XFS counter for the bigtime enabled timestamps starts on 0, which
> translates to GRUB_INT32_MIN (Dec 31 20:45:52 UTC 1901) in the legacy
> timestamps. The conversion to unix timestamps is made before passing the
> value to other GRUB functions.
>
> For this to work properly, GRUB requires to access flags2 field in the
> XFS ondisk inode. So, the grub_xfs_inode structure has been updated to
> the full ondisk inode size.

s/the full ondisk inode size/cover full ondisk inode/?

> This patch is enough to make the GRUB work properly with files that have
> timestamps with values up to GRUB_INT32_MAX (Jan 19 03:14:07 UTC 2038).

This paragraph contradicts a bit what was said in the first paragraph...

> Any file with a timestamps bigger than this will overflow the counter,
> causing GRUB to show wrong timestamps. This is not really different than
> the current situation, since the timestamps in GRUB are 32-bit values.

Err... I think this is incorrect right now because the patch before this
one fixed the issue. So, this paragraph should be dropped. There is only
one question: are the changes here sufficient to have full XFS bigtime
support in the GRUB? I think they are...

> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
> Changes in v2:
> - Improve the commit message of patch #3 (dkiper).
> - Drop Reviewed-by tag from patch #3 (dkiper).
> _ Drop unrelated changes in patch #3 (dkiper).
>
>  grub-core/fs/xfs.c | 63 +++++++++++++++++++++++++++++++++++++---------
>  1 file changed, 51 insertions(+), 12 deletions(-)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 43023e03fb3..bcf281cf80d 100644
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
>  #define XFS_SB_FEAT_INCOMPAT_FTYPE      (1 << 0)        /* filetype in dirent */
>  #define XFS_SB_FEAT_INCOMPAT_SPINODES   (1 << 1)        /* sparse inode chunks */
>  #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID */
> +#define XFS_SB_FEAT_INCOMPAT_BIGTIME    (1 << 3)        /* large timestamps */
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

Could you drop this change?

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
> +#define NSEC_PER_SEC 1000000000L
> +#define XFS_BIGTIME_EPOCH_OFFSET (-(grub_int64_t)GRUB_INT32_MIN)

I think starting from here you forgot to take into account my comments...

> +static int grub_xfs_inode_has_bigtime(const struct grub_xfs_inode *inode)
> +{
> +  return inode->version >= 3 &&
> +	(inode->flags2 & grub_cpu_to_be64_compile_time(XFS_DIFLAG2_BIGTIME));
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
> +  return grub_be_to_cpu32(lts->sec);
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
>      }
>    info.dir = ((filetype & GRUB_FSHELP_TYPE_MASK) == GRUB_FSHELP_DIR);
>    grub_free (node);

Daniel

