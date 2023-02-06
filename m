Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pOuWu-0002ts-D4
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2023 00:59:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pOuWr-0002tR-BA
 for grub-devel@gnu.org; Mon, 06 Feb 2023 00:59:01 -0500
Received: from mail-vi1eur05on20613.outbound.protection.outlook.com
 ([2a01:111:f400:7d00::613]
 helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pOuWo-0005PX-Ui
 for grub-devel@gnu.org; Mon, 06 Feb 2023 00:59:00 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LuzRFn0eOPgj23cteWmRENly6BOhnCoFClOOMUkL2R5wWULVBE7RlyMjv/uWctZLcik0gZt0fp1ize1tfvK4RdOqjpVWSZZ/hOWOOhvRjzPyh3gGdME3N14ZzJlpF4OJhZ7JWKqEVFxJ+2NcHmL2wJL6zuxznWeVRwTqK2cMw2sajk4l2b7mimT7Dgye8Rfi4d+24h+KLYccazrX7IZ7HN6VZdYMob8xVTJrPcSP9UZAYN63Sm+UD6wrIbzXFlRH7lndw3fMLx0wEvc2dkSZ4nCKlnxBC8bEWW8y7Y2UpnNWDq38k20Ow6Xy8Vd+dBHkr7tr1oHFU+RZOCwdohZoWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q2A/PONn2zdu9cv8JKHUqLMyAxM0urmO8FwgmZc5XLQ=;
 b=UlmK2ODv7HzPY/DXEplbwVH5M2jCLS3FtlFJb5lhUfDaM6oY0vAGe5UjbNUlIcdbRP5cKZIuPGzisZlGX6NFX1ocVX4+mBXrlTcx1c2j1f/uT8rM8zUBU6ZcZwOFp+aOuodH4ACZPyhNgDx4D6IKElUnRYJHSRLUfLRS4W3aJJ8jvG4Do6m20wCj91jklGwdkct3j0t8ZMHBCqYI+BWfj7IBsNwIiVhosPcb20EnUiKgefraH2CTZs9GQd2La2Lh4DucGLzs7dpYeA56ZX+zBuRb0Rq651i48p9g3IorapRT5M4gWdDPYZVWzU/tkRMQlD0oTf39HGCv1oSCTBwVCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q2A/PONn2zdu9cv8JKHUqLMyAxM0urmO8FwgmZc5XLQ=;
 b=4YdlY8Skfgggq9VUpR8G8yxCL1dvBEOXGc81hKCcYp1adYh3z2ZCgRZXSh1C45wUKuDKNSnJybM+0m549AZiOhEIMViUbnu6Hu/JW+EWLhrAtVXrzJhp7KIBpCFyZUwQN/IIZVWhe4KfrvKF1MH4RuQDd76dFYcu3+3z1y5lD1of/DyGhtTKsXE19RLaCuoAuh6zAfIn+pLxGmOqYFdpIgU6hbVNjtFDpGKIqR98Aqg5OfqaKRwq21skyYPF3PxoDdsboOyMkMyisxryYNpYp/+K32IvjwFSSUEkpjVnKpSIM+C85i30G3Bbvd9gKQ1nw8rHs1uFvVGvgI1fgXK0eQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DBAPR04MB7240.eurprd04.prod.outlook.com (2603:10a6:10:1af::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6064.34; Mon, 6 Feb
 2023 05:53:52 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cbe5:3cd0:c454:9059]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::cbe5:3cd0:c454:9059%4]) with mapi id 15.20.6064.031; Mon, 6 Feb 2023
 05:53:52 +0000
Date: Mon, 6 Feb 2023 13:53:43 +0800
From: Gary Lin <glin@suse.com>
To: Hernan Gatta <hegatta@linux.microsoft.com>
Cc: grub-devel@gnu.org, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com
Subject: Re: [PATCH v2 0/5] Automatic TPM Disk Unlock
Message-ID: <20230206055343.dgdkndwnppkfq4j3@GaryLaptop>
References: <1643720577-22911-1-git-send-email-hegatta@linux.microsoft.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1643720577-22911-1-git-send-email-hegatta@linux.microsoft.com>
X-ClientProxiedBy: FR0P281CA0010.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:15::15) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DBAPR04MB7240:EE_
X-MS-Office365-Filtering-Correlation-Id: e073db74-0429-45bb-7dec-08db08068615
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: eKz2xksQvFLx/4yqN4N5cgsrQEcRVgySowtt4B1TgfDFdZeEE/8K9NfG6rh2JNRdwgHPwkz7sYoQe8UB1nH8/X+cs5jntc2vmb94D5bEPV0Zs5a5BFjW01nOVcBNh7FCtdvhpZYjL+J3BZvSvckRg4A/ldOiKjsNQ9BlPTqYHoWkhvt/VltPV2LHhx4bl3io2EWufs0Yeq/w4vKg3CZAcbu23zIX0l4sjlNXGbYEmReVVFB3+1kilRwVCLrg5OeAnj/XfwuFs+P4+ExBQZjcFpdGiqrMBR8melKpFgqTGn6lPq4JszsF6jTEggRiGygjrsWbqVYlOxS3RNDdK40fywpaG+jjZDEOK2EiwiGbe/jp2grEL2FqPnoyB5Ol5bzgWG9aZaiGxvsU4wW92tKUBJqdu7J1O/iLOBUZjW+XGZKVMF+rp2SY4r0LmSPKQsws4cfqXo6/oO2J/Y514NkLn+c3Qh7OreMDAEG1/rA/x5X6gIVQ2Xbj+NKSaeEi0m61AJr/tmIPd4Qe2V3rzzIR4UaJ37tLe4Hrk7s7zq5s6/jJn4MRHNPBnozAKO5UuxXkyAIVKtM1HAAl2VZO4TquZx7530LFZ8xsEeGOc1wC/dVmmst1sgQhAjPOZwgFnX3chK+iUlyJIRqGt/OTm+Qz3xI6LHdS3ItoO4Ibg1WnCzQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(396003)(346002)(376002)(366004)(136003)(39850400004)(451199018)(5660300002)(7416002)(8936002)(41300700001)(83380400001)(2906002)(33716001)(66556008)(316002)(66476007)(66946007)(9686003)(26005)(186003)(6512007)(8676002)(4326008)(86362001)(38100700002)(6916009)(6506007)(478600001)(966005)(6486002)(1076003)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?is4wEpM2BvyOhatNHs1ewWqvtS1BiafiXGnqNGLW458jZyJs63QPbJtn+4S6?=
 =?us-ascii?Q?g5NSoo+fidYRgeU+Bvrqaux2C+HsCToqEsxwc/Ln+tY9r2pIRBAEQiPAYZXF?=
 =?us-ascii?Q?HucgpZWPBdSumxI/WEiNfjV//G5ktLXgyhhbfuDlVUh8ggT0h1GvKrtbWL2p?=
 =?us-ascii?Q?ovbySIz4F9vkD6/sktKnhZe1Z/ZuoH3QTKlrAp3mJqwcZAl6PXrqbTzhc1qB?=
 =?us-ascii?Q?XYhv4+vMijQ4Ti9pad9Xm3A732LUOupMOq2oqe2MOgIBFbpjcJyzLyKCyElr?=
 =?us-ascii?Q?uNwNoA71070F+B+cxcepesDhFGSmDCrtbURD1RKyXiqACh2SvA2pO1ZK+m62?=
 =?us-ascii?Q?mLEyJe4YVWAQOthHBXurQzysxAm0ipwNE9s9D2vv8DPP6pLiqygAJARoQ7Qt?=
 =?us-ascii?Q?jZTgzP8x6lskYn+RA56mmbGJrO00LfVG1XDEFY1XAj+HYJIjzKC44ncGnsGP?=
 =?us-ascii?Q?vbEUYgKqYO1C0/12TuQlU1BkVAKHO5bI4OZvVhVWy9FtqL0JIgiSrhxjvfTx?=
 =?us-ascii?Q?eD+iZbwwD/F7TOZtVNjqyxDN8d4nPeSofzBZ5hWzSnXpb0bDn+rV+FoRAbia?=
 =?us-ascii?Q?zWkQtw3unZbPVoT8duOpYbIvzOMdiMrCe3xreR+D0qewcMDjKRATvKZwWWU6?=
 =?us-ascii?Q?mPaUPj7Q1v2J5stA9lrbZ7GWpf8B0Iq5PSr2pJy6MqaSeRDgfEGq/IEzaeY8?=
 =?us-ascii?Q?oYBiDLd8Ls94H1mc3OE/SfpXs1oPLe4Gp/3wlrjMceleTP+dQR672Ti54V7W?=
 =?us-ascii?Q?026CFwjmDbnOeaDy/vkbhCHLskxzQbBIUYZ1LcPMtBKmq45Cqz0dxb44g7ja?=
 =?us-ascii?Q?vc9t5moA/JnWUMeZ8bXTReRkY2kW4SQ+L4kNyKiH6JcGu5K5dFov1MI+G2B7?=
 =?us-ascii?Q?5bz9KPnJbCCpxJGmWXK4Y/Lt0Bdo5akSTS8UWg/hGnlr3rXMfVsuIQF3TvkG?=
 =?us-ascii?Q?+44Q32nffeizbAJZKk0EAAuTXRkv7TZ/AVLaurvksJYrQPfR9qHWfO5LPJ4z?=
 =?us-ascii?Q?xCxU9HQiKzgTrc++ucYJjj/Qi3zpMZCkwfF3CzgMdA0qlPmWuw65X6bP/g7a?=
 =?us-ascii?Q?5ILP3dS6MBSmwWh2C09xVLtWL4ViwH6tThyc9nHI0sdddadiDRnId0DxeLtY?=
 =?us-ascii?Q?S9Z5J0JFztLmvdy/3bR6508CeWsC/CmBWG2A9mvodxA3ZEfo++UVfzRnIw9x?=
 =?us-ascii?Q?sin96WECAw1O3YWgdRGJvHapGI/ioUF0yORIuoI/Ishwn/vzgsJoieNZso7C?=
 =?us-ascii?Q?erZQn09+thwIh+wK9fYfrGWHDna3GvyH0o17jQhw+vrpupamMkanDOyxE+Mx?=
 =?us-ascii?Q?Dpr/UTPvk+iCno5ZcK9SYBtcCky/1TLHxzCz4W2yzvZepurvs5muuv1Cge3Y?=
 =?us-ascii?Q?Oqw+oHiDDD+aZSXW0/DCHokPjSzBKFvccldQ0ZOfY8i8IrHtjJFlhnl3eGtK?=
 =?us-ascii?Q?yrmvsPP0T0ZGxpxkr2EFZ5gwBMVxTsGtjfQLFEjYVyvfeMSq0npLpJBULjrc?=
 =?us-ascii?Q?fyJaB2xfkaQsAStCfP3JdGGC2vSGgBJbltewxNDg461eY6LfEBOk0kUohwHG?=
 =?us-ascii?Q?NKDBXLwmypD1Oq4tU4I16JByrerjTjvmpsgu2dxg?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e073db74-0429-45bb-7dec-08db08068615
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Feb 2023 05:53:51.8563 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tw3hnz44zDIlV9O3WnOf5I3GH/fm81Xb6Vgx8NThY1Ma+ElpEsFFRErqTx5Q8thg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7240
Received-SPF: pass client-ip=2a01:111:f400:7d00::613;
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
X-List-Received-Date: Mon, 06 Feb 2023 05:59:02 -0000

On Tue, Feb 01, 2022 at 05:02:52AM -0800, Hernan Gatta wrote:
> Updates since v1:
> 
Hi,

Is there any further progress with this patchset?
I have prototype patchset to support authorized policy and it heavily
rely on the TPM2 stack implemented by this patchset. Would love to see
this patchset in upstream and contribute my patches.

Thanks,

Gary Lin

> 1. One key can unlock multiple disks:
>    It is now possible to use key protectors with cryptomount's -a and -b
>    options.
> 
> 2. No passphrase prompt on error if key protector(s) specified:
>    cryptomount no longer prompts for a passphrase if key protectors are
>    specified but fail to provide a working unlock key seeing as the user
>    explicitly requested unlocking via key protectors.
> 
> 3. Key protector parameterization is separate:
>    Previously, one would parameterize a key protector via a colon-separated
>    argument list nested within a cryptomount argument. Now, key protectors are
>    expected to provide an initialization function, if necessary.
> 
>    As such, instead of:
> 
>    cryptomount -k tpm2:mode=srk:keyfile=KEYFILE:pcrs=7,11...
> 
>    one now writes:
> 
>    tpm2_key_protector_init --mode=srk --keyfile=KEYFILE --pcrs=7,11 ...
>    cryptomount -k tpm2
> 
>    Additionally, one may write:
> 
>    cryptomount -k protector_1 -k protector_2 ...
> 
>    where cryptomount will try each in order on failure.
> 
> 4. Standard argument parsing:
>    The TPM2 key protector now uses 'struct grub_arg_option' and the grub-protect
>    tool uses 'struct argp_option'. Additionally, common argument parsing
>    functionality is now shared between the module and the tool.
> 
> 5. More useful messages:
>    Both the TPM2 module and the grub-protect tool now provide more useful
>    messages to help the user learn how to use their functionality (--help and
>    --usage) as well as to determine what is wrong, if anything. Furthermore, the
>    module now prints additional debug output to help diagnose problems.
> 
> I forgot to mention last time that this patch series intends to address:
> https://bugzilla.redhat.com/show_bug.cgi?id=1854177
> 
> Previous series:
> https://lists.gnu.org/archive/html/grub-devel/2022-01/msg00125.html
> 
> Thank you,
> Hernan
> 
> Signed-off-by: Hernan Gatta <hegatta@linux.microsoft.com>
> 
> Hernan Gatta (5):
>   protectors: Add key protectors framework
>   tpm2: Add TPM Software Stack (TSS)
>   protectors: Add TPM2 Key Protector
>   cryptodisk: Support key protectors
>   util/grub-protect: Add new tool
> 
>  .gitignore                             |    1 +
>  Makefile.util.def                      |   19 +
>  configure.ac                           |    1 +
>  grub-core/Makefile.am                  |    1 +
>  grub-core/Makefile.core.def            |   11 +
>  grub-core/disk/cryptodisk.c            |  166 +++-
>  grub-core/kern/protectors.c            |   75 ++
>  grub-core/tpm2/args.c                  |  129 ++++
>  grub-core/tpm2/buffer.c                |  145 ++++
>  grub-core/tpm2/module.c                |  710 +++++++++++++++++
>  grub-core/tpm2/mu.c                    |  807 ++++++++++++++++++++
>  grub-core/tpm2/tcg2.c                  |  143 ++++
>  grub-core/tpm2/tpm2.c                  |  711 +++++++++++++++++
>  include/grub/cryptodisk.h              |   14 +
>  include/grub/protector.h               |   48 ++
>  include/grub/tpm2/buffer.h             |   65 ++
>  include/grub/tpm2/internal/args.h      |   39 +
>  include/grub/tpm2/internal/functions.h |  117 +++
>  include/grub/tpm2/internal/structs.h   |  675 ++++++++++++++++
>  include/grub/tpm2/internal/types.h     |  372 +++++++++
>  include/grub/tpm2/mu.h                 |  292 +++++++
>  include/grub/tpm2/tcg2.h               |   34 +
>  include/grub/tpm2/tpm2.h               |   38 +
>  util/grub-protect.c                    | 1314 ++++++++++++++++++++++++++++++++
>  24 files changed, 5897 insertions(+), 30 deletions(-)
>  create mode 100644 grub-core/kern/protectors.c
>  create mode 100644 grub-core/tpm2/args.c
>  create mode 100644 grub-core/tpm2/buffer.c
>  create mode 100644 grub-core/tpm2/module.c
>  create mode 100644 grub-core/tpm2/mu.c
>  create mode 100644 grub-core/tpm2/tcg2.c
>  create mode 100644 grub-core/tpm2/tpm2.c
>  create mode 100644 include/grub/protector.h
>  create mode 100644 include/grub/tpm2/buffer.h
>  create mode 100644 include/grub/tpm2/internal/args.h
>  create mode 100644 include/grub/tpm2/internal/functions.h
>  create mode 100644 include/grub/tpm2/internal/structs.h
>  create mode 100644 include/grub/tpm2/internal/types.h
>  create mode 100644 include/grub/tpm2/mu.h
>  create mode 100644 include/grub/tpm2/tcg2.h
>  create mode 100644 include/grub/tpm2/tpm2.h
>  create mode 100644 util/grub-protect.c
> 
> -- 
> 1.8.3.1
> 
> 

