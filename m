Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOuY8-0004Ji-Ci
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 23:51:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37484)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lOuY7-0004JO-4h
 for grub-devel@gnu.org; Tue, 23 Mar 2021 23:51:15 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:53171)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lOuY4-0006rs-TH
 for grub-devel@gnu.org; Tue, 23 Mar 2021 23:51:14 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1616557870;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Xp8KuULZeGTyWHfUEt/Q6qmTY6cNVR7jsvxcbQO2M9I=;
 b=kOFioLUwCIRbKiSrGH1ik+kz27m1rlgmovAJIBFS1ap0U3xIJ2lMSFPD1WvVxSAI6KhOEZ
 NMtw4a9k9dHzM43SP0JZHqBWaXeNJalHLr3S9ayHFEt/IxjR0aMpDf/CIB4esayntLAiC4
 OcMgmc2Qj5KB0N6j8rn07qFiayjCwak=
Received: from EUR04-DB3-obe.outbound.protection.outlook.com
 (mail-db3eur04lp2050.outbound.protection.outlook.com [104.47.12.50]) (Using
 TLS) by relay.mimecast.com with ESMTP id de-mta-2-cxOoq_PrOXCe-lg8ItH_pg-1;
 Wed, 24 Mar 2021 04:51:08 +0100
X-MC-Unique: cxOoq_PrOXCe-lg8ItH_pg-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LDIbk6BG/k39zjGwIEtJHEFCGoLqOCqits5sFoeyyVYZmM80KEhlLLzazw/KZjG+otqZB958KbzySxHFQRk16C+35IYqFSMIZ60K17ab8IyB57MShiKOEv7jWEzD+3DQhb4i+7jDYXeMPe7EJFTK6q5TyGt3veNA3KT2YuJ1ZVXfhD4afkvfwOKluBqbuz9BSKneGXdOR3l0tm+3e7n9R84FD52nSPRt43Rv9+79dhm8WsdqzFepFxJCVlu20ZoGYyDVClH1xAxOvtsfcSCGQ+Mb14G57ICPIU9ws8h4F4NEsanxK7iEZZ7PI/RiWHV4AR9EN24JIv7lRD50PLWt+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xp8KuULZeGTyWHfUEt/Q6qmTY6cNVR7jsvxcbQO2M9I=;
 b=aoG3WzG8gvAbR2rzpC18N/veglWWbZKNaZo0VvuVZJxG3lIS/DFclihzRpqQ4bi1x5p7AehfpeblAAYX+Es2/D6iDkFKeX2aFFzHj4x3djgjki6RmoOICvNW+tzL7L0BeKC2xVwtAJzyyZDvPVHkXtRWPgeYkH5K/5o/K7Xn+z077X1igw5rbr0MB6EzYdwcn1qbpFlZzhYz/xEvncdC1jwRmObleVjrI99MsrrDqYkoQBEU844tr9cU3ddJY0eXtOFJdbt4ODLjE2i5UuddW7JoQ0DLhigrJCj25mq8ZSbTioT/eI2Ndm7kChsTRbdN+eSiNHDEiaFZKf/l/rszZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: net-space.pl; dkim=none (message not signed)
 header.d=none;net-space.pl; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR0402MB3904.eurprd04.prod.outlook.com (2603:10a6:803:17::32)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3955.23; Wed, 24 Mar
 2021 03:51:06 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf%6]) with mapi id 15.20.3955.027; Wed, 24 Mar 2021
 03:51:06 +0000
Date: Wed, 24 Mar 2021 11:50:56 +0800
From: Michael Chang <mchang@suse.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Colin Watson <cjwatson@debian.org>,
 Marco A Benatto <mbenatto@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
Message-ID: <20210324035056.GA4620@mercury>
References: <20210318113026.24963-1-mchang@suse.com>
 <20210322152000.ebheegnkkhpqa4d3@tomti.i.net-space.pl>
 <20210323041621.GA4480@mercury>
 <20210323164801.ct2qdfyk3zw55rfs@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210323164801.ct2qdfyk3zw55rfs@tomti.i.net-space.pl>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [36.226.43.123]
X-ClientProxiedBy: HK2PR04CA0081.apcprd04.prod.outlook.com
 (2603:1096:202:15::25) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (36.226.43.123) by
 HK2PR04CA0081.apcprd04.prod.outlook.com (2603:1096:202:15::25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3955.18 via Frontend Transport; Wed, 24 Mar 2021 03:51:05 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 134b2f5a-844e-4c77-adcb-08d8ee780da8
X-MS-TrafficTypeDiagnostic: VI1PR0402MB3904:
X-Microsoft-Antispam-PRVS: <VI1PR0402MB390460C87D2B44FD3BC53AB9AB639@VI1PR0402MB3904.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UVWt2VAyEtUMkTX6Xx65IlEeBzRT4apNT6hsGNdotWMs9E9pugMKwJ2e6+iyCLPl8Ne074BYNH5rsdyImHVIQa4mAQfsdRZYnS4kUfp7BusU6ZG0UTNzJpSumU/Nesgvowwy/oFkoJ2dSklR0l+S9Qas+CmoDnNMvnuIqkMlhL3ZPXJAHTnVQFQDmO0VQseRpqbjLoo/ZkTsNdNpHWvKjmOd0+SAyOldQTjm/DFFGzl7+ucaOHwqmNEIhJJDugBHFAUw+Qa1OiMBaMo+uzekHZJTXkK6xKthiNJI/Jlc8SJHh32IdjFTefmw+8MSOhG6nhEAD4mYjMm6jCC26VruTdE2vMY5bx/10xvVxfEpSFSW67/EjjzBJRPWBuFo7Tf5pR60ahy95TdhFF2we18NtDrY8zmmxdZui5NyHmmsTVex5AREVUSnlGREcqSjlZMjTbEnBKjsAhIV5BHPvrb4ni3nPs04zJUdNG6Ayg82xio7xtQ8+159U7dMmf6Q+3SmJJy4hX8iTU/4lTMHpX7F3iTI2U9fo4sF/Ud4s2onJ+dajPkpRBqrY0MJIPNNIZfpqoUsOmPXjDPjrg6ETj5II7HwM35kBC54o0XvSB8fAQfC2pEs23Ijq19Vk/4e/eS02Xn1Zj3cZqJbdzTHEztHUg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(136003)(376002)(39860400002)(396003)(366004)(38100700001)(52116002)(316002)(2906002)(6496006)(1076003)(5660300002)(66476007)(4326008)(6916009)(26005)(66556008)(478600001)(8676002)(66946007)(9576002)(86362001)(33656002)(83380400001)(8936002)(6666004)(33716001)(9686003)(186003)(54906003)(956004)(16526019)(55016002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?IrXc5TjL1VOCc41aPhl1Bm1mr1EyedHfNytAexo1piXxS77EwDjnDHSJ+H1s?=
 =?us-ascii?Q?PJjofYSBh8ws4JUgMbMhxfKtLr/tBgW8HHun6taItWN4zIwjPAGos3fHS89O?=
 =?us-ascii?Q?eriy9JqfNMp0I4y8nsZK5GoIW+7Qj+ONoIRHUKtog/giZE4yqPNyOtdPkYqn?=
 =?us-ascii?Q?gCRqIURSr7rZFpXnC7r6nmWdCwk917BG6kNHtdMr6q7F/UL5pX1HXLjgZQmJ?=
 =?us-ascii?Q?t10PFb/ZBz9+xh+nshAtn35SZ13DSe505e9Kz7A714eBzNZTvy5z+EutfSr6?=
 =?us-ascii?Q?br4VYO0UNuIwEPS9FusrYNCLaBe8KLHMznjXlYM8Tj1i3XUVgmcLbePfmuVv?=
 =?us-ascii?Q?eeLEelBX6IVn8b4j6UnI+4Ywih9gWJ6PGiqbWI22qEgWJhiE2QONXjA+S17y?=
 =?us-ascii?Q?7BebQ9GfPMRBrknP3Hut5zMW6Kp29Wo5TkEVAIxbIt9KPQ5TML5u0CK882ZB?=
 =?us-ascii?Q?a8xUJuj1Sqgk5KpNbgFoVkIBe5XdwC09S/w0S2au1ByyQU03BpLdv0J9Vi5B?=
 =?us-ascii?Q?czAA2/X6slD5NP4451LBJUA95+Z6KenYr5RyZWlj2L55yyi2KU+DiYvEJg9k?=
 =?us-ascii?Q?7jkxLq5BZ7tAjX6Z+zebG3jI+UzE0r6XC8waT0RZbgmFdNJ9zEnlVNnrYzaI?=
 =?us-ascii?Q?mwmfykJnTW1YHauqzyfK2Yns8SJstNRXJFlSAKQt7P6/7JRuTlThuoEl8NZa?=
 =?us-ascii?Q?Iwnt2joq44NoCZ5UVAoGK9g1hmuVvor7x6F/ZaxvfuWzahm69J8stPkfNN0X?=
 =?us-ascii?Q?w6HYj0gP3sAYZrbbP6x+4y13+75Hv/NyvsRiAoE6/mtQw7/6ZIKBm3JeTp9q?=
 =?us-ascii?Q?EJ2dZIB5WdotU/9Rgx7bnioaaSUVJnSetcWdqmd/ls+Vfbc+9a0b0ZHg7il8?=
 =?us-ascii?Q?DjYHpI0pnB1itRCxA5R5tdoKLZgZft5MmT7suxhtgHE8JZeQaUK6i0DvxoyA?=
 =?us-ascii?Q?bjO+8vdWOD5or6R7EBdtL2lhJMOXLF1pC23fyZKWJIO85gryLXLv8AYqbBZB?=
 =?us-ascii?Q?Gi90qwvGP94qn/laPHCAsvwPWkN0Xgurb8yho4vPKAUnm3Okd747JVRUT7Na?=
 =?us-ascii?Q?Uu3bVj8JptMcYm+IYW0uNRJzAaaS9UH1tpBPJCM6wnZcBHs8fjds64LX2Upe?=
 =?us-ascii?Q?c6iMVVH5TZU4+wKQzzQy2vLuLcRZz1RMZwOnmf1IaBn53klZvBqXtZYr3ceK?=
 =?us-ascii?Q?BxXufkX4upFiFca3pVNkjKVLuAYkKyGa2j96sDBhsgfp+IALEscwiW5rYV3Y?=
 =?us-ascii?Q?06VZcp6+Ttdd7gcTikwn4ZF2r1X8aVYa5eTeJRXtmGJV7jL+LEjcc8dU5K3h?=
 =?us-ascii?Q?uAE7mL8NM2lM/d54zzgqcXDu?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 134b2f5a-844e-4c77-adcb-08d8ee780da8
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Mar 2021 03:51:06.8518 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mqL4dgcHPVyC9AubvUMIqjE4lMqDFvCmIDu5Ot7xpFOhIEgRfV52phc695E73vNu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR0402MB3904
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 24 Mar 2021 03:51:15 -0000

On Tue, Mar 23, 2021 at 05:48:01PM +0100, Daniel Kiper wrote:
> On Tue, Mar 23, 2021 at 12:16:21PM +0800, Michael Chang via Grub-devel wrote:
> > On Mon, Mar 22, 2021 at 04:20:00PM +0100, Daniel Kiper wrote:
> > > On Thu, Mar 18, 2021 at 07:30:26PM +0800, Michael Chang via Grub-devel wrote:

[snip]

> IIRC I was looking at this patch a few weeks ago but decided to not take
> it because the changes are too intrusive for freeze stage. Though I can
> reconsider it once again if you think it is worth of it...

Yes please ... It is indeed a bit instrusive, but neverthelast it is
also worth the effort to integrate a method that will help to improve
integrity of the grub installation.

At present the procedure of module and image install is not atomic, so
the system may suffer from booting in unspecified state if the process
aborted prematurely in the halfway. A promising solution to revert the
unspecified state to the original one is therefore very much desired and
will benefit us in the log run ... 

> > Afterall, keeping existing running system to survive update (NOT new
> > install) is really an important thing as many can't afford that to
> > happen. If we can make it any better to reduce the cost please consider
> > to do it. It doesn't conflict with the purpose to stop the short mbr gap
> > support, given we all know the broken system can be avoided in the first
> > place ...
> 
> This makes sense for me and I am OK with hardening the upgrade path.
> However, I think it is post release work...

Thanks for taking the patch into consideration. Your plan also looks
good to me.

Regards,
Michael

> 
> Daniel
> 


