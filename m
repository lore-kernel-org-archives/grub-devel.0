Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAgkO-0006JD-1T
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2021 17:17:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53536)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <konrad.wilk@oracle.com>)
 id 1lAgkE-0006GA-OJ
 for grub-devel@gnu.org; Fri, 12 Feb 2021 17:16:59 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:44724)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <konrad.wilk@oracle.com>)
 id 1lAgk9-00042T-TU
 for grub-devel@gnu.org; Fri, 12 Feb 2021 17:16:58 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 11CMAmti159694;
 Fri, 12 Feb 2021 22:16:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=aiN71F9eJ+BygXmLnT1ABGvotlQiD6o+GxsaEhex1qg=;
 b=CV+f/afhqRWqLBIKfWxvL+WEXtN4oz7Iw87niw2wOMLGDkyrKDEZZwJ7YeFyTvkdn7Pb
 OewvA3/SQNtIUanIHBj1JRSsa1jeg15r0RLVusxXGka/99cmpNmv4HWijr1qyRVKuBtn
 MtBa6siy3CP/+V7kFHiuivk/rXnaleYDzwp4c0omG3ON2wTp0wa6GfAIQngtfpineSqZ
 Xs07Kma2kysmA3vtI39c2OuDTGxBUQJebwicYXCDlCGqD0AkTbUvZ99qRvWJgwJR8mpM
 QUXTRDknq7UfLQXnj550eG8G8hGLHiNe9RK4OZwAMOV6HeZ1eWvPmhWpMy602GpnJKFd yQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36hkrncrb8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Feb 2021 22:16:47 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 11CMEsRl004145;
 Fri, 12 Feb 2021 22:16:47 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by userp3020.oracle.com with ESMTP id 36j4vw8u66-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Feb 2021 22:16:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YCCqvXw3cq04jBExOwDWI7LE8pmd12zyz0GCk4vQazYrjHtoTWM9eV2eoYPfBic0jylv03aIwC7WBgP+zfQXUpKw6Rsgv0/I1rDFOjSDd+hPI+vmEjgQby/nRl+fkTVuVOIFIQaU9LFzxPPUolmFwEzR76o9x3Cu2ZvT+JXy51NwUFfeZVxEoXSOq9yoYIOYxakpXs0UTE2i+xc4kzS5HXmaX0Pzar8Qr9gJaEAeEkbldj7u+6GEOd/kpZmChsnHWZQ4lvQ1CVEDf3Y5ofwvJGoWgO9bG5Xb0n+48FPW3veoIpguipI2Te5vmK8RANcuPekNgTjbP4HX3UaHF7G0hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aiN71F9eJ+BygXmLnT1ABGvotlQiD6o+GxsaEhex1qg=;
 b=JPaGFOUEsMqRaq6tg9CulEYKZr39RnIhCJbWWVWH3PpTjbDmZ1WVcSLPiuMCkDFF7QetMLez+ODloe7xRQRp4W3MzB3k6DQqMM8xStES/blzzJujuhdVLHiTi4DkIpU83RWRsU6g+6jX4BROQAKzwqJLKiJAwfcdeMRB4pPkIavRoNTa+osGSRkSFc60dwXhSCDTChJDzMiyxzuHXujS8xs34CKasY6JtrziQDSCGORz9z/YL/EO+JnXtlSThHIPnl2L/4YBHSySykZz1Ahm5+GOrCG+WvMJCPYwE8IavF5FEshHbO3zAvIQi0E55kkDzgexcHAlzK0yVPzIV4BWeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aiN71F9eJ+BygXmLnT1ABGvotlQiD6o+GxsaEhex1qg=;
 b=P0ycSs0bVGn8jS8jOxaOn3ya6F2WEamKuUOHgpEQuOLcfXC4WEne1tpMhN5dYkNey+/8faA3NXTxvvMq+9ukLIqfFcxEwl5f2YOwGvKGy2Dv9ZT+0tsVJzM9yiQt8Qdau3B8h2l5uolrDK/p6U/TNBGFSZFO030dFFQcmeLdv8c=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BYAPR10MB2999.namprd10.prod.outlook.com (2603:10b6:a03:85::27)
 by BY5PR10MB3988.namprd10.prod.outlook.com (2603:10b6:a03:1b1::28)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3846.25; Fri, 12 Feb
 2021 22:16:45 +0000
Received: from BYAPR10MB2999.namprd10.prod.outlook.com
 ([fe80::e180:1ba2:d87:456]) by BYAPR10MB2999.namprd10.prod.outlook.com
 ([fe80::e180:1ba2:d87:456%4]) with mapi id 15.20.3846.027; Fri, 12 Feb 2021
 22:16:45 +0000
Date: Fri, 12 Feb 2021 17:16:39 -0500
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: RFC: Grub project management
Message-ID: <YCb+R/oOy9LW13tP@Konrads-MacBook-Pro.local>
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
X-Originating-IP: [138.3.200.42]
X-ClientProxiedBy: SN4PR0501CA0085.namprd05.prod.outlook.com
 (2603:10b6:803:22::23) To BYAPR10MB2999.namprd10.prod.outlook.com
 (2603:10b6:a03:85::27)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from Konrads-MacBook-Pro.local (138.3.200.42) by
 SN4PR0501CA0085.namprd05.prod.outlook.com (2603:10b6:803:22::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3868.12 via Frontend
 Transport; Fri, 12 Feb 2021 22:16:43 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 77553735-82e4-4238-628d-08d8cfa3e18f
X-MS-TrafficTypeDiagnostic: BY5PR10MB3988:
X-Microsoft-Antispam-PRVS: <BY5PR10MB39880AA1C3A42CB857DEEA14898B9@BY5PR10MB3988.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1227;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Az+jx9fQA27JyBhnMuRu/J8Ei1rj/BYia5w4oY/gGGrgzSL/HZUdFg56+ZyU4NXcUSC5DQ6vwqGDxvr6BUHIzqAOZ5qT0e/yj2Sc+TS1ZP00CtA8/61loONH4/wagFAYxqKmwO3l7BcLUzOIj0JFz3dA4neDD+xRJw0vlHwRvRyp2nqqX6h7VcbnPSdhy3NZJQMqKfJJQGfHwyguDgEhJT4OHo3Ew8w/jYPM51zmenGv8Rbe0KhOlwRovICTvAydWVukUlk3CChvGpbWooAoKhsFRv1ympkoWgMk35xJsqMISb9jByoAYVo2pLyb1zjKFPA4rmKSgEUyhKawtHXW5gm6JDOXIbfaMY4KUN+9e3xogjqzr/snmlqK7z75Ry/vTqf5jIa7cVT3PeDCK0OCa2ffCg/du+m0wm+DHLKJgKwZ4sbOakSKoKoY+RhrASEbckT9xyKMIKBMAlZoRenVwByuAlGxVJp07l2UQliIQ7N4CzI/4aQspFo1psmtDZwXzEwK4nwI7Y2rR0iugiF/bF/fX2CkGtQP+7Jfge5xujrK3wdSqItjPBrGI39GyN/xl4D8LRfSIQNKD1+0BnaN2W3SU1CNMkMe9GzlX5sOd8SyQiePQueP9ojCD0RMKTcVH9OwXEEJk+3+51LFBREfgA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BYAPR10MB2999.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(346002)(366004)(376002)(39860400002)(396003)(26005)(186003)(4326008)(8936002)(316002)(16526019)(8676002)(9686003)(7696005)(6506007)(6666004)(6916009)(5660300002)(2906002)(956004)(55016002)(66476007)(66946007)(52116002)(86362001)(66556008)(478600001)(83380400001)(966005)(2004002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?3QyHZXaAhACW14WHILKjLjS0c7GfK2nZD011NZJZ1dpV/7RoGPjZxGQLRs8Y?=
 =?us-ascii?Q?nd3rPkYsepKW6ZmcCV8+xwbkOHdHVcHGg+xQeViHg4tCPfWvcUafsOAmnJW5?=
 =?us-ascii?Q?+DaR1ZIMq0YXcIkBfW7oX2WhYQsjKLFU6GylU9VVzwfZTcfEGTbHuLYkGSBk?=
 =?us-ascii?Q?2lDh5xTrRoPMcWTM6o6tEYfADneuMQNUggYeFqIM09lZ1iCl9Sw9Id2e27Np?=
 =?us-ascii?Q?VutlaJdcCpMtrIRPSjOOmNGuMkYS8sBFLwMtaU4OA1ZksOIKlMTJSRcDPyfe?=
 =?us-ascii?Q?hKV6jCVTcUchJNCkFxPFNsoE8wiQ8DUnZOq3dABLs8jjG6dgv/s+W+0xjYMg?=
 =?us-ascii?Q?XZkSvKPCN8pl16IzT01zCieugQFt91+mcvAqW+qLwWRUmGIMeo27V7+5YIMP?=
 =?us-ascii?Q?HA/oJz3sl6/zMzO/m+0opqIAPmu+mZE/i1piq865HcvoUvkzrugWB+YtV5XZ?=
 =?us-ascii?Q?EolQesR5a8DUeyIKaBE3LN+4LnM2BQhDXb3uwXUcichRvpftWt6OoA0zlrBd?=
 =?us-ascii?Q?hKVhmVZ/dKaVBNPttbSJeqbn3tMPO6dfyOrlfBNmf76wNDW8KeUd/yzryIbV?=
 =?us-ascii?Q?N5b3jmCHzpE4vLPyiQxbV2+NRSt/4+y6MA3U0vQrjbgbEPjoqcNRUz1HZsM7?=
 =?us-ascii?Q?HNGGQhDKZNjN+1X/RK61bevOR10Q4U6S4T4zusk27sGC2US29I9sLimZsg1e?=
 =?us-ascii?Q?6UvX2bS5MA9OefmdGZpNJCQN/dFhYAuzNeyV12cU1SSJZKuZT52gBTLCjmG3?=
 =?us-ascii?Q?1ONuiqwbQ5jO0km9J2uLEjAixOe4gPwOkMWj5ytdxmwSqRMCdv+kuJ7+XeRE?=
 =?us-ascii?Q?YL3OYJwzU7uxjnnoO9FKHGPrYmHLs9BvkPczWYFDcGVUAGa2HSF4wlYWeuf2?=
 =?us-ascii?Q?CypE7IO+bCNA83vicrstMFHJQW4u+WCBtl2R/DCYqxcyZogYDvIlIqvWJrOw?=
 =?us-ascii?Q?dBjvoFos7raa4LNbsv9ppcVYwQ4xpEM5J2wS+xYybY5c3xiL0eT8+u1p5yBk?=
 =?us-ascii?Q?v+noBNkB+tzY2oobyLIh5PTj9eHcBBWBslHB+NkILefWv7DE+1m4a6T/Sn6J?=
 =?us-ascii?Q?LeAHKuDzUxlNQgfe/Q4phe7097c3rLGFs3CE+1kXKldn5LSkuD/R8SXQ6/SS?=
 =?us-ascii?Q?A782/iTHUoSCvTFikqIQLY8SIzvfDrOwTrSS5epC5UMo4AgPdd3+elGC08/Y?=
 =?us-ascii?Q?FUvdPtbntrdUrKlwQgey9bhMS17gzlUk+tiPLyxwYgptq8CT0qOdj0r2tlXx?=
 =?us-ascii?Q?p/t/lohyNTEvua1idop/8geBw65IyStCigc/aw0K4ZctZ/oP/6YEAAtgqW40?=
 =?us-ascii?Q?RtfJ41I1HsXANF+A7XipwlVw?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77553735-82e4-4238-628d-08d8cfa3e18f
X-MS-Exchange-CrossTenant-AuthSource: BYAPR10MB2999.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Feb 2021 22:16:45.4928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8lUidIcbMeEo+k9PR25Z4gJi6NlSIDuWxCBEVlPlfi6/7GYl0X5Aaq/3IO6u3/pMm3kXDHRqPtjBRRER/fknSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB3988
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9893
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0
 mlxlogscore=999 mlxscore=0 suspectscore=0 malwarescore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2102120163
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9893
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 mlxscore=0
 suspectscore=0 mlxlogscore=999 adultscore=0 clxscore=1011
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2102120162
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=konrad.wilk@oracle.com; helo=userp2120.oracle.com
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
X-List-Received-Date: Fri, 12 Feb 2021 22:17:06 -0000

On Thu, Feb 11, 2021 at 09:53:37PM -0600, Glenn Washburn wrote:
> Hi fellow GRUB developers,
> 
> I want to start by recognizing that most people who are involved with
> the project maintenance are doing so on a voluntary basis (or at least
> that's my assumption) and people have busy lives. Its a mostly
> thankless job, so thank you guys for all the time spent keeping this
> essential project alive. I hope that the following will not be construed
> as judging anyone, but merely taking account of where we've been, where
> we are, and how to move forward.

So .. May I take your email and break it down?
> 
> TLDR; Check out https://gitlab.com/gnu-grub/grub and do merge requests
> with changes rebased on to feature/gitlab-testing against
> feature/gitlab-testing to get automatic CI testing.
> 
> I believe I speak for more than just myself when I say that the current
> development process leaves much to be desired. GRUB has been in a
> feature freeze since last March, with the release being pushed
> rescheduled several times and now looks like its projected to be in
> March (assuming its not pushed back again). I get the impression that
> Daniel is overloaded with non-GRUB responsibilities. I also wonder if
> part of the issue is concerned about making a release which he believes
> hasn't had sufficient testing.
> 
> Daniel, could you please clarify what needs to be done to get the
> release out the door and what the community can do to help expedite
> this process?

What I am understanding is that Daniel is the bottlenck here. That is
his reviews of patches (and fixes up) are what is holding up the
acceptance?

> 
> In the meantime, patches are being sent to the list which will not be
> considered for acceptance until the release is out and feature freeze
> lifted. Does anyone believe that someone is going to go back to last
> March and check all the submitted patches to see about including them?

Daniel (from the years I have worked with him) is very detailed
person who has a nice workflow to make sure they are there.

> I judge the answer to be no. So patches will be continually falling
> into a blackhole. What we need is an issue/merge management system so

Do you have an example of a particular patchset that went into a
blackhole?

> things don't get lost, or can easily be found.

I would assume that folks who care about their patches would repost once
the release goes out?

Is this why the GitLab came about - as a way to keep track of patches
that need review?

> 
> GRUB currently uses the Savannah GNU project hosting site. And while I
> love GNU philosophy and the role that Savannah has played for free
> software projects, it is showing its age and not ideal for a modern
> development process. My two big pain points is that it does not do
> merge requests and the bug tracker is an unpleasant experience when
> compared to modern ones. If you've ever tried to search for a bug,
> you'll know what I mean. So unfortunately, I think its time to say

It is a feature. We got no bugs :-)

> goodbye Savannah.

But the merge requests are not the pain points. It is reviewing the
patches I would think?
> 
> Another issue, as I see it, is the testing. The only testing that I'm
> aware of is the travis CI, which is only a build test, and Adrian's
> testing for debian, which does do the make check tests but is missing
> filesystem testing and qemu tests for most architectures. Ideally, the
> make check tests should be done within travis, but we're not there yet.
> This process feels closed and non-transparent to me, which I find
> undesirable in general, but especially so for a free software project
> which is the corner-stone of the linux community. And I'm not saying
> that that is intentional on the part of those working on those tests.
> So, for one, it would be nice to have publicly accessible the status of
> Travis runs. And may be it is, but why isn't it obvious?

As you point out the Travis CI is for build tests which is not that
exciting. I think what you are really saying is that you want better
tests?
> 
> Based on what I've gathered from the list and private conversations
> (which isn't much), the travis is only really run as a prep for making
> a release. If that's true, the process fails to use the main point of a
> continuous integration system. I would like GRUB to get to a place
> where every commit is run through CI (at least the build test). In the
> short term, it would be nice to kick off a CI job every time master
> changes.

So I agree it is nice, but I am missing how this is going to help
in getting a release out faster?

> 
> It would be even more nice if we could integrate the merge tracking
> system with the CI system so that merge requests automatically kick off
> a CI job to see if the proposed changes pass both the build test and
> functional make check tests.

Ah, so it fixes the simple compile issues patches may have!
> 
> I believe, and my sincere hope, is that by resolving these issues we
> can speed up the development cycle. I have a lot of changes that I've
> been waiting months to submit to the list. I don't think it should take
> a mountain of patience to get changes accepted. The GRUB project and
> its users are worse off for it.
> 
> It is in consideration of all the above that I've setup a system on
> GitLab that addresses all these concerns and more. I also believe that
> GitLab was founded as a more ethical company that would be
> more compatible with a GNU software project than most other project
> hosting sites. I chose to use GitLab's builtin CI because it has what
> appears to be unlimited free resources (although resource constrained
> to an extent) for open source accounts.
> 
> I've setup an unofficial GNU GRUB group and project repository at
> https://gitlab.com/gnu-grub/grub. It is currently configured to mirror
> the official repository. I have created a few merge requests that are
> real examples to show what the process would look like.
> 
> The most important merge request is the one adding the GitLab CI
> feature (https://gitlab.com/gnu-grub/grub/-/merge_requests/2). This is
> a merge request created from a branch in the repo, as opposed to one
> from a fork. Because it has the .gitlab-ci.yml file configured to run
> the CI on merge requests, a "Detached merge request pipeline" is kicked
> off. The results of that can be seen on the merge request page with a
> link to the pipeline and jobs so that failing jobs can be quickly found
> and debugged. The last job in the pipeline outputs a summary of
> architectures for which "make check" tests were run and different kinds
> of test failures, for a quick overview. Importantly, the GitLab CI
> config runs "make check" tests successfully for 8 targets: arm-efi,
> arm64-efi, i386-efi, i386-pc, i386-qemu, powerpc-ieee1275,
> sparc64-ieee1275, and x86_64-efi.

That is a nice list of targets!
> 
> Another merge request is titled "Add basic support for xHCI USB
> controllers and non root xHCI hubs." As noted in the description, this
> is a patch series I took off the list authored by Patrick Rudolph. The
> merge request pipeline fails for the x86_64-efi build, but all the
> others succeed. I suspect that the gcc being used (10.1.0) is newer than
> the one developed on and this gcc may be grumpier. These errors can be
> fixed, the pushed to the same branch and another CI job will be started
> to test the updated merge request automatically.
> 
> Until the GitLab CI feature is merge into master, merge requests should
> be rebased onto the feature/gitlab-testing branch and merged requested
> against that branch (not master). This is needed so that the merge
> request does not show the GitLab CI commits as part of the merge
> request. Once the GitLab CI feature has been merged into master, merge
> requests can be off master and against master, as one normally would.
> One can see that this has been done for all the current merge requests.
> 
> For patches that people don't want to disappear on the list, I think a
> merge request can help mitigate that. Also since the merge request is
> effectively a whole commit tree, instead of some free floating diffs,
> we can know precisely which commit its based off of (master? or last
> stable?).
> 
> This is not intended to change the current patch submission
> requirements for the project. Patches will still need to be sent to the
> list and will be reviewed on the list. I think for non-trivial patches
> it should be required to make a merge request as well so that the CI
> passing is a requirement. I hope that by enforcing a passing CI that
> maintainer and reviewer time is saved by ensuring that patch series
> pass the sniff test.
> 
> This is currently not officially part of the GRUB project, so creating
> issues, for instance, should still be done on Savannah. I'll be sending
> out a patch series to the list soon with the changes used to integrate
> GRUB into GitLab's CI.

So the intent here is like the 0day bot on LKML? When someone posts a
patch it compiles on different platforms and tells folks what and where
things didn't compile?
> 
> If you've made it this far, congratulations! I hope we can put this to
> good use and help speed up GRUB's development cycle.
> 
> Glenn
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

