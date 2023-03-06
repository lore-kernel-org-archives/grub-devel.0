Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZ24V-0003Ff-4F
	for mharc-grub-devel@gnu.org; Sun, 05 Mar 2023 23:03:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pZ24T-0003F0-Kx
 for grub-devel@gnu.org; Sun, 05 Mar 2023 23:03:33 -0500
Received: from mail-vi1eur05on20604.outbound.protection.outlook.com
 ([2a01:111:f400:7d00::604]
 helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pZ24R-00079L-BX
 for grub-devel@gnu.org; Sun, 05 Mar 2023 23:03:33 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=n/mRu6vMS9H7XXA09HSK1jBfSwMO2m7/cj2pOmHVD6GF5p9Jhoxkzpkgt1IVa1tx6KEihJjwA84d+4072lnNtHJ0bCSQBCq3wUp/8dHtFvtbvE5nEoL95uQHVmIoCfOSkcC/sYj82MRKeatxZygxYnYZi5f23LP+kifMC7ZpS8jh88u2rlPsX78ZlH0HJUga4J7WyaopoIpAuR83JxDMvceHSN6n8fK19YN+Q391YBAJykFUtO5zx168vhJxZf8DZ08Rr1z+w3uc4KqSXnea5Q1C61BWfhrQh0H23TsdTFX+mMxZYXZiVc8jEk0kobjJOFXYbdazTba3+Qp4tQEfyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P717R3w6XzbyMlYIvFR5u76fnH/Ri8bd+A57wWwn5q8=;
 b=LF3JetnxHz6jP03gml9AWgnCvJtNxS23Nt+dqf6HJtFnymM4T8kzBt2OZxh+HIMY4RGqml4UNPO2RUprL6qADHs6DmsoDD0My6RKaMa2FxUbszDvMsxCMWLutxO0y8mwObs/zE085RiRJvNIpgBW0pKjmRtjnBJ1nCydQ45bSQz56ZmZvjft076Xw3d2W6/LNIHJiZY3Om/DmhkwwB/o4qajwDb8bliKbRUKf2WmG14pn6XekgxC6Jgohqmu8qSisWmtoDxJoGRF6dznBn+g61WgN/dlQ/S8Oa8NrotLx+oNL2CIg5tbxKybEwtG7E134oZqAyqSPkCSxi0X+xrQUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P717R3w6XzbyMlYIvFR5u76fnH/Ri8bd+A57wWwn5q8=;
 b=I5yutLm9ZgYzwhlv9+C2LU9GoiFvJcuZmpLRZUKv665A7gx7U1TmcveKBmNYbChzU4WInTdkQ8rq7PXywBWgyVHRNY/MozaxdC+d4LVWCeWaBUJ5AGo99qZFZiA5PmZX+509gjZZP+Sm185wYbzic9AYWLjy8oyJk0VQs2FgB/tyO/CCNkstjaxv6yDpE9/c/wAaAm7vtycId7LFV4y0odEI34AvN7U9pkgvlAmZ3Ud8VZG0rt5opMcc6NhTm50wrspmNFFA7TE+yKb3KtZt5uOlTT0IFsPFYpP/ZJM2As5aOK6v+xZzC1N3NblYe+5N17bzXghwBfGAELrWC3FQIw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by AS8PR04MB7975.eurprd04.prod.outlook.com (2603:10a6:20b:2a4::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6156.28; Mon, 6 Mar
 2023 03:58:24 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6156.028; Mon, 6 Mar 2023
 03:58:24 +0000
Date: Mon, 6 Mar 2023 11:58:19 +0800
From: Michael Chang <mchang@suse.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, jejb@linux.ibm.com, stefanb@linux.ibm.com,
 rharwood@redhat.com
Subject: Re: [PATCH v2] tpm: Disable tpm verifier if tpm is not present
Message-ID: <20230306035819.7rmobderj5p4vvwf@lore>
References: <20221017051908.GA21185@mazu>
 <20221124160448.zzcuix5atyhggj7j@tomti.i.net-space.pl>
 <20221125070048.GA5792@mazu>
 <20221129151148.rwt2rfwql2ufhfew@tomti.i.net-space.pl>
 <20230220045701.h2tf5q3jzcsyurim@lore>
 <20230223132227.2727gstzxsk4od5v@tomti.i.net-space.pl>
 <20230228032214.bsnpbyixvswkczvr@lore>
 <20230302185900.ntcytyqs66vpn4nq@tomti.i.net-space.pl>
 <20230303041819.q5luvijblnhj7pvd@lore>
 <20230303181956.qsescemdxim7sfc4@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230303181956.qsescemdxim7sfc4@tomti.i.net-space.pl>
X-ClientProxiedBy: FR0P281CA0048.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:48::10) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|AS8PR04MB7975:EE_
X-MS-Office365-Filtering-Correlation-Id: b5e23130-a2be-4046-74d3-08db1df7086c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: tW9XcBF88oZMC2Gt8m4njJEsZ28Fe9lUODWffmcOnenTL6Zxp3ZlzfTq2Fbkp/yRSiaN/CSF+NoS65Be3nQF+F8Ezkr0nFlD9XQMeVlLE5i5r0rJkd50eV5G0OaIiX9g1nNYhLgQ3Gm3gJiavvt85cT3x4/CWtsN92c/GMxgG93poOezAZbVMj83MmmrzAgoSJSprZulDDGqdgW1HuWBDl2pNEqs0Nm4jRFnN8W8a9DtniEl97KG1iQKT4KlARyVdzX58l2fiA8OKzP5g9fLd+JV0FLR4bPqjHI5P7dJe4BLf6KZHwmwtUKER9N1IWkkwS4jhEdlBKtSbGeKSm7uf58+5SVGLo4+X81opuj3AWBA/7wWBXCdqG5jFc/Yr3z/C1G7/bCZz2wjMtNwt3kO40sZEp6zGFlxlfMZYJcIfoCvgMVjVb0DFneuJJmINbnHeCRvCs/8PQGy5rycTwzl5bbfg9DVUTbFirAiE9RnUTUHJOSbxJ11dWR9FwT0FMtiwII4bVXyMRHlWv38efLfzmcQQ29XHchbo058gijEGK2B3X1tuu1fZmaMdNY0l6KF3VN8aptLh/pQU5c4FjrnC//ZVqw8BXKnAl68aU82xTMUhKr43t7R/j6AGeQBsS2mDe6y1U0FBLwPtZtPbZqDHg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(39850400004)(136003)(346002)(366004)(396003)(376002)(451199018)(9686003)(186003)(6666004)(38100700002)(8936002)(66556008)(4326008)(6916009)(8676002)(66946007)(41300700001)(66476007)(2906002)(5660300002)(478600001)(6512007)(6506007)(1076003)(6486002)(316002)(86362001)(83380400001)(33716001)(66899018);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fS5w/+B5FB3KJYNXQQWh/Zw/YXkgAjEDnnxH6OG1i4ogPKpt6d4Vkz4xCRlk?=
 =?us-ascii?Q?vr3BYt4/e8fStA4OD8BpXqwgtV6twQ0TyjPj4CqiTwAh9/J1h7HHtofFWIPq?=
 =?us-ascii?Q?agb2x+FdW+64oPAFIRhCisApnHzbdk8YfxgVXOsI8GZgqP+Av7ImSM7gC1QO?=
 =?us-ascii?Q?lT9TAin/wFG2Yp/1cq9W4cdGzcBKDGkcE+dQRn7I+P+2L2WZOY+edjTo2NqO?=
 =?us-ascii?Q?2t53mTw+66pzpI9vmfMMZCQ3g0Ir46rI8XLorYWdVxB2ryctFNouChl2gdFY?=
 =?us-ascii?Q?RAq64MZaPfj207ExBi8gyyo3wIeuSw+fQn3WSZVi6CW6aqzh5BSMHaFty7Y2?=
 =?us-ascii?Q?7NyNgdEUh91lU4205zzHdSJn+zrFpdHHW6r64za98DL3B0goN8lALlIB/vmI?=
 =?us-ascii?Q?ci69lZtLWo8NlmT0BuTQ3gkIv1+N8nzEo8S0dmDonrLDcgI4xlw9brrXgjXs?=
 =?us-ascii?Q?8Lf5ZK3uFfd/KXS0le3TEw5DQ6t007padL1GR05iZopDQvbwQK1b9tq4iB6x?=
 =?us-ascii?Q?KEwPMeX1B0lpJAdSS6ENtZAZz/sE7MlkStjsG1OZn3DP3DqlyJp2dZCbXhpW?=
 =?us-ascii?Q?gpctXJ/tDMHmzaeyPzMZKk6S+yq/xT7pTiC0FyX2vFsnYb2BKxYgHp9xxebj?=
 =?us-ascii?Q?xSOE/WpKM4zbqkvhs4EqN3qzX3u50DOoCXn2LuxTYVwnfwkVjRkeIi4XK0Fm?=
 =?us-ascii?Q?LMQo2DTL4BHKrIiiqVsEQV26RpMPCSUH1nbmlx3CAvvaggf84Nv3hMPz0+/E?=
 =?us-ascii?Q?4YSfwY9L2+NLAvRT8hQVh5gn7JTvsu27qrs0ynTrQNTvk/RqXX0l9oYXSyB2?=
 =?us-ascii?Q?MpNeyRSzc7NrQ5vUFCh4QMVVQJXko0asB1hQbTNhi99/8kTztIQk86lHsf+6?=
 =?us-ascii?Q?UrB0j3DF9kBaXXOI2o066nCIER6PC344I0E+qMeMx6GRh2pIRX/6K405L211?=
 =?us-ascii?Q?WdtTqf1D3EcNuX97TEAayJaKbLsb4IrwtSC6k4teh+XwQRSkqCfuLrVBMtTI?=
 =?us-ascii?Q?q7TzmxG6sd5484ijFYShaKMtKDIhtpuh16TcXcyhL5uCCLVa+RClLjXvvjyw?=
 =?us-ascii?Q?Y8LnpKsS7cAorlfvn3ytIYeqYXaAyTrvGQSCPnuZ6egpiPRnzLxrkAricfVp?=
 =?us-ascii?Q?NHs/hOJZ4uenav6BjQMVy2i5BlTPmgtlwDNKueBlo1205PF/PnYpo70FCdNC?=
 =?us-ascii?Q?FECU0kesHd9q5JxCWs4ByfOccoSloiDIw+rcriQyv5g86/iJX6bL6t7y9t/e?=
 =?us-ascii?Q?GwYNEQK3n1KYWZew0eB6lTwyR722/zerpwdwMwh/3RTQVhJgVWKij7Gz+Djf?=
 =?us-ascii?Q?tsA1MtUlDOhGXmB/T9M4ql6luPRDQcq3NEQbx4jSmPX0ueZVKQXbgcTtlnuz?=
 =?us-ascii?Q?/eYPrMhqJlgXSMxz02tjxFgQNuCEmGgqUpc/vxpNH+pfc22PoOhQXUlUKTxW?=
 =?us-ascii?Q?0XfSHYVjA7wb5iYg2dwjkhJUtfpRJBpu899NfnbWx3JnDWRWOAD3Iz0bhEs9?=
 =?us-ascii?Q?i2HPxB9fv6QQ1nATUavCnqclKwDHeHYjeh5mlMnVH+C+I8T3wOF2hkpEbSFk?=
 =?us-ascii?Q?Q5d3z2m5gXBU97nKU4OPKwqwDFSVkDvgJCz3/w1rseApSHZX8OO9gtAkUNYa?=
 =?us-ascii?Q?dcdmshxTIh9Kdy+N+JYO+FgoE0x55aB6rjtgMtrtP5sq?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5e23130-a2be-4046-74d3-08db1df7086c
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Mar 2023 03:58:24.5227 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1QBVtxnf3Jsko+xlKgPYLZEbPK54KY4Ifc5CrG/BYnBbyQmy85KAHM+rYXyzaZnQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7975
Received-SPF: pass client-ip=2a01:111:f400:7d00::604;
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
X-List-Received-Date: Mon, 06 Mar 2023 04:03:33 -0000

On Fri, Mar 03, 2023 at 07:19:56PM +0100, Daniel Kiper wrote:
> On Fri, Mar 03, 2023 at 12:18:19PM +0800, Michael Chang wrote:
> > On Thu, Mar 02, 2023 at 07:59:00PM +0100, Daniel Kiper wrote:
> > > On Tue, Feb 28, 2023 at 11:22:14AM +0800, Michael Chang via Grub-devel wrote:
> > > > On Thu, Feb 23, 2023 at 02:22:27PM +0100, Daniel Kiper wrote:
> > > > > Adding James, Stefan and Robbie...
> > > > >
> > > > > On Mon, Feb 20, 2023 at 12:57:01PM +0800, Michael Chang via Grub-devel wrote:
> > > > > > On Tue, Nov 29, 2022 at 04:11:48PM +0100, Daniel Kiper wrote:
> > > > > > > On Fri, Nov 25, 2022 at 03:00:48PM +0800, Michael Chang via Grub-devel wrote:
> > > > > > > > On Thu, Nov 24, 2022 at 05:04:48PM +0100, Daniel Kiper wrote:
> > > > > > > > > On Mon, Oct 17, 2022 at 01:19:08PM +0800, Michael Chang via Grub-devel wrote:
> > > > > > > > > > On Fri, Oct 14, 2022 at 11:40:01AM +0200, Daniel Kiper wrote:
> > > > > > > > > > > On Fri, Oct 07, 2022 at 01:37:10PM +0800, Michael Chang via Grub-devel wrote:
> > > > > > > > > > > > This helps to prevent out of memory error when reading large files via disabling
> > > > > > > > > > > > tpm device as verifier has to read all content into memory in one chunk to
> > > > > > > > > > > > measure the hash and extend to tpm.
> > > > > > > > > > >
> > > > > > > > > > > How does this patch help when the TPM is present in the system?
> > > > > > > > > >
> > > > > > > > > > If the firmware menu offers option to disable TPM device, then this
> > > > > > > > > > patch can be useful to get around 'out of memory error' through
> > > > > > > > > > disabling TPM device from firmware in order to make tpm verifier won't
> > > > > > > > > > be in the way of reading huge files.
> > > > > > > > > >
> > > > > > > > > > This is essentially a compromised solution as long as tpm module can be
> > > > > > > > > > a built-in module in signed image and at the same time user may come
> > > > > > > > > > across the need to open huge files, for eg, loopback mount in grub for
> > > > > > > > > > the rescue image. In this case they could be opted in to disable tpm
> > > > > > > > > > device from firmware to proceed if they run into out of memory or other
> > > > > > > > > > (slow) reading issues.
> > > > > > > > >
> > > > > > > > > I think I would prefer something similar to this [1] patch. Of course
> > > > > > > > > if [1] is not enough...
> > > > > > > >
> > > > > > > > The tpm verifier attempts to set GRUB_VERIFY_FLAGS_SINGLE_CHUNK for all
> > > > > > > > incoming files, which gets loaded into memory in its entirety as an
> > > > > > > > duplicated copy to disk files. The overhead is too huge to some low
> > > > > > > > profile hardwares with smaller memory or when the boot path has to cover
> > > > > > > > very large files, hence the out of memory error.
> > > > > > > >
> > > > > > > > I think it inevitable to use GRUB_VERIFY_FLAGS_SINGLE_CHUNK as tpm
> > > > > > > > measures and extends file intergrity. But we ought to avoid the overhead
> > > > > > > > when TPM device is not present or disabled by the user.
> > > > > > > >
> > > > > > > > The patch [1] seems to deal with the tpm error which prevents a file
> > > > > > > > from being opened, which is orthogonal to the memory allocation issue in
> > > > > > > > the common verifier before tpm doing measurement.
> > > > > > >
> > > > > > > This is what I expected. So, that is why I said "Of course if [1] is not
> > > > > > > enough..."... :-) Now I think it would be nice if TPM verifier is
> > > > > > > disabled when the TPM device is broken/disabled/... and/or somebody sets
> > > > > > > a separate environemnt variable in the GRUB. WDYT?
> > > > > >
> > > > > > I'm not sure if a separate environment a good idea, because it would
> > > > > > expose the funtion to disable verifier in a way much readily accessible
> > > > > > through one of grub command line interface, grub.cfg and grubenv file so
> > > > > > that the intention have to be very carefully reviewed here.
> > > > >
> > > > > I think it should be safe because even if somebody is doing nasty things
> > > > > with disabling the TPM verifier they can be easily detected or will lead
> > > > > to early boot failures when the TPM is used to store secrets. Of course
> > > > > there is small chance somebody disables the TPM verifier during platform
> > > > > initialization/installation. However, this should be also easily to
> > > > > detect due to, e.g., lack of measurements.
> > > >
> > > > IMHO it is hardly be detectable, there's no clear distinction to it is a
> > > > result of lack of measurement or a compromised system if we know that
> > > > tpm is active and working ...
> > >
> > > Sudden lack of measurements should be a red flag and machine should be
> > > treated initially as a compromised. Additionally, how the proposed
> > > variable/switch/... in the GRUB differs from the switch in the BIOS
> > > setup which you mentioned above? The result of their use will be
> > > the same.
> >
> > The off switch in bios may completely shut down the tpm device, so it
> > won't be usable at all to the user who wants to actively disable it
> > there. On the other hand the swich in grub is in a context where tpm is
> > still in action, the missing measurement could lead to a comprehension
> > of compromised system and it can break root of trust, killing the most
> > idea of using a tpm to attest integrity of a booted system.
> 
> I am still not convinced. Using one or another lead to the same result,
> lack of measurements. Am I missing something?

Unless it is necessary for something to really work out, "convenience is
the enemy of security" could be my (lame) excuse that I didn't want to
have that in the beginning if firmware already had offered the same
functionality to the user.

It can be added later any time someone has found it beneficial.

> 
> > So instead of making grub bypass tpm become possible, I think user
> > should always go for bios to disable tpm if running into OOM issue upon
> > executing memory consuming commands like loopback, initrd etc, in
> > particular after grub upgrade to add tpm module in small memory systems.
> 
> Did you try latest GRUB upstream master branch? It has significant changes
> in mm code which should solve your problems. Or at least in some cases...

Yes I did. And they are working satisfactorily well in that many out of
memory related problems were solved. However, depending on the available
memory and usage of grub, chances are still there that the memory can be
completely exhasuted or to a limit where too little left to the booted
kernel that it cannot relocate itself.

As many distributions start to making tpm as builtin to signed grub
image, this can help in the worse case that people can opt in to disable
tpm from the firwmare settings and continue as if they were before.

Thanks,
Michael

> 
> Daniel

