Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mdxep-0005VG-MB
	for mharc-grub-devel@gnu.org; Fri, 22 Oct 2021 12:44:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47228)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mdxem-0005T9-BR
 for grub-devel@gnu.org; Fri, 22 Oct 2021 12:44:37 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:19686)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mdxei-0007y5-Nh
 for grub-devel@gnu.org; Fri, 22 Oct 2021 12:44:36 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19MGYlMu029481; 
 Fri, 22 Oct 2021 16:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=q15V94RqHpT6B58hZ3s4CyZI+TyfS8T0Ke57BcknKpI=;
 b=Ztk+6YTtNdUtyWJYMZCuRxK54gdcYemIxkI3VBAQyJJMYw5Wj6apCeFs+ffas829+mXW
 RmBl53gu4dwqc7dymRoXEYEp5vM28CQ0m/8StgySWby1TpoXMS4la2Z7XwLWPuPKLcik
 Ra58ofDZqRX5wEh/MGmx25c6ZHqJbuhMw7rDhIm+zYUmI2DOVzp/GE7xb3ehqkisvVkD
 BzPFTAMXMkeIDkb/wxhacRmjN73nYDCw2gEf3y6cVggPE2SqlTc6XgLorKyWFVexZa+x
 LAvO+bfyKGe6zI1wU2hr6timjG4k6LyDjo4fWIVxOg3PXkOd8pnj3NDXUNDl+BoEkTJp BA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bunvd34cu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 22 Oct 2021 16:44:27 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19MGfjoN025565;
 Fri, 22 Oct 2021 16:44:25 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2172.outbound.protection.outlook.com [104.47.55.172])
 by userp3030.oracle.com with ESMTP id 3bqkv4279c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 22 Oct 2021 16:44:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=n/TJqGN0zZ5oYo9qKcDOn6+SdeQHXYjRQQBjUI3LhYCmmYj6Q0bpSKmtpJtNNBqm/dRaWq18SK5E2ZoBwVopn241sFcLPUjQikez+3cEXRudSR60i5XxBPJAJrEFF37pZT9C7lAX6bTEqOMEq/TWwry95H4AMGbV4Mh6lCf9ivHnqpV4VJNK0SUPue9xOITw8fXXhit4wX1mO9Uvcg29GKbyqt+ZhoKp2To60WUR+fPGJd0R9RuBwFT/CpoBOzbN5AILwD7i+Ez12C4qHEd6QGoMKTAYD1D6v45RAUC8Dyc66FTMWo9aOAWh8naIcY6KEozQihNELPKFlYoslHEWAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q15V94RqHpT6B58hZ3s4CyZI+TyfS8T0Ke57BcknKpI=;
 b=eSm6j0RpykDfPRSVD5D2rxokjENsTh545+fCsH5IBDWz+UpWJFL2tAWDYjFPOm/kB9dHIanGotG0D4vWOjnHBsTreqvvf+Q010FaVHgCJ/QFQ+IXM2aSHYVx3/8EWDqod2En8c9a4auQ/CSNnYcUBZ/5ZJptro/o/Uo8aHFc6a/wSMUhjqzQChOeETxr6/TkaAFWF4NY3WoxuJs5MW2f9ybqsO6MI7vPwts9A6L2fneDg37VmsulUBe3ukP2CZL88VbkOTwHtacK+kjm6rJN4qm00aNNNQS0ASjsQ10oB1ctxPxFJsmWcCXo72oeuIcJuEkVm5w2rvqL1dkEiXQHug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q15V94RqHpT6B58hZ3s4CyZI+TyfS8T0Ke57BcknKpI=;
 b=PxfV7WqUVRaBbTPnvnd5CIANyhHHGnnHxp+6wFZwjoW/7yrQVc0seQPYoOMSvGt02qobSHz4sYmhQl1iZjTWGvVPGpmV33EtRxwQwaSioH5bMoqgF2MVkfLTex9Bk0hjPn4L2pL/BqZQkSMp2sqmncdoRzEm/NHzdQFLRhzI274=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR10MB1261.namprd10.prod.outlook.com (2603:10b6:301:8::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4608.18; Fri, 22 Oct
 2021 16:44:23 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4628.018; Fri, 22 Oct 2021
 16:44:23 +0000
Date: Fri, 22 Oct 2021 18:44:15 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] bootstrap: When a commit hash is specified, do a shallow
 fetch if possible
Message-ID: <20211022164415.lsh3f4v3yofxcmqf@tomti.i.net-space.pl>
References: <20211021174919.895813-1-development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211021174919.895813-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BE0P281CA0030.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:14::17) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 BE0P281CA0030.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:14::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4649.10 via Frontend Transport; Fri, 22 Oct 2021 16:44:22 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0def4fd1-b662-42b2-e57f-08d9957b33dd
X-MS-TrafficTypeDiagnostic: MWHPR10MB1261:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MWHPR10MB1261B1F87FEDF5A5EE668D94E3809@MWHPR10MB1261.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Q3lqTfnMCqhrpvpPW8hjOyOsNRHwIEL4Gf/1Sp/Hv+U+Wu0iRgGZynRZFmwoymSiFxUY6G5Pw9JTj2IS844IhD9VqyUvMZ2HP2cWgDAchG0+NSKRfx7hToyfhC00M9Fi4PQWTcaf3YfY8uhkRf9FIbA/E6vvyyGt1btj9+P34GKqLUWg6C50b08PIwVrAdmxjwzB4ywoUCFvpJfySscxAaqlv8NjRUdSqXtEqeNinMGeCMxGPp6MQ+8fRS/ImT2dVqjjrLAZ9GwSskRJh80HJ6ZlfSgl3k6/4MGKFXf7WkYsMPzOspIdPJxavZJ76KiyBKTTxnwkcDFax5oN6fUdRlVojLhdcPxmxGSFsFhhQ45CDnoHr7sRnP58id8osmTbN3Qu/W/SaoFgl5wee3eLbVfd+UlywJWYhuxolZBlzpObddFaPR5hiHfKkReZa/2d7Ob38ui6OSwLOeP2s0vTi/uvmhGawZalgHaXkkwsEjpRWTkrNoo7RR8+oyYn7V+ThR1n0ef27gO5LFxwtISrnI8NcP/vS+s3EYFGrmqV4Ia7H32Ol/y1/N/btmWHZ2tJNihTbhtDPAJIT0VVFt+1IDD7M3GDxZRTt1TnHyHaKQhSoWuxO7ESMoS54dNANO5REOCWxYyMtSBd8cZWmc4ZQQ9kFzjc7i5ZyHU4gyeCDymShu006hRBnYxSeoPA/K3dTEV0YSbZyd61dexvDSNFs8YjgN/N+qxoVhP12bV1o6ssKk7TTazWLtF2DzbKYsZ1BOefhUOl/Xgipi73zq77NAGWdVc5KQQIDM99YHJtOnmQE7ZqnsNdccEnhNKXMb+ef1N31eFDvOkBlyqLc2e1KA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(966005)(1076003)(26005)(38100700002)(6666004)(9686003)(66476007)(508600001)(66946007)(55016002)(66556008)(2906002)(8936002)(7696005)(5660300002)(8676002)(316002)(44832011)(186003)(38350700002)(16799955002)(6916009)(86362001)(956004)(4326008)(52116002)(83380400001)(6506007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TLA7F0gVxH8otXXNS4qC4U6vFg+pX7u1xios0JwrOlzsnaZrcP1uAYijlVTB?=
 =?us-ascii?Q?e1GvD17MKpYp1klMT9R6iWdFlxj341PuUp2XOr4Gc0pZauFYnwen+rts8IHi?=
 =?us-ascii?Q?8V+7J923U0dTZbMiXRosPRy6rLPmi3F31cN76Aa0XC0Lzqz6l4HZJGsOU95/?=
 =?us-ascii?Q?wUiHjkAbnzGv/NCdcn/QgTzZKC4IKEpyoNdJ4xKNmU5gW+rfEWlMFbyJyNXG?=
 =?us-ascii?Q?GhOABugqOX1ToWUs9AERfQj7JxjBztjuGbZIe6oV0/vRy4N7pOiI2mje3V7F?=
 =?us-ascii?Q?VPCcfYJFE7aibI/KE3KpW9kPJUntgpB5bCTaresHFmcCLmMD4s0HjKKClLUF?=
 =?us-ascii?Q?bPiUPjV+5ZFVS3YM8fAJ5osQ9AzyqC6ytpnLOgKHHh+t13jg3AFgJg8y3jMr?=
 =?us-ascii?Q?YUTZhho9CGw3YDue2CtJY0PBAjuJJt4/v++4Mb9JZGqA0lwt1y9uOKIphL9y?=
 =?us-ascii?Q?wtxf2qPEAL4C+P79xJ60knMnb4nb6pWafcbzxYgbOG1O5vqNFiJF7iniib/k?=
 =?us-ascii?Q?hjcGfU24BqKjia4iFjt4frZE1Lwe3uM7BBiGZro41ZvDlM2Lfvg4UPWhSflb?=
 =?us-ascii?Q?LEY5Y7NIGfBZB/fSpvMN8KN8XgjilwQvXVr5UMfF+yrTM8cg0CQqr0dyY1Od?=
 =?us-ascii?Q?/i3fej+dhfsqaa726GIWTcvpIHiBl6m8RgVjnK4CRsiHaMfjWaHvxEGkYeDG?=
 =?us-ascii?Q?+8Csu2oP/El37tebMy2rl8752ojgRyIyK6NWpdDChUftwaf2TzyZt69zBLnj?=
 =?us-ascii?Q?uoFCxI7xnx3eEnoSitljdYGm0agZbhDKLCo9B+VTEveYMeu77ovXUVwdZQ1m?=
 =?us-ascii?Q?G19G4mUimEH9OIWQxZF1vhEdAewCuXBQPLO7dgnaYOjzvlmKUmBl83BrrGfU?=
 =?us-ascii?Q?SjyUWREhxVu6nEaao2pT5YZvV6SEWcEDQnxRMKYjZd74oQSDaCdmzKopGMGL?=
 =?us-ascii?Q?RBT72QRBoAy3dusygGy5gh08jv4peUHabO6izBhZR0QplrY+ykIv1+OvKsZW?=
 =?us-ascii?Q?s1Qy34SlOduPDKP8y/galQi3oPhmPFoKMEwb78sL5e2yqgkVOVAwcIxBaF9j?=
 =?us-ascii?Q?wFO74hkaH3R3lnea5yzU/FfnzEq8CzGVnCTYwOpIznKDGMsG3Ao3IXsv3xSB?=
 =?us-ascii?Q?JWW1/u03EqVNKcklBA3WVFGeecJ3cKAOIlicZzdCfKN0q3COYzgxDL5/lHQu?=
 =?us-ascii?Q?YZs6u5CVKcCCpjiyuniPTznqA9hx/OoXzEee/tvN3Io9Y/K39khU+8/tnGHj?=
 =?us-ascii?Q?kFCVAWVSwyaB74klkAJdikYtmG9jDi3bw75u2/xnzKH7crS5IF2uFFrWczp/?=
 =?us-ascii?Q?1H7GZEL73opA3qDGxGTAg0CP?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0def4fd1-b662-42b2-e57f-08d9957b33dd
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Oct 2021 16:44:23.6099 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: daniel.kiper@oracle.com
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR10MB1261
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10145
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 suspectscore=0
 malwarescore=0 bulkscore=0 phishscore=0 adultscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2109230001 definitions=main-2110220096
X-Proofpoint-ORIG-GUID: dNlSUFAtjkx_mI8Kcseypm8cijzUJ42I
X-Proofpoint-GUID: dNlSUFAtjkx_mI8Kcseypm8cijzUJ42I
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 22 Oct 2021 16:44:37 -0000

On Thu, Oct 21, 2021 at 12:49:19PM -0500, Glenn Washburn wrote:
> The gnulib sources are large but more importantly have lots of changes. So
> initial checkout of the repository can take a long time when network or
> cpu resources are limited. The later is especially acute in a non-KVM QEMU
> virtual machine (which can take 40+ minutes compared to <30 seconds with
> this change[1]). The problem is specific to how GRUB uses gnulib, which is
> by pegging the desired checkout to a specific git revision. In this case,
> git can not do a shallow clone by using the --depth option because git does
> not know ahead of time how deep the revision is from the tip. So git must
> clone the whole repository.
>
> However, there is an alternate method that requires support from the git
> server[2], namely by asking for a specific commit on fetch. Refactor to use
> fetch and fallback to fetching the entire repository if fetching by commit
> hash fails.
>
> Currently the git server hosting the official gnulib git repository does not
> support fetch by commit hash[3]. However, there are mirrors which do support
> this[4], and can be specified by setting the $GNULIB_URL.
>
> [1] https://savannah.nongnu.org/support/index.php?110553#comment1
> [2] https://stackoverflow.com/a/3489576/2108011
> [3] https://savannah.nongnu.org/support/index.php?110553
> [4] https://github.com/coreutils/gnulib
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  bootstrap | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/bootstrap b/bootstrap
> index 5b08e7e2d..914f911f8 100755
> --- a/bootstrap
> +++ b/bootstrap
> @@ -665,9 +665,21 @@ if $use_gnulib; then
>        shallow=
>        if test -z "$GNULIB_REVISION"; then
>          git clone -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
> +        git clone $shallow ${GNULIB_URL:-$default_gnulib_url} "$gnulib_path" \
> +          || cleanup_gnulib
> +      else
> +        git fetch -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
> +        mkdir -p "$gnulib_path"
> +        git -C "$gnulib_path" init
> +        git -C "$gnulib_path" remote add origin ${GNULIB_URL:-$default_gnulib_url}
> +        # Can not do a shallow fetch if fetch by commit hash fails because we
> +        # do not know how the to go to get to $GNULIB_REVISION, so we must get
> +        # all commits.
> +        git -C "$gnulib_path" fetch $shallow origin "$GNULIB_REVISION" \
> +          || git -C "$gnulib_path" fetch origin \
> +          || cleanup_gnulib
> +        git -C "$gnulib_path" reset --hard FETCH_HEAD

Is this hunk from gnulib upstream? If not I would prefer if you upstream
it into gnulib. We should avoid custom patches for imported code as much
as possible.

Daniel

