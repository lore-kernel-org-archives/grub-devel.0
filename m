Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mQSwu-0004kR-UH
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2021 07:19:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49212)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mQSwm-0004iU-Hg
 for grub-devel@gnu.org; Wed, 15 Sep 2021 07:19:26 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:58376)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mQSux-0002QA-3I
 for grub-devel@gnu.org; Wed, 15 Sep 2021 07:19:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1631704647;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QjYDP5RqIcJUPQS9NH0cFSh9POaecwn0fG8k3eG1Xvw=;
 b=Htp+Ta4faakccX3VniSr+8UZGNwUTeJzjQLrVpBDVmWrQp9P8fpPINqLmrBsQ2qnftDbP2
 K7oQP2atS54qqSTTdd24n2ma5f/ZtxiE8RQNyptSH+njH7D0/JIHKo0tk2vIMUB6dc1yme
 TrVYQ6e2c0+05sk2vQ/MSyq3Ck80WZA=
Received: from EUR04-HE1-obe.outbound.protection.outlook.com
 (mail-he1eur04lp2051.outbound.protection.outlook.com [104.47.13.51]) (Using
 TLS) by relay.mimecast.com with ESMTP id de-mta-5-EpDwrWY8MdqishxETuKJeg-1;
 Wed, 15 Sep 2021 13:17:26 +0200
X-MC-Unique: EpDwrWY8MdqishxETuKJeg-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JZAbA/bh12aClTGkoPcp6eT1/cFVp8K5nHgg1mGIrajRAyDi0b4wpx8HVctiYS/4PLAa3V+yjU0G5n42+QZu9f0NVrYUj5fFxe+p3vc1q6frnRxsSQIk5SIAVbfT9gChCxf7S0NWkiBExI4DRnJxnRqaOxiuI2vLtaSYqSamWIh1R/8MVd7XL+Z+XSs52gkNP5aA9T7VtWMWiqE9TPCQlQ2ium6va2hwPLNE3dQztrCPkBcKjBjR7G/MfYe3IWcj/YeFk97UfnUQWVt0XZ+WPhnoaAOL+L1fLhe2UvjqBwy9IvOIf49uuz/usFBUC4kkaZ3mVFWkeMZIb2+C8Pvzfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=QjYDP5RqIcJUPQS9NH0cFSh9POaecwn0fG8k3eG1Xvw=;
 b=axIVjauvNtvESQd/Cir+i8w8q70K95x+5oMiEcowBUf9iNdzgXQ+5b9VnyABmdd8B+DqSp4FZbF2eOhFdDJnNUwBy1d1WQXaY9drrO1lOtmdpEaO+1yhKDVNV+x85Ee5dqC/BmflHYTQJqlJITobDDkPS/lkrUQAz01PnC5eeeOgJ0i8k+SZ10R8QFvGh25zVagR/guE8qbDhNCZB+AsL5/mv7ab1zQLY99p9CXFaHu3/0Hl8VrAUrbeuDMZpZUKKnB8Z4Acl9OZBbPaUloX7geioFA2MbVFurkui903Zp3X70vl/b9muGw3Q5QeJnJbEGQ5i2C4H/yjFU5K04l4AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DU2PR04MB8613.eurprd04.prod.outlook.com (2603:10a6:10:2d8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4523.14; Wed, 15 Sep
 2021 11:17:25 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::5586:d75d:b656:b85]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::5586:d75d:b656:b85%7]) with mapi id 15.20.4500.019; Wed, 15 Sep 2021
 11:17:25 +0000
Date: Wed, 15 Sep 2021 19:17:17 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH] Fix build error in binutils 2.36
Message-ID: <20210915111717.GA31294@mazu>
References: <20210802094115.19377-1-mchang@suse.com>
 <20210805130721.ajskggdw6ma6emzj@tomti.i.net-space.pl>
 <20210809043759.GA13488@mercury>
 <CAJ0EP40U+0VJ39Er9PHBOB4mL9Yq_SgSEjLq+ASy9UjafzMSeA@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJ0EP40U+0VJ39Er9PHBOB4mL9Yq_SgSEjLq+ASy9UjafzMSeA@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK2P15301CA0017.APCP153.PROD.OUTLOOK.COM
 (2603:1096:202:1::27) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from localhost (2001:b011:30d0:3f43:6600:6aff:fe77:a7be) by
 HK2P15301CA0017.APCP153.PROD.OUTLOOK.COM (2603:1096:202:1::27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4544.1 via Frontend Transport; Wed, 15 Sep 2021 11:17:24 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9c7748e6-dd82-40b8-0361-08d9783a6520
X-MS-TrafficTypeDiagnostic: DU2PR04MB8613:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <DU2PR04MB861306B9690BA72D988D606EABDB9@DU2PR04MB8613.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 1krpztJNEDBtDqkiF9VyoVovHye9IEMmRtLhav7ZGQMfCqKPPMmYuwAMWKkuVFH9IDlwPbXyioyRPd4559RcEOi7XMoYyi56iiYM+HW2mRbFGjA4n6+b9SVIOSA3pUTOOLIuMTks0Ywj75TIN8dVHzh6KkE92fujnOY9+jMqSNVtLzvScrUlbuMWc4F9uIiH/soKI7ogmSJyuHBNmHVsyyNFcixXHwY1lxsk+blgvBQhclIYvndUOScdq4PDB/OAwKGC1D2odadK6DR43zZ/WEk6PJ3x0kpGN7Moz/0UB0QA4ZO6LFdp68pJnkIB5m70g32LnFp2a2DsQmBNvkdLmGeglJxyinAvV8wqqi6gYW99K69QQmBYOjxUVBNw9xt35bIxE9NJUFwqgkvF0ATi5K2TNPOifoeeo7ZtguhCOLBqu0KOGkKPnP1U0cEh69egVHP+nAhhbEHVCi9xzFT0z3O2chieqQtHcBoco9NETSw25cHxvHUvA1iYuHl9a6GwA+woWtC7u08qbzSYUGuOba3Ibkrx5caYTTCLonBjlEkNAYdXRftybvJw1lECeyffJGBWB5VEMUlXUnfoRAiZBivEuFM5zaNhWiSvDjjvQuI6cy0TDxyk045Mp4Wd6tnu3tDfn4qqVgISO6oa1wTrM11lMiNMRb3uNk9iMMAm0Rggwylr203ctr7d1fr7mVjTtHHiIFYm3142zoN4FZfQBtaN2d/uSxgxx5hrSXHlFP0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(7916004)(136003)(346002)(376002)(39860400002)(396003)(366004)(8676002)(6486002)(38100700002)(478600001)(4744005)(9686003)(6496006)(966005)(6916009)(316002)(1076003)(53546011)(83380400001)(8936002)(86362001)(33716001)(66556008)(4326008)(66946007)(66476007)(33656002)(186003)(5660300002)(6666004)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9LCGwKmR3L2L9PlsLiv5J9AhO0sDkZRZuvqWxNySyvAMkSAWHT5f7fWwR9Z9?=
 =?us-ascii?Q?IagrhNS1YTTPpGXlX//01Zpt1lakeaaAOoBniSKXRvmwAfbYtyoUMxaWRvOI?=
 =?us-ascii?Q?yd9Ua/vjeavNTZvxTflVqX1TOfvmIgbIAp8mj/IVWC02VAneGNZmD7boyqTm?=
 =?us-ascii?Q?LeEpTC0RgGct2wiPD4ctllwx8cszQg5HqIh3oS/vXV1PFwHjSAzCTVp7gXiv?=
 =?us-ascii?Q?WYW/nCcfCgBgF9UcRa65SOKWkEl59UsUQHMvnEYLqFTlfqqvE78twlZO+kbm?=
 =?us-ascii?Q?We2VVTmTidwC7NbKEXkrnVESM3zBWBF4Y9lVoeNh3Vx2SuyxSTCGDbhR9owZ?=
 =?us-ascii?Q?IgqZYXGoG8xx2VWIqH3xwYbdHktMJFd1aHnZCfeuUXJZYXZHg3vKto1rcM/J?=
 =?us-ascii?Q?PhT0qcATzYwwSkBT00bE0O3VQftcc5EpiDbsZG3ubMkqYqQ4GANoDinSxoJI?=
 =?us-ascii?Q?PcfqaXCEiuI7o/udYUjtpDzsd4sIlII9FbmT/LOI8Uwbqdd+jjn26OdXY2eW?=
 =?us-ascii?Q?gvD+8wStobVzJJ8Koa7cylQTrLATKkFbC189lFyRkVdOhMOdMs2hJLnNepFj?=
 =?us-ascii?Q?+cgSqDz00w/24nRPVvVoScV4wtB4TISZ3O1W4BVpTbKcHbAQNdwyJG/eguPG?=
 =?us-ascii?Q?m73CVxKu3uB7rjfOjHYHI3d0I7s5N0QnzlIWOHXv45oJqAEbAOBdlC0vWfBL?=
 =?us-ascii?Q?wq/5B4sBOl9f7eAiSKr+N/pA1C6pJwqhWbyZnva9fEzTCngaW7oiCQ5my9vm?=
 =?us-ascii?Q?oO1tWslHPdD5Kl632CQe7lJDeDoUAJbL5ZbVtdZ2wef0anqSSk3mq5zkG6Sf?=
 =?us-ascii?Q?qUEL1Kwp1cd5ChVst429SYSgT20Vm17oToeJUZ52JGCKfhTzE4tk1aO+9MW2?=
 =?us-ascii?Q?O/F6JH0qaRiEgbSBoO8pgs2zJIZjbcMOF3GsyBl1LmVDWcIT24FpSt59L3HD?=
 =?us-ascii?Q?dxUk3dnnkx07avSoV9DJHPr138U9aBudwsaayULhShF/X5Gyz/ArHXCx5djX?=
 =?us-ascii?Q?GqTYJ/yY4sgsJDDM7pnWjJ9/w1x13MxPvBero/cx63c0LNWpvpSZE2MO4vnd?=
 =?us-ascii?Q?oXdlo6b4jb/ZGwxkX3KCMd4bGNU1PQetO0Cxat4JeQEaJQznFCQ89GphT9At?=
 =?us-ascii?Q?vXKVWVrm2r3deZ/ltkstkkqXaj9Ee3A+N3Kmmv9TfDnBZYH60nq/JMUxJJNX?=
 =?us-ascii?Q?V8z4RMDOUhpeK+UpuoS+Zz178R9dYamYI+BppcGzouRi9f4hJHWRSoVXShar?=
 =?us-ascii?Q?u6kjHN41xAivtJ+BJVS+O/rsdo/Sh5YURpqprPaGGhE5fN82R8PjKOlz6IRR?=
 =?us-ascii?Q?tPyaGwT/oC5xtzZqY6W6UyAdQhf1JEa99Ks3eBGNwAukscKdU9BgYbx6c5hI?=
 =?us-ascii?Q?pFhBjb0fbu48JBUcSJwAV7e7eOjw?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c7748e6-dd82-40b8-0361-08d9783a6520
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Sep 2021 11:17:25.1072 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G3buGNIvolmidklmMgYywWEYHLW5YxuDDkgalF4lKdlgmihlMA8AVrMXqJ/S7lvL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8613
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, MSGID_FROM_MTA_HEADER=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 15 Sep 2021 11:19:28 -0000

On Tue, Sep 14, 2021 at 10:13:36AM -0400, Mike Gilbert wrote:
> On Mon, Aug 9, 2021 at 12:37 AM Michael Chang via Grub-devel
> <grub-devel@gnu.org> wrote:

[snip]

> Just wondering if there has been any progress on this issue.
> 
> A few people have commented on the related bug [1] for Gentoo Linux
> and a couple have confirmed that this patch fixes the build failure.
> However, I haven't found anyone able to test if the resulting code
> actually works at run time.

We (openSUSE) have been using this patch for months and doesn't see any
problem thus far.

Thanks,
Michael

> 
> [1] https://bugs.gentoo.org/787221


