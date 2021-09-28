Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mV5vm-0000EU-Qv
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2021 01:45:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57752)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mV5vh-0000E1-L6
 for grub-devel@gnu.org; Tue, 28 Sep 2021 01:45:25 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:22160)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mV5ve-00073w-M1
 for grub-devel@gnu.org; Tue, 28 Sep 2021 01:45:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1632807920;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Eikqf83cn58P0uPc+i+rNsjg1zI+QDUOWsPr5kvoRD4=;
 b=TqAlPLFH3gBCKn2BgnZxwkCGrY1eTSJ7LRzUiQvPk5URegW4yCYSHFBjmKi6XsXT4IePah
 tBiHXlpVy95jh2h2fsLYzGLJLLKvIuhR5da5XUWTR1BIJX4Cbg43NeIRKIt6ggxhqPCN8t
 fv1XVq5dUotHIU/hohxWn1mNDEChly8=
Received: from EUR04-DB3-obe.outbound.protection.outlook.com
 (mail-db3eur04lp2058.outbound.protection.outlook.com [104.47.12.58]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-35-jb06gcMONfmxGRGa57SwsQ-1; Tue, 28 Sep 2021 07:45:19 +0200
X-MC-Unique: jb06gcMONfmxGRGa57SwsQ-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CXr3Oa3j9WPYIYwt86x5yIyoNUQ9a5uIT0+nmhzlCGFdn1/M9c4cNVfkaAMicdh32rvKpXcunTfdo1gzkmzHTR+7+BEIeAkQl3xi4ZVLAe04LxvPJBKrUchIrh6/x4PJLCe12w+CFMwQ5J6WdwId0W8F9SFVAaLNok73a8F5Jy9nPjv3hlPRbtpqpgZyH73Q7no1V531AmTzcznmLMYu6nIq9qA7gKmKe9K3ueDnWYdqLGFrYPQ0jyrTmwzgnB6YLgp+ry9Rq6lN4iy7sTDxJ/PE/OvRTl6IfNoTjTR1Kfv36BgLD76gz+sCEKHKuazDLN6Esuu+PjiHtmpOVHzwpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=Eikqf83cn58P0uPc+i+rNsjg1zI+QDUOWsPr5kvoRD4=;
 b=NB3BwvXQ4+Hi4dceuThaLdoBdD+3A9dQjimvGSwF+0ZJdtre2pGnRPUSNTePF0Wr80AVTBUM2BvuTWEu6ft6iDQnWZfdAP66b+RaDoSple61cNv4/zLN9Xib4dk7yY3Z2uU6En55ijP8m/G4ZVl6i+jowGf1TOhIPoxju6h35Bs0iwGf7djsh0tYIrLB6LrjA2lsu23a+HUA84HF4Qi/7q2lvSiZvSVBZDGxVD3YXLqwnu1xblJkgYgV07vfbyo4SinB8UOLIHrC1lGfe7Cv6k2yhVFTcalOgXy2NyByI8X9TXX+udV4JsZGcaP7X13KRQ0tSXTeiwvTX1K+rVilXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DU2PR04MB8694.eurprd04.prod.outlook.com (2603:10a6:10:2dd::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4544.16; Tue, 28 Sep
 2021 05:45:17 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::7c78:3729:f82b:6802]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::7c78:3729:f82b:6802%8]) with mapi id 15.20.4544.022; Tue, 28 Sep 2021
 05:45:17 +0000
Date: Tue, 28 Sep 2021 13:45:11 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH v2] Fix build error in binutils 2.36
Message-ID: <20210928054511.GA25755@mazu>
References: <20210927094121.12646-1-mchang@suse.com>
 <CAJ0EP41O2SA2DBvuXouBGYDuzwpSY9oEmsBPn3smoim9ayaJJQ@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJ0EP41O2SA2DBvuXouBGYDuzwpSY9oEmsBPn3smoim9ayaJJQ@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HKAPR03CA0025.apcprd03.prod.outlook.com
 (2603:1096:203:c9::12) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
Received: from localhost (2001:b011:30d0:199c:6600:6aff:fe77:a7be) by
 HKAPR03CA0025.apcprd03.prod.outlook.com (2603:1096:203:c9::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4566.8 via Frontend Transport; Tue, 28 Sep 2021 05:45:16 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 08300b93-de0a-4c94-0f47-08d98243269a
X-MS-TrafficTypeDiagnostic: DU2PR04MB8694:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <DU2PR04MB8694E1B21F6E385E3094B881ABA89@DU2PR04MB8694.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4941;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: nmkF7IPo9+z6/t1KfhgNL/YGOu7U+IXy59UjkGrCpSlWg7DF+WpHq5y6g60Ohoa538ivGOjD3S9i1P2j6T511AVp/D6x7AwNtFr1EyuafwCTKLsL4UQD7TibubnUYNxguTv/okruojfCHDFbKeF1qn0sKPlAVTuLSGaaULJ8NmyqGnFpQR89VKdcw0tPlpAePG/6GRBgtrQcB7kIgzVChY+gk1rnmEaGE1yE8NeZdZl4ZENZb8ovZZHtg0Z4r8A35ZllXqW3uVLWnghCTyc9NOhr0vYnhnnHQLwKAnuqaLgzPI2X70b9W6XvjHmiyr6htVLn2h/tLUiXWPNTeWvCy1yKsAhqJ5a61NpPwVFYjelHCW2K/KIXm0gIfCKH7K6W/8jzy4Snm8UE6W9cw6nxwMqCOHdrLjyYq4ka4DqVotVYUPQrV+Wm+Y8i/nYUEAF1e21TUe+xhAmqR1Iymh1RtH2dKnoUu3AX9wctmMrIJnJZCeYZbfwGeyVfwbrTmj51GfD66Hh7z0wCAIirJIVaP1rz32p65/TocdO5xarSYXNL7yYl//DcLE5Y53hEWK9/LsNSE2Hg1s+tcUW6r8jPny1xI+pfMT6SoM/VgVREACOoyrZ7WpvULxOITSm3by+aaq371BdcgcdiwQVrmcuT1+n/tj/UUzO5vCOw+eZUyHD87a7G5fazQHkr5pgw6t36KovY0fx797LHhXCo/ZnxW8xPFypDZxyOiiz8Qu85yy4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(7916004)(366004)(1076003)(6486002)(5660300002)(33716001)(508600001)(6666004)(2906002)(38100700002)(966005)(6916009)(4326008)(4744005)(9686003)(53546011)(66556008)(66946007)(8676002)(316002)(66476007)(8936002)(86362001)(6496006)(33656002)(186003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/+7tUInjXzt8g8cTX10zCBt3KL2CtzK2FmWjrnBvun8ZTJeTkaX7khizfGsr?=
 =?us-ascii?Q?s73cg70WUv7ikqVUApPImFX6GnflAe7LZlIZdlLchLEwZRjENHftEUHathYN?=
 =?us-ascii?Q?zd9xKOq2GEn+wUU0dI8GQN1IMPFyRKoJv3nawOBhOQTO2neyaqDDS0ghhDpb?=
 =?us-ascii?Q?fl8D0PFt2vUub6f4//a38ksuu1zGwVeFsDr7aeB4oXiRMmuc1jYWbH+7cb5W?=
 =?us-ascii?Q?vrb0aeGghpsrDNvpW7GsUdSeuB0KusnvGIZvHjQAi+EL9uIHxImAi4daTYqS?=
 =?us-ascii?Q?sCkp67dbeiv0ERuFtWU4TeLZqhq6hnWF7SSQcHsX2UFj8GrZyk9WWRBU+f8y?=
 =?us-ascii?Q?rGhcPPqKqr+flvuDwNCvMoWB2ulDUOvyN7JpMVOnEbrOZSA/gXKsa856hQ8h?=
 =?us-ascii?Q?OZlJ8kAh5MLFFtgZPRYvcces3T4OjhQQiPjfBmesTnjs68OwmtBfAJWfWrjm?=
 =?us-ascii?Q?Y5fBGNEHOoa07Dqv9d8BaDN6QjB6tDzWpkfk26Iy3mgrVRghDONy4AcuiGHY?=
 =?us-ascii?Q?Z3NmeM77EQWqXC+IEq3ckBoHKcqeyqYuymEe/uQyX15NeJmme9KufLNu3+HM?=
 =?us-ascii?Q?bZhfuIgVV6sMmW1OxulLEaT+TX/veqBFmCneG6D2YNsb2dvRUg/hYAhROva4?=
 =?us-ascii?Q?mpp2KRGHzJXBSFGR2ws58KLuOwfXi1fBzFhjmKDd8pCCOIe7AjyJ2fcOOGer?=
 =?us-ascii?Q?am3aKULIKfeVX0EMPuoSlgZeSX0H0oCWzoRBB4RpzQCIbgevEG9UhCWO9sM+?=
 =?us-ascii?Q?/rMxPyhkVa7J2VyHcan/dG4f6PGzgJGMahIxua8/CVwZl5ecfnm16J7nPXUq?=
 =?us-ascii?Q?vhC/GdEhaFNUaxa15CTwuxAP8RVyB1WihEae6gZY83LIPqsUQDuJzyEi9QDf?=
 =?us-ascii?Q?dIdPO/HZzd9hOsen62+B1PIbfxgLPhYEQfle8dHhv7iQzBq1T8/YvZWxbb9+?=
 =?us-ascii?Q?I8P1x66r885Aj5hmemdezY/EQa0YWkM7V4+jt/Fc/ml+/vjTehNQ60MDar4Q?=
 =?us-ascii?Q?jWFMOiIuNOEBny0mbQZWj8pBNnMmMljc+3p66ZD/YcalVqKGRKydPHw5t1dB?=
 =?us-ascii?Q?0rFofKN+DRpFHMWTAq1QTGkkwKVetrKVR97Q2kR5Q4bUE/4oudPJdEtwpGNB?=
 =?us-ascii?Q?+9oaa9TJkQuopCxhPKaC1+cjX7prXxPC+eEiCaCRNUhkHI1pXegu1YJHxABH?=
 =?us-ascii?Q?B2HHeUkqTRG0R7xqQPaqUgO/oOoKeJOsT8kVPdwKY1o9SGbx/DxhnswTmn2v?=
 =?us-ascii?Q?yzZU4zuNdu4X2Fv0kEcK0ikF8AvvYl64ai8Av4y0m8YLr/Y33LhFelqR7QpO?=
 =?us-ascii?Q?Vo8xvoheCqpMyvy8RQBukcAHNmsPiL76MACXMUw2Mkotwr3q0kUkfG85ch4b?=
 =?us-ascii?Q?rS3tHCi7QxSRD7ULn0OYHTFvziW6?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08300b93-de0a-4c94-0f47-08d98243269a
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Sep 2021 05:45:17.3836 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zf87amLlUIcQUbzHN+xE+Ev4VvqQyNDYtLem05wsIEd25Ut5jVlJ2mTmuEEIAqxO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8694
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 28 Sep 2021 05:45:26 -0000

On Mon, Sep 27, 2021 at 10:18:49AM -0400, Mike Gilbert wrote:
> On Mon, Sep 27, 2021 at 5:41 AM Michael Chang via Grub-devel
> <grub-devel@gnu.org> wrote:
> > It is also worth mentioning that binutils upstream apparently doesn't
> > seem to consider this as a bug [2] and proposed to use
> > -Wl,-Ttext-segment,0 which's not fruitful as what has been tested by
> > gentoo [3].
> > ...
> > [2] Ref: https://bugs.gentoo.org/787221
> > [3] Ref: https://sourceware.org/bugzilla/show_bug.cgi?id=27377
> 
> I think these references are reversed.

Thanks for spotting this. I will send a new version for correcting this.

Regards,
Michael


