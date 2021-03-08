Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lJ7zI-0001Db-28
	for mharc-grub-devel@gnu.org; Sun, 07 Mar 2021 23:59:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38288)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lJ7zG-0001DC-Nx
 for grub-devel@gnu.org; Sun, 07 Mar 2021 23:59:22 -0500
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:40206)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lJ7zE-0002GW-9X
 for grub-devel@gnu.org; Sun, 07 Mar 2021 23:59:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1615179556;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=VqrIgKKrt/qBZxA05EpkZ4vngKQKIpcohXpBJRgBriw=;
 b=lno8BEuxCoQaGS1k79u+30kpdbRTvfIwzgw9qtiKrpxgj74wU3tUI/UKNgjuvaMpnKlUsz
 /WrOWq7RA4kgxjv9duWjOkXaru5To2YpgQ8YQNEXkm4TZvQIYiPRMzL0qsEokazcDch47K
 OTij1NVc5ILCq/0laob8OJ3MElI6TrY=
Received: from EUR04-VI1-obe.outbound.protection.outlook.com
 (mail-vi1eur04lp2052.outbound.protection.outlook.com [104.47.14.52]) (Using
 TLS) by relay.mimecast.com with ESMTP id de-mta-3-RVjrMToAPb-rt3mH7_8AQg-1;
 Mon, 08 Mar 2021 05:59:15 +0100
X-MC-Unique: RVjrMToAPb-rt3mH7_8AQg-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=g77HFlmL63bUyV3qmHCN7A7wPvEzWJ5s4XbhJmZvqqtmmuGOiB+3m/TnufUJyoxuodM11c+j+CaHUIErU4iNTfKPLotb2WyO2KxC7qNfH5BlLyOQxJh+oxq6uPriVf1JE0fPGxuPCV++LWFVNylk/xx5PBVIus2ZSG18Y5kBu8f0fmyM4dKOcDcanHvVI2g3E4yV6PENbZfRgJkDmIXJve48vepE0xiYjYPZD5mOjuZ19+NjJ/aaTjB+gpBHbdc63dFJBf+qggl+8vnVJYvO/TkvaH5KpoZujsImCtbcNspusjOuJOfZQ2xez/afPWjhxYKkPWYuCCz2q3jMhsv9vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VqrIgKKrt/qBZxA05EpkZ4vngKQKIpcohXpBJRgBriw=;
 b=guK4dmTPLm3Yy8LHh1J7gFtBcLovpyii0UxOYdeOoSs9hACT2woEeq5bwWKT3rPaGEhVWbCh0E0Wi4DKDGoS/hwgcklKBEKPz+nGYSj8ClfEMo+rtcH4hiqLPFRmF11aoUzmBJAqJvA6Fz5SPae5w9d9gBrN7AAUqfZGm/mdki99sfPk+ilVQI265ZzImiG9TRpHXBjVU94pW39w/1dHit2iWW5QCBSMnvEp14fSsO4wMEXWZdDKZVt8JnR12J26BEiZA2mWASxjWszQdnGU/rqwhFygMB72VWmL3Dx2o7AY4Hfm9XZJk+gUSaA9BrdYxaGuDJn8Qa81v1cjCWZKKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: canonical.com; dkim=none (message not signed)
 header.d=none;canonical.com; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR0401MB2560.eurprd04.prod.outlook.com (2603:10a6:800:58::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.20; Mon, 8 Mar
 2021 04:59:13 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf%6]) with mapi id 15.20.3890.038; Mon, 8 Mar 2021
 04:59:13 +0000
Date: Mon, 8 Mar 2021 12:59:05 +0800
From: Michael Chang <mchang@suse.com>
To: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add chainloaded image as shim's verifiable object
Message-ID: <20210308045905.GD5747@mercury>
References: <20210305121126.23928-1-mchang@suse.com>
 <CADWks+bYZCws0V3D_aXJ1YN+=xVS6OGdY+Xq4xvJ9-ERYGrxjw@mail.gmail.com>
 <20210305133430.GA30371@mercury>
 <CADWks+a17CDUrzzWaNR9mPAaLC=_-NTfTf1QekpH7fr_7QXKBg@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADWks+a17CDUrzzWaNR9mPAaLC=_-NTfTf1QekpH7fr_7QXKBg@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [2001:b011:30d0:19a2:5231:f6e2:a0cb:7586]
X-ClientProxiedBy: HK2PR02CA0211.apcprd02.prod.outlook.com
 (2603:1096:201:20::23) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b011:30d0:19a2:5231:f6e2:a0cb:7586) by
 HK2PR02CA0211.apcprd02.prod.outlook.com (2603:1096:201:20::23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3912.17 via Frontend Transport; Mon, 8 Mar 2021 04:59:12 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 1a1c334a-21cb-46a0-f227-08d8e1eeeacd
X-MS-TrafficTypeDiagnostic: VI1PR0401MB2560:
X-Microsoft-Antispam-PRVS: <VI1PR0401MB25605302EC46BD5710951B69AB939@VI1PR0401MB2560.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: QKvGQCvlXQqirBKOhUn2tFgs7h3e3ruBdI4etFbIo4y4qN/dsnckSyUL2/TAQLZJbp1OWsno7iN6hcpM+U2t77CmLKWPa28s513FiDOSYmss4GUbVzPbWGrOWvjf7Ag546Wtzib5Z/JlXDX/4vXPGZTZl23tcLAqXMIEEFgujyDZ/A4xY06IKbNX/Nvec/t5IwCl+gGHk7HRWp/Qb5yFABS3o0sldJYSuIv53Rasw7qce7KZ9xlKwlf9gxKdacH0wyLjIWW/9gIQIXBZjxHuHdr5OBnUdi9KxqEfGo3cJX0rm9qFAerlDhFc8lAuv2g/c2DxnBKhtkbZmme/744Slp390lrA4VhGlA4mAmW4Wc8CEGDgg4mGRP4e83EF8lyLRHe0pnwqUbDAqHM1MhbP27pxwAyLP42sMXPMrg7c4keKyNvR7bviSyfjD6AS3hcCXsFHYK7XJsSF6JcNDIOgzP14l3qgU32pt65F2Wz4/EKowF+yIsojT0BsZgwyUQdMQEGTovEBvVoJ0wsdmeF2VpH7tKiyuiZImf0TPhmrCs3porpsWjul9sgM5ZbFfLXz87HI5hE8lll+7QDUxMM2yOj8wZbWK4n66DNVq+6S5mo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(136003)(396003)(39860400002)(346002)(366004)(9686003)(53546011)(52116002)(8676002)(9576002)(1076003)(86362001)(316002)(8936002)(4326008)(478600001)(16526019)(6496006)(186003)(966005)(6666004)(55016002)(83380400001)(45080400002)(6916009)(2906002)(33716001)(5660300002)(66946007)(66476007)(66556008)(33656002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ww2FEH2frbUZY3ky7ICkd/Uly8fkq06u+i2n8gSdjSyM/zlOlSs8T6nsQqsX?=
 =?us-ascii?Q?FKvshL/it+hM642h5BW3QZ62CpEKy7xZpcjy09ZQnKxodRtyKmd49S6rMwaj?=
 =?us-ascii?Q?q/Cl9zHcThcqk+5cDgCiCQ9j+dAoZKxUAGl5FEEBhvnElLjekPdZ1vBaInkv?=
 =?us-ascii?Q?Wf1KQOmcQWHZURnIyTibOJENktEdJNbHmEGXcS3W+lDouCrp+jIJjUakzhK1?=
 =?us-ascii?Q?q3aDrI1KqdIJRugQkeAkOvRKI3ABmoAcxMoZvg9R9cOsyMZ4KHarJDVvN5Gm?=
 =?us-ascii?Q?tEpd40Yy/vU0vuLoChbk6HJFXmFaKV8ZYCU/JVbhg/VzZf419P9pw5yJdBjr?=
 =?us-ascii?Q?4G/5vPg83lQcxJ7dknpNeruA6SAu5Rnam+nedVzhlNu+rflfxwpr7ppYTc8E?=
 =?us-ascii?Q?pCpqPXI3q1NzA+epVGWFX6rDetvs2xFyxO73F5gaIp9k6OIcd6N77pyMjWh3?=
 =?us-ascii?Q?yxjOHJmnQ1U9Jyjc2VQYpOG1PrEfyvQ2iE0kIic8/i+LYIC2W+CTdBxq8nlk?=
 =?us-ascii?Q?gezC54hfE48WxoIegXK0xn0ODW8OdWTKUXnScIz5G6yktIvYeLUbJBux+7ie?=
 =?us-ascii?Q?1QlptHPNfR1X3kbMs3f9zbdp0cDoAA1/vFpwiG0qpc5u8L2+5I1Q5IFo/pUk?=
 =?us-ascii?Q?FP5rfpAtARVN2SjyiiWtC+lI29yZyW7yJJ1J4uDy/cc1capZtbwUYTniws9F?=
 =?us-ascii?Q?wWp+sSoyc7Iq+Jn4AoEtGVXX5J5ufpywjFk3AsUtHs0J1QSQtNJ8KNm+xH3+?=
 =?us-ascii?Q?z6FL3XnSIwOous0sD190NeH4NwM4oBtJwTZe3J56sfSMMRMGjoV358ybKYjN?=
 =?us-ascii?Q?qmIC0MQ7yo1HW1s94Z29crBCF858XvNiUEK9CksoeekIgOpQu5L67ypzwD/b?=
 =?us-ascii?Q?k1ZcATSIBnwgBRxF2qeVbZLSA18rWcCRhYhhnoR68mSP9rpTi+cDVnf3jrM+?=
 =?us-ascii?Q?d/ziVilxVJPp0M5YOcf9wwaZeMNSnr6hhmcEVxJ2//pSyIFFXw5+Jt2tHViz?=
 =?us-ascii?Q?d335bJBhpK/+rMyrHwHTvBfaANZ+SuhsGc/B9/BOdR5v8UxgNEA0S7T2G+D0?=
 =?us-ascii?Q?eCMUFxGsnPLfKwC2Fk8XD+gKRrwhdkzR3Fn8Riu5ddvjOjOiHo8OyIzMdBxA?=
 =?us-ascii?Q?NK4oVicikD7JXeaWPPDjxbCqyalwS/pqN4f7Cqls9/v7x+fbrKdWLTnWV5vH?=
 =?us-ascii?Q?SXhldL3mhDzWBhRrX2l9JRNLqooNvRlHT52voVw5Ug550ClB+VOLD67imjws?=
 =?us-ascii?Q?TeNjk6hlrP/agJVStJgiWEvyriHEdy2Dm17ZMBFWJVlT83AVObCAOXkOjDPA?=
 =?us-ascii?Q?dj7eGyxNoTl9XDhpCyS9RsIQA1d+p+uJJ1h8u3UnRbV59KJnVYFdaQm0WEUK?=
 =?us-ascii?Q?/WM++UJ2szXG4eYKR6h0oKnCSQcx?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a1c334a-21cb-46a0-f227-08d8e1eeeacd
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Mar 2021 04:59:13.2375 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: emCnzw4zHRz0aph5K0GkdzV+dkvly1n07utBvyrlJYZfzF8IHpYph26VPhVnLDug
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR0401MB2560
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 08 Mar 2021 04:59:22 -0000

On Fri, Mar 05, 2021 at 01:49:00PM +0000, Dimitri John Ledkov wrote:
> On Fri, Mar 5, 2021 at 1:34 PM Michael Chang <mchang@suse.com> wrote:
> >
> > On Fri, Mar 05, 2021 at 12:21:49PM +0000, Dimitri John Ledkov wrote:
> > > This is not an oversight but intentional.
> > >
> > > Currently there is no chainloader support with SBAT as further
> > > development is required to ensure policy is applied correctly. Once
> > > SBAT support for chainloading is defined, it will be introduced.
> >
> > Hm. What I heard is that shim wouldn't enfore SBAT validation for the
> > "indirect" image loaded by grub for now. So we should still able to
> > boot, eg, kernel and other efi image loaded by grub which is still in
> > lacking of SBAT support.
> >
> 
> There is a difference between chainloading a new bootloader, or
> booting a linux kernel.
> When chainloading a different grub that is verified by the vendor-db
> in shim, sbat should be enforced, if the current grub has sbat.
> When chainloading windows bootmgr, which is signed by things in db,
> sbat need not be enforced.

Can't this be done in shim and shim_lock itself ? It should be able to
discern that the .sbat is missing and therefore skip vendor-db. For the
linux distribution they should only take care rotating out their signing
keys for this boothole2 update and use shim_lock to reject degrarded
pre-boothole2 grub release.

Or did I miss anything here ?

> It is a delicate balance to strike, as otherwise one can do sbat
> bypass via downgrading to older grub via chainload.
> 
> I would recommend to add windowsbootmgr efi entry, and then perform
> `exit 1` such that this current shim+grub exit, and firmware goes to
> load the next entry for windows. For `exit 1` support you need
> https://github.com/rhboot/grub2/commit/ccce3d69ae3eacc7bdc70217304586bd7e74fe1e
> too.

The exit approach appears to be very fragile here, as it is very unclear
about what the firmware would act upon that. We would expect it to be
next boot entry from the boot order list, among them basically can be
anything if any boot vars changed in the meanwhile.

I even have noticed that at times the boot order list is disregarded
after exit performed. The qemu+aavmf would always bring up uiapp to
display uefi boot menu in it's reaction to exit.

> I understand that this is very suboptimal. I kind of wish grub2 could
> generate and display EFI boot entries, and then let people select them
> which would set it as BootNext and reset. Cause then one would truly
> be able to jump to a specific boot menu entry from grub menu.

Why not consider the idea of returning to shim and pointing it the next
image to boot ? This way we wouldn't have to touch the existing boot
entries, and also avoid the problem that efi boot manager may not be
able to verify the image signed by MOK ...

> I also need chainloader support elsewhere, thus at the moment we are
> not shipping 2.06rc1 and instead are shipping 2.04 with backports of
> patches.

Please continue the chainloader support, it is really really important
feature in many ways. Especially for arm, there's quite a lot of them
are shipping with ephemeral boot variables, and thus chainloading from
grub is the only way if they have to launch secondary boot images.

And I believe there are much more cases that require efi chainloader to
work. It is a real ship stopper IMHO if it stopped to work.

Thanks,
Michael


> 
> 
> > > And yes it is intended to continue to allow "boot windows" as the menu
> > > entry in grub.
> >
> > So what is recommended solution in the interim ? We just can't afford
> > to release new grub version that cannot do the chainload ...
> >
> > Thanks,
> > Michael
> >
> > >
> > > On Fri, Mar 5, 2021 at 12:12 PM Michael Chang via Grub-devel
> > > <grub-devel@gnu.org> wrote:
> > > >
> > > > While attempting to dual boot Microsoft Windows with efi chainloader, it
> > > > failed with below error when secure boot was enabled.
> > > >
> > > > error ../../grub-core/kern/verifiers.c:119:verification requested but
> > > > nobody cares: /EFI/Microsoft/Boot/bootmgfw.efi.
> > > >
> > > > It is a regression, as previously it worked without problem.
> > > >
> > > > It turns out chainloading image has been locked down introduced by
> > > >
> > > > 578c95298 kern: Add lockdown support
> > > >
> > > > However we should consider it as verifiable object to shim to allow
> > > > booting in secure boot enabled mode. The chainloaded image could also
> > > > have trusted signature signed by vendor with their pubkey cert in db.
> > > > For that matters it's usage should not be locked down in secure boot,
> > > > and instead use shim to validate it's signature before running it.
> > > >
> > > > Signed-off-by: Michael Chang <mchang@suse.com>
> > > > ---
> > > >  grub-core/kern/efi/sb.c   | 1 +
> > > >  grub-core/kern/lockdown.c | 1 -
> > > >  2 files changed, 1 insertion(+), 1 deletion(-)
> > > >
> > > > diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
> > > > index 41dadcd14..96d237722 100644
> > > > --- a/grub-core/kern/efi/sb.c
> > > > +++ b/grub-core/kern/efi/sb.c
> > > > @@ -129,6 +129,7 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
> > > >      case GRUB_FILE_TYPE_BSD_KERNEL:
> > > >      case GRUB_FILE_TYPE_XNU_KERNEL:
> > > >      case GRUB_FILE_TYPE_PLAN9_KERNEL:
> > > > +    case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
> > > >        *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
> > > >
> > > >        /* Fall through. */
> > > > diff --git a/grub-core/kern/lockdown.c b/grub-core/kern/lockdown.c
> > > > index 0bc70fd42..e1fd1c1e2 100644
> > > > --- a/grub-core/kern/lockdown.c
> > > > +++ b/grub-core/kern/lockdown.c
> > > > @@ -48,7 +48,6 @@ lockdown_verifier_init (grub_file_t io __attribute__ ((unused)),
> > > >      case GRUB_FILE_TYPE_PXECHAINLOADER:
> > > >      case GRUB_FILE_TYPE_PCCHAINLOADER:
> > > >      case GRUB_FILE_TYPE_COREBOOT_CHAINLOADER:
> > > > -    case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
> > > >      case GRUB_FILE_TYPE_ACPI_TABLE:
> > > >      case GRUB_FILE_TYPE_DEVICE_TREE_IMAGE:
> > > >        *flags = GRUB_VERIFY_FLAGS_DEFER_AUTH;
> > > > --
> > > > 2.26.2
> > > >
> > > >
> > > > _______________________________________________
> > > > Grub-devel mailing list
> > > > Grub-devel@gnu.org
> > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> > >
> > >
> > > --
> > > Regards,
> > >
> > > Dimitri.
> > >
> >
> 
> 
> -- 
> Regards,
> 
> Dimitri.
> 


