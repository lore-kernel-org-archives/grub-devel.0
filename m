Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1paVBg-0000ej-4p
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2023 00:21:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1paVBd-0000XC-U1
 for grub-devel@gnu.org; Fri, 10 Mar 2023 00:21:01 -0500
Received: from mail-db5eur01on061b.outbound.protection.outlook.com
 ([2a01:111:f400:fe02::61b]
 helo=EUR01-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1paVBa-0001C2-SI
 for grub-devel@gnu.org; Fri, 10 Mar 2023 00:21:01 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FZuytK+JYuVM/LMF0WEiNGpxOE5X1QrQUZr+iNJNXqzAt926o4bGOTPFnLlwtz9jDZ9lzDgm3Op7sL2DdIt4rSBC4wIORoHgLJL6aw8cFySXuT453v0iNgzgcrDXw/tBHu1osteVs0o7n8I37ItxTdjfpIlfjgGmH6FieTQ0i4KAzdekGPD0nROyb0itRwGhYaj/VzOBoyeMoSrAKo4H1TSPHDvD0dgcDoGMorHQJXZHfhkTnmYcBt2Ca3lxu3oOfivUF7RGBgRSL89uXH5NB7gDfzrIl98pvrlVtTqiJtGOc72LsPvGZJKVlatS7aGKkEBsyg5dj9RoD8CEiRJvWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dDmS9vBRYrORMdVl5eObEf+0seZE257GJhv/tZ1EmeI=;
 b=WbXFM4uhdW3I011pUQ9M3oiIDFB+7aNEEYoUnOYujcKMHqqdh7A8hzieWOXAa3ChUek7JPLm4JJQS3l08IMv9Q6dp41Mg9rq4+oOL5K/eI5StYd/IArg8nRSTyWrUaC+IIJWTDhDcXR8mQf7FFmUTCMMo7UuzVwU5rHPmbm/pPYcf9rdvQSZKzjDI/FZE1r89+vmxqCOCspFJ483MKjygeE3Y/s8saRchVnPQATSmWuvNiXCAYHK3jk3GFVvpgNtpnDGmlKJF7w4DFpUPxwiTveCYkRnmjw/MBtDHqqxdxDwYfghv+yHgz/X81haR/6SXHbf94eoBIey34Vmbjz5gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dDmS9vBRYrORMdVl5eObEf+0seZE257GJhv/tZ1EmeI=;
 b=WE5Wvm16zhdRSlhSABViwB4dtgjVWMbeM2G8sMOz+OYPsljHC3ky3/EsPZYjXQ65qZctNYPDU4W0/JzFhaM7R0hvvHvz4TPPDjUFAlAxn6Buhrs1g36TREh1ZeCYU7LSpwRxHkhmgvDq5ARfGm+OmTv6l7UbCz/6DM5qZlWnY6JjBJFYsbKwBKUbzkk0vmeoD5ZCgAPLZsk5Bz/psJrbRzAek8Zt3Met2f4vY2ejuttJpaX9L++lcb0PGWMixGqbaGPmiz8pW7yvHEfkjRKWL3OXZihh0BWJKaquyC8wIzizSWaubn81hXwXlP8YLf/4iRN0cK1lxVLWPaTL7Nj+hA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DB9PR04MB8139.eurprd04.prod.outlook.com (2603:10a6:10:248::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.19; Fri, 10 Mar
 2023 05:15:52 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6178.019; Fri, 10 Mar 2023
 05:15:52 +0000
Date: Fri, 10 Mar 2023 13:15:40 +0800
From: Michael Chang <mchang@suse.com>
To: Atish Patra <atishp@atishpatra.org>
Cc: Fabian Vogt <fvogt@suse.de>, grub-devel@gnu.org, glin@suse.com,
 Daniel Kiper <dkiper@net-space.pl>
Subject: Re: strange grub error on ARM64
Message-ID: <20230310051540.5tngmy7gu4aa3rjq@lore>
References: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
 <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
 <3222720.44csPzL39Z@fabians-envy>
 <CAOnJCUK1BNapzrL3J-tRXjei_49HfMoedttMQtSM=fOog+ZNhg@mail.gmail.com>
 <20230307031741.3i5tcmxzeiecxcmj@lore>
 <CAOnJCUJyR=X1t5CA69ucitOne4xgrR56vOdVPw8ttpU_jjEK+w@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOnJCUJyR=X1t5CA69ucitOne4xgrR56vOdVPw8ttpU_jjEK+w@mail.gmail.com>
X-ClientProxiedBy: TYCP286CA0128.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::18) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|DB9PR04MB8139:EE_
X-MS-Office365-Filtering-Correlation-Id: f5ca72c8-0f58-4a86-b207-08db212683b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: cze9c1P9LgKkDXYySLbnxY8FFTTkuC5JRRZbiGGRjTjl9N3kCN4Oqkh4l/Fzq8oxCMgtaBsGuPZbVjFVXNC/F43knYIvtwWHWGbssOj0DNQKURJjeSepUnV7//eP/tU1RkfacF9rjkE/kUPgdBqToXWbx8glgoMKjf3opvHWBT5MfTsaQnmVX/NDQpFK0NR6yqao7eMW4Va2tZhL80JUPuSQpArrBhSFycPRgteAzA5MPIw0fgqQDW4ck3jdDX2T+++LT80EIVbfTO6vryWQ31OyHMwzA598cT1pI/UpnsRBBkl4JwC5zVsEMN7YOZCdl4iwbode68GisFGMqD0jIzc9kUmdWBi2QkiBNUQXBoXpbBcnXZxEF9N2C3WNg5lZGomkUf9rs6Hxp8cLVEtsf4APmZ5M9R2+92f7/g7hDdXlaCBBWHrLoge88IFA4i2aOeswYvpHhfdzOzYePdUwQd3vuHsbcBh6G9Dh8dOUqjmTuVOnD973BZVA+FCEG+mHwD6/9LVtPsHtX0Md4e7kOPwBA9ossdWGgiFbM9ICUqpPXfCx9+Wgi+SF2ObZK5OlFSGiNfFSAHaql5ehZl5g6FvV06tFfYBUCxMjSlxN3eZuBTBLEi2EzIb0I9OrdgTGj3yhzflIXWFYqwChspvcIy6JQ6h9IOVArmq432IkpQ0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(136003)(396003)(346002)(376002)(39860400002)(366004)(451199018)(66946007)(66556008)(8676002)(4326008)(6916009)(41300700001)(66574015)(66476007)(83380400001)(316002)(33716001)(54906003)(38100700002)(8936002)(2906002)(186003)(5660300002)(478600001)(6666004)(86362001)(966005)(6486002)(6506007)(1076003)(9686003)(6512007)(53546011);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UVQ3QytlZ1I1eXRzckVER0xhUFRzY0tWalVRL1gvS0ZUOGRnWXJuYU5Hc1ZQ?=
 =?utf-8?B?VHUvMkNETStubStUUlJSK3hZMjIyTWwydVptYTR5TThUSUVpdnBhUHdSVkRo?=
 =?utf-8?B?dUNCQ1M2TjhwUzQ5MUhycmpmUjNWZHlrZ1RxeWhHbUpMWjdGV21VbHZmMkFx?=
 =?utf-8?B?RnNUbUxmL0RzWHU3bjQwWTBLTldoZHByYThmVFFzUnlkbWtEbW1CMnY3Rjdv?=
 =?utf-8?B?b0NpNTNnbVI0eHVVQ1V3bi9DWWVuMGsrWHh1eEpLVnUyZWptbjhIVndwSG9u?=
 =?utf-8?B?bVhwZmthMG9TdGVlNjUrTVRWV3hsaXFXQXhHbThMTnNsRFRVVitqbGE3SUoy?=
 =?utf-8?B?RDh4Wnpwdng4Kyt6bHFBcGVMeE11Y2xxQjQ2d0NRYStVVmh2dFNxbE82WWw4?=
 =?utf-8?B?MmhiYm1wU1lRWnJQOE93V2cxQURYVnRyRjBCZ2V6NStOYmZxVzJsMVg0Ni85?=
 =?utf-8?B?b1RaQXBnc3JKTkw3czdOVTB6alhwNFZVa1RjOC9CL1ZYRzdyVnlaUk1kbFdu?=
 =?utf-8?B?dThGb0Y2ZW1Fa1FUcy9Wa0pIdDJ6MnUzQVpYS2RsRnhyK3Q0TmdCMlU3bFkz?=
 =?utf-8?B?YUo2QjBCQ3FWUkxURkQ3MXBvQ2RJSlVSbkRPUWR1VTE4ZEU0d2t5eVc0bGpC?=
 =?utf-8?B?M0JBbTJoTEQ2L2hwN1ZiWXVmQ2NZN0FYYUVVbytZNVlvMHlrVm51VjlKT3dx?=
 =?utf-8?B?Sm1GbDhIQTdVeEI0V0cvcFhIQk0rU2crM0FkSzhJZHJlU0R0QkVrbXUyOHVR?=
 =?utf-8?B?WExzdGVadktkY1EzNGtaclVnVC9iQWptZWVJL1R3T241TmpZMEw0TkxxK3gr?=
 =?utf-8?B?L0pDYkZqVSt6SGpkZmpKOUZTYm5GbHpUQUlHdFBvQzNpUFloNHhNSVZUNDI0?=
 =?utf-8?B?aVJwanhWOHRxK0dsZE1sNTJyMHlPUUowT0thVFZFeEo4SWpGa28vMTlUUWxF?=
 =?utf-8?B?a1BuRlV4cTdnN0JlSm1YZG1iVEF6ejFnRlhycVNSNWhTQmcvcXlNRWFiZXhu?=
 =?utf-8?B?bWpzSXQxbVRsakYvZ3RmczVZWkV2V3FjN0pjTmNEelQ5NUtVRWRDQWtmQU16?=
 =?utf-8?B?Q0tLWXpvL3E4WlFuQ3NtcjU1SUdKZHNENUs0aW5pNFhnZzJMemFnWmhHcytE?=
 =?utf-8?B?cGhTZjlNMUJodGlVQmpNakp0Z3dWSnI0cHR6RTNGZU8yNWcrNnhEWmQ5aFVp?=
 =?utf-8?B?Y2ZlNlpOVHNROVJOMkhKTnNsVGhhd29VdU5kK204ZnZRSmlLZVZBMDNrZG90?=
 =?utf-8?B?cnd4Qm5qb3lpRHdTUlFGbnIxYnhjQWE1TU02WVUwWGsxbFprc3BldDJPVGJ5?=
 =?utf-8?B?Tm1xaWVoNk9Rck56RWpBUks3Skx3RWpxNWNrRXBUVzIxbzZKZ2NZZWwySi95?=
 =?utf-8?B?amp1dVlUdTBKL2l3M3hVaU9DeFBhQ0NJdDJKVnRPcEVGOWtPWGpQUjNNRnNk?=
 =?utf-8?B?a1FkZlpIcUEyZldBS1NEVWNJYkk0dFArcENsZDYxNmkvUzlSeFRMVm93encx?=
 =?utf-8?B?VlhuV0Q3YWVqZHFKNVBMQmJUSUtiOFhzNWhQM3ExTWhSSm1BMHgwbHVTZ2I0?=
 =?utf-8?B?SEtPWlpNYUFud2hLTFFmM2wwa2tzR1I0bmtuczc1SVVMTktGbVIxejE3Rjhn?=
 =?utf-8?B?cnlYemtBUFpCRGNsZDNXR0JOUjFaZFBERE5MMnZaNjlTOUlnSGRsai9uNmJk?=
 =?utf-8?B?Nzl5bXpXQUovQ2t3T2Y3WkFFMDFrZ1RLZHp5L2plVDcxbzArbVkvVzRGZ3A0?=
 =?utf-8?B?UmtubTdCU0pqNlRadGRISU5LYlpxTUUyeGdNWmUvMGtQcWJEY3lEbUFUMEJ0?=
 =?utf-8?B?S1ZjL01jYlFNYmZpcHZCR3dybDVQT3FFb2JmMVJDSCtMak9obnlkb3hvYncw?=
 =?utf-8?B?NGlYdHErWGFDNGZQcmFoWkM2aWUyUEcwbGNMd2pOYzhqNWZHZ3pjRTRyUnBT?=
 =?utf-8?B?dllCWlVSajR6M2Q0NlgvdXVhem95ZGI5T3RpMVBYdWcvR2JNNFFQUHE2UDVu?=
 =?utf-8?B?SUNFaDlzMkE2ajdtZFBwY0pQVmlhK3dEWG0wS2xYR2ZiSkhDTXZ4WVdNanlI?=
 =?utf-8?B?VEYwcTVESnFPeUhvcERWOG9PanpFazFlTHRZOHpUSU02UW1Bam1Wai9KRFVP?=
 =?utf-8?B?Y0MrRVNQcHl6ZGRWTXBpeHZYV0RhaGZMZ0JnQjRyZnZlRzI2eTZtdEpidkM5?=
 =?utf-8?Q?AW77I5icO91jkVALDoPLZ1mzIaUfQ9kamigp01AZJCTD?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5ca72c8-0f58-4a86-b207-08db212683b8
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Mar 2023 05:15:51.7961 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MBmbsRr9Z4ukhVZVle1CpwjqSHj6TfKZfYAfJsXEJkhj+7LsbygljUWX/IAsqnhJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8139
Received-SPF: pass client-ip=2a01:111:f400:fe02::61b;
 envelope-from=MChang@suse.com;
 helo=EUR01-DB5-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Fri, 10 Mar 2023 05:21:02 -0000

On Thu, Mar 09, 2023 at 02:10:54AM -0800, Atish Patra wrote:
> On Mon, Mar 6, 2023 at 7:21 PM Michael Chang <mchang@suse.com> wrote:
> >
> > On Mon, Mar 06, 2023 at 04:22:53PM -0800, Atish Patra wrote:
> > > On Mon, Mar 6, 2023 at 1:25 PM Fabian Vogt <fvogt@suse.de> wrote:
> > > >
> > > > Hi,
> > > >
> > > > Am Montag, 6. März 2023, 21:59:23 CET schrieb Daniel Kiper:
> > > > > Adding Gary and Michael...
> > > > >
> > > > > Gary, Michael, could you help with this? Or at least forward this email
> > > > > to folks who may help...
> > > > >
> > > > > Daniel
> > > > >
> > > > > On Mon, Mar 06, 2023 at 10:56:52AM -0800, Atish Patra wrote:
> > > > > > Hi,
> > > > > > I am working on a cross-architecture cleanup series that removes the
> > > > > > arch specific headers from RISC-V, ARM, ARM64 and unifies the linux
> > > > > > loader on ARM64 & Linux.
> > > > > >
> > > > > > The v7 version can be found here.
> > > > > > https://lists.gnu.org/archive/html/grub-devel/2023-02/msg00046.html
> > > > > >
> > > > > > It had a few bugs which are fixed and can be found here.
> > > > > >
> > > > > > Here are the patches
> > > > > > https://github.com/atishp04/grub/commits/riscv_uefi_v8
> > > > > >
> > > > > > Anybody with ARM64 and/or test setup: Can you please do a quick test
> > > > > > to see if you see similar or any other failure ?
> > > > > >
> > > > > > I noticed a very strange error during ARM64 testing. I have probably
> > > > > > done something stupid during the grub build
> > > > > > as I can reproduce this with upstream grub as well.
> > > > > >
> > > > > > I was trying to boot an OpenSuse image in qemu virt machine for ARM64 as per
> > > > > > the instructions[1]. The stock grub image works fine however my custom
> > > > > > build fails to boot
> > > > > > and drops to the grub command line. It seems the grub detects the disk
> > > > > > but doesn't read the root partition correctly on my cross-compiled image.
> > > > > > It has one additional directory ("@") which I don't see when I mount
> > > > > > the disk. it doesn't list any files as well.
> > > >
> > > > What you see is the expected behaviour with upstream GRUB.
> > > > The btrfs volume contains various subvolumes below @ which are mounted into the
> > > > root file system at various points. The root filesystem itself is at
> > > > @/.snapshots/<number>/snapshot/ and set as the default subvolume. That's what
> > > > is mounted in a running system if you pass default flags. To see the same as
> > > > GRUB, you can do mount -o subvolume=/ /dev/foo3 /mnt.
> > > >
> > >
> > > Thanks!! Thank god I am not crazy as I thought I was ;)
> > >
> > > > Downstream there's a patch (and multiple related ones) that makes GRUB mount
> > > > the default subvolume instead of the root of the filesystem:
> > > > https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-btrfs-03-follow_default.patch?expand=1&rev=285
> > > >
> > >
> > > Is this the only patch or I need to pull all the patches on that tree
> > > to make it work ?
> >
> > You'll need other patch so that files not in default subvolume can be
> > accessed through mount at grub's runtime, also to enable automatic setup
> > via the utility grub-(install|mkconfig).
> >
> > >
> > > Is there an easy way to test upstream grub stuff on ARM64 in case I
> > > need to pull more dependent patches to make it work?
> >
> > You can also use rpm from this Open Build Service (OBS) project:
> >
> > https://build.opensuse.org/package/show/home:michael-chang:grub:devel/grub2
> >
> > It is for merging upstream git with SUSE patches rebased regularly per
> > month convenient to catch early build failure, find regression, try out
> > new feature and so on.
> >
> 
> Thanks for pointing that out. But it seems all the patches are on top
> of some older release of grub.
> I am trying to test patches on top of the upstream and some of these
> patches may not apply cleanly.
> 
> I was looking for alternatives with other distros. But every other
> distro probably carries a similar number
> of out-of-tree patches.

The downstream patch may jump to PE entry point directly for verified
image buffer given UEFI LoadImage() will return security violation for
verified signatures by the key only exist in Machine Owner Key (MOK)
keyring.

> Here is the fedora one.
> 
> https://src.fedoraproject.org/rpms/grub2/blob/rawhide/f/grub.patches
> 
> I have a small favor to ask. Is it possible for you to test out the
> changes[1] on the ARM64 platform ?

Sure. I'll do it next week and come back to you for any result.

> You probably have to rebase suse patches on top of upstream first as
> well. But you would probably do it much much much faster than me
> given my limited knowledge about grub & suse.
> 
> [1] https://github.com/atishp04/grub/commits/riscv_uefi_v8

The riscv_uefi would have been riscv_arm64_uefi as long as they are
synchronized in this branch. :)

Thanks,
Michael

> 
> > Thanks,
> > Michael
> >
> > >
> > > > The design of the "Boot into Snapshot" functionality relies on this.
> > > >
> > > > > > ============= Cross compiled grub image =====================
> > > > > > grub> ls -l (hd0,gpt3)/
> > > > > > DIR          20230302080325 @/
> > > > > >
> > > > > > grub> ls -l (hd0,gpt3)/@/
> > > > > > DIR          20230302080326 boot/
> > > > > > DIR         srv/
> > > > > > DIR          20230302080326 usr/
> > > > > > DIR         opt/
> > > > > > DIR          20230302080326 home/
> > > > > > DIR         var/
> > > > > > DIR         tmp/
> > > > > > DIR         root/
> > > > > >
> > > > > > grub> ls -l (hd0,gpt3)/@/boot/
> > > > > > DIR          20230302080326 grub2/
> > > > > >
> > > > > > grub>
> > > > > > ============= Stock grub image from the OpenSuse image=====================
> > > > > > grub> ls (hd0,gpt3)/
> > > > > > dev/ run/ boot/ config.partids lib sbin srv/ usr/ opt/ config.bootoptions lib64
> > > > > > .snapshots/ bin home/ etc/ var/ tmp/ sys/ mnt/ proc/ root/
> > > > > >
> > > > > > The same build steps works fine for RISC-V for OpenSuse image though.
> > > > > > However, I couldn't figure out what it was. Any help is appreciated.
> > > >
> > > > It's possible that it does not use snapshot or not even btrfs.
> > > >
> > > > Cheers,
> > > > Fabian
> > > >
> > > > > > [1] https://en.opensuse.org/openSUSE:AArch64
> > > > > >
> > > > > > --
> > > > > > Regards,
> > > > > > Atish
> > > > >
> > > > > _______________________________________________
> > > > > Grub-devel mailing list
> > > > > Grub-devel@gnu.org
> > > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > > >
> > > >
> > >
> > >
> > > --
> > > Regards,
> > > Atish
> 
> 
> 
> -- 
> Regards,
> Atish

