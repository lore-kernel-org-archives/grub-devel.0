Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lmBs0-0004o8-RT
	for mharc-grub-devel@gnu.org; Thu, 27 May 2021 05:00:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41000)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lmBs0-0004nz-07
 for grub-devel@gnu.org; Thu, 27 May 2021 05:00:00 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:48056)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lmBrx-0005yN-Dt
 for grub-devel@gnu.org; Thu, 27 May 2021 04:59:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1622105995;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=oF1pJEoXEKSQftNTTs0Sx/MwkjgnDe1YhbO6e6ZvR7k=;
 b=bdvZkZaDHYpg2ZxwKOSOOOiSFtgm/rdEIBdmr02Go4m5c4xOxWMeBeR7/YnoIqZwBpWXki
 rtpNzajGDw6/PpgWEfBFXjJr0xsvAUWzqZ2ABkxl470FEmi+1gYvRXdtUpI3Z4MihhQozR
 w1RwYxnSvEchE5FeE63NmCmOr0WWRDo=
Received: from EUR05-VI1-obe.outbound.protection.outlook.com
 (mail-vi1eur05lp2176.outbound.protection.outlook.com [104.47.17.176])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-22-0CyNtMC8NPiy1ViOKRH3IA-1; Thu, 27 May 2021 10:59:53 +0200
X-MC-Unique: 0CyNtMC8NPiy1ViOKRH3IA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AngptUPhAjVxIhZKqmI7GJH2pv8PMq3WrCPNmRyvb3oxCQ4NDbo26TWgbXy4oxC5SWhTlDfPHGIFR8OvZkNhXtABl5c1ZUz1eWNU9thgPpq52Uhzg36JcnZ/Mx2pfMWaE6yBDxbhu8SXdwROScKo3MhnPoMO9rfvaEBSfz5jdcI4NzRX0mnChazkyOPI1lrr+W2dBnsnSxdHh/l0AyowUmvd805Z/c0gOfGQidKHdSReUxCUYtGbotnJLzsnxeI8S7Cyox2KSPMvN/LofUT1qS40alYCuMIKaQJyab99DSJGPAhbyBal+LtzI4y630hlb2w/e2+cEx9IsAWDEAb1Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oF1pJEoXEKSQftNTTs0Sx/MwkjgnDe1YhbO6e6ZvR7k=;
 b=OQfSqH3O3nbtJiJl19bGTVVWUxweFV+23ka6GPxR31wv7Ee90VuMEoo2qIcqfTkj3Brz19kdVasxQIBqcCZf1X034C2+DpBcNt0Tn1aL3W8otN5rvsVkW8nSsC3r1G6qJfOGzzyhJ7vgadejeIbbd+MYIEIovEFFUlYbz79JNdzUZz53MgNxnRXdh2TywmahJkEGOBBq8RAHpAfLrt7iKqBjHbcoHMdZCMgsFo3Vrcx8PLugZCXqDcxWbr1dGXggAtSIhHdEsTMfhYnlo9eOGH0brUezxgFeuINCARSnd/PfUEhg4haqp5Tr85lwE+Eus6jyM9HLSLr8tXXUHbVqPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: colorremedies.com; dkim=none (message not signed)
 header.d=none; colorremedies.com; dmarc=none action=none header.from=suse.com; 
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DU2PR04MB8742.eurprd04.prod.outlook.com (2603:10a6:10:2e0::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4173.21; Thu, 27 May
 2021 08:59:51 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::ac9d:93ea:c7a:6033]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::ac9d:93ea:c7a:6033%3]) with mapi id 15.20.4173.020; Thu, 27 May 2021
 08:59:51 +0000
Date: Thu, 27 May 2021 16:59:42 +0800
From: Michael Chang <mchang@suse.com>
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: RFC: A partition for grubenv, etc.
Message-ID: <20210527085942.GA8422@mercury>
References: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
 <20210526091621.GB3985@mercury>
 <CAJCQCtS5yOvX3b232efi2OnmR7Ss4Sz5tjptnCnf=k-0d8pOTw@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJCQCtS5yOvX3b232efi2OnmR7Ss4Sz5tjptnCnf=k-0d8pOTw@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [114.36.82.44]
X-ClientProxiedBy: HK2PR04CA0080.apcprd04.prod.outlook.com
 (2603:1096:202:15::24) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (114.36.82.44) by
 HK2PR04CA0080.apcprd04.prod.outlook.com (2603:1096:202:15::24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4173.20 via Frontend Transport; Thu, 27 May 2021 08:59:50 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ddb4edc9-0d76-4ce5-4cc9-08d920edc9fa
X-MS-TrafficTypeDiagnostic: DU2PR04MB8742:
X-Microsoft-Antispam-PRVS: <DU2PR04MB8742D5BC7EC2870E47F10041AB239@DU2PR04MB8742.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6108;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: dUIWcZ+wpzogdeYdTj6BekpCg6+aaOWXVIDv5gWcrmoL183UjPHHO4MohdW3R45cDfXZzY8g2hV9+PHlg52oTzXWF0+TPZPclgPwmHLrcSKBs9ZZD5jgFPRwqcsWfhmlsvteFfAA/w6CWzFDm3asx+sOaQqzy6/H3wM5/04gnGQ2SIPecpzhDM3pBclrtepk6rAkidb/9grNWVbcluiZuOAg+iJ5aPjaagvpy4HGOXPw4AYb6b4wWlbxerxyt3xSu2EPbohwpUvAKmFficY2WJXwAngtgAAcN5vkL1QXpXldtknUhfdm5yOtRZQw4MuhKTXxDYH+JVl+enzEKl5ItYyW5GnPA5gBBuqC/5ALYQaIWgSz6ivWrxWKTdq83dPsl+zChVNvAe5CvVthy/lrtv7btdGhRh5QK8dTJxlms5lMi2ALmm5AmMhHoSqkrZdAoYtw8xVOj/L/jNpmV+MXmOFOLg8FGPVQlQsBAwf+PF6lF96UFCg8mQEURvmepDDSIgMG990cySM8xci/MXNExBgddaEARX+DxMQuo7vPJkrnxTnydPw7JoL/Mo3mZQteVjPytvuIw4ZV4c0/jfpaXgDXWpbJGxhhHXvU52OPApK21JBF6c+5wYHJy6/JWCLi1DYhCMFZYD11TD6YdwpLtQWq2n6ciaSCqkx+eabVwpSzy6X7zV8ykwOKxOQtz6r6
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(396003)(136003)(376002)(346002)(366004)(66946007)(55016002)(2906002)(1076003)(38350700002)(86362001)(66476007)(4326008)(316002)(6666004)(956004)(33716001)(38100700002)(8936002)(83380400001)(16526019)(53546011)(186003)(9576002)(26005)(33656002)(9686003)(6916009)(52116002)(478600001)(5660300002)(6496006)(8676002)(66556008)(11716005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?lStY4e1jsOm3yiiOqg4ahG2R6PP8+/LK20NASa7vFL8Q0L7L2mULL0ey48Fw?=
 =?us-ascii?Q?saT+dBGw4l4I3C0UuKQQHYZ/tgn+mlwSYabzUDBUrMH/xI3Q+SA+LMpu8jo7?=
 =?us-ascii?Q?Lbl5g4Tt2jbk7y9jFm/ejqvbMlbTMGBtVT2Dwf4SJiiremxOv40POpZKqK8Z?=
 =?us-ascii?Q?gXM2YpGTqxq+Of5woAlUmop0uoY+QNNS0mY5zfiMhhiX5DsdzZMijG7+q9Bi?=
 =?us-ascii?Q?+I5gBf2IWFFwz60V8ugyUm8IY2H4k9KKUJtYT0zvPJjWe2smS1CuTKnOyA9d?=
 =?us-ascii?Q?le52bVyivyziTHI5clIYSYU5STrdOwCxalYsKjLoRyEgmMiNP8BK0C6wsbeF?=
 =?us-ascii?Q?p3K8XztRo0Gllq767/k/GhQN0brJ+3iK3grv4dq3bVBbwbtuwTIg7T1fZ1Bt?=
 =?us-ascii?Q?RgEDchoAjm9E2I/xZ2JA33JL+7e91yEK5z2bBQNBOnNee+qc/2O1S5wQqUkI?=
 =?us-ascii?Q?PmKDxRtqHXb+a45af1zC+UGaoPq55njKbHx5DucZUqiHNu4tgdoRV5NTy+wi?=
 =?us-ascii?Q?N0goccHUkr2B2M4Oyw9v9+vLRihowGAlMCTuSGXh53yArq/RR6g7E7Zznnuv?=
 =?us-ascii?Q?BLNI0tmn7NBtG3NN7QLkHNIWvUpFUXA7Nq4CjnGhAoRaejONZyLspyx2kj2g?=
 =?us-ascii?Q?WE3IGEVzWllx6gSji6RO7y1uLcfbGPbb5IugxMrAwvUdS7oa9Y3RkhmP7Kp1?=
 =?us-ascii?Q?AT34bNLWpWAvcYNM+RhgEI6E3+7gQ3Kb5/+o3E9oepaE6YkuojwmcE9dIDD1?=
 =?us-ascii?Q?UKw5tyjg/2ll3gWVRS7crkIxZML2bUOa10uJDxpMhI7JiIRGGpARahlUM13X?=
 =?us-ascii?Q?ygLLmcY4qahqDpP56JBKNlG715xncp616UYwwYfOu2o2AAd1GYLQyG5cmUnC?=
 =?us-ascii?Q?MrbBeRUMzfwE1xpgRAJ47oD3qepfWbiyMbuuFlLBUUfF7zOsmgZKi3hUOPwH?=
 =?us-ascii?Q?DtrpdlQ1qIfsfS8RKK+Nyd/jB6abc3dH7lCSQz/vp84HxVXXyN//+IPvCkyb?=
 =?us-ascii?Q?IQQqckvH2IuQqPRggU31DS23btxl9+TSdFXzi6Gv3UxJvAW9rM0w36niyCxg?=
 =?us-ascii?Q?/c95foRhhy0/7KJ4/FQrEQGRAx0wI8AZmj5Fu5b4e8q2q4UgN+Scht3IqRso?=
 =?us-ascii?Q?NIcNC5LmMPFovqqU+RbTpmvJeBMQLiqRu5Gt7CLZV5FTLUf9mDmtG6kgKnyB?=
 =?us-ascii?Q?L051t4uS5MTJDqNkeS11P+p0JoqN7L6g/dcLKiHOFyleh3k1RUGc34WD+9ML?=
 =?us-ascii?Q?qTTtOkHErcJFDexIwQTRuQ2WfMqc3yhgoi5yAYIk3o/SM4Fo85l16U5N57mR?=
 =?us-ascii?Q?Lp1oyg3q6H6UaGgqAQwZP7B3?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddb4edc9-0d76-4ce5-4cc9-08d920edc9fa
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 May 2021 08:59:51.9001 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x/JAPgqwaaVdiBqq25xE/v9ZTnLztcpRjl2TamBhON+E6H20iOiJ9JMvRK230+2B
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8742
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 27 May 2021 09:00:00 -0000

On Wed, May 26, 2021 at 08:36:05PM -0600, Chris Murphy wrote:
> On Wed, May 26, 2021 at 3:17 AM Michael Chang via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> > On Tue, May 25, 2021 at 04:58:23PM -0600, Chris Murphy wrote:
> > > Hi,
> > >
> > > It's not possible for GRUB pre-boot environment to write to grubenv
> > > when it's on Btrfs, ZFS, LVM, mdadm raid, or LUKS. Also, at least XFS
> > > upstream is super skeptical of anything except kernel code making any
> > > kind of modification inside the file system region, and I suspect it's
> > > the same concern with ext4 developers too. While there are file system
> > > specific locations for bootloader usage, they're all different and
> > > quite small. XFS has none. ext4 has 512 bytes. Btrfs has maybe 1 or 2
> > > MiB, ZFS (?), mdadm (?) and LVM (?).
> > >
> > > Proposal: A new partition type for MBR and GPT, functionally a
> > > replacement for the BIOS Boot partition, but it would be a partition
> > > owned by the bootloader for whatever it wants to use it for. It'd be
> > > up to the bootloader to figure out how to segment it for bootloader
> > > and environmental portions. We definitely need both MBR and GPT
> > > partition types, it should be a partition exclusively reserved for the
> > > bootloader. This effectively deprecates the use of the MBR gap, and
> > > BIOS Boot partition types, and further it deprecates the use of file
> > > systems (all of them, for consistency sake) for the use of grubenv.
> > >
> > > Variation: Keep BIOS Boot and repurpose it to include grubenv, while
> > > also specifying an MBR type code for its equivalent.
> >
> > The grubenv should be treated as property per grub.cfg, not per image.
> > This means that the grubenv partition may have to be divided into slots
> > to store settings for each and every grub.cfg, and then additional data
> > to record the change (add/removal) and identification - which sounds
> > like to work out a filesystem.
> >
> > So the question is why not use filesystem writable by grub for the
> > proposed grubenv partition ? For UEFI we already have one, the EFI
> > System Partition.
> 
> Upstream GRUB doesn't use this location. Distros who create and sign
> their own grubx64.efi (et al) OSLoaders may assume the grub.cfg and
> grubenv are in the same path as the *efi OSLoader, but I can't say
> whether this is common. Certainly it leaves out sufficiently common
> cases including all of BIOS which still represents most virtual
> machines even if not most new hardware, and suggests abandoning the
> entire "/boot on $nameyourfilesystem" approach. Fedora no longer keeps
> the primary grub.cfg on the ESP, it's moved to /boot with a static
> grub.cfg on the ESP that fowards to the real one. I thought (open)SUSE
> did this too. *shrug*
> 
> So is the next era going to be we recommend /boot on FAT?

No. I meant a new partition type only for grubenv files and keep
everything else as is. The filesystem can be extX or FAT whichever is
writable by grub.  For efi, we probably don't need to define new
partition, as we can reuse the efi system partition.

It is easier to handle in script as we only need to point to the new
writable location if available, the concern to admin is that we also
have to define mount point for linux (eg /boot/grubenv).

Thanks,
Michael

> 
> 
> -- 
> Chris Murphy
> 


