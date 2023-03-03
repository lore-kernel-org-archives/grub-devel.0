Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXwxI-0007Hq-Tv
	for mharc-grub-devel@gnu.org; Thu, 02 Mar 2023 23:23:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pXwxH-0007GT-F0
 for grub-devel@gnu.org; Thu, 02 Mar 2023 23:23:39 -0500
Received: from mail-vi1eur05on2061a.outbound.protection.outlook.com
 ([2a01:111:f400:7d00::61a]
 helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pXwxE-0007bn-LU
 for grub-devel@gnu.org; Thu, 02 Mar 2023 23:23:38 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Xx5QLMQItk5BjMr/l67ixi1VRwORHx/FMHoTfRMkoxuyj00t+3E2VBxvIl+rH8lvJ73jcbjmJBh/9Z8/68SCG3CIu03IQwJkSYlVfkoDYb7SzlRwvVOHqkiwJI80USV1L1fDBNN7W2yvaIIr/Q3Y0oVQEeGcAf9qGz0RQ58/Ix8LwUz+xTdUx5bHJGko1D9aWpklPXvvhSiO2rY/eh7r68HbXfJmTQubhmJdK4k3LHejWU/XrHfuMPLFvTIMnVdOxpbKyGl62rjtCVe53kD5Mg8LtmMP2A0RBYXO8KAMXDANjAFqau84TQLOlRXpUNjCOvoTYkMxCuQBmJz0ZvCe4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/9pAhX9CX/vaUUg2fn7IjqNfEVQW5zs4BAT1diOkCog=;
 b=bzFHiK5puiEHTMh1eE1W48v2WoBVQITHYkTGMIiP1bJLOuPLkbWVgbAdNc1ZWgjy+f+xxXnwsp7ca/K8DNxbJjkTlhc0yRc8mRfNnsWPxOoEH9G7hYYJIla6DMuXsSJTQKUuDugFd8yGC5C2gEUXU8IcSg1aChUxwPZgTQBMnNg+OsY+jDmLgAzMlItRsYv53pwb/MuYGpD/rlzZIvRbwPt3CEh28wyYwmLcxxZAzG+RTu3qcxIcbIhP3iJAFbfzUV+JAmyax2Fp9rpIfCHwQNZqGuVSrrxNyQUYB62BsA3DQ91l/2Qwf9Qs+opiSLnvCqu8RU+e3yDX2ZryOxMDVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/9pAhX9CX/vaUUg2fn7IjqNfEVQW5zs4BAT1diOkCog=;
 b=F3JLZg8Nl1t2T1qFaNxRskyED6LEf+oBc0ZjUxMjBxMP9rKcv/Gz5X3Suac//sd0KuDBMK4mObepf8ni2wL5R2TI2DsL7YmDtqsT8bD69mTbDd7/66NDka9GF7DEVY9qZEBDYaYGnZUEidLV/VhVg8OAlAbvFxlXOfXKmrG9GyO7nS/5uzCI0X/WlumeJkZM2lu0rfD80A/A0JsbiwXuj9eKQDVTFHr10zUp9iAWbbQkjUdNHUZoTj7eb9gvIyBSMh6DdRlGuvoZ/vO7sErQ7wRYUlwu177c6xuRyyxw1HjqycbhjCYKq/fOQpwfPKv1E1Wv9mDR0mlZrt735O8oBQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by AS1PR04MB9405.eurprd04.prod.outlook.com (2603:10a6:20b:4db::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6156.19; Fri, 3 Mar
 2023 04:18:30 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6156.018; Fri, 3 Mar 2023
 04:18:29 +0000
Date: Fri, 3 Mar 2023 12:18:19 +0800
From: Michael Chang <mchang@suse.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, jejb@linux.ibm.com, stefanb@linux.ibm.com,
 rharwood@redhat.com
Subject: Re: [PATCH v2] tpm: Disable tpm verifier if tpm is not present
Message-ID: <20230303041819.q5luvijblnhj7pvd@lore>
References: <20221007053710.18345-1-mchang@suse.com>
 <20221014094001.dqoncqektby34etb@tomti.i.net-space.pl>
 <20221017051908.GA21185@mazu>
 <20221124160448.zzcuix5atyhggj7j@tomti.i.net-space.pl>
 <20221125070048.GA5792@mazu>
 <20221129151148.rwt2rfwql2ufhfew@tomti.i.net-space.pl>
 <20230220045701.h2tf5q3jzcsyurim@lore>
 <20230223132227.2727gstzxsk4od5v@tomti.i.net-space.pl>
 <20230228032214.bsnpbyixvswkczvr@lore>
 <20230302185900.ntcytyqs66vpn4nq@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230302185900.ntcytyqs66vpn4nq@tomti.i.net-space.pl>
X-ClientProxiedBy: TY1PR01CA0203.jpnprd01.prod.outlook.com (2603:1096:403::33)
 To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|AS1PR04MB9405:EE_
X-MS-Office365-Filtering-Correlation-Id: 4118b57f-840e-4466-243b-08db1b9e578a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: o0967TWZumwjzZpQahN/imxoIueKIOgno6ac424wQKtOfE+qNGFe7J/YxvfbcxwDeDHteT06DGC46ob7chSjFjaC3dzPQWSfrAsS9Dz0ZaZSUaGR2Zdpph3JAaazsl4KGQojbvTTw0rZI3763nEvDiETqg+oznPjD/CyBu7Zr3vBEKCEPyqtkAfQCICWN6rCIlBLIxukpwHV68AdrirTIC0gQMJBVxV6MOapq5md2J5lu2a8QKqrs6ZhncXXDYMbGjqHMM5qRMQLgQAMit9CwMbzwUj3F2YAaLN/7HVs1dJo+DD7BgpHST/IH+EgOfRrGeCGl8zUwIApc/SYAsdwq1N/UXLoGl1MjfFeXsAGq3y0UhIvZpB9t5xi4/VhhWsUbN6mln8VQmgFjmP8XyTSsCoL5QdNmRkOPW4yPiQUsMQFyGmCmgujObPry7O2FhmRvlqXLJ10kBQtsv3/s4jvTkn9QaExtCL/GnoNAiUb5u/qZlUVa0sswOPpPy68Quu5atHRgbxpHGyuiH7M6IqS7z8IpbphgHnqn2/m2rEeA6rC7A4jEbyfW7gut6C8QLOBu2Ik4OKp5OmqjTipGs2G+Eb994WjinsBKca6A4ldGi1MJmzgpSOEuZjujvWC+TuBTw6aQjcwm3rzhEinf82rpg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(366004)(346002)(396003)(136003)(39860400002)(376002)(451199018)(66899018)(33716001)(41300700001)(6512007)(8936002)(8676002)(9686003)(66476007)(66946007)(6916009)(4326008)(186003)(86362001)(66556008)(2906002)(83380400001)(6506007)(1076003)(6666004)(316002)(5660300002)(478600001)(6486002)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?prT1NBk6CzlBPTQWO8Kzou65jlk60DcupOG5bxfbmtyAKqQO3CwKdSzwk1uS?=
 =?us-ascii?Q?YVkSfEm9sS9m+qHa1QvIgkUjZj3P5WxvvBgMnXFSz5jmChw/g+WJRHk88dJy?=
 =?us-ascii?Q?rR9Ghubrxz6vSQopNicG6P+JNVzl9S0x57VbQCbArjOSyyAM9eH1N3tT6tmM?=
 =?us-ascii?Q?ENUQhstS/jyo8G5jH2fW8XURRzbHg8M5KmN/nO5Pya7jqsVQ4CT8noT7t6ID?=
 =?us-ascii?Q?5hoyA9vjG/60/I3T5NfL2MkBREtiNXkg3QPXjzAuAKhxx+GxOswYfZUmaAmD?=
 =?us-ascii?Q?nG7HEyiaWclcaDhtLyvmLjohNDibHUVdUI8KgKH4m2p+hRwfm4UzDb1/MZqz?=
 =?us-ascii?Q?Trvs2boZfT2FNuswRU5wx0CqHbYncO1PUMnNslKuQUCtew2i4dBcc6GuJ4/Q?=
 =?us-ascii?Q?Gy+k6O8zl4Y6GJvUO3hwZWEV0ISulaY6ubc0ebNJcyfA837NpsNw0FLQ7xQM?=
 =?us-ascii?Q?blW3qrGI5nqfqFb4D/YQP11q876Uxmtj9VZWzch860LYYwhbJ01C7c48BMzs?=
 =?us-ascii?Q?VGDOrDau6THamFYvUJnPputpzB5HreKM1clu2eC48l+74m7xksKqbRVOdWFj?=
 =?us-ascii?Q?iuuGrq0cDt7iBER2Vl9HRq2p7N87yXUAC08gxoMrptaMo0x/pl2yCPtjQE6v?=
 =?us-ascii?Q?7iGcMn42CRQIVVwsaksh988ziuJRJAaxlW1t/NuLTUxj7LEKwdpoR2V+1fkw?=
 =?us-ascii?Q?tE8tYU2/EP0dxLx5R7UoorfStZdFa1GDHjEVKU56kKVCSSmRu9VrFESpjJsM?=
 =?us-ascii?Q?ZaGz5GMKu49TdF7Kx46K+CqSTiM/oFEZtQlO/B6KkVTUneAf4LwQrMj4pSIO?=
 =?us-ascii?Q?Y1tSt1t9Ntf6aiSR2v1dWOo6tPHH3nsVuEtp2obq7nOmKOPmqKSfE+VjXjmu?=
 =?us-ascii?Q?LaLFp1tN+Wi2X3/x4hp21wNF+5nRu9tn1zuhvhdqKYypqNIlPdG6281IH3BT?=
 =?us-ascii?Q?idks7bBqGyRhDOI0S4+F49j7p07OLON9oUtuJq51xB9qklExTHUsqEKdC4qn?=
 =?us-ascii?Q?GsrAMkdGp7RC2ZGPfTzNH+TsuSe/RsdkwQwyzxQLLY2b/EEuXtHl6bypmW8/?=
 =?us-ascii?Q?BhbT8dmJPfklTqinbNQ2rBRQvIEEjpdeG18tWbF6MoXrQIPJ9gtCJUC4pVfI?=
 =?us-ascii?Q?6WFxEwNDFCkmRddm2zNLk6WYUIQKcEtUv8nPtKABTWNrs9TT3kaHqh4MAzdJ?=
 =?us-ascii?Q?t2sn/XJhOOf/ehaxf/SmZtoBVNkv62YOL7LkikuPKl82I26c3yTF0DXnkL1G?=
 =?us-ascii?Q?WPyarK5WQfISAsyM6wTHScroWLsbw5nBo7w9KZFl03JUwLncMpAHsOTuO0do?=
 =?us-ascii?Q?QRVRGFOqfRLAOg3MzpXOjB+2gdyacLfoQC5GPbGi6hS7ZghApJLRS3uuU2BR?=
 =?us-ascii?Q?Tcz0ZncMK0lMrg8F/3YnI8GlJtLm23FZ0tXcnr3kcQdZKczR8pgMkOiJstWc?=
 =?us-ascii?Q?YATPlMmkVjVLsZqMXi66MB5sb2tlMoG7cC1Hq2Lyn+ajgMmaGcV2b8gRKckt?=
 =?us-ascii?Q?Q1FqWeELOrX+rp7GnpHz2VP2DlBANStYKxHIVA+/S6dD2pmH3mtkPQJVq6KZ?=
 =?us-ascii?Q?nBTvk5eLxO9vQJhuPpTbXWnClIrCkCVnRNdF3a6bC9gZVmQWDDicfxF6SvA2?=
 =?us-ascii?Q?/N/CxBuKRzydZUGiT2QHOvvh+lVwliczbS9BzOe1hkJa?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4118b57f-840e-4466-243b-08db1b9e578a
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Mar 2023 04:18:29.6603 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n0GqSbnpVC4FSpDvaC3Ran+Hu+BTnV8ZGfXRZdpbhZjVgk6kNxCvSyxFhdr+J16u
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9405
Received-SPF: pass client-ip=2a01:111:f400:7d00::61a;
 envelope-from=MChang@suse.com;
 helo=EUR05-VI1-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Fri, 03 Mar 2023 04:23:39 -0000

On Thu, Mar 02, 2023 at 07:59:00PM +0100, Daniel Kiper wrote:
> On Tue, Feb 28, 2023 at 11:22:14AM +0800, Michael Chang via Grub-devel wrote:
> > On Thu, Feb 23, 2023 at 02:22:27PM +0100, Daniel Kiper wrote:
> > > Adding James, Stefan and Robbie...
> > >
> > > On Mon, Feb 20, 2023 at 12:57:01PM +0800, Michael Chang via Grub-devel wrote:
> > > > On Tue, Nov 29, 2022 at 04:11:48PM +0100, Daniel Kiper wrote:
> > > > > On Fri, Nov 25, 2022 at 03:00:48PM +0800, Michael Chang via Grub-devel wrote:
> > > > > > On Thu, Nov 24, 2022 at 05:04:48PM +0100, Daniel Kiper wrote:
> > > > > > > On Mon, Oct 17, 2022 at 01:19:08PM +0800, Michael Chang via Grub-devel wrote:
> > > > > > > > On Fri, Oct 14, 2022 at 11:40:01AM +0200, Daniel Kiper wrote:
> > > > > > > > > On Fri, Oct 07, 2022 at 01:37:10PM +0800, Michael Chang via Grub-devel wrote:
> > > > > > > > > > This helps to prevent out of memory error when reading large files via disabling
> > > > > > > > > > tpm device as verifier has to read all content into memory in one chunk to
> > > > > > > > > > measure the hash and extend to tpm.
> > > > > > > > >
> > > > > > > > > How does this patch help when the TPM is present in the system?
> > > > > > > >
> > > > > > > > If the firmware menu offers option to disable TPM device, then this
> > > > > > > > patch can be useful to get around 'out of memory error' through
> > > > > > > > disabling TPM device from firmware in order to make tpm verifier won't
> > > > > > > > be in the way of reading huge files.
> > > > > > > >
> > > > > > > > This is essentially a compromised solution as long as tpm module can be
> > > > > > > > a built-in module in signed image and at the same time user may come
> > > > > > > > across the need to open huge files, for eg, loopback mount in grub for
> > > > > > > > the rescue image. In this case they could be opted in to disable tpm
> > > > > > > > device from firmware to proceed if they run into out of memory or other
> > > > > > > > (slow) reading issues.
> > > > > > >
> > > > > > > I think I would prefer something similar to this [1] patch. Of course
> > > > > > > if [1] is not enough...
> > > > > >
> > > > > > The tpm verifier attempts to set GRUB_VERIFY_FLAGS_SINGLE_CHUNK for all
> > > > > > incoming files, which gets loaded into memory in its entirety as an
> > > > > > duplicated copy to disk files. The overhead is too huge to some low
> > > > > > profile hardwares with smaller memory or when the boot path has to cover
> > > > > > very large files, hence the out of memory error.
> > > > > >
> > > > > > I think it inevitable to use GRUB_VERIFY_FLAGS_SINGLE_CHUNK as tpm
> > > > > > measures and extends file intergrity. But we ought to avoid the overhead
> > > > > > when TPM device is not present or disabled by the user.
> > > > > >
> > > > > > The patch [1] seems to deal with the tpm error which prevents a file
> > > > > > from being opened, which is orthogonal to the memory allocation issue in
> > > > > > the common verifier before tpm doing measurement.
> > > > >
> > > > > This is what I expected. So, that is why I said "Of course if [1] is not
> > > > > enough..."... :-) Now I think it would be nice if TPM verifier is
> > > > > disabled when the TPM device is broken/disabled/... and/or somebody sets
> > > > > a separate environemnt variable in the GRUB. WDYT?
> > > >
> > > > I'm not sure if a separate environment a good idea, because it would
> > > > expose the funtion to disable verifier in a way much readily accessible
> > > > through one of grub command line interface, grub.cfg and grubenv file so
> > > > that the intention have to be very carefully reviewed here.
> > >
> > > I think it should be safe because even if somebody is doing nasty things
> > > with disabling the TPM verifier they can be easily detected or will lead
> > > to early boot failures when the TPM is used to store secrets. Of course
> > > there is small chance somebody disables the TPM verifier during platform
> > > initialization/installation. However, this should be also easily to
> > > detect due to, e.g., lack of measurements.
> >
> > IMHO it is hardly be detectable, there's no clear distinction to it is a
> > result of lack of measurement or a compromised system if we know that
> > tpm is active and working ...
> 
> Sudden lack of measurements should be a red flag and machine should be
> treated initially as a compromised. Additionally, how the proposed
> variable/switch/... in the GRUB differs from the switch in the BIOS
> setup which you mentioned above? The result of their use will be
> the same.

The off switch in bios may completely shut down the tpm device, so it
won't be usable at all to the user who wants to actively disable it
there. On the other hand the swich in grub is in a context where tpm is
still in action, the missing measurement could lead to a comprehension
of compromised system and it can break root of trust, killing the most
idea of using a tpm to attest integrity of a booted system. 

So instead of making grub bypass tpm become possible, I think user
should always go for bios to disable tpm if running into OOM issue upon
executing memory consuming commands like loopback, initrd etc, in
particular after grub upgrade to add tpm module in small memory systems. 

Thanks,
Michael

> 
> > > Anyway, I would extend the
> > > GRUB documentation with a note saying that platform
> > > initialization/installation should happen in well controlled
> > > environment. Just in case...
> >
> > Yes the initial bootstrapping environemt or process is important, but
> > also there's system update which should happen in a well controlled
> > environment as well.
> 
> Yes, and we can document this as well...
> 
> Daniel

