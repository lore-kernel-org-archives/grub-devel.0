Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q1SrX-0002Jh-0l
	for mharc-grub-devel@gnu.org; Tue, 23 May 2023 10:19:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q1SrQ-00021G-7g
 for grub-devel@gnu.org; Tue, 23 May 2023 10:19:40 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q1SrN-0001iD-NZ
 for grub-devel@gnu.org; Tue, 23 May 2023 10:19:35 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 34NDiPvS020479
 for <grub-devel@gnu.org>; Tue, 23 May 2023 14:19:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=BS5K8UFtRV+Fc7Dabm1cxs1XH/UbFCUCMlTTKLA63sE=;
 b=dMzQLm6Zucv88nj2mOeaFRxEmn3s9lan8jcTvM5Qn+FNmM/jrkVo+pqelpWs5tgel866
 y2ehHdc/lqf4Y6hAcQa8+MH7JjeKmWvOYCAJF3YJ1xVDKUrg9t2iCIxVQdSmJ3KGXiXA
 Coyj4HzkRVUotquyoUsaslP4mjrA3a2/8O8Ak+U/VsC0NxWdx24/8Ufr9nIumD9HMEaF
 z1yHSl9nrL9XaNmYJnMIs6RtMCEqUH3mIMfm1KGzgPzcnw4lO2pHdMPYKYNxdv4e5W8H
 GssHOzs5aNXyosNw2mSxjjLeXVRR4t7lWjJKK18uZknS9IWUOjMJSTgaIB7gprUE4AEo Lw== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3qpprtn795-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 23 May 2023 14:19:29 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 34NDAiIU015873
 for <grub-devel@gnu.org>; Tue, 23 May 2023 14:19:28 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2172.outbound.protection.outlook.com [104.47.59.172])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3qqk6jd3hf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 23 May 2023 14:19:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Yb0MceWjYVQhyYnKMvYXW7GYYhVaTZ685dkaiDr5nlh5BRoLcGbDR8m2FbDQhjZNYw+cM5BIBX4y5b7oFMXiTtOsUzNFX04C35ddjx3ZfYcDAzC3xgS2g7G0qokBHdAh/t+/wWRWnptOEYePno8odUJW6h4BEzPKKpTrmuDyoyCrHelGC0n2mhRaLzbYcvVNi5d+RI32NQCxEHeWT8m0nJxXFPMgs0/T8zulS+zXEAwLH77Z5KQQzJQk9godrIFe+uYvNsIzoSaeXvT2sBUZCNtqqhba+yShbwyDymnDR4J43wSP/PX598tZBfRHDy0TA7fUAOGWY85En0pMlcXyPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BS5K8UFtRV+Fc7Dabm1cxs1XH/UbFCUCMlTTKLA63sE=;
 b=l48RY87bCRen0vgsF0hPDIp+GK1yFesiZML6tFZkD7BOt5PebS+14wXQFdtjREkHrzH3FkwMyVe72UwjN0UBBnT0VA2/dEH9S4YTvz+8om8CaXaST2kEPTpuKq3VPA5vr1UQTdLdCq3yIJhZVmy8V31tyogTGM+YIUFDxnogEpOqvIzD15mrXflqB5kUxXUgNbWzl8DSOV42FdirC68a/DXZw1ASZtcknIvdlhuU75DRKLmEzqU8t491C/hC+ruvyuiV59xCeBELFDl/kzymm8YkdWmI4wCqPLZ5NEoG5S186axpHuhI40joRgdvxgzc4YkgtjvEYZu0zfC0ry7SKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BS5K8UFtRV+Fc7Dabm1cxs1XH/UbFCUCMlTTKLA63sE=;
 b=DJX/HQ7ocXUmcyWmS0Xo2rxSJ7aMy0bHp5+wOXnJuBI0t9cKIfYUqpZ4fPblORsp4aLw7TkJbbwjj60bwNC0EWpwd7rAXhcSEV8L8dMR8xtbWWPCrP7sqdMnIrDFtJB7iyOjgnajGb6vwsgM2m7y3w/IbxQXl9zxms710hdb9yk=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by IA1PR10MB7264.namprd10.prod.outlook.com (2603:10b6:208:3fe::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6411.28; Tue, 23 May
 2023 14:19:25 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4204:ec15:178:b2f9]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4204:ec15:178:b2f9%5]) with mapi id 15.20.6411.029; Tue, 23 May 2023
 14:19:25 +0000
Date: Tue, 23 May 2023 16:19:18 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Address coverity untrusted loop bound bugs in
 multiboot_elfxx.c
Message-ID: <ZGzLZqZgr2LEn28f@tomti.i.net-space.pl>
References: <1684788769-21297-1-git-send-email-alec.r.brown@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1684788769-21297-1-git-send-email-alec.r.brown@oracle.com>
X-ClientProxiedBy: BE1P281CA0034.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:22::16) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|IA1PR10MB7264:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d0e551a-89f4-41dd-a238-08db5b98b622
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: aLt2/DagGxSaksYg7QygtuwjnLpb7mXZnfbfOS9L2JZzIPbhLYNWApcqDW96h/PkROmojBI0jgp9XAkU0YfvtDeBfngxXvImZdW8mIyykm1NeAuHIDzXGR0f/6CaIXWOVXjRh3ByPIm2S71XEW9nT/e576anVvQ58zd2I1LcYs2H6MB/S6VIkeSfTnqaBVsXrsLj1x1ndI+/13WJpLSzlKINo2lfbYa5c4bve7nV1nMiiSg5ONtj395nQl6P1mkVJblnpgEYrMEjW1wl/OxJYzkuAgxJD3MdLUg2L4LXuUkobRvvaNa1rVCPUPIUsrXUOr3UuSPv3J9fH17nQ8KDz0qzCvCAMBNInVscSdBVPdKs0k9rQ25YS7LBjtIQdQM4F3Bs0MWFhHPB8eRdoKzDgump+j0Er0R2WxXzHg2jr+lFTrZIu2XH6qtup4jv5l/iWsxVUYMxajii+3+x4d4fDIpjgNkHYh2rlH4+/2bJBZAu9zaTIpYpycke6RIZM320iwGyMKRmE9qXmfDjAr9UuQJnGh8zy/55BqVTBiYvwEs8QBn3vx/jX9fZIzYD4QEQ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39860400002)(136003)(396003)(346002)(366004)(376002)(451199021)(38100700002)(86362001)(2906002)(478600001)(6862004)(8936002)(8676002)(6512007)(6506007)(44832011)(6636002)(316002)(4326008)(5660300002)(9686003)(6666004)(6486002)(83380400001)(186003)(26005)(66556008)(66946007)(66476007)(41300700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4E6XU83ARLMiTzECW8UeXLlkixhHDbVX4nueCkIpEybDKOsoLgVdqovXTbCS?=
 =?us-ascii?Q?WHxyNlO+2g9mCu6uzzfEdUj3QtSMTj6Ua8RmJyC0OkEJkwrufgenNUf1jPCU?=
 =?us-ascii?Q?aMP45i5CoRNYqCdUyiBqyWm1wN5AF35bz7+AsXsVzClEzmMBnacGMQyDgvWd?=
 =?us-ascii?Q?qNsQIyuk4RonHi2Ll3w6yOmWMbbkhdodv0Ta4aL3rKALmBtAggO9Hy5s+rTK?=
 =?us-ascii?Q?1+Zw7ryNjCe8B4Yo5eoNYTO79A7g+wb2CPjtt4E1BWHETbDM71n82lYP8jtk?=
 =?us-ascii?Q?lciBZHnEbhrCkuKqkjwlZC6cINA+4EEqUWhkypA/Pj77J9pmBUv/NeJdhNJ+?=
 =?us-ascii?Q?AJgjQ5nDJ1b7a1UmAkyvT52aBnre7nqcfowqbygV2dsKFAP1ZqFAUyzo4CBi?=
 =?us-ascii?Q?OzJQpBT0ISGf5mYHb2XdKnWxn4tH5d+d7rJwb5RioPne6FdsZNFbJbn6LJDb?=
 =?us-ascii?Q?1aETnuktyHa+kpbDBZLknuQGvjhE3hJy6rkrxIpWQF38RYJU+XzbFIcPgdtG?=
 =?us-ascii?Q?qi2iSPhLTAGsMmVS7iG8aYulFw3pcdruDm6hAFcQCUS+NdZ/BmD6Q/IEiFcV?=
 =?us-ascii?Q?tpmNbcz1cOQhQWXoGdQiiuUa/EzNQTyfVFZDjLgjchx5bD5Yscp3bpys3FpJ?=
 =?us-ascii?Q?JDn5VEMm8jtl0scn16Cr4/cGvXYFF4GN8BCSG4y2Uksoj3MfhPle2kxnURjT?=
 =?us-ascii?Q?wcmiJpCk1zKEvJCHwEXDnmeRFkNXsz7KsSuKobOlCXHPl/2eQHDS/IJth22r?=
 =?us-ascii?Q?lngWtr56EdtMTxNM4mMByWfezkcXkbm6D2i1d1VpgZhWg681RBlgHJjZQTm/?=
 =?us-ascii?Q?sm63zwaPfOtERd/8KOTYVhDQu0u4sp//GN6fql+x42E/TLc2c2pAhir5gD3H?=
 =?us-ascii?Q?VGkR/u4pfKC4+avx7eRbsDjs5Afxkev4tR3F+evJlJKYwloGZfFL16vPw9JI?=
 =?us-ascii?Q?eFQrQsCmIAcYBQTOE07DPfnpcdwt7bflbaHA84gQe7ZwqsMAzI2dVM0O48hw?=
 =?us-ascii?Q?pR5PLpB7re9MVvlPpgj4gEq13KuKakHIJbNEurA28mcP5ExSdk5M5agBh2QG?=
 =?us-ascii?Q?4PhgU0IA9U569xbiXciH5yh7VChsv5Ief6Y7aNbvwn9F1/iVUqxnEqBJxxmv?=
 =?us-ascii?Q?FbDv1dq0/u2KRoe5/1oFYgIjAIle0wyhYTi3Z2zMLnLPA3+FHcNQ/lm5m0/l?=
 =?us-ascii?Q?or+d6cQaHSPv2cMG151dPTvHYdOfmxlppY1RCZu3RabP2+d+GkH0FneQy71D?=
 =?us-ascii?Q?DYV7NV76GCmPcbmb9KYSnkNgHvikvu4TOXaDgvBJTQig+0MT/AK8wwblDgfm?=
 =?us-ascii?Q?6KZQh26y0dFtCWu5Ze8Mv4RnnEAACizOG5Yx1LHAKW54az17uvh/mv+coDVa?=
 =?us-ascii?Q?EPIR1AIEBsZ4BLNDCIPUjD8DOJ0I8xFPtRWXMmwurz5na5P0yO8V1UqH1YRH?=
 =?us-ascii?Q?1k08NWwIDSsYX33rsAJC3M9m0eh/RyGHrbnCxZ6uKD9FSiKfvCs2aUKuGGfw?=
 =?us-ascii?Q?lfB5Zxipryo9vaLsAKLK/2+wWeMJyh/qqfQCEyYGYFp4y7IE5PMCESkHpuR/?=
 =?us-ascii?Q?rUEyprNHynaOanXALlBkW30T1OHtfriR03HhQ8Br?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ReySTBMaPy8GRy7E3km1KAUTfmVEvLY8N5mrxrjpmkJlTIp6ptWZ5d5OvBa/tMo9g154luVH+HgJ4onl3mbixFHWN2NL/SWoQrwaRGG/xMaeVqA+zsM/g66ZxVjxEs6gwTr8btlBNg84dau+zZw6WvwLuH1QwVlbmKIkCsgbHQR70ox1Ynyc4HciiqDm2C5fLpK3lj/Ttha1wjMRHUVaaWq2g/xlTMBurHq7rLo3hOBtIWGsdUkCeAROZcGr6ZC1Yu478NByw1bGzSi9vY7+4Ut05glX446B2qBGMeT/lKtpzRzP4HybVbSjablVhEqr3qGJvQR2eZqzFdFYozhC3IZ/2gc/EsNnX5O6VAG23gYtNgXCjQCUcZefJF4T97FckQgQDnnvU/xM+eB3/8CdXAO6UnzM6QqJJaa9yJQZX57p0S1aScSbK4Ol91maCRo4IxxUXmva3R7Uz+aN8S7sbqCKm1aMHT0+eaeYeKDcbylQ/cz1mVnqE/t8on1XpIHr4OeLhhwPns0cUwInWwMTcm3hyy2wB4m5R2aydHq7Mfx8fFOiwMyr2k0tcRgTr0rFplcle6iZXNuzE2ZaBcvp7hRHmx4MEUGl9dz6gtJAChCnnesgIiqUM8P4Hzu9oQDfle1K7bLYSfU5RRRW2FAb27Od2fRif2Z7huLjQ7hqWLNB58kjPpWD1KDVQpxcrPHa648nK2iN2cjKtR8CiJnF+lG/Zmj0zX6HTFCCuzXYIYJTXW3M9Mfx87C0iIEpVkbv
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d0e551a-89f4-41dd-a238-08db5b98b622
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 May 2023 14:19:25.6522 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DKAhtxyg6OcHZ4CZWG3NHvYQydobyrt0STU8OsZi9sq6LPqlmIxxPy8M6RYyiPYk7AdEa1ml/1o9VwtT0RJEqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7264
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-05-23_10,2023-05-23_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0 bulkscore=0
 mlxlogscore=846 mlxscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2304280000
 definitions=main-2305230112
X-Proofpoint-GUID: vmWaFlC-PMMt8juGZHP26_D0EzmGeehw
X-Proofpoint-ORIG-GUID: vmWaFlC-PMMt8juGZHP26_D0EzmGeehw
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 May 2023 14:19:41 -0000

On Mon, May 22, 2023 at 04:52:45PM -0400, Alec Brown wrote:
> Coverity has listed two untrusted loop bound bugs in
> grub-core/loader/multiboot_elfxx.c. They are CID 314029 and CID 314038. After
> testing the first patch, the CID changed to an untrusted loop bound for line
> 244: shdr = grub_calloc (shnum, ehdr->e_shentsize);. I added a second patch to
> address this, but after making these changes, it reverted to the original bug of
> using tainted data in grub_memset(). The third patch addresses Coverity's issue
> with phdr() in grub_memset() and reduces the bug to only having an issue with
> using phnum as an untrusted loop bound. However, we can ignore this since phnum
> is already getting checked earlier in the function.
>
> I've also bundled a use-after-free patch with this patch set at the end.
>
> Alec Brown (4):
>       elf: Check program memory isn't larger than allocated memory size
>       elf: Check section header region before allocating memory
>       elf: check program header offset doesn't exceed constraints
>       efi: Fix use-after-free in finish boot services

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for fixing these issues!

Daniel

