Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l4NxT-0000hJ-Dq
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2021 08:00:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57414)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1l4NxR-0000cl-3E
 for grub-devel@gnu.org; Tue, 26 Jan 2021 08:00:33 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:42168)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1l4NxO-0001s3-6T
 for grub-devel@gnu.org; Tue, 26 Jan 2021 08:00:32 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 10QCYPe1132511;
 Tue, 26 Jan 2021 13:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=sHQpAT1pVItNbwE3xImphfJTI9dqpFxoFsFLGyEHH5E=;
 b=UgUdRx6eFYdfNZqPJwRUR1rVPorDfeBbugilnoZzafeMfZj1qQ4bd9kzriX1IipO8tgC
 cJcNFkGCytgmQn6oGl6vh3d2z1MCJaOidUB34nG6JqqD4AlxYMR1EUOhdFDQdcdMan/S
 UplWDbqRgTo33GNZSHnsyBY9Fm2XmJSyKPf41rhdYHpppNfVC8CuShVM/NKRCsOLqTPq
 cn9pssoZ91iqo6deKXPl9SdzMvgzZftG1f0V3S0UftVC7nhct58OXbcDY7SlwR/h65+Z
 epQbAkkr5WF2Hqk3yru6RT1ksbV+XyWLNzQLHRiHkLKuHDbg64REPA/z5bdUD3lCAFjX RA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 368b7qsxx8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Jan 2021 13:00:21 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 10QCZqdA125676;
 Tue, 26 Jan 2021 13:00:21 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2173.outbound.protection.outlook.com [104.47.58.173])
 by aserp3030.oracle.com with ESMTP id 368wcmvbkx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Jan 2021 13:00:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RzkClSDPURq0pYgBOY0n9tNMd89R1eAEx33Lq3Wf3cR5mNDnjhbX9h9EHa6Ru2MWfzn0+LAoPBTcKHjKWfrK9E2+HeHj3QggzyqYGdsSklyczj5KGrASNeyrBU27vRh1lUEHJijTwzeHmFLGzY89C31jC1meLBOPM0lOHGlENr35cRTowCAW/y+L+3lVcdYlWqfqIpSpdY61fFYomfkzi44gGZ6gOBaaKfZ0yT4tPAVRCafMaDbsMi/HTQMV7YJy9dFf+5asxbvKjxGDzI/OcbhGrmIMhgrYgoNHwBG1XAYwoyFSs876RZWJOXyabuvWu2PYGauYnFX/PA/lK9I7Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sHQpAT1pVItNbwE3xImphfJTI9dqpFxoFsFLGyEHH5E=;
 b=nBYnaIBqfIFqrymKRHjsDdfaRxNSmvV8h/JRjh0es9J288kU0b7EKzPdczhLezpBHFuNccNgNXGNxWYGLzcKjwGhFvlIKi1fN8RIsoFes7CSLIrdlRzlBAiOJLXlHqtmkwJTsZl1bGTZ/sGSf781xR0XNlcu9kFjYgfcsIfOmwNYyV3UFHMlk/lQefnvzAeNYrBOy4ser9+v3nigkO/HwMiz7aaq2gHGUySFjI4T5nTSMkff2gRQRR36zT6a7QJ2hYH74WDl6ZlaXpDs5A6XFPx08TUjXs8ICNLtNpQJRazApeuHKx1kASEOZagPSks9bQS8F+y2iPGuRvafVlGUlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sHQpAT1pVItNbwE3xImphfJTI9dqpFxoFsFLGyEHH5E=;
 b=S9fzJ3nxmV9phfs3yasgaDbnNfheF5PpJhNhliftRNfShjrP8pANgbZe8IIFjNZ/9NfmZGPRA1T3E/UHGjPlZ6AfCrTU7nWolccAq89LRbTHg7N/5SA0KkjGdGDJvxkmsxW77YSj9ubAA0Oxj0OTj7LBcGMO5CukesuUFpbdyPk=
Authentication-Results: gmail.com; dkim=none (message not signed)
 header.d=none;gmail.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1860.namprd10.prod.outlook.com
 (2603:10b6:404:ff::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3784.15; Tue, 26 Jan
 2021 13:00:19 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::cd38:2bd0:a5a8:64f2]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::cd38:2bd0:a5a8:64f2%6]) with mapi id 15.20.3742.014; Tue, 26 Jan 2021
 13:00:18 +0000
Date: Tue, 26 Jan 2021 14:00:11 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <petr.vorel@gmail.com>
Cc: Patrick Steinhardt <ps@pks.im>, Dmitry <reagentoo@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: IS: GRUB release cycle: WAS: Re: [PATCH v3 3/5] argon2: Import
 Argon2 from cryptsetup
Message-ID: <20210126130011.wfxrmb45yrfdx54m@tomti.i.net-space.pl>
References: <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <20210119000758.GA178434@pevik>
 <CABqXoSd6joYErmLK8XPe5pt4Y_CNyFdtBdaLR8UNOfkRsGMPKg@mail.gmail.com>
 <YAbZR7Qvia/MAuVE@pevik> <YActD8jHwAHsCxcI@tanuki>
 <20210119193103.GA44793@pevik>
 <20210121144927.4jleinwnstmevcpk@tomti.i.net-space.pl>
 <20210121213011.GB90324@pevik>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210121213011.GB90324@pevik>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM7PR02CA0022.eurprd02.prod.outlook.com
 (2603:10a6:20b:100::32) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM7PR02CA0022.eurprd02.prod.outlook.com (2603:10a6:20b:100::32) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3784.12 via Frontend
 Transport; Tue, 26 Jan 2021 13:00:17 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 163d27a1-22c9-4f46-6b84-08d8c1fa5515
X-MS-TrafficTypeDiagnostic: BN6PR10MB1860:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB18604F8EE5310FEB581B7AB9E3BC9@BN6PR10MB1860.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 6QT6ayyLTopSkukoPKC4p0UnIB8O8sKoKm7RutUYOkqvzdmJ/Co82U3JaMsOEgXh1+kNo4IC4L3OdaWumCi0dVHMj1lb6OVGUW5U4El6m74bEd4MVyGXRiucYI0BHzNcE5PemZkQkEr6nZK/2CB8OEIeiE5Gg812eoqiOlcalBackyukA5eErnxJmsfvh9QGVrElzZFG9iKhJ8mO9nsvwoMoZVKotMEMGUutZ0WJ9xfDX6W6SZ7RrIta4slahkdqQ4aCLBoL+shv+WmyOVdvUbKUHSfLhWeNjlnJ6uQNCmogS3DP/y43zMbp48AYTUFHXIccUZUyA5H2eB7EirbBOvyTW55xXwnLZGTPbK9x4Ey1vYsQ34W9fn9OsMPYbT7CC+qPfkLwuX7ofdyRsObLbw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(136003)(39860400002)(366004)(376002)(396003)(86362001)(26005)(6916009)(44832011)(54906003)(478600001)(5660300002)(316002)(66476007)(16526019)(66946007)(55016002)(9686003)(66556008)(956004)(2906002)(6666004)(186003)(8936002)(52116002)(1076003)(4326008)(7696005)(6506007)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?3aB3oSYIgNXBtL8YjsyKqo63FU3UAkZgdbdb86x/lp3kKKwcm2OdDWkS+JZe?=
 =?us-ascii?Q?PkG8Z9udq2qzp8DejSeqI03UXzIhY6/G6APTXyffNv/WEchgUURYS39SBSdQ?=
 =?us-ascii?Q?7i5Fqgn+5g0Ey9aukydehuup2k5WtFpx/AWg6q0QLVO4RYIQ3upiN/Ck5Xur?=
 =?us-ascii?Q?rKvblTePuMmIbYSnpiw0cSpvWaBLX1EZ0vb3/GROIwkXqJok8HJKHbUpWMaJ?=
 =?us-ascii?Q?OzIiSfOwMRlpfVHr1IKen9yEVhlncfYVrDkPtVX2TL/XGcp+Ub7lPEA1zBqM?=
 =?us-ascii?Q?Hlxy97Es0ymJGkivAieCfttv7RxZwE2D/Hl2Abh8SIAiCPVUnq66Hy0k86GH?=
 =?us-ascii?Q?Vvrnnx2S2pg8Q64nrCnwW2pQPLXk+FVGgP1+RdL1Xg5jOs8tPYbhD9plyDT+?=
 =?us-ascii?Q?WAU8ZlX8eWf/5T4nvR9qb+0Kb8WebFDETrPK3tVTtjaJynsPmZEdrYcLCtsm?=
 =?us-ascii?Q?U/G1y3A87plcdfSIx9kCONM8a2X2Q9KZLGziJ66kKWbO4Z4e/ojOgk8xmH4Y?=
 =?us-ascii?Q?amt16ZXDMRMZ8rbzXsAJfjkG1hGVG6vznj3WWApIpcu6FP6yKVKwU6qDPvCT?=
 =?us-ascii?Q?gi7BhydoorOjYnze8/v3ylNXH3wVOVAeVL7+1KrbzQCxtHfu24ycztW7F3/E?=
 =?us-ascii?Q?8tf/awo5hd54FpmCSJKHQ7vtw3uaoRrCsT3sdhT7PKwV06zLIYOE6AN02m0s?=
 =?us-ascii?Q?jrFh21qrgUazdXotnND+eKufnpLrrWTUkbMMwvUMXkFcKQWkgNFCas1KBY//?=
 =?us-ascii?Q?VCejwCLZPmMyRm0+Z9Rbw11ifKsLmC///ZTdl8OPyWwNAWKGIw0dK11UaZFd?=
 =?us-ascii?Q?hf8Iw/zg8lomDPSi9JUVU6AatRn8D14y2XnnVcW7zNd50FfZi9oqRjAm69aQ?=
 =?us-ascii?Q?VfhkiVd5iePD0jncHYwUXewJRxqp7fUsfFRazmZ3kLtz01qE0+XWPLq9zjWy?=
 =?us-ascii?Q?Ue/L8sH0zw26Kcb7s60+6DhA3XA0X8pL5lr4am0B4y5xRMzv+ZyCyu+x0AXU?=
 =?us-ascii?Q?qmjSywPtX0GiH4/cFcL/JcWMtIud0ZuGVwNKHYLggrTmo4k8GYRSDQg49Cih?=
 =?us-ascii?Q?Orka2UTY?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 163d27a1-22c9-4f46-6b84-08d8c1fa5515
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Jan 2021 13:00:18.7676 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EXY5pFD1FWpRJbPiQ0oZvdySGZVxrLp9LSkAriDfvcuDpmcG84YO+cNxUsCaFccwNInaXb9dbDtDElzDPuVhtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1860
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9875
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 suspectscore=0
 phishscore=0 mlxlogscore=999 bulkscore=0 malwarescore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2101260068
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9875
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 spamscore=0 phishscore=0
 adultscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 mlxscore=0 clxscore=1015 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2101260068
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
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
X-List-Received-Date: Tue, 26 Jan 2021 13:00:33 -0000

On Thu, Jan 21, 2021 at 10:30:11PM +0100, Petr Vorel wrote:
> Hi Daniel,
>
> [Cc Vladimir]
> ...
> > > > I don't really know about the release cycle, but personally I wouldn't
> > > > mind to accelerate it. That's only my two cents though as somebody who
> > > > hasn't been involved in the project that deeply.
> > > +1 (that would allow to greatly reduce number of patches in distros, but
> > > understand the lack of maintainers time).
>
> > I hope we will be able to release 2.06 in 2-3 months. Now I am looking
> > at cutting rc1 shortly. Expect it in the following weeks.
> That'd be great.
>
> > Definitely I do not want to make current release cycle a norm. I am
> > going to work on improving it after 2.06 release. I think we will be
> > targeting something between 6-12 months.
> Anything than current situation will be great.
> One would say that releasing more often with smaller diff would be better even
> for you as a maintainer, but maybe the amount work to test everything before the
> release is huge (given that testing e.g. Adrian does are probably done manually).
>
> Busy projects with enough maintainers and other community members which helps
> with reviewing and with working CI and good test coverage release every 3-4
> months. It's clear that Grub isn't in that state, I wonder what could the
> community do to help you to improve the situation a bit.

At this point we need help with testing and reviews. We want to be sure
as much as possible that current code is in pretty good state and ready
for release. WRT reviews, if you can see something on the list which is
in the area of your expertise do not hesitate to review/comment. If you
are not sure the maintainers will be OK with your comment just say that.
We can add our comments later. These really help us to improve GRUB code.

I am also working on getting more time for GRUB maintainer work. I hope
I will manage to do that soon and will be able to clear current backlog
quickly.

Daniel

