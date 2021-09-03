Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLxu1-0001D9-Om
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 21:21:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45564)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mLxtz-0001Cy-Ns
 for grub-devel@gnu.org; Thu, 02 Sep 2021 21:21:55 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:34154)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mLxtv-00060A-Vi
 for grub-devel@gnu.org; Thu, 02 Sep 2021 21:21:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1630632109;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=vrCmdZpEt6456HiV0JMpewWn4QypFtJ+8H2tAeUqFrE=;
 b=YdIfF8PvxBBm0lJ0Yj0m7m6rFH8Ux0DmBnHwVFCRCg7P/hxaEpCTFTJEV+jz6z3fX/642Y
 gpdmA/aztMLb03mcnWWh9z6CYpvnAT7g40lsNoARJEToo9Au7U9MusaFEsu1MQi5OZVQ7R
 Rq9MW/IPx+b3VOjTGka/9+96bsoM80Y=
Received: from EUR05-DB8-obe.outbound.protection.outlook.com
 (mail-db8eur05lp2107.outbound.protection.outlook.com [104.47.17.107])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-9-wNgqUGgLMZm_yLZBTWlsaA-1; Fri, 03 Sep 2021 03:21:48 +0200
X-MC-Unique: wNgqUGgLMZm_yLZBTWlsaA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Kkd6GtVnMlCUna88Urem42YBvQqvWxjHKDp45I48Syt//TkGJkkFuYah2V59M0j4x+LrNI0ptdp63GCA1pUIfehNEpZFYMXQKXHbacjLnnDoJTLnaIULaLE5oFKniHm2EEKdFHwfVUgyo8gstIAFC0TKWtkEQCAFQHBpVpHEquNoiSnmOzigvkCBWHEvKyvJIft99o8W5uDH9uJ7pqT+FUiff3VMtP5JVftg5sUujS+FO8DYIExZLjWnG+3wSKoLkD5LZyvBENLhvNN7d/4CyL70Lpl3hqvn2IOuB2+9gHafe2yl92MinMfnESagOGjDbucOhttGDE5OD0SMJk5KEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=vrCmdZpEt6456HiV0JMpewWn4QypFtJ+8H2tAeUqFrE=;
 b=frxEtM/QtsYZgIayiu17T93RbkSgYVyF+dtUddiDcMPpBEKDID8ilD7j8M6M0O79AN+CAIT24R7OqB51HJYY83LylhVS4jP9k/QZU3u2M33Tv/wBHZnMjNlCMoqmBcO7JeZ2kJWvra55cD7q1h1B07TEHxcNjj8doR9VRmUG56/15MY2muta+ZT6cpEJ2b5H/5HzF58zxfimASH5nnKFxiDAtRED5WjptUNw9N0RF/2GhqQC1LdXKlVTho754AvV0+RrOAVaPT8fyE4J+49dq/Sl/tMp9RsH+f/Z3VcaGy/b0lhg1lOn69RKD3BL/rKJaMzuyggR/wI9QVhRK8bIEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DU2PR04MB8696.eurprd04.prod.outlook.com (2603:10a6:10:2df::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4478.22; Fri, 3 Sep
 2021 01:21:46 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::5586:d75d:b656:b85]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::5586:d75d:b656:b85%7]) with mapi id 15.20.4478.021; Fri, 3 Sep 2021
 01:21:46 +0000
Date: Fri, 3 Sep 2021 09:21:39 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] i386-pc: build btrfs zstd support into separate module
Message-ID: <20210903012139.GA6661@mazu>
References: <20210831071228.8282-1-mchang@suse.com>
 <20210901163822.5vq766pc2wdjveef@tomti.i.net-space.pl>
 <20210902054830.GA9354@mazu>
 <20210902121252.fa3heoxb6afza7tq@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210902121252.fa3heoxb6afza7tq@tomti.i.net-space.pl>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK2P15301CA0019.APCP153.PROD.OUTLOOK.COM
 (2603:1096:202:1::29) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from localhost (2001:b011:30d0:1e12:6600:6aff:fe77:a7be) by
 HK2P15301CA0019.APCP153.PROD.OUTLOOK.COM (2603:1096:202:1::29) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4500.1 via Frontend Transport; Fri, 3 Sep 2021 01:21:45 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5329f935-a565-4e5b-468d-08d96e793216
X-MS-TrafficTypeDiagnostic: DU2PR04MB8696:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <DU2PR04MB86963EE25F2CF0009AACA071ABCF9@DU2PR04MB8696.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: C7MTVZ2JKOUu4u/ObUIvSxUyzn/rOAfSy+Yru2cG2ZCG3ItwKikpRCkKdu+Xq9m+xMAi5RXsHTJ6Vv4vbC8s1BswnpGaT8YE9wvVqluuIuOoMDLp5QQc0D+AwC3vl++t5WheMabG3SVTYw01zzofd6L0WDBwCWzpVFP4JjBcQoUApA70vVKo89i0ZORrSnqLXdRffe7xNJq+b04NnYYkjg5p3EWz19tfpzvNJOwhtWeJYhP2zkNE0Dj05CjvXhum5gqvUlFNYk34mxnKjFZ/5RcroqhaeU7B+vjeiNx61lk5rPsCPPPAkEwTpJ/xaspXbCeCD5mLHl6bQXicxifEcRXRdV7BfBLeLoMzXDX0RwK+qw4bfX1wXmN6RcHKW6Y/8Uf+3LQcF1R2gdHPzG0bdaWi9NwA20oUf3daBy7CQxGjg7VMtikO3TvdIXmMcKr0dLvgDnYuGHY6vcB8WAICQTTqh1xVBfCBhcLlSzLKwmwBwWb1fhRCWU2wqTHK/J70KY5WGo7kGp45AF5mHcSOffQ0slUHhvjZkmKMPxnrvlqFlworCW99AGhrx4OIRPgrNVcfTYQjnUk3tGQACB4YVtphl1+AfOW6gKmVM2zgdQPt7/SfAN13hzahuO9P79zdVGNY/009x41qHt65ggcMvCp+4t0rnVYM7Fj8kcQ3uQuYqQ9i2AWJyswA+jRlAStLPjqjz43RExZ4+fcxrul+zdS+0jhPKOwaYB1ZL4D+7OE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(7916004)(366004)(6916009)(33716001)(966005)(8936002)(5660300002)(508600001)(86362001)(66556008)(66476007)(66946007)(186003)(2906002)(8676002)(33656002)(6486002)(1076003)(9686003)(38100700002)(6666004)(83380400001)(316002)(6496006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?O35LZAphcpIR6pzQNsJUY2R4JxZ8+CfnUIN1fd/3MeVykdtWw39AdlPWoMYw?=
 =?us-ascii?Q?uFs2P+ENSwuzLDpdjwMQxOhF71iMJSo2F3fZq93FS277NnsMVaZDE7djU/bu?=
 =?us-ascii?Q?v29gK5jJC5Er5HMt1yif8FQ5xIQ9nwLKc7HuyKat66Idpdby1EUfyugoQC7t?=
 =?us-ascii?Q?xXxttqvJ8IREupyhioBcf+TBlhijlOszLATggFvvossWew9vrGFUSgTJxbaj?=
 =?us-ascii?Q?WJS2QVMwuYjqaaBS9+oa0LcO54s9xP9ASPRD0sXlsRnS4ULlhJ3AedQnm7B+?=
 =?us-ascii?Q?SybMoFwYKmTDA51p7AbLByfshcu/sMCmbUuWHIN3KS81GnPg7BjWlPdmXd0v?=
 =?us-ascii?Q?kqz6jEUxMgF1uZnAP/7CtfvvEDApAfrALIq6kyVJ+9XGeXMScJfW/G6QhpmG?=
 =?us-ascii?Q?kH4Xz9oojp0pkWB//pnK7mAV42KcJJjLgHVgHp6B24j6VIn6mOufOtcX8lBD?=
 =?us-ascii?Q?LnZ3vRH6f+5le8p+/oz1Ta09tknFebolQRFghuZHn0nJOQpaNg2Uh1Jt1iG+?=
 =?us-ascii?Q?Sbw/pKIsqKL6RlLdgecEAhvNfj70pypxQbkvW+1vWJjR53wR/olrmtGp1yq7?=
 =?us-ascii?Q?FmahbMtktBywhO34C4TDemzCMTECSoeS0C7sQ8z+Vwhdq7+AtqzQ58JVrkc9?=
 =?us-ascii?Q?EGJiMIYgVwwRs2HdCFikO+W12D7Ht7xQcJGi7T9EudVkHdynhtlMbSa5qvMS?=
 =?us-ascii?Q?OrQg3ZZR8HouKELFFivABsCG977hdFOcw2PF2XUdj/z6uwn5PboGIYMu4eBB?=
 =?us-ascii?Q?GFasPE0iHA8Jkv9qopL7RZF8jA+7Zo1yEWkvkzjd+JO6WzcMYupmjW3ThBVd?=
 =?us-ascii?Q?lIG+sWaJhjYurqmVQIyui+OoV3BDziGyXQq6WSkztP1HU8vdb/Z7tb84s4tQ?=
 =?us-ascii?Q?A/uCVPQHTghlqQLNXz2SjKTODPUCiOHw3dfQng/PxlutDhcfs85ZYmwXvN57?=
 =?us-ascii?Q?B2WTan9bH3Wine/px/sXfgZ8Fl3BZ9w72RFFVUZu18fJRS3X8fj4/S1WXBGj?=
 =?us-ascii?Q?YJzPQP0z+XOhUeoUvKp6Tnyd9OYC9pGDF5egyz8iJXKN1AW6sQ8pcWszHZz6?=
 =?us-ascii?Q?EfgIi+rOZwnjAe4jdh1LOBteZRJUKID721LM0dJcvt40Mj8lVrHsvEjXXmdX?=
 =?us-ascii?Q?9or5+BKr+nIiFfokEue5XxKIAmiDpZhx0tuavdKZMoVznaKwKKdCHH+y3I+T?=
 =?us-ascii?Q?zG1SLGBnJxZxvsD/5kd9sVfhl/6/rcNVhrdplpntuNYcMDk96ta+kTZ0u0Up?=
 =?us-ascii?Q?bIo0azutn6CaxWU5mwfZk+xiLu4BTe2n+igASPDTYmOAm1lB4aPUQqzN5ZLK?=
 =?us-ascii?Q?ZF2g26+cODR8uFP4gfEil+6JGoPJa9zgpxIy5sEsLX3i1FDSJAwmqrqg2PR5?=
 =?us-ascii?Q?Kr6vEaI2qKn0bxlIkjG/L3MF0Dzt?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5329f935-a565-4e5b-468d-08d96e793216
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Sep 2021 01:21:46.1179 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jj7E0yldAi89qnWF9X4/wFuMFzXsJolJeUMHUdnISWL2Rhw4VvODKa3rzOWR9T/X
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8696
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
X-List-Received-Date: Fri, 03 Sep 2021 01:21:55 -0000

On Thu, Sep 02, 2021 at 02:12:52PM +0200, Daniel Kiper wrote:
> On Thu, Sep 02, 2021 at 01:48:30PM +0800, Michael Chang via Grub-devel wrote:
> > On Wed, Sep 01, 2021 at 06:38:22PM +0200, Daniel Kiper wrote:
> > > On Tue, Aug 31, 2021 at 03:12:28PM +0800, Michael Chang via Grub-devel wrote:
> > > > The zstd support in btrfs brings significant size increment to the
> > > > on-disk image that it can no longer fit into btrfs bootloader area and
> > > > short mbr gap.
> > > >
> > > > In order to support grub update on outstanding i386-pc setup with these
> > > > size constraints remain in place, here we build the zstd suppprt of
> > > > btrfs into a separate module, named btrfs_zstd, to alleviate the size
> > > > change. Please note this only makes it's way to i386-pc, other
> > > > architecture is not affected.
> > >
> > > I am OK with extracting zstd code from btrfs code. However, I want that be
> > > done for all architectures and platforms. No exceptions.
> >
> > May I ask for more background about this decision ?
> 
> Yes, I want the same code and behavior for all architectures and
> platforms if possible.
> 
> > Given that btrfs compression is per file property and can be
> > recompressed on the fly, there is no way to detect it beforehand thus
> > the safest bet is to assume that it is always needed. In other words if
> > the platform has no known limitation on the size of image, the zstd code
> > should be indivisible to btrfs.mo.
> 
> Wait, you said this in the commit message too:
> 
>   Therefore if the system has enough space of embedding area for grub then
>   zstd support for btrfs will be enabled automatically in the process of
>   running grub-install through inserting btrfs_zstd module to the on-disk
>   image, otherwise a warning will be logged on screen to indicate user
>   that zstd support for btrfs is disabled due to the size limit.
> 
> So, I thought this may work in the same way in all cases. If this is not
> true you have to fix this. Otherwise I cannot take this patch.

I literally don't like to propagate this (somewhat awkward) fix to other
architectures that do not have sensible requirement to it, though it
looks possible to do so.

If this doesn't meet the expection then I'm sorry.

> 
> TBH, I should reject this patch immediately because this is "small MBR
> gap stuff". And as I said a few months ago, I want to stop to pay
> attention to "small MBR gap stuff" in upstream. Sorry for being blunt
> but it is full can of worms, i.e., each patch like that one adds more
> cruft which we have to take care because a few folks in the wild could
> not spend a few hours to repartition their systems. I think distros
> should start putting more effort in educating their users WRT to small
> MBR gap and problems related to it instead of pushing again and again
> upstream patches which make the GRUB code more complicated.

Well, I think the short mbr gap issue is all well received been
discussed several times. The reason I'm poking this beehive again is
just that I can't resist to fix problem from our users who opted to use
"btrfs partition" which differs to "short mbr gap" with a lot more user
base and sensible usecases.

FWIW we want to address this problem, because mbr gap is adjustable via
re-partitioning but btrfs bootloader area is not.

Thanks,
Michael

> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


