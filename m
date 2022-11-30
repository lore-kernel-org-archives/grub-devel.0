Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p0GEj-0008MU-JT
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2022 01:06:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1p0GEe-0008MC-Ip
 for grub-devel@gnu.org; Wed, 30 Nov 2022 01:06:20 -0500
Received: from mail-db8eur05on20625.outbound.protection.outlook.com
 ([2a01:111:f400:7e1a::625]
 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1p0GEb-0002CG-Vt
 for grub-devel@gnu.org; Wed, 30 Nov 2022 01:06:20 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=WbHcN+Jkl8hDhShKyb7NUPu35MPKE2Q9mKvEUFuQzyagB2L8Wf5SAs/dVR+cytwXcSEdC892qXSFGtCPsJez8dQM7vcZxHFj3CD9aNXGv6slL2duconMKWpdKkkWbLtNDu8lk/wm+w2ln7+kfqSBOLTZEDFj4/m8bCICU6yZirAvfR+PEVJyj3UUf7I7MX2cCzhfn7m9t2Wa0Y2gCgvv+JkWM+vaONg1z9uH4AxHuymLHgSCO6ZuyQQIRG/vzVGMrLw17qsEDNtExTwpOfuGXC6oosd/yqHbkabB/lKXbjoNsTyc/bVvtSry1D+EZ3z9UtnFccotK6ont70BWV+Qjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6GV5WnFch9fx5Dpx7/P0PSD8kUigplZ+yPg9fWkpgrw=;
 b=IZUaE10vQD/RgzUivTPFICWAkK7ko5+6ym6PzFSH1Cjv3CrV0cubB2UTmDhdsaxJNY7xVvGasb0ZGj5G6PmVSj3wA22jOJxr8NeqFZqPLixcEPqWrFFW8KcsH5DjUUk/xbjxPUjcxIMDvSBDhbLHmurNIOtwwzkq4fjFKZ37vPWRk9tXPbVgauhrLWt1H9tsK5Bp8n53rl03syW303BsXx6Eb7TT8Z6KTGwsRtR6rc/QC+xLkKgBVbM6M3EKA36yfz7vnpi3maQ476S31QgVNg7BZMjPDnZQGC7AeDjxxmCzkUIka2ZLbMZaPwxFMU6W6yjgsC3o+BDUKFtvZFWT8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6GV5WnFch9fx5Dpx7/P0PSD8kUigplZ+yPg9fWkpgrw=;
 b=PjW1dq4gTOH22UV9HjUUdpNRUtCDKXkAUr8UUYkooVvSMThWujqMD0ksgFavgTTq2LtimS+I81EWZS3Ai/xvGypjleo6TXU4v+wOEy/C1t9I12v+zvtRvN0jeIguB1wDAWeyAkt/LXZPWdwdkwSkwIy8zyCwGgLGekaIVmxlsR21KmZ1VYzDGwKXK0fldiwVGuqiQIoXPPE0wnCBxJfQ30Wzz0vTOVhjsfrIbb8jKnD4Vz2eBV+ILkiHHjgR87uXS8ADmZyOuOcfeNivEl9XkXUOL+Z5vkw1l/Tw3xS1pFg+c3r5VoDo7DYXHNetWj/eYRcDWugK+O+qxntZU1RBpQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by AM7PR04MB7029.eurprd04.prod.outlook.com (2603:10a6:20b:118::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5857.21; Wed, 30 Nov
 2022 06:01:11 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::15fc:8a28:db02:b009]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::15fc:8a28:db02:b009%3]) with mapi id 15.20.5857.023; Wed, 30 Nov 2022
 06:01:11 +0000
Date: Wed, 30 Nov 2022 14:00:59 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Steve McIntyre <steve@einval.com>
Subject: Re: Fonts and theming and what to do in future with SB
Message-ID: <20221130060059.GA16668@mazu>
References: <20221129183523.GN3245702@tack.einval.com>
 <jlgk03dld9o.fsf@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlgk03dld9o.fsf@redhat.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: TYCP286CA0110.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::17) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|AM7PR04MB7029:EE_
X-MS-Office365-Filtering-Correlation-Id: 673ae5fc-d921-4f28-39bc-08dad298468d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: /Cloh1VRVbJMI4h/WVMovj8PR3JYQQ8Gpn0scDE41ZFQUJkEZTeakAZV6fBPyK8SytclHtHsa8LFejVyRdihX8xqk4hop79P1eORI6rRfCnTd80CiRu7c/TzNPtsQgkwZKaH8tcS3VnBj41Z00fFzPt+HqY3WtejUrGA+wr5BO27yVqaHGWXaSlUDZPpgNMXlFAV3jLHeLqSh4fWl0dC/U09H4ECwgUfe2BNZThSjL0NGfuH2RoWeEYY/1JuExell6uiLcWHbsmtAbXgUI/2MA0wYzQZRxKLGEv0B0zxJ8itCYikCSOnieJp/ve6l4O0J6zJo0bQb/+ksQnk/AFgjHWWcRFSgpNWQP3p44vptYNtQSyuiosb07B3UraP+CTzCdsRuIxMj1Uz1XotEi63ezONj/iu6QCUzhVwDhazXGHDPaExLhgvzoFaSus8Kgt6B0uflQzD8Cy8PTd9SEgzmr4VuMdK3T8fT3AupyMP7f20vbnuRRY3Mysl2jpB8XKMz/FGvE1AUejknu1Wnifov5Y4OMAGNqQtFrIFbCMvLaFEmezLd1Up2mZGzvwyxKcSostjPntPjwoUdnquAEsJFXYIM0B0g8qfiC0Is7QkcJLJp+0bzE88Q2/HxDC0Oj39u5H2MqId/aSOCg+eq3b8C5yFmE8lu0p1RvCoEoNBw5c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(7916004)(366004)(136003)(376002)(346002)(39860400002)(396003)(451199015)(2906002)(9686003)(8936002)(83380400001)(33716001)(66476007)(6512007)(66946007)(33656002)(6506007)(5660300002)(6666004)(186003)(86362001)(4326008)(66556008)(8676002)(1076003)(41300700001)(38100700002)(966005)(316002)(6486002)(478600001)(6916009);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uD3h2RT3nxMF6y8jVH28cAenZ2g0sdJhCv4SfhUUrmKm6LjdXvDv9oyehD30?=
 =?us-ascii?Q?OZERL+F4ndFovxJkcDuSNf0pAgp0lOv7FjOraO4wGhaiFBjxuw+VB/GGF5+c?=
 =?us-ascii?Q?dACdRTsibe7VDERzTJpXUOnvpyPBagy3r0mTrv6B8bCTPAUoZcp1xzbpM4oJ?=
 =?us-ascii?Q?XIszoZBII+GarkTDW5+Yqr5Frvts4yzo4BdW/BVG12hJrBztNgnw2w/tLvqz?=
 =?us-ascii?Q?8g5iiWw1Idnl5DIRiGhIBRHQTy1QUwDCXrU7WZE+CsGJS+agUa0B8itKLusO?=
 =?us-ascii?Q?9HhEVfSUpV9FEeEMG2ZyeF6OR+jMsEcMEiY6bEjo/BjbmAKVpa1aBJs9HYTR?=
 =?us-ascii?Q?Hz9+wFYs8OlJiGKJ9ZG82UELtO7Qu0+gd6CWfUGtZwLxylBcwErNOTHGvbOC?=
 =?us-ascii?Q?Y7DEVBcuG3MZH//g+QQdAGVo1q9Oj3I5ioBljd1g0NJa0n75++yCE2ByG3//?=
 =?us-ascii?Q?FC2GXJ8iBm6Fvgl3x1lCP0b+rambcBJDFb7haRJZ5jbn0801EiB5WLyuEiEQ?=
 =?us-ascii?Q?QAN2XJOBd/9HcB8g+lYNcYSai/1imF1MJQceRbJc3gu874/x7KnK+9OujivI?=
 =?us-ascii?Q?i7xTFF6j/eRlPi89lOIpRzwhLSM16/unaLAzfN3ssZxa3JnpYlg9P+Sn1liD?=
 =?us-ascii?Q?4RcVIddZ93z5WKqacw34LFzLYqa2EEYpF6b48JNnZEDdGkBgm4ged+HFsLun?=
 =?us-ascii?Q?pcxmTjL/hkcX7Lzze4qYFSEBY+/qiGgcCkycrcqYKovhYHSbWi5PH07py5dH?=
 =?us-ascii?Q?BamjwasMycswv+U/UMoql2xkacCz/870y8F2zUznCRD//zKgB3RvyZGckrx+?=
 =?us-ascii?Q?jgOu1uUOzojwRxK6t7rrhAshY7zUbCQ3Bu/ty+r4SMOzflTR3cxHgdUFcCHT?=
 =?us-ascii?Q?BDsCpqXwL9DGuVSvVgiQAgP9jIi2QyKfQPLi07x5Lpzl7meqwZLAx/x3sCuU?=
 =?us-ascii?Q?THzzQ6IKTh98I0oFXa27Adg6tLfwnvo20o20d/9Wm36uLBUTjifI2LCY0ZJu?=
 =?us-ascii?Q?GJVUf8C/IBM0TQhycYQIcCK7KUtHpJdosnGOv0c6ENGbb2OqofqFYK1Cy0GE?=
 =?us-ascii?Q?DdxDYJxNAAugPAQg+c4Q1WVNOjBzPLFR2Gm5vMj+dMvrEhUSQJKj6yLQ0Wi1?=
 =?us-ascii?Q?YLh1yF8SbLoKLAWICVz9DXGPBDteeHy/Sb3im0GmQUBbOoO2gKYXowgPrdN0?=
 =?us-ascii?Q?S4huDLHOxmpUNjdjDYlXIMjy6xq+zK+cUE6Em7IUXC2MbcWgib6RAL+ad7do?=
 =?us-ascii?Q?RDqoTUnYpucNZW0S/gIZxvcN0L73pjLgYygwCu0UdLBj1uG9+pK/N+817FIk?=
 =?us-ascii?Q?srf2yW9JtDv4QzQTbkO+ngY1C6ZnOotDIvwCxHnEHLXkfxfKKiV4yvRKGTHW?=
 =?us-ascii?Q?jlGLPf2ET/10CB05HHa1FVRQZ9ltr2m9AhKFY6DngskUPxd8IgizuUwIxF7x?=
 =?us-ascii?Q?PhAWdRBbQrz8247l1Wb+vnorAepbJoCV/gHzvgCjxnJuhbJbLGL/nTh4apVM?=
 =?us-ascii?Q?OwtsdYgnpbVhMo38WrKNZj8pJNSlxWCzeTOSlF1BaJZTMyWunA+VGnYXxxp6?=
 =?us-ascii?Q?6kA5jPxndCtTFT+EiUSFwcSZBWletyG4U58SAClx3gRWNCEC01W7qTn2JIWg?=
 =?us-ascii?Q?ZsOPvE/k1OkO5YlUrYG0sytLUvVs+S5OUb/WcrdLhjAk?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 673ae5fc-d921-4f28-39bc-08dad298468d
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2022 06:01:10.8616 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f4KKYfRLrCyK0X0zZoBMCW9Svkuus623JBW8kZOg1r4moGuXvDpxxIDABs2hGYDO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7029
Received-SPF: pass client-ip=2a01:111:f400:7e1a::625;
 envelope-from=MChang@suse.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 30 Nov 2022 06:06:20 -0000

On Tue, Nov 29, 2022 at 03:24:51PM -0500, Robbie Harwood wrote:
> Steve McIntyre <steve@einval.com> writes:
> 
> > Hey folks!
> >
> > So, with the latest set of GRUB CVE patches we've fixed up a bunch of
> > potential crashes in font-handling code that could lead to Secure Boot
> > holes. These are good and useful fixes, and thanks to Zhang Boyang and
> > everyone else involved!
> >
> > There were also a few other changes:
> >
> >  * In SB mode, refuse to load fonts from outside of the signed GRUB
> >    image
> >  * Restrictions to image dimensions
> >  * Fix integer overflow in fbutil
> >
> > Locking down fonts here has caused some issues that I've seen.
> >
> > We didn't update the config generation code in util/grub.d, so we're
> > still generating grub.cfg files that will try (and fail!) to load
> > fonts from other locations at runtime in SB mode. This causes ugly
> > errors, and also causes GRUB to fail to set up video as normal. We can
> > fix this, but it would be nice to agree on something upstream rather
> > than as diverging distro patches.
> >
> > AFAIK Chris Coulson has a patch for the font loader to cause it to try
> > loading fonts from the embedded memdisk first. Is that the best
> > approach? If so, what fonts should we be embedding in the signed
> > image? It's a tradeoff between size and functionality, of course -
> > some people are happy with just "unicode" while others may want a
> > wider choice for added theming options. Is the size an issue for most
> > people?
> >
> > Or... Could/should we look at options to sign fonts separately? I've
> > heard suggestions to embed them into faked-up modules that we could
> > load with insmod, but of course we don't support signing modules yet
> > anyway... :-)
> 
> I personally don't like that we *pretend* we do have signed modules -
> that is, we pretend that `insmod` works when it doesn't.  (I am
> ambivalent on whether we should have signed standalone module support in
> general.)  So while I appreciate Chris's patch and am shipping it, I
> don't think faking `loadfont` too is a good longer-term solution.
> 
> I understood that these kinds of decisions have been made because it's
> easier than patching the config generation code.  I know we're getting
> into "boil the ocean" territory, but maybe there's work that could be
> done to improve that situation?  In general the feedback I've been
> getting on grub config is that it would be nice if we had less of it,
> for whatever that's worth.
> 
> It's also odd that we've elected to lock down fonts in this way but not
> images.  Perhaps this is a good opportunity to rethink how much
> customization we actually want to provide to distros and end users of
> our packages.  Concretely, it seems that we expose customization for
> three use cases:
> 
> 1. Distro branding.  A Debian or RHEL or what have you wants to make
>    their ISO perhaps say the distro name at the top and have a logo
>    background or something.
> 
> 2. Localization.  It is reasonable for users to want prompts and text on
>    the screen to appear in the language of their choice.
> 
> 3. Making it look cool / use the font I want / etc.
> 
> I think localization is resolved by bundling the unicode font, and it's
> a good idea to default to having that around.  Distro branding seems to
> me a limited use case - we can just bundle whatever we need for that
> into our signed images, if we want.  I'm less interested in any other
> customization: in RHEL and Fedora, we generally don't show a menu at
> all.  I would not personally be upset if we just removed most of the
> customizability - but I'm also not the target audience.

In SUSE/openSUSE we still keep up the tradition of using graphical
themed bootloader menu to *green* users as default, from grub/isolinux
gfxboot in the early days to the grub2 theme engine today. There are
also many of the users spending lots of their time as a hobby to make a
good looking theme and try to spreading their artwork. Removing the
customizability out of the source code and kill this feature will
certainly disappoint users who has been using grub for this long,
including me.

> 
> Thanks Steve for raising the issue on-list.  I'm curious what other
> distro vendors here think too.

I'm also advocated for a solution which is transparent to the generated
config so will pick up the patch from Chris. In that way probably we
could come up with a default directory in memdisk, say (memdisk)/font,
that grub will scan and load the fonts upfront during start up to
provide basic font support for default theme besides to external fonts.

Thanks,
Michael

> 
> Be well,
> --Robbie



> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


