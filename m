Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXwUc-0006Tn-81
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2022 23:21:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oXwUb-0006Te-7x
 for grub-devel@gnu.org; Mon, 12 Sep 2022 23:21:45 -0400
Received: from mail-db5eur01on0605.outbound.protection.outlook.com
 ([2a01:111:f400:fe02::605]:3818
 helo=EUR01-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oXwUV-0006tA-Hc
 for grub-devel@gnu.org; Mon, 12 Sep 2022 23:21:44 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Ejy+FhAXTHqm87Wg4cugiUgXVME6OZqZPBhRJ2EPSWn4xlaBksPbBPVV9Ujys0HinJwtIKrHg1u6CVFG6i+nQubvBGlAgsPQfrLWXO3mKMqdkK1H4UPHjSR4v4ZizJ6AZb0JP4xEpEJrHF0STUFnPlrKLdMPodWpvoDXEbq5rrcVctZsa/XPt6rAIhqouR0YUz7RKvWiv45oxekVB2oqyOfhTHAP1LB5IpdhU+IqePGlC5odPjRZSxN1I0oJNXaQO6lhriRaUUA6wNB1eQ2HABsQ0Frwh1ZJIdvGYcJaBo38PG8f1fTmZ4VjiJUD5UmpMzKljAxqjCc5rk1CziZJtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aHgOci4VOkXEhUOPnU9IWXs8bFSHuRSNB2ZVNqAz9sY=;
 b=UryaXRM7yIXXx9gNvHxztxzrKJ5OTK+OzZCniH93O2Q2hz7dm9rNIQP1JSfp/1f/JH2gA2DXHm8ZNZgxQAN8aKStJHsCWCAi1cc6qCLW482vtwn18jMrCuqLZ34Hgvqk0r9YDmF3oqLDgUNScAAT14CKSm5qDD5XHCeOBfru8GDanc5H0wzMRbfXaEGa9umw+1wnyd+4hHdfOFOxOj7uUPPm+b3b+iwGnswqRpfJJo139uSRC4s+YhguqD9MPkAN/BGpT6HMBuj1hqGeFcw6XaQ8LU0i3ollY2MDv1Cts/7aCSEwLdFob8qtEDZRPG6uxCKJaFcnr4jAUBrcRxHW9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aHgOci4VOkXEhUOPnU9IWXs8bFSHuRSNB2ZVNqAz9sY=;
 b=TnPeULGdyrev3mJLYGuy6YY5nE9Tsp3gxtD5EikXmYyvIhtk4r0FCtpnfozOEQPBzq3S/ypLOp2UhjJmzB+4xeZO+C0l/dHF8qagLCbZPebHBzbiuFuO0S4K5sTVKIRgqacwE2P2Wj9MWsVkokQ50hxGhfqIu+8flFWur4HhzdtqOVuBR3KiPb0T/dtN6vonjaYlQhFMG+rU9YIr5YmtH8VicVaAXIbpc0ufmySq4nxa/mTD7BXSkj+pqe+citsia9Y1ulvf4Pp6LZmUED5v35+sKgLRBMOQXCbc/BSCFZ2Noj/0fPfzWaVinK0BOT5RYrG1p6AKlGV6Q80aKmk4+w==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM7PR04MB7046.eurprd04.prod.outlook.com (2603:10a6:20b:113::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5612.22; Tue, 13 Sep
 2022 03:16:32 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5612.022; Tue, 13 Sep 2022
 03:16:32 +0000
Date: Tue, 13 Sep 2022 11:16:19 +0800
From: Gary Lin <glin@suse.com>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: grub-devel@gnu.org, jim945@mail.ru, dkiper@net-space.pl, dja@axtens.net,
 ps@pks.im, droidbittin@gmail.com, heinrich.schuchardt@canonical.com,
 langner.marcel@myiq.de, marcan@marcan.st
Subject: Re: [PATCH v2 0/1] Fix slow loading problem introduced by 887f98f0d
Message-ID: <20220913031619.jkwbsc7hdtxjezxw@GaryLaptop>
References: <20220912174952.3046-1-zhangboyang.id@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220912174952.3046-1-zhangboyang.id@gmail.com>
X-ClientProxiedBy: TYAPR01CA0191.jpnprd01.prod.outlook.com
 (2603:1096:404:ba::35) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM7PR04MB7046:EE_
X-MS-Office365-Filtering-Correlation-Id: 463938e2-65e0-4a4b-d0b6-08da95365b2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: dXHWUl9eVjQHm0Sl3fmD3fq5j7M3aB+Q6VrqcIl44i8Twxj/pq4hL8EWlUdSh0S6jCXGeKouy8TyOeTasATfXja1uR8qm/AWQQYRIXKRfnoX6NUQ0nZIeffBtSSyFye28+cE5GVN0NQPYweLu2tBB3TuW2kuKL+4C5xvqXYdjluXZSadNOwE3BcO82hI+Xr26Yzx+VQW2ZhbEf6ACVC0wd/obX9CluZvuo6IC1QrjoxmRbEbA8TLFgthJfUz+EinrfP/ib2hZO/tNIUEVhELFBHa1kQhopN/+3rC1uZLBgt3uxvpR17G3YWu0loj2bVYHgqDFkVW1p4/yowM1hc36A/JDsHUBL9yLpGj/0g3X2WyRLJG+IbqjWmABJJC+KqVQt+Q7TPpSYz9ikSX5ZcrnCUQ00y4I7r2CRR3nr4i+rMy2j5ernbaz0tJV6y9G1LxGFGClpPglLTs61vODK8SeUvKl9JUqqwt3P66v1tltMDi8BkSsUWJ11pmXtk2UbbvOeMWZm1t/zqmmjVffiHNC+dmU+ITuhwuPVRLRX2RdtZCfe1tWvI1rMLA7VAM0dE9KdL5fDMpE81zNU1SHSVJd/O5HQH8IdZNH2xz7OU1L6XLfxH7tc1FF9YyoV4azILQJqysuWqM/SSqO6tj7JWVv6JMGq353sLtuCA8xhAjCO53z77aUfiMZCDScp4dNhtEYQTjF0/P8+QeuUrbFnvsSA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(7916004)(366004)(396003)(346002)(376002)(39860400002)(136003)(451199015)(66476007)(8676002)(4326008)(66946007)(66556008)(316002)(2906002)(6486002)(6916009)(8936002)(6506007)(7416002)(478600001)(41300700001)(86362001)(6666004)(5660300002)(6512007)(26005)(186003)(1076003)(33716001)(83380400001)(9686003)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+h4cx4HW01mytRMXj31S1yHL5nRS3D8hh5AALkqaGa5BWTWMBB0dKSdZJkjF?=
 =?us-ascii?Q?BTNiU3lBL6v1IipsyO+vtwtB56K+hxkbJ9opybhCyNF5qgnbS1V7HJjPJIaH?=
 =?us-ascii?Q?CwDyqRvzD5rNI1qacX7gitOt3QGLivVxoDNRPwZf9sUrj5S0xZ++QEu6gJDj?=
 =?us-ascii?Q?JbR8BYZ9M30AWufxAeiP9MCXJLrmacMbQJOn3OS83wE8XirKiJWR8QpALGuB?=
 =?us-ascii?Q?XLrGuUhe7bY5Z035VhUpcCh327EYj30bhCX7FK8XxXpQhsAZjcd6K5iiQibM?=
 =?us-ascii?Q?CVWa9PZOdcEPd4DgJ0NsuyRpVjw58W9hL+THb0N0SxL1myGYNPau4m7gh4XL?=
 =?us-ascii?Q?S88GhyIRF9CFHOuBRg6WcwDd1y8quY+5cDEfRChMaq0W6VI3KJPt9voIunhA?=
 =?us-ascii?Q?drcTNmkicyYVsaPhhE+pMkfz0bH2CQirBYChL0xAlbO5+7KFjHnn549ukx+S?=
 =?us-ascii?Q?136m2S5CHN9gNYR76s8COs7Booqk9R31zdsY+YqGt6C7YouOGk7/1t+9/6Zj?=
 =?us-ascii?Q?QpXyx6uzYPj/WsYPfY8ZFOaLbbR/algvotyTOp7lkFI5hLvyfZt48i+yCLoI?=
 =?us-ascii?Q?gfAlCWegP/WJfdfvy7KkPue3orjxs9z9iYtmG7ufgCS6sVUf8G5Si2G7Hu0b?=
 =?us-ascii?Q?pKYT4BxUd7ez8/zSfNeDJAw0GDav/hvz5PONJwLHUD/AAwIXaW9Vz+oT+eOe?=
 =?us-ascii?Q?bbV1vRyhiZQo+1lCxD/iiR3WuH1I7tcGMUQf6avo1+8+ZyUQaVtbsXItzJy2?=
 =?us-ascii?Q?RcU+01BcxOFOS70H7Jrs9RihChO1PmtTErCV9mU73MvNWYVTACYdQu2eWa34?=
 =?us-ascii?Q?TydCAwPvz6QVywG5vYMCWYMqxFbf8RcQ4MPYEmH9Ca4Y8QwfntD7gcXdR2KH?=
 =?us-ascii?Q?r4JeULNYFCwn1Vrxho0HACveO5zugYQ88onj8GzDK1z9XEAc+L7TfwV5ftsV?=
 =?us-ascii?Q?ta1B3sDDf93Tzk8YMdGUxBrNa8UuuNEqtECAj9SrFJ5yNQ1oPo40/6Jm1q6z?=
 =?us-ascii?Q?m8qskF7PSv4g2GxvUnwkomdVnHEvjAi01CFm+5ycC+M1sCmsrnZIIpzVWnGs?=
 =?us-ascii?Q?2m9FH7fN4G8zC/HiUWehU6D8STjNxCy7ICKNliMiqKf+7rr8v7UQN1AE47xR?=
 =?us-ascii?Q?TaaCIO4RggdpZahvN/G2TxpXKGlhE5EAyyCw3X47mVeu83Vw6zC2sg3rVoqC?=
 =?us-ascii?Q?jDedknC8eetV7MXCrxnLsR/s4o91MZSSL6gfsiL6W371dC+eqQmbps8Ljtts?=
 =?us-ascii?Q?udMOzKxDtJ24on1q+q5DRaaEDl9ZmTy5MIEf32jQUQsKFzAkY7UZ/zyPH2NZ?=
 =?us-ascii?Q?Ez59nkgTZtOCPM5dxj2IwpORxYW+t9iJ+qNkI8kVpeL2onQZ4k3t6mxJxBcI?=
 =?us-ascii?Q?jP9eDhKRuHnLoyti0/rWzYOORyk/vadA5IFxN+payQVA0MyUEIsP1SMHwWTe?=
 =?us-ascii?Q?Y2pHgqAX3dFkb3JvPdsLJ4/6BXnz326+PeydSeU9tqZnl5GL8u1b2GAHYUpI?=
 =?us-ascii?Q?aQpl5DYjBUiAlDKcWReqJ6Jn1zxHu7qaZzIo6kNL6rg9XwFF6S0yaJxI8YR/?=
 =?us-ascii?Q?nyYiEottnk+1Zfy+rl4=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 463938e2-65e0-4a4b-d0b6-08da95365b2a
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Sep 2022 03:16:31.7901 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mb92XEF6o7a9M7tqOxR0cOFxGLdmJ4EUQW6GSIEGWxo9I1ig3dyt26hD1iZaASeU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7046
Received-SPF: pass client-ip=2a01:111:f400:fe02::605;
 envelope-from=GLin@suse.com;
 helo=EUR01-DB5-obe.outbound.protection.outlook.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 13 Sep 2022 03:21:45 -0000

On Tue, Sep 13, 2022 at 01:49:51AM +0800, Zhang Boyang wrote:
> Hi,
> 
> This patch should probably fix the slow loading problem introduced by
> 887f98f0db43 (mm: Allow dynamically requesting additional memory
> regions).
> 
> Although I'm not against increasing default heap size, simply increasing
> heap size may not fully fix the problem. I think the root cause is disk
> caches are always invalidated when almost every malloc() after default
> heap size is exhausted.
> 
Deferring disk cache invalidation may not be a good idea because disk
cache is not mission-critical, so it's reasonable to invalidate the
caches to squeeze more memory blocks. The real question is still about
the default heap size. The memory allocation path is not cheap and it
should be avoided as much as possible. If the first allocated heap can
fulfill the most cases, then users won't be bothered by the performance
drop that much.

Gary Lin

> However, I havn't reproduced the problem, so I haven't tested my patch.
> I would appreciate if someone can test this patch.
> 
> Changes in V2:
>   Use GRUB_MM_HEAP_GROW constant instead of hardcoding 0x100000.
>   Renamed "rsize" to "grow".
>   Check "grow" against sanity limits.
> 
> Best Regards,
> Zhang Boyang 
> 
> 
> 

