Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lIAbR-0007L8-DF
	for mharc-grub-devel@gnu.org; Fri, 05 Mar 2021 08:34:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56414)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lIAbQ-0007Kx-Dc
 for grub-devel@gnu.org; Fri, 05 Mar 2021 08:34:48 -0500
Received: from de-smtp-delivery-102.mimecast.com ([62.140.7.102]:32422)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lIAbN-0005C1-Tz
 for grub-devel@gnu.org; Fri, 05 Mar 2021 08:34:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1614951283;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=hRt/R+6wm/Cunw+sCrcTA/mX3x+nwC7pQkTT1PKrgLk=;
 b=PS0A2PjPx5WGz3JA9AferKA1JnCbqPChwyPJdHepL1A86TxkJXeOZ/BuN/yHHv/379lJNV
 u39Y/EtLQvYiwfcY1HeJWA4MJuo8ZFHKD8OyJjcQwLncDm4EAaxumBbciTxXqm0lL7B2PV
 C9Xl4KddhlVO5oaLAp40t1cEk25XcT8=
Received: from EUR04-VI1-obe.outbound.protection.outlook.com
 (mail-vi1eur04lp2054.outbound.protection.outlook.com [104.47.14.54]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-12-ha188VWpPYyJ48o45AqGSA-1; Fri, 05 Mar 2021 14:34:43 +0100
X-MC-Unique: ha188VWpPYyJ48o45AqGSA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HxHHwQYMV3Y7awwLYDfES9AZ0AqC0zhrO3uwszlStYYANZbFioVn0X/L8AEtuEYQyN16FcfxxuAi+Pv9mvmE6ia9tYrXTDuXpjx+GCFJdHEA8/29S5QiXK0BfQDSs5XlTtcxRziqe90KUdPZCZgPqGOuq0cdXDBB7MN8abC4Ip+pv/4Hgcv2elo1M5Z8UIqEkMxXfMDTffDGwsUzqCdv6NoXcxxn2NacknehpZhQ64wiwpXuGFC2VdXSLE8Jnn6a3OVNMMWR6u+QYfFgnjr4Mb6wL69tgqvZy4PkQA3+9UwU25VUvPWRnQIQsY6FfBBI1NP8szHxK/0BKpabH2aZUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hRt/R+6wm/Cunw+sCrcTA/mX3x+nwC7pQkTT1PKrgLk=;
 b=H1koDRojAfOBEuN1oRh5Dg6py5a/cJ8CYhHu+dV29lWw2eXV7XY77SJhcvLC+Ybr3kKt6x0MzkD5dV66Zqu3K+oC/SZDPqa0V5IUxjR5kohPVvYDnnBwH/rPKzuDus4qdWkCY6qJWBzbxhZMDOEGxv9bZMiS+xBqVMVDyUCkgjYmdxAkywAWYNAwUnpBafmquuXvyPOZuQjShb401x0VcCqbro+K7L3qGO3o5dp8hd8UX3fX2gkV9cNHG31m6UnZnLZ2ulPO+V5JvKi1ghqxmuXd6SGQiyrB375+JJGs8/V0vM5tm2TwEUQ2lQ6I2CQk+gWf2zXko/D45+d8Tut/EA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: canonical.com; dkim=none (message not signed)
 header.d=none;canonical.com; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB5935.eurprd04.prod.outlook.com (2603:10a6:803:e9::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17; Fri, 5 Mar
 2021 13:34:41 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf%6]) with mapi id 15.20.3890.032; Fri, 5 Mar 2021
 13:34:41 +0000
Date: Fri, 5 Mar 2021 21:34:30 +0800
From: Michael Chang <mchang@suse.com>
To: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add chainloaded image as shim's verifiable object
Message-ID: <20210305133430.GA30371@mercury>
References: <20210305121126.23928-1-mchang@suse.com>
 <CADWks+bYZCws0V3D_aXJ1YN+=xVS6OGdY+Xq4xvJ9-ERYGrxjw@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADWks+bYZCws0V3D_aXJ1YN+=xVS6OGdY+Xq4xvJ9-ERYGrxjw@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [2001:b011:30d0:3140:37e2:a559:41a5:49df]
X-ClientProxiedBy: HKAPR04CA0005.apcprd04.prod.outlook.com
 (2603:1096:203:d0::15) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b011:30d0:3140:37e2:a559:41a5:49df) by
 HKAPR04CA0005.apcprd04.prod.outlook.com (2603:1096:203:d0::15) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3912.17 via Frontend Transport; Fri, 5 Mar 2021 13:34:40 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 394d9b01-88c8-4f90-3dc0-08d8dfdb6e02
X-MS-TrafficTypeDiagnostic: VI1PR04MB5935:
X-Microsoft-Antispam-PRVS: <VI1PR04MB5935A3257B4018A30D81B9DBAB969@VI1PR04MB5935.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Tl/bHLz2t86DmhclCi+DmzMsdZjr4gHgdQBKUZyjkjH7n4JQAcaUjbjmMOirFwmBifT+NQRyUohH0U4xUfV7V3+Ab82VaJ9hb1OAc3vz1o2AVQfdQUXbx3WiOc4FaRoGNINgE9CB+XYPAtrua5v0ZeIpQ1b7U+iHfCShO4upaQrwQD7eCy420FgQpEaR6YDU9iazzrtpLZ03BxQel2g9TCqfexwGET+R786ZtkOJyzE3bL+gk+Dx+sCxMLCG7bhvt/c3YoUdgJTdiS+cERegmaANQ0H9rvrcDBtLIPmTggqWUQfpt1qodFFJzK46Y2CZcG6gVzqf5qH8v9xdPj6uuSyBuZoWroGaV9PJ/fVuPBMR/LFLDy7u8PIP0NXrtU+s+h2vHeyV/Y4beD/mungJDMIJDnX9WL2SYLlDjHAcHSLPivdwIMKhXA5cpvDqXRxkz3MU1qeXnXIVAuJmax1xZrv9PrfElZs5uubplIV5FNKkUurVRxVqkj5SCpoaTIS9mf+6WeQrtfM2a0xrkxnbE0kKHipN4WiodFLcI/tzot1cmXpIs8Vhz0CutybRcL2es8qEhwXCV9Wr0yKr3faQxfgULhf4qc+9PtHZ7Iq3mfA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(376002)(39860400002)(136003)(346002)(366004)(6496006)(186003)(16526019)(6666004)(45080400002)(9576002)(966005)(53546011)(55016002)(52116002)(33656002)(33716001)(83380400001)(5660300002)(66476007)(66556008)(8676002)(8936002)(1076003)(4326008)(9686003)(316002)(2906002)(6916009)(478600001)(66946007)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?TACZRMJySY72WhtgIgn5ys/IYqbcKif2qh2smHegJ6VKYaBwkLY5amHKfCqs?=
 =?us-ascii?Q?pq8TDFbaQFTNEsjPTANQtq16224n4QiVAUP/jtI4dtbQgsQQpEorpqPRrw4/?=
 =?us-ascii?Q?nzmJy96UldR6jze0rE9eFM9TOpZQIZXCme7Bh2EVZfjuT+SnOBqrVQ/9qgJF?=
 =?us-ascii?Q?QaJYCLVClbzBODzkB3J2Vu63urkM7K4iIDfZEuYYUy6C0VgddBaH931DXx2v?=
 =?us-ascii?Q?XPjYYggI7tTmjBr/V++YnrcLnQxnCQPSEz9lYVUpH99z5T07pYYNbO+GeiT5?=
 =?us-ascii?Q?zlTW+sgdGoHypDb0dxBphM6X2pLMdZDVgBqC5evruPqnCNQH/RAK+bN866ae?=
 =?us-ascii?Q?8BRMld8PC4Xy6JL6jMf8fj0z48F+I5lq7/WqmZ+AEzuaNBxzM9exe14Hv+yK?=
 =?us-ascii?Q?zPzB/uNdl2LNXPm7HO+El33eBid0X63lePpgAqsMmAan0wiJWCAp5iZOLfU9?=
 =?us-ascii?Q?FVyRqQJ9SFthqOfnsZzX7CrI+rgB8ercyo4gWe+XArNDjEjBqxOuxkYp+NYo?=
 =?us-ascii?Q?EDOUdgWR3bwIoj8nhEz0HtJ0YAfKZ7XEfMrqP3CmmNySOByF5EVu9iFAVR+1?=
 =?us-ascii?Q?CgbVUDBubIShMP8VIlioVJOcbN7w+8+6x/+pq4e4hoHz3ddog844YwD1gFs8?=
 =?us-ascii?Q?hAUrXFZ4oAcYsdVm0Lzm2p7DywdYi9+GlOtgbjpsjsgttyqQlYp+Y8iFITAI?=
 =?us-ascii?Q?dxHl+Dr4QdxIbNVtnJtL05nzDPmwlMwMIafyFaCrtLZ1KIxcwhkds4hGiJqm?=
 =?us-ascii?Q?N2dG8UusTwK3MfL2UZhk79u9C2R1lazj4AogS3xDthwtkVK8QlFQjOFy/O83?=
 =?us-ascii?Q?5OX692Gnq4EGjcFDKg7D8aRLJHlW5vciCO+I9Mdu61CP/c5NPagBJVSC6rXN?=
 =?us-ascii?Q?7wTvFo+yWxlOHfLRJmfjJ5ySX4XVZtyZXODb7aOAUVvfAHtZH734rssgeiM+?=
 =?us-ascii?Q?W1dGsD/qzRZmLSzktuQqCG+EOBTF9cv7qZYj/O7TTSFO1TJYHraakV6gfuu3?=
 =?us-ascii?Q?zSUOwXwa+9kQFnN+OMsnU4HbRzCq+tNj42BmQSToewVo1iBGWDuOd7cGXNig?=
 =?us-ascii?Q?pQrzoDbc75Oj4DPn/JNG/394X0GCpr7wB8koHUCzyqi/VfcNPBWyPgdz3sPC?=
 =?us-ascii?Q?0t1pGYQkcchx+/vSJvSfsq/6h3DNX0CSjXYj8348eMi4vFFSPwvReQ4cxyc/?=
 =?us-ascii?Q?y3uYob/QWTGyO7CK46sUIFMkjnUoAJfP13WGsSzxijInoQ2+Azk1zm58RPdC?=
 =?us-ascii?Q?UdXl6QzPEY7R0GOs0LLc4dgL9OB9TThekuAjMSrJgTSFczo3eio4/w9xP4ac?=
 =?us-ascii?Q?Yc9x4dBlxYwVbYtkomTDNJU2sGJfgqg6OWeD4AIKX0zgo6bWOyGg07uDJcXX?=
 =?us-ascii?Q?DOZrBD8LbBQkz4v1UiU2zxHtn8C1?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 394d9b01-88c8-4f90-3dc0-08d8dfdb6e02
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Mar 2021 13:34:41.2206 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xST/fxcGiui85ISA2rb948BdJhvVHzXQchRG2g2VoUsOahu8Xwk9c8pFWoR5oaSH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB5935
Received-SPF: pass client-ip=62.140.7.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 05 Mar 2021 13:34:48 -0000

On Fri, Mar 05, 2021 at 12:21:49PM +0000, Dimitri John Ledkov wrote:
> This is not an oversight but intentional.
> 
> Currently there is no chainloader support with SBAT as further
> development is required to ensure policy is applied correctly. Once
> SBAT support for chainloading is defined, it will be introduced.

Hm. What I heard is that shim wouldn't enfore SBAT validation for the
"indirect" image loaded by grub for now. So we should still able to
boot, eg, kernel and other efi image loaded by grub which is still in
lacking of SBAT support.

> And yes it is intended to continue to allow "boot windows" as the menu
> entry in grub.

So what is recommended solution in the interim ? We just can't afford
to release new grub version that cannot do the chainload ...

Thanks,
Michael

> 
> On Fri, Mar 5, 2021 at 12:12 PM Michael Chang via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> > While attempting to dual boot Microsoft Windows with efi chainloader, it
> > failed with below error when secure boot was enabled.
> >
> > error ../../grub-core/kern/verifiers.c:119:verification requested but
> > nobody cares: /EFI/Microsoft/Boot/bootmgfw.efi.
> >
> > It is a regression, as previously it worked without problem.
> >
> > It turns out chainloading image has been locked down introduced by
> >
> > 578c95298 kern: Add lockdown support
> >
> > However we should consider it as verifiable object to shim to allow
> > booting in secure boot enabled mode. The chainloaded image could also
> > have trusted signature signed by vendor with their pubkey cert in db.
> > For that matters it's usage should not be locked down in secure boot,
> > and instead use shim to validate it's signature before running it.
> >
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > ---
> >  grub-core/kern/efi/sb.c   | 1 +
> >  grub-core/kern/lockdown.c | 1 -
> >  2 files changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
> > index 41dadcd14..96d237722 100644
> > --- a/grub-core/kern/efi/sb.c
> > +++ b/grub-core/kern/efi/sb.c
> > @@ -129,6 +129,7 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
> >      case GRUB_FILE_TYPE_BSD_KERNEL:
> >      case GRUB_FILE_TYPE_XNU_KERNEL:
> >      case GRUB_FILE_TYPE_PLAN9_KERNEL:
> > +    case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
> >        *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
> >
> >        /* Fall through. */
> > diff --git a/grub-core/kern/lockdown.c b/grub-core/kern/lockdown.c
> > index 0bc70fd42..e1fd1c1e2 100644
> > --- a/grub-core/kern/lockdown.c
> > +++ b/grub-core/kern/lockdown.c
> > @@ -48,7 +48,6 @@ lockdown_verifier_init (grub_file_t io __attribute__ ((unused)),
> >      case GRUB_FILE_TYPE_PXECHAINLOADER:
> >      case GRUB_FILE_TYPE_PCCHAINLOADER:
> >      case GRUB_FILE_TYPE_COREBOOT_CHAINLOADER:
> > -    case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
> >      case GRUB_FILE_TYPE_ACPI_TABLE:
> >      case GRUB_FILE_TYPE_DEVICE_TREE_IMAGE:
> >        *flags = GRUB_VERIFY_FLAGS_DEFER_AUTH;
> > --
> > 2.26.2
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> 
> -- 
> Regards,
> 
> Dimitri.
> 


