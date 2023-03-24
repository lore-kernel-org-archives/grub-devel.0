Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pfdbj-0003kx-8u
	for mharc-grub-devel@gnu.org; Fri, 24 Mar 2023 05:21:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pfdbh-0003km-Dn
 for grub-devel@gnu.org; Fri, 24 Mar 2023 05:21:09 -0400
Received: from mail-vi1eur05on20607.outbound.protection.outlook.com
 ([2a01:111:f400:7d00::607]
 helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pfdbY-0004sq-SS
 for grub-devel@gnu.org; Fri, 24 Mar 2023 05:21:08 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hNFCQuygJkZwqlXx8obThKVjx4XWuir/PuGTGXFkKr29RohrTOZYWYfvcYm5aJoQ0UqvLuU/urwmCatB0RRUYr7ZVqj4Kd4UgCYyLK1U5cXik9bN5e5Z3DfULVYcxII3QTPUKg5YgduKzhJ8rARsQM9KnvXXhZJpmKo/7lmILYkEwY70uvGBhn5uFn7pipL7RQ+N3VVnyRwInQEXMayPf3dxue+yiKEYaxDnOX5VDRWfkaWe8efBV+QiOv2786F+5LvTYQtdnvBZgUNUym0ZvSk3dFZA15s/cONx+7HkZldXHIGkz9SbhiCYP7pJmpXz/ooyBCtV6WrQI9p/vhNIDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q7azdRUc7CCddtwJ3CT3rSUf60TcA+0NWHVf8rNgKjw=;
 b=jwK/HUJzpmDbmE7go9sHkbu8RtzpzLpwYJ966IX+Yzf1eOCszHom/1e9Z08w/io8nyhOVjtM8uutpGYU1RUdliC1IlP2UkLDVNFl3vcstuvpaEDkMpBkAmBdhiZuOAg0FY8tV3TBz5DIvnPKjml82WosGIKK/tg3gnMSX2rwezz+FTNiih1TOGOyftTk+LLPjSFoU57Ot+2LIFxkMetl6G25/ksS9iqZ4YdFq+rTFTwJpNjq7J4u6NwiV5GmUYYNc39kVxlmwxQ7Dz17XDLpVp46WW/a1fqLPMC0VnUd7xhItacowKEUo8HhTdD3uo/C3tWpDbUoJQbHbdKjMlhHHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q7azdRUc7CCddtwJ3CT3rSUf60TcA+0NWHVf8rNgKjw=;
 b=W5n+abw7UVllHYoQzksyjGP62WrZ0gi6lVbOl3ZoYMQvgsecL7ATDKBsMQsU3yGFJ0IRuFAlkrdqv/L+WvBQnikpgcXoOClRbzWT7Q1tdYs4sQZsTgfFP+QK6iIczPI7jGKCQgZQtLBDfV0Nm12j9AVUJCKKWHcW9mnBpDC/7wtyJC9BaO7N6Wfc/J6PxVAiB7AjQwOlt/44tOln+uH1SzjqbzrCy3Xan6nibzEX4aLnREYE/uxzq7F80JbyUaFs+MBaklvwj4FC9lewhZUY6nW648CsH8Zok2l4hszmQZe3NnnKFshkxKnEGIWHcsoXdKgB/YOtSFEEzwYCBPEeww==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DB8PR04MB6828.eurprd04.prod.outlook.com (2603:10a6:10:113::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.38; Fri, 24 Mar
 2023 09:06:35 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6178.038; Fri, 24 Mar 2023
 09:06:35 +0000
Date: Fri, 24 Mar 2023 17:06:21 +0800
From: Gary Lin <glin@suse.com>
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 jejb@linux.ibm.com, mchang@suse.com
Subject: Re: [PATCH v2 00/11] Automatic Disk Unlock with TPM2
Message-ID: <20230324090621.e7mc6x3ydo5btmvm@GaryLaptop>
References: <20230322081016.12075-1-glin@suse.com>
 <4bf7657c-5a69-e08b-7abc-f4a76e8f640e@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4bf7657c-5a69-e08b-7abc-f4a76e8f640e@efficientek.com>
X-ClientProxiedBy: TYCPR01CA0181.jpnprd01.prod.outlook.com
 (2603:1096:400:2b0::10) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DB8PR04MB6828:EE_
X-MS-Office365-Filtering-Correlation-Id: 73591055-bce2-4127-1e62-08db2c471191
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Wf7+D99RQAlKzJYkKlZvSL12KBuMugP4JkOP5CTOX2zbCAuufVPuYepRdT7KmIGlzIEQEG1Fq/h94IZIQ97XMv292ArY3epUY7gWTps8k4J8NyUAFYKVFLrOvn2byn3aXbBzq2GkIE2I6hHGqCMCM3GzkR7AjHfoqqpXEYQGccDOYAaFN0yaOVk/XpowA/2Bc90xMkrkcNiBAVjyGomdkhJl7pdA3kuQUlx+P42XhTlerNQ75xOq9L+gHQ5q2YZsUHhy+aBR9C/txJ6AHvfr6oLCgidma8RqnfX3fpWQCAMgNPTUGNqW1cmC1qr3igKA1viDKL+8bzUz04g3tQgvFvT8wWFXxnYpkzA7w0IZcPEUi9O6qTAYWw/d+/YEctMtTyrScDJ7gkCIHvwRFijaJ7MNfOzNQD1/OR1dUEPSoA/clDKPXninPfqsQGVYZYzFZaTI7yillIkjImsZmHrPMcF0vwsPYmiAXcgE9Rd8bpQL1qfBI4Vlk/FexYWJgZ1mepSHilCCavBAqS5Jp597TUMEeLl2l6GtDKqDyQ/Bp73oF3H28Bcv2m6I5EEwteshp/QGC3FKvL0SBIHU4Q0b66ajYWDD/Z0QY+jl0F0veBrdne6bVuy7yr1L2rcrtIGkxbjPU9oZ7gHbHpIYQDA+LtAmM2TQ3En6e765UgigN14=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(366004)(376002)(396003)(136003)(39860400002)(346002)(451199018)(33716001)(6512007)(9686003)(6506007)(53546011)(26005)(1076003)(6666004)(6486002)(966005)(8676002)(66556008)(66476007)(66946007)(316002)(54906003)(478600001)(86362001)(6916009)(38100700002)(107886003)(2906002)(4326008)(30864003)(83380400001)(5660300002)(8936002)(7416002)(186003)(41300700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?El0X0ukEwcpthwP6OWzjSkHRWG32XzQ91mGLnyOm0khwQisPNsDDsMCi4dUQ?=
 =?us-ascii?Q?CgIJuwywSy63iBWGTQPQfiqUANdobQslM85maQ4zthvdFl+kEeWBXxogZhdS?=
 =?us-ascii?Q?RNjecQW4ONwV8basJZAWnP3/H59J+UWt31wbJ45GLD7shPuwrwRUqgOmOqUt?=
 =?us-ascii?Q?VjPfAMP6HuglG3M9bhoO1Cl3VQk9uCZc+JDrCf+4+m9h3MSy2wRyn9NU+kRc?=
 =?us-ascii?Q?JJcabEzGQjWANTop2b9F9VKhlEpMHNdW+t91uXMZlzYsQ0BT2PtNAAQ7jPn6?=
 =?us-ascii?Q?3YkA1bY5ipFM5u7Enyl3lUxDb910hIemBbvGbxi4tviGGG+FusDdDFdYoOZF?=
 =?us-ascii?Q?Fn4K0Bq7fmCuPuHLBDw98EskGMiJigHBHemPePED3Pe5DDkfxgFhVPf5B3tE?=
 =?us-ascii?Q?r/Bu4ujGDspKyitnQX+MNwxViBYjTvZNWkO7MpO1SIMXPD2rM1b13k2NUnAR?=
 =?us-ascii?Q?DEOy2lfPA6qrLYZq5EcjiGp0CpQ1kV3kummWs6Y2eY7ToWq8J41lje7gce3R?=
 =?us-ascii?Q?3aQgDZO1NxmEL8u9g3xMWuwh/m9WAAADYyxnauTCJdfPxxil3UfwEPVDT0xj?=
 =?us-ascii?Q?chgfopE1pKKBsj6et5LC6Qk4bn8p3lw5bBalKPO3p1t34Go7l+jXoWyNxEeD?=
 =?us-ascii?Q?dJvoVkeVSBRPH5SH517WJ004PMzRvRJhM91YZHLkxfigL+ihHwmHwP2Z2CDW?=
 =?us-ascii?Q?4MdXIipNuhTm/vMfpTGT2mzzlRSpPmSeheFjb0GwI1l8rF3dExGhRfDeDhlo?=
 =?us-ascii?Q?hkHZUwWxFXYHEiDIteuXQrF5vjtT9g2mJucOeFgR+RRVIBaWd8Hcck7sLkV5?=
 =?us-ascii?Q?6n+nxywTYpPJ6bmgIozRgWjY8rBta9G9kqJ0R0+uezKxMqHnxbaxJj9d6qs1?=
 =?us-ascii?Q?KYTxALYix7pwPx7L7gCmx/74dobXa2yj4AhlVCSPsh1ZBFq9OajqTxdUtp0G?=
 =?us-ascii?Q?bBY6Kuho1tBeK0zTvFt5TRR8lcoQIEehgMOXUEI2HZbyGYw3HdRb3pF1KLFW?=
 =?us-ascii?Q?5kM5/PmjJCibnD0DfslcMOKql8kzJEEhfKdyTmp7EhcyF0UHOU5xxgPCrkm/?=
 =?us-ascii?Q?+vWBMPS9G+Jkxm2EgI1j0ZixLzImCtDea7OnowYfkW/ODbLaRBUZPTSBFQYp?=
 =?us-ascii?Q?tUCf3mAfd7xVywxKJniJ8ZKUP960lG2tkGPXUZVCbvfzmYyh2NybW4FQBCZb?=
 =?us-ascii?Q?x32nKtne6Mgl6JXiqVmu+u2QBlPDXYXQs0mLXY+iqZxmjdYeIbYJxg4GKitx?=
 =?us-ascii?Q?Cmg/mnfnB06rkXgzN2twZNKfc74x6MRmdqfw1L0u19YyMPk9bsflh8zExZnA?=
 =?us-ascii?Q?psHtxSIT6Y7lvrrUmup9QKSyd05UVHzvkOzd0cMp1Pnf2rkRhj7fCL+ki3fG?=
 =?us-ascii?Q?ReS+FRkO8hpdW7XvUtCRsgRPj/kW/SkhgFo59RWn93KimSRPTHCovhaOvnRX?=
 =?us-ascii?Q?wIE4qxz28NkSRQSFjryESCRsO75sBVr3wWh0xfPKMmpI/1U3aoiJ9nhK2by7?=
 =?us-ascii?Q?qvOCX72EXeoLgmeANEwoZrlsFGGsr0kNM8/2tP8fmCbU1EHRPGqYsnNmAnAB?=
 =?us-ascii?Q?5Zn2ZUuIXsRkMij/knOfBWzGUGgQoL+FbFfcCABK?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73591055-bce2-4127-1e62-08db2c471191
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Mar 2023 09:06:35.5049 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1hlVY/dP+zx0r1GUCAM/3sQqmBvLLnEy10P206X5zuMNxHxMqW1mkELIh22DQeqP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6828
Received-SPF: pass client-ip=2a01:111:f400:7d00::607;
 envelope-from=GLin@suse.com;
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
X-List-Received-Date: Fri, 24 Mar 2023 09:21:09 -0000

On Fri, Mar 24, 2023 at 03:22:43AM +0000, Glenn Washburn wrote:
> Hi Gary,
> 
Hi Glenn,

> Usually a v2 series will also include what changed from v1 -> v2 and
> subsequent versions will keep the changelog. Also, for such a large series,
> using --range-diff with git format-patch can be helpful for reviewers (it
> will include here the exact changes to each patch from the last version of
> the series).
> 
The difference between v1 and v2 is a bit huge. libtasn1 was added,
several follow-up patches in v1 are merged into Hernan's patches. Not to
mention the newly implemented TPM 2.0 Key. It made me feel that v2 is
more like a fresh start.

> On 3/22/23 08:10, Gary Lin wrote:
> > This patch series is based on "Automatic TPM Disk Unlock"(*1) posted by
> > Hernan Gatta to introduce the key protector framework and TPM2 stack
> > to GRUB2, and this could be a useful feature for the systems to
> > implement full disk encryption.
> > 
> > To support TPM 2.0 Key File format(*2), patch 1~6 are grabbed from
> > Daniel Axtens's "appended signature secure boot support" (*3) to import
> > libtasn1 into grub2. Besides, the libtasn1 version is upgraded to
> > 4.19.0 instead of 4.16.0 in the original patch.
> 
> How was the upgrade process? Were there any gotchas? Regardless when
> including new external libraries the update process should be included in
> docs/grub-dev.texi under the section "Updating External Code".
> 
I followed the steps in the comment of Patch 2 to upgrade the lib. Will
check how to write the steps into the document.

> Similarly, I am not in favor of including this new user functionality
> without properly documenting it in docs/grub.texi.
> 
> Also, and I know this is a longshot, but it would be great to add tests for
> the protector and TPM code. Probably the easiest option would be to create
> non-native (ie QEMU) make check tests. QEMU can use an emulated software
> TPM[1].
> 
Sure, I mainly tested the code with QEMU + swtpm.

> > 
> > Patch 7~11 are Hernan Gatta's patches with the follow-up fixes:
> > - Converting 8 spaces into 1 tab
> 
> This is good. However, I noticed that there are places in the patch
> "cryptodisk: Support key protectors" where this did not happen. I've not
> checked other patches. I'll note a specific instance in a reply to that
> patch.
> 
I probably overlooked cryptodisk.c. Will check all affect files again.

> > - Merging the minor build fix from Michael Chang
> >    - Replacing "lu" with "PRIuGRUB_SIZE" for grub_dprintf
> >    - Adding "enable = efi" to the tpm2 module in grub-core/Makefile.core.def
> > - Rebasing "cryptodisk: Support key protectors" to the git master
> > - Removing the measurement on the sealed key
> >    - Based ont the patch from Olaf Kirch <OKir@suse.com>
> > - Adjusting the input parameters of TPM2_EvictControl to match the order
> >    in "TCG TPM2 Part3 Commands"
> > - Declaring the input arguments of TPM2 functions as const
> > - Resending TPM2 commands on TPM_RC_RETRY
> > - Adding checks for the parameters of TPM2 commands
> > - Packing the missing authorization command for TPM2_PCR_Read
> > - Tweaking the TPM2 command functions to allow some parameters to be
> >    NULL
> > - Only enabling grub-protect for "efi" since the TPM2 stack currently
> >    relies on the EFI TCG2 protocol to send TPM2 commands
> > - Using grub_cpu_to_be*() in the TPM2 stack instead grub_swap_bytes*()
> >    for the marshal functions
> > - Changing the short name of "--protector" of "cryptomount" from "-k" to
> >    "-P" to avoid the conflict with "--key-file"
> > - Adding the primitive support for TPM 2.0 Key File Format besides the
> >    raw sealed key
> > - Adding the external libtasn1 dependency for grub-protect since
> >    "asn1_write_value()" is disabled in the embedded libtasn1
> > 
> > To utilize the TPM2 key protector to unlock the encrypted partition
> > (sdb1), here are the sample steps:
> > 
> > 1. Add an extra random key for LUKS (luks-key)
> >     $ dd if=/dev/urandom of=luks-key bs=1 count=32
> >     $ sudo cryptsetup luksAddKey /dev/sdb1 luks-key --pbkdf=pbkdf2
> > 
> > 2. Seal the key
> >     $ sudo grub-protect --action=add \
> >                         --protector=tpm2 \
> >                         --tpm2key \
> >                         --tpm2-keyfile=luks-key \
> >                         --tpm2-outfile=/boot/efi/boot/grub2/sealed.tpm
> > 
> > 3. Unseal the key with the proper commands in grub.cfg:
> >     tpm2_key_protector_init --tpm2key=(hd0,gpt1)/boot/grub2/sealed.tpm
> >     cryptomount -u SDB1_UUID -P tpm2
> 
> This is great, but as I'm sure you know this won't appear in the commit log
> and as far as I can tell is not documented anywhere else. This would be nice
> to add to the user documentation.
> 
The similar steps are also mentioned in the comment of Patch 11. Those
steps give the overview of what these patches do, so I want them in the
cover letter.

Since this patchset introduces several new things, before we reach the
consensus on the implementation, arguments, etc., I'd like to defer the
user documentation work.

Thanks,

Gary Lin

> Glenn
> 
> [1] https://qemu.readthedocs.io/en/latest/specs/tpm.html#the-qemu-tpm-emulator-device
> 
> > 
> > (*1) https://lists.gnu.org/archive/html/grub-devel/2022-02/msg00006.html
> > (*2) https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html
> > (*3) https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00044.html
> > 
> > Daniel Axtens (6):
> >    posix_wrap: tweaks in preparation for libtasn1
> >    libtasn1: import libtasn1-4.19.0
> >    libtasn1: disable code not needed in grub
> >    libtasn1: changes for grub compatibility
> >    libtasn1: compile into asn1 module
> >    test_asn1: test module for libtasn1
> > 
> > Hernan Gatta (5):
> >    protectors: Add key protectors framework
> >    tpm2: Add TPM Software Stack (TSS)
> >    protectors: Add TPM2 Key Protector
> >    cryptodisk: Support key protectors
> >    util/grub-protect: Add new tool
> > 
> >   .gitignore                                    |    2 +
> >   Makefile.util.def                             |   29 +
> >   configure.ac                                  |    9 +
> >   grub-core/Makefile.am                         |    1 +
> >   grub-core/Makefile.core.def                   |   42 +
> >   grub-core/disk/cryptodisk.c                   |  175 +-
> >   grub-core/kern/protectors.c                   |   75 +
> >   grub-core/lib/libtasn1/COPYING                |   16 +
> >   grub-core/lib/libtasn1/README.md              |   98 +
> >   grub-core/lib/libtasn1/lib/coding.c           | 1433 ++++++++++
> >   grub-core/lib/libtasn1/lib/decoding.c         | 2504 +++++++++++++++++
> >   grub-core/lib/libtasn1/lib/element.c          | 1110 ++++++++
> >   grub-core/lib/libtasn1/lib/element.h          |   42 +
> >   grub-core/lib/libtasn1/lib/errors.c           |  103 +
> >   grub-core/lib/libtasn1/lib/gstr.c             |   74 +
> >   grub-core/lib/libtasn1/lib/gstr.h             |   50 +
> >   grub-core/lib/libtasn1/lib/int.h              |  221 ++
> >   grub-core/lib/libtasn1/lib/parser_aux.c       | 1179 ++++++++
> >   grub-core/lib/libtasn1/lib/parser_aux.h       |  172 ++
> >   grub-core/lib/libtasn1/lib/structure.c        | 1227 ++++++++
> >   grub-core/lib/libtasn1/lib/structure.h        |   46 +
> >   .../tests/CVE-2018-1000654-1_asn1_tab.h       |   32 +
> >   .../tests/CVE-2018-1000654-2_asn1_tab.h       |   36 +
> >   .../libtasn1_wrap/tests/CVE-2018-1000654.c    |   61 +
> >   .../lib/libtasn1_wrap/tests/Test_overflow.c   |  138 +
> >   .../lib/libtasn1_wrap/tests/Test_simple.c     |  207 ++
> >   .../lib/libtasn1_wrap/tests/Test_strings.c    |  150 +
> >   .../libtasn1_wrap/tests/object-id-decoding.c  |  116 +
> >   .../libtasn1_wrap/tests/object-id-encoding.c  |  120 +
> >   .../lib/libtasn1_wrap/tests/octet-string.c    |  211 ++
> >   .../lib/libtasn1_wrap/tests/reproducers.c     |   81 +
> >   grub-core/lib/libtasn1_wrap/wrap.c            |   26 +
> >   grub-core/lib/libtasn1_wrap/wrap_tests.c      |   75 +
> >   grub-core/lib/libtasn1_wrap/wrap_tests.h      |   38 +
> >   grub-core/lib/posix_wrap/limits.h             |    1 +
> >   grub-core/lib/posix_wrap/stdlib.h             |    8 +
> >   grub-core/lib/posix_wrap/sys/types.h          |    1 +
> >   grub-core/tpm2/args.c                         |  129 +
> >   grub-core/tpm2/buffer.c                       |  145 +
> >   grub-core/tpm2/module.c                       |  833 ++++++
> >   grub-core/tpm2/mu.c                           |  807 ++++++
> >   grub-core/tpm2/tcg2.c                         |  143 +
> >   grub-core/tpm2/tpm2.c                         |  761 +++++
> >   grub-core/tpm2/tpm2key.asn                    |   31 +
> >   grub-core/tpm2/tpm2key.c                      |  218 ++
> >   grub-core/tpm2/tpm2key_asn1_tab.c             |   34 +
> >   include/grub/cryptodisk.h                     |   14 +
> >   include/grub/libtasn1.h                       |  645 +++++
> >   include/grub/protector.h                      |   48 +
> >   include/grub/tpm2/buffer.h                    |   65 +
> >   include/grub/tpm2/internal/args.h             |   39 +
> >   include/grub/tpm2/internal/functions.h        |  117 +
> >   include/grub/tpm2/internal/structs.h          |  675 +++++
> >   include/grub/tpm2/internal/types.h            |  372 +++
> >   include/grub/tpm2/mu.h                        |  292 ++
> >   include/grub/tpm2/tcg2.h                      |   34 +
> >   include/grub/tpm2/tpm2.h                      |   38 +
> >   include/grub/tpm2/tpm2key.h                   |   40 +
> >   tests/test_asn1.in                            |   12 +
> >   util/grub-protect.c                           | 1472 ++++++++++
> >   60 files changed, 16841 insertions(+), 32 deletions(-)
> >   create mode 100644 grub-core/kern/protectors.c
> >   create mode 100644 grub-core/lib/libtasn1/COPYING
> >   create mode 100644 grub-core/lib/libtasn1/README.md
> >   create mode 100644 grub-core/lib/libtasn1/lib/coding.c
> >   create mode 100644 grub-core/lib/libtasn1/lib/decoding.c
> >   create mode 100644 grub-core/lib/libtasn1/lib/element.c
> >   create mode 100644 grub-core/lib/libtasn1/lib/element.h
> >   create mode 100644 grub-core/lib/libtasn1/lib/errors.c
> >   create mode 100644 grub-core/lib/libtasn1/lib/gstr.c
> >   create mode 100644 grub-core/lib/libtasn1/lib/gstr.h
> >   create mode 100644 grub-core/lib/libtasn1/lib/int.h
> >   create mode 100644 grub-core/lib/libtasn1/lib/parser_aux.c
> >   create mode 100644 grub-core/lib/libtasn1/lib/parser_aux.h
> >   create mode 100644 grub-core/lib/libtasn1/lib/structure.c
> >   create mode 100644 grub-core/lib/libtasn1/lib/structure.h
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/CVE-2018-1000654-1_asn1_tab.h
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/CVE-2018-1000654-2_asn1_tab.h
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/CVE-2018-1000654.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/Test_overflow.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/Test_simple.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/Test_strings.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/object-id-decoding.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/object-id-encoding.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/octet-string.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/tests/reproducers.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/wrap.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/wrap_tests.c
> >   create mode 100644 grub-core/lib/libtasn1_wrap/wrap_tests.h
> >   create mode 100644 grub-core/tpm2/args.c
> >   create mode 100644 grub-core/tpm2/buffer.c
> >   create mode 100644 grub-core/tpm2/module.c
> >   create mode 100644 grub-core/tpm2/mu.c
> >   create mode 100644 grub-core/tpm2/tcg2.c
> >   create mode 100644 grub-core/tpm2/tpm2.c
> >   create mode 100644 grub-core/tpm2/tpm2key.asn
> >   create mode 100644 grub-core/tpm2/tpm2key.c
> >   create mode 100644 grub-core/tpm2/tpm2key_asn1_tab.c
> >   create mode 100644 include/grub/libtasn1.h
> >   create mode 100644 include/grub/protector.h
> >   create mode 100644 include/grub/tpm2/buffer.h
> >   create mode 100644 include/grub/tpm2/internal/args.h
> >   create mode 100644 include/grub/tpm2/internal/functions.h
> >   create mode 100644 include/grub/tpm2/internal/structs.h
> >   create mode 100644 include/grub/tpm2/internal/types.h
> >   create mode 100644 include/grub/tpm2/mu.h
> >   create mode 100644 include/grub/tpm2/tcg2.h
> >   create mode 100644 include/grub/tpm2/tpm2.h
> >   create mode 100644 include/grub/tpm2/tpm2key.h
> >   create mode 100644 tests/test_asn1.in
> >   create mode 100644 util/grub-protect.c
> > 
> 

