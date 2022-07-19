Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oDlux-0005R6-Ot
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2022 08:01:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49150)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1oDlut-0005PH-KQ
 for grub-devel@gnu.org; Tue, 19 Jul 2022 08:01:33 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:16936)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1oDluf-00009m-NQ
 for grub-devel@gnu.org; Tue, 19 Jul 2022 08:01:25 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 26JB5ox2013947
 for <grub-devel@gnu.org>; Tue, 19 Jul 2022 12:01:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=0U1fAYNxDZhWAha49bhsn/HmmSXzH61TfJyo3IiljRE=;
 b=Pd5DLFHdBbthjlLuJrUAF56EzAIWMeumqcwnY2y4Co4mkKI/b5d2R8osExY4E6myOkAw
 9mDe5s4Q+rKZcBx9637BuWSLNt+d3J9Z3j29C1+dl3SKM3fLwCXyI1kxe1iZfLR2wJhe
 NE26D/tx7ILqY1nB1ShGx+L8VQCdKY4L24gnrueFFUYCcnK15jJPlqwiihg9flCAX/Hx
 2zovwXgFQp12J0TMCV2L68lqOFWcm1j1Rx1XaEI+DY2Lr5qhMFthvN3/WgT/i42Lhabe
 UxAHoa24iU50fiF4ZzrGHYXztJlXVQKpNChS/rNCwgWpgGILnlOErDRlfnePOIRaSVI8 UA== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3hbmxs60vj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 19 Jul 2022 12:01:10 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 26JBf8vL039236
 for <grub-devel@gnu.org>; Tue, 19 Jul 2022 12:01:09 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2170.outbound.protection.outlook.com [104.47.57.170])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3hc1k4p2dq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 19 Jul 2022 12:01:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nRDCwnkM6kRtQSEMq1QgX5siy+aDVqb7q2kDnsAGmaFtfBDobJ9tZmqpCAfARsZ5Ek7WFgtNbnOVY4Jv77DNy0h1XicTsXzfugPFJgPWWyc+mi457JKOhwXc3Fycea/x3JyL7PUOQ82aayBAsKvuE/qCconjXvMRZLlBVcn5qddabVyWHuYhgzVtt6xUVQ2sIPsmGZwW6Wtp8gHP6wKC29xYDYazQfHwqEK4WaQudYwU7H/56bK5Ahmtv9pZmvvZQb49eNJH25ak67bzXFkbH0zejwbj/WyVwrqmDVKstcBjyMRB5poyMCb6fp847BMPuB+OFWGEeVhFGdmTEZKtLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0U1fAYNxDZhWAha49bhsn/HmmSXzH61TfJyo3IiljRE=;
 b=MB6wMTk6pTn0cBGEtoGpvA9jljENbaNnwqnmgPZyMie87Q46wEAJaLymtBaZgU7PYKOxXN59mo6LVTnaT+T/8gctb9iNrY6G4j7tj4+wMAa3hdxAkIkF2/4C6jxVYIXBBG0Srf8c3AHrn2NFUwsIpSG7jEFN7rVk+4keoz/rHFks/LPBCoPHBZ44pMeOXAzYwfetdQjM2XOmum7qaAME/p5nN6O/+pa4PS7hviA9sD2zTIkBFUJFyblnO4JhtmYxj8vBC8MH6BAyinw33DjRiGSYc4FjBqTotWLxgqPNZEKWxdAfqifyAZJqBBTiEo0FE8cYaEfINbKwdiPYBwC32Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0U1fAYNxDZhWAha49bhsn/HmmSXzH61TfJyo3IiljRE=;
 b=BTOeOmPEDc4Laj/FXJvFoFNMosBO2xZD17aheTYKAtoTkDM4mfn6BIafmmJoqSKlVn+CdNLOdRXUtUyOLX6rDVEqI96JvUbtWM/IH2GDmv52xovsz1pccOX4roRovm6wveYjj6MSeSMEuvWaN+gOY1SIBqPRuGW7nR6kWSg0Ldo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SA1PR10MB5824.namprd10.prod.outlook.com (2603:10b6:806:236::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5438.23; Tue, 19 Jul
 2022 12:01:07 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::304d:e8fe:7007:ce6d]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::304d:e8fe:7007:ce6d%9]) with mapi id 15.20.5438.023; Tue, 19 Jul 2022
 12:01:07 +0000
Date: Tue, 19 Jul 2022 14:01:02 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: Darren Kenny <darren.kenny@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, grub-devel@gnu.org,
 jag.raman@oracle.com
Subject: Re: [PATCH] Initialize local relocator subchunk struct to all zeros
Message-ID: <20220719120102.is6eliq6zahthmbu@tomti.i.net-space.pl>
References: <1657806088-4908-1-git-send-email-ross.philipson@oracle.com>
 <m2a69bzrn7.fsf@oracle.com> <YtHaUWgQnxuuYeDk@alec-orcl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YtHaUWgQnxuuYeDk@alec-orcl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BEXP281CA0015.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::25)
 To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3af5d1de-e1d3-4868-a428-08da697e5d24
X-MS-TrafficTypeDiagnostic: SA1PR10MB5824:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: lCYvk8LF/1aQve3xxImSNVauaW9HqnEwqR5TFrP8O3CJaseHhhXq/XsxsXh2yig9iUdry5J2JXMAdPKRgrrC3u8WT0VTIJUutT0SlR28WGWb0baSv2Eq8t8/HgOTidlhpbMkAwtwAZJIBsc62L8kQHPf9cBS5hkMdH/8VR6muz0DtBMzdaav8rvN6Sjfr57t+g2Y3SRqHEMGfpGByo7ikodSAr2+DPlH/I3hMV7wgCX/toNCly4N7pA4C2F22vBEQvBWbWIUrMfB7vnXRSnVoJ0Ivn9iT246AVcWWvgWxyvq/v9gKB/0xOoCKVfm62pkoLGEGYTJqy40FuQx4bhNOVlUBDTTIOg4by80tNCaE7zBwR6KlNk0k9v56x5zGdTWUnsUPSfhiY9nxqCuLUwiIko4qvfFirm7/bjqk0cRuNHyemRrqdGCn8gPPriwzQirgtCwCt+enkmDMcWhHJgTDQi2PNFiRPAPcyYJ8atScRE46kggPNqg4iOQ8PsuIfwylw0T4xsEcXqP1eOJB2YIdUCNQyRK0TKrXlVAuhcgdFMzixF5RrInTiHn9jUaR5OIbgj6I1CexFAFkwdXbBSNgdqaeEGt5JlSaYKxD41ZrvqndFrwpGg9FgCOEhLEeHFUNdQ7SsndJfXtPzqNVq0l/ellRohYpNqUYzyQ3tC6rDg+Q4DXYJ2zGrESAhh0C7qzClimZwvSO/GBS4Kl1mmV4unJs6mqZEypVc4ZyibJPOxCxrydzRLoCJo4vs+7fLYzUJY7i95ymJae/9WO1BpBs+VVvF1VfozmVEktHK5lTvo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(396003)(346002)(376002)(39860400002)(366004)(136003)(107886003)(1076003)(86362001)(6486002)(478600001)(9686003)(38100700002)(38350700002)(52116002)(41300700001)(186003)(26005)(6506007)(6512007)(6666004)(66946007)(44832011)(8936002)(6862004)(5660300002)(4744005)(6636002)(316002)(2906002)(4326008)(66476007)(54906003)(8676002)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?n31ei2i4nE05Ih6jaA3Va2keUdyCxfJR4l1b/cNl2zYsQLKtHPJS9cUPPZ0R?=
 =?us-ascii?Q?sbzp5GtRiK+khRf55fDa0/VBA+ZB4hd1et5igsWYg9TpZyviPU04Zt1GdBk8?=
 =?us-ascii?Q?NX1RecshKWgWPWXzQnwgkV0dT0XeV9BiIqGp0/FBVFegAYTlkOcBgEgV3rsx?=
 =?us-ascii?Q?tLjfJtu6o14S+ifgZaPePzEBoTApAmc/2lrSgjO7A14+x3fAHxhjotynoUOZ?=
 =?us-ascii?Q?B0tUYkSyZ44JOS8arYXYyt3pfX/NkjUmWsAHBEBIIXE3pn4tvdSsU4t0sxFv?=
 =?us-ascii?Q?D37+5j4fSox4h2dBFLclg+PAbvNpg49up2izO5tk/NhrZYf3dowEk5pyo6pe?=
 =?us-ascii?Q?ny4A0GH7ssWIOceSwClvOckz+tw14b12KubstQTp3HypiBaeci2JFjSUpFH9?=
 =?us-ascii?Q?CZCxpYStVZkgXWKgxrI6RYooRQR68jlhbaH6++RqpXe37MRWmrYBXMxfOwa5?=
 =?us-ascii?Q?Rnmp3DTT4V+DNlG9fSGEO9hD+sJb0GQjZWjb+3hWSskIBKEWgvb6jDibsWs7?=
 =?us-ascii?Q?fcATTIE8+EFxpK1K0rZTJ3EWzJpN8cja7IjKfF/ujOXjLPy0ibWFkLekQqPj?=
 =?us-ascii?Q?U/vW7SLLrX5RG65XpZMr6PF9o0ZqfFM2bxRplYb2pO9eeTGYqxfeYCPXYqm7?=
 =?us-ascii?Q?SmmQx6pJbHyb1s0BtRifxH5b5BObUHLzYQR+32LH1yHyzNsXlS3HfJqNREr0?=
 =?us-ascii?Q?umv1zK+62pel/Nay5UPZn4EqU2r5S++E+b/CsACDOck3qO/QEeN3qBqPj6p2?=
 =?us-ascii?Q?tQu72m7Hfr9miAi0NyzUKqe3GwG+yZuwKFLFEo/EQ1VGQ2mEHwyAKog9sn/J?=
 =?us-ascii?Q?JsCshXEJWTzZd0Yxb/jGrLL9cTv3JWOaysL+3rZ0yV6YEl2elqm4EUwRCnl5?=
 =?us-ascii?Q?FZYOM/cLu/KyQ2weZA9m3XSX2qFIukgeH4Orb8TXm/ZEJzWyP8JiTTICMeSC?=
 =?us-ascii?Q?DYKTDAC2cmYSyapiGh4TND3w2MvpzxATvJ8kJFe/aCpXQ7ZddsiKjjfB63ml?=
 =?us-ascii?Q?qAuQLEZHKwrn0RiPzdWbUukdaLIyl00+m+w8anRVWgJuGNGMpfOId5HS3lVM?=
 =?us-ascii?Q?HdFrr/Njiru+u56bFP0pTqCOHTibI2DUrEEn57ZpfwPlUf3OuuQRlXg6MllW?=
 =?us-ascii?Q?ydHKD68L7Ow4Jzp66m0XAARfSapjrOIi255B3dVlD5wuC31+9Yc++0HUUcFt?=
 =?us-ascii?Q?UFvT5FSC4/pBkfxqgHnstF/D+2WGA7y2pNMALtRMyAp/I+nmmxJmopYwYJYm?=
 =?us-ascii?Q?7Yor+lRMbRpT52mTDo1iu5lpWBLuBfG4ZLLH9xkHJmcqOX9pMjrg/8zLFO5N?=
 =?us-ascii?Q?rrNAPcAzL0n2mGLcOQY+5Lw/c1ZSXnUiu52cwEM8Ly/4hy6RetaIM1Ilx3xg?=
 =?us-ascii?Q?3V67mPma4AKg9hqKf/teUm2DHfZXHBJxxDUQV0wwHIB7TI2Hmxiuv+B+CJLx?=
 =?us-ascii?Q?GAlUkV86LXkmuePmjL8NuYFLxXVGKzKiI6uTrgBib9Z/8VPQcQCOphu2w6g0?=
 =?us-ascii?Q?YRDuvYlTY2dLwdAa0jQlX99sODuaL+Ownu8AWSd8rj2m79UQeqaUmh6zIed3?=
 =?us-ascii?Q?iTDpvTmQULdBR4ev2ac/UYMtdcUioOrqSL+YAIaw?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3af5d1de-e1d3-4868-a428-08da697e5d24
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Jul 2022 12:01:07.7074 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gS4pU6LdsLHoG5TrXXzTnE1o1vHSYmBELZxqoB87VSIV2h14ETft3+pbMIt0wSN1u1mNa6Y/Em9enEDZZ9MlFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB5824
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.883,Hydra:6.0.517,FMLib:17.11.122.1
 definitions=2022-07-18_22,2022-07-19_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0
 mlxlogscore=999 malwarescore=0 adultscore=0 mlxscore=0 spamscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2206140000 definitions=main-2207190051
X-Proofpoint-GUID: 73_ZIdPLkeRqJikMQxbwnUmLHQ_gknt2
X-Proofpoint-ORIG-GUID: 73_ZIdPLkeRqJikMQxbwnUmLHQ_gknt2
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 19 Jul 2022 12:01:33 -0000

On Fri, Jul 15, 2022 at 05:21:21PM -0400, Alec Brown wrote:
> On Thu, Jul 14, 2022 at 03:38:04PM +0100, Darren Kenny wrote:
> > Hi Ross,
> >
> > This looks good to me.
> >
> > On Thursday, 2022-07-14 at 09:41:28 -04, Ross Philipson wrote:
> > > The way the code is written the tofree variable would never be
> > > passed to the free_subchunk() function uninitialized. Coverity
> > > cannot determine this and flags the situation as "Using uninitialized
> > > value...". The fix is just to initialize the local struct.
> > >
> > > Fixes: CID 314016
> > >
> > > Signed-off-by: Ross Philipson <ross.philipson@oracle.com>
> >
> > Reviewed-by: Darren Kenny <darren.kenny@oracle.com>
>
> I ran this through a private Coverity scan which marked the bug as eliminated
> and didn't have any issues running it on a VM.
>
> Tested-by: Alec Brown <alec.r.brown@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

