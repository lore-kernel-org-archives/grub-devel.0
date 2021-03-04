Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHsGw-0003Hc-4P
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 13:00:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56454)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHsGn-0003HE-HQ
 for grub-devel@gnu.org; Thu, 04 Mar 2021 13:00:20 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:43686)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHsGe-0004NT-FO
 for grub-devel@gnu.org; Thu, 04 Mar 2021 13:00:16 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 124Ht91S139545;
 Thu, 4 Mar 2021 18:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=rVxqNCTiw6g3tIM3idiM5pkBaEnZMf4joo0FJVkJ0vE=;
 b=QgzzliUojXIAKkqMOGzBFSA5FJXv5ChCQqLzWoLrLRXjUstwOAROwk8VM2vZjQA05gQD
 AqxcEWjBeE7FiRccglFZHYWyyhB+TvctYcCgtZSZkclKDMQVfMnHo5vdKS+csx7l9Tb3
 kIMGJ9/GhmMETc2WeXPeWlvgyeOx7Vm1mUFhlzMYU2aGPRKG7zwXkZ/PLKemORENGGqH
 gM3BT69SdeNPqf37nqOiQbbm9ozoLf4K9jusKaQHG9o97JLrz/tfuR65k3OZ0uBqmSYg
 b7iMR3L1ObytsDw5ZPbODP5YkUxfpUEWTAd0vlHiR4fTVGVn6476yhPjjH1NL/X5UX+A 5g== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 36yeqn7wug-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 04 Mar 2021 18:00:03 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 124Ht73k106773;
 Thu, 4 Mar 2021 18:00:03 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2105.outbound.protection.outlook.com [104.47.58.105])
 by userp3030.oracle.com with ESMTP id 37001159h7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 04 Mar 2021 18:00:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gkUK5DHhFLid0S10MIOOBwQkFdFxelOZalT/4zIxVVm+5EBBWGBVQWldBrPko0gfop7dpfp3nzbMQfXIBKudA+vVJUwW5PTwzn+8n9IZBbkjd8WPH9kGUtbbux2EV/ZcJW0EBQS3kscNillJNu+xhM0uzhIE6K94nBJN63kAkbrIWP14KWqasbxngwOvxfw/jW86khUJmdU6NP30k9tbFK7RiFTGWOT4Lu/2wSim78NzfCXu5s3wA51bPqbcRUORe/X9YDXr7EmSydhJZW25wPIAI7q9ZvO89R58aQzOUZoNBr24FeNBf6k9XBywxXIGoF1yS6k3kN6rfxp59de7Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rVxqNCTiw6g3tIM3idiM5pkBaEnZMf4joo0FJVkJ0vE=;
 b=bBIWnGChfVEI9Wq34hHxJPkxFc9HUx2ak6rgG8dHbkqS+LGWMTcJh8OlsF+Twt80PJ4khxrdWBrFTzgiTicuNTuYbVmYdGjqG5hBDKiJ+M/fknianb6ZAqgrEHtnfbooG7Lith5DbWBWMql8kZEf9aKSE4HqXt90SfLgUi5MyXa4BPslgDQI0+6IPwbpY+Mr7Ci+4SRT7/Cu6/pB+OEgcrCnv1n/HRx0AyCyUVcylS1RfMxz7YfmytsspZZgcWDi62pyfukO+fS/LNW6+nSFtIBCCFaJ7RqQMA18Nu3On64eNPz7fnFPLtCauVnidGzPi8qmLvyH+jBY6Z5BidOqyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rVxqNCTiw6g3tIM3idiM5pkBaEnZMf4joo0FJVkJ0vE=;
 b=Sc2ttO66zS62gbf0xejHG53WkI2kfSuBmZ3FPUkYRf5TgUjWlsrIPkQWlLnpDhrPIOQ6fZPYS9nJVIJKjfKKOGChFUvDvpmpfV8mTatMUQoVQcSQZ2UOtqXcALG9TG12YtLQdoxqPDD+ouUiq+03hhTHdfa+gSLgreIzDZk5yXM=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3732.namprd10.prod.outlook.com
 (2603:10b6:408:be::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Thu, 4 Mar
 2021 18:00:01 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Thu, 4 Mar 2021
 18:00:01 +0000
Date: Thu, 4 Mar 2021 18:59:53 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v5 12/13] error: Use format code llu for 64-bit uint
 bp->blk_prop in grub_error
Message-ID: <20210304175953.kk2n5nucubqjchei@tomti.i.net-space.pl>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
 <1dfc86c840fdefa3ab94a97d8e8fb63c788b9999.1614820843.git.development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1dfc86c840fdefa3ab94a97d8e8fb63c788b9999.1614820843.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM5PR04CA0001.eurprd04.prod.outlook.com
 (2603:10a6:206:1::14) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR04CA0001.eurprd04.prod.outlook.com (2603:10a6:206:1::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3912.17 via Frontend Transport; Thu, 4 Mar 2021 18:00:00 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: fcc43745-38f1-4594-6772-08d8df375492
X-MS-TrafficTypeDiagnostic: BN8PR10MB3732:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB373297D2E7D6030E21FA6AF4E3979@BN8PR10MB3732.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8273;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: oZQLqz+jy5KujKxHZQd1hXsezNukh1kzsiagcGlDqIgawRqCnZ/MemkygbKI0+gb2fZ2nA4pLYkmGpZaSn0mvaoAkNPOa+QkwWI6Idrp6BPe2I+MwtCWXFfe04GGnS8rl6rT2R5numO3kuawlD9ISiBwa6Dx3agLaiFVh46CALuuwuj8TJt22dTjD1/QnC+OvhK67KJkwESCQaWwCBkAMewtzK+Nct5zWSrn/aqWs4p1DYdp8StuaqSr4mIkCfkYWDztojTVTk5lpbktM2/JBDfObDXo7MzbQAINz4D2s5naB98uAo6LZi5VtGYDNLWS+CLkl+uoLxXWy4pr0E4raYEKqKBqXgDScw3q0cdmbxEoDnunW5gpb6/zAGxB3JzMTMOLTgDSE2KtIEUSUG3yjRlrUBfO3C9rKfkxikg7V3Sjfv6zm6tN0QtblvF5X6dQAeMFOlPWCa9QLo3m+PqmsDG6SuiPm2Sg4ev97e3odDgtdpqaPBeFRSn7+V0rZLx2dXliKGfUHPGAveLcAIGYMA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(346002)(396003)(376002)(136003)(366004)(16526019)(7696005)(8936002)(8676002)(6666004)(9686003)(44832011)(1076003)(66476007)(66946007)(86362001)(4326008)(55016002)(956004)(66556008)(26005)(316002)(186003)(2906002)(6506007)(5660300002)(6916009)(83380400001)(478600001)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?1CCVghGWgIbHKzO2j791WAgRjD8wSczRH9kZZpU3KguKLnm/QZbRfGcYbnVL?=
 =?us-ascii?Q?qbDrFCD2HWHlLPxYbeh3Oy3pWtF94jlV7XpCVSco1f4jcK3AF+aEnwdMA4sc?=
 =?us-ascii?Q?JKf3mE/qsJ05k0F8NghxdbwDIoWK2p2LrciZkFeMMlcDOWceNOEzrzPrbWKf?=
 =?us-ascii?Q?hXhJOns5zp6XKGD3VXPYViZhntvTP/1xyMLGNVJVSElnT7IQGNrBLOJYOaxo?=
 =?us-ascii?Q?Q+re0nOlWorB2q9yRCZM7ZJwQMRLesYZB9nj6hhv4uqQsFtUy3u9pvJJJsly?=
 =?us-ascii?Q?pNP+wdIeSdmSHtRokKZHuJlL4nBu7ApDl/voTWTuZXNTGc69QKdedPSce7s+?=
 =?us-ascii?Q?oU1Cg1WoCHLZalqfRzRCjXUnvG8+v9CignOR0o5wjIxjNHSxeoS1p4usXXOy?=
 =?us-ascii?Q?Z/CE3JGnL7BX0uuyZH6mHMOAT2Zi+L6Q1wbtcNrSSE+HjHW3Fox5xtqAjUPF?=
 =?us-ascii?Q?b5zO3lyDdgG1nO/rl8rildMjLp2hT+nzWwWvFnDyhgzgUvis/LduQQKmawhh?=
 =?us-ascii?Q?ZS3t50oQindoyi0lX6wygRWgBSiIXmXNEE2DuOxdO5sG2Uh7mwE3TKtnknqa?=
 =?us-ascii?Q?fWnDQYJ5AmpIfjixCG8pPFrTnVAv2LuQEekR0nqqeurZtq0Z1F5cUIZuI3VO?=
 =?us-ascii?Q?IxRKz8OIkf0+QkUms6lR+HWe3fxv1AI54ogTw7jEfCEOjTZx505LYnZ9YN4F?=
 =?us-ascii?Q?x3lCX5zmdvqcoRnWbJ60UchmeVcoKSreBfQvrXt5BUmL+4Mt8v+DOCezyNRL?=
 =?us-ascii?Q?dIA4ID7ZokzExROAaDtdaAPCoumkaiorduSbEVTTF+TZLbEXfXiIQeJiDxfe?=
 =?us-ascii?Q?NdpOeAPWrKS0/SSZlOqLcPBn/xHEoOf0ilrd1j2WrPA1cfnDQP9QvgFSU5In?=
 =?us-ascii?Q?xnsv8iZYLR+mA6OLaGtSGMBdXNbGJ8OunbJN8FkBLGLELkYul8L427on2v+7?=
 =?us-ascii?Q?adFNs1/U9mBtZ5umdTKhi/tEIPNxMkkjnysUlFXowh11/RaZFUJV0GFWi/h/?=
 =?us-ascii?Q?xkGjHy9CB875lRSMFEzN563onsQKt/l5JyG692sZU6IQzzA1KejgA9lPFZ/G?=
 =?us-ascii?Q?BrnXr1W9kyzlvJmJ5fTKjAbfEMocts9ZiPiLrcNuerf4OUUI38F06ttuY6B0?=
 =?us-ascii?Q?VmySvWCr0UYvaSzCTil/JysHxigwxd1TVUvLe9IovMHGuBmIG2cbE4mPpDmU?=
 =?us-ascii?Q?z9R+I1iGSTZuMNIq0uw1vqG93WQEd/XwHxr5zZyT0H5MSzbpWV8I4STJYQ62?=
 =?us-ascii?Q?PnuGOuwPaq5Bbxix2IDKarlvvSneJzG0j2BhRI6GoAxHqwbZBf3GPFhO8qFz?=
 =?us-ascii?Q?S7yID586QXbRWkx/PBduQN9e?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fcc43745-38f1-4594-6772-08d8df375492
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Mar 2021 18:00:01.0280 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6H/5vCKLjvkt6droWKZ9lEbGJGjYPlYN11QJBq40OAUT3MFpqMXxSUKeoxcGuyI7pmx8apZQxUfi9oAJms447w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3732
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9913
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103040085
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9913
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103040085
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
X-List-Received-Date: Thu, 04 Mar 2021 18:00:21 -0000

On Wed, Mar 03, 2021 at 07:29:17PM -0600, Glenn Washburn wrote:
> For some reason PRIuGRUB_UINT64_T is not expanding to llu, but to lu, which
> causes the format string check to fail. Use literal and force cast until
> this is debugged.

We know the problem and how to fix it at this point. Though we do not
want to fix it because... So, please fix the commit message and explain
everything in it.

Additionally, I will take this and #13 patch if you provide now another
patchset on top of this one which properly fixes the issue as we
discussed earlier. This way I will be sure that we have a proper fix
for the issue ready for apply after 2.06 release.

By the way, if you rework this patchset please fix PRIx* and cast
formatting in all patches as I asked for in earlier comments.

...and I am OK with lines a bit longer than 80 chars if this increases
readability. So, do not hesitate to use that...

Daniel

> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/fs/zfs/zfs.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
> index b6e1e178d..a3691d220 100644
> --- a/grub-core/fs/zfs/zfs.c
> +++ b/grub-core/fs/zfs/zfs.c
> @@ -1869,8 +1869,8 @@ zio_read (blkptr_t *bp, grub_zfs_endian_t endian, void **buf,
>      {
>        if (BPE_GET_ETYPE(bp) != BP_EMBEDDED_TYPE_DATA)
>  	return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -			   "unsupported embedded BP (type=%u)\n",
> -			   BPE_GET_ETYPE(bp));
> +			   "unsupported embedded BP (type=%llu)\n",
> +			   (long long unsigned int)BPE_GET_ETYPE(bp));
>        lsize = BPE_GET_LSIZE(bp);
>        psize = BF64_GET_SB(grub_zfs_to_cpu64 ((bp)->blk_prop, endian), 25, 7, 0, 1);
>      }

