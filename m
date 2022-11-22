Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oxJOI-0003G1-1H
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2022 21:52:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1oxJOG-0003Fs-PG
 for grub-devel@gnu.org; Mon, 21 Nov 2022 21:52:04 -0500
Received: from mail-vi1eur02on2061a.outbound.protection.outlook.com
 ([2a01:111:f400:fe16::61a]
 helo=EUR02-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1oxJOE-0001Ke-EW
 for grub-devel@gnu.org; Mon, 21 Nov 2022 21:52:04 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QBTLd/rQLJzrvVqFONc/XeYXgCxG2iEz2exoKkxJduw967tCDTdQnooTJ748JIcKfb+J6cp3+4jzHHgMbbtUbo9EfaA1uB9BWWHAPiG/r11jSg7ph73mPeAO17fh3fhcQU347OHFRyis8u76ogKEU3U5IIK7QDst3a6dIN1Vv42BNEEhzO3N/BTEDlHDMwnDGhcU+kGlXTkz2/sL38YZswOEPeqZWBk0kEvHjmbpc+maRb/KrtZxYNDcYNQ31k5O0CHHp7e+wLorS1xVXd2rL64A8eMfZhs0UfC8pjA/DynwQNjLUE1Kt1vFKkfJvlxUZFXDlDmJZV2a5P85UhLIYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ZNEH89uT3HDJLDi4FlqUQ6bJcfozsGXvLgu3a+q0dM=;
 b=XMqipjVLrmEddTEcR1sJRsMOntIYU/Frzt3xezGrimhIGv7naI+bqBdT05J0mahfz76AzHy7fUYggeamI37nwFVIqhooSIK5DCZgRwrYIzcelyyer2KX7HfSHxeotusltRvtiddb9wmaViiKEFXSixqx3SUzEHxZVj4/wE8WZ6tneNv7d1z11LeVkiTotoXjWTWjkNd4onKG2BESOrP2s/IbONK48qFQRdFBrtYSduYTOT9T361bWH4fIUdQO/hIqh9wN6KvmITdNXR49owkV/US+aZMvy7+CbmDjF060pqD1lPJroy57QSvJ4PuuUjSR3xohL0a6vsDkKk5nOui/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ZNEH89uT3HDJLDi4FlqUQ6bJcfozsGXvLgu3a+q0dM=;
 b=atI2luTlW51u7HGWME/WiDdi+YycqO0tPSRrjm2hiM16iX2aNGpHU1Bl6YFeCx0nzX9QYNsw4oUMGF6wFy2hsuC4Gln8y+rmvd1Nz3pQIrDg4PEJ1LIf5+SyjBCtPbpE/AHy6cwmu4mgDW0Ea8Jph1KX/5L2pb0TAfgq+BS2jXh9pTKRq28hj4IcTZEBe4DjJNvmM4iViDC7+V7TyogitniXQjS+C4qbx07K/5Yg1b2W9f2NEZnfhvXDnAMI+wi+j0dAflcQvu4FNFvet7GKMyzrpsDOYwNTpCxTI1Pm2MI1TOcPcJHEqHiF6gWTIYwqqitbWhk8Xn/6/JHPKI0IdA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DB8PR04MB6858.eurprd04.prod.outlook.com (2603:10a6:10:113::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5834.11; Tue, 22 Nov
 2022 02:46:56 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::9a6f:92c3:35b3:67cf]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::9a6f:92c3:35b3:67cf%7]) with mapi id 15.20.5834.015; Tue, 22 Nov 2022
 02:46:56 +0000
Date: Tue, 22 Nov 2022 10:46:45 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.12 release - update
Message-ID: <20221122024645.GA8027@mazu>
References: <20221026145209.l47qg4rjldxadp74@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221026145209.l47qg4rjldxadp74@tomti.i.net-space.pl>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: TYCPR01CA0149.jpnprd01.prod.outlook.com
 (2603:1096:400:2b7::9) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|DB8PR04MB6858:EE_
X-MS-Office365-Filtering-Correlation-Id: d2b698f1-05b8-4cee-e7e7-08dacc33d02c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: hd6j2bd4TQFT91xMMWgT+xGq8CWXGI544++/iSBA7L35b2tzY529vGvGyQg5kXp8Iez3zugmQaPsEUG2Gb1TZY2t5YFMN5LJe5WcSIGLaDaaPMTPWBuBeYM8meyx4ARzqQ/lH5+bZq607126h02xVzn43ic1n8MHjPj8omzfLHmHuYKhfKzfTdqUdjjDBC5umymgqZEJU9LPxOJacRP9g1i5UCw8q8yE/mjBS/dhZm8k5oez2PlzWhlex5gsMm50jILSROBmn43YIKdSpuBsm5z4zWnCaqZ6GznjTYDcqf/RkNJVCFr6SpOZ0fzJT4/U3WjlX7Ej0BD8KVRqc0/s6c3zaYln1RBZsFo8BGEGXFEsoM7CdPvwG7vKrcTr1NJs3lZxtPpZIixrPdVWRjGQgWDhatvCtRJTLG0BT1dII5sU0AhSTH6pTxn8bNocPFTvDQrqcHTMCPWr8uCJqCFVka28iAPCnZWVctOWzx+0ZKiiS6cbSuZVWY3D2gzHcLR2+EiAhOdDRw5YfgmA7axE6PWWzHIbPB0vbArNaGizTG32SEcJvLwTjydlshG0SK/RctZnufmHxeEM89ISxBPJofb9+7nfI8JCh0Zx/1yAT3agZHxLxSv2DQCtp6PuFjpcEFdedbHuSgpNVcNdDHPjgE1nHa+IjZgxLatdI/itqVcY9kCac6t87hLLUIIuC9gLDdvV9Y7CgNN4JfVskg0haA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(7916004)(396003)(366004)(39860400002)(346002)(376002)(136003)(451199015)(38100700002)(33716001)(86362001)(6506007)(478600001)(966005)(5660300002)(6666004)(8936002)(6486002)(66556008)(8676002)(66946007)(66476007)(41300700001)(316002)(1076003)(186003)(83380400001)(6512007)(2906002)(33656002)(9686003)(6916009);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5i2p3VusQ+iDSscSocZ0jnWYd1Jbxq0L+zjKWtpSU4O+2vdlnNyeBTiqo30j?=
 =?us-ascii?Q?KxjrDx6pPvCebBUm1sJuBd+uG3k8nY5rmoxSUq060VCXv2ZpiVkdikjK6fsE?=
 =?us-ascii?Q?YAd7AG05x6czrmY88rR2sanEXcgZYSnSfXbETp/0E+ytmHtV9wFl3kA4d3ss?=
 =?us-ascii?Q?eGNTboYIUzmZgbxfXwz3plj19l97e2PorDdoU56O1HetHO5BLTyyiYaqCo57?=
 =?us-ascii?Q?0HhL5kFKtCLha67RPYlOuWnTG/vrAwxlVNQ81UqooeOQczwWy+CfbWC4cSwH?=
 =?us-ascii?Q?t/baEnwtF4yU7PzSmdh10THj+M370+cwSZSfEZp6nIeJUQTedoJRNWONuEsa?=
 =?us-ascii?Q?wamR7ZR5uXSk+Ig9QXtsXLRXP9xqnNzbtUsOPII04cbqFnlAlqmKUSKGBwFt?=
 =?us-ascii?Q?8Hse9/E9+XoHwT2+WrARYU6g64Qpf3XeCqh1zZJjmWGqFzYkgxuTflirZ7BP?=
 =?us-ascii?Q?9G95bZrhby1WplDi0xO3m4WK5enaOfZUfgGl77M2sBMp4qG5FM3pcGQwBqaN?=
 =?us-ascii?Q?k90+acwwWSU7aqtrY+AFdLL/iB59Ibt5weyqN1hMlW03Tp7VCrxAZ3bsL/cj?=
 =?us-ascii?Q?CUzwoPo5aCG/nuiBdVVcaru4vMdro5U75JY27qrsF6T3vCHQePOLXdlLujtB?=
 =?us-ascii?Q?DznPDNN7iFpCveBl9f5J8MIvuInxLvhF8QsyZGIoNzikQwAaXeqGq/Ys2hQw?=
 =?us-ascii?Q?wLvb87S5mjxndFNgYy2yC6HjNiF4PjJA/UCJaRBYf9SnjB8ot0GhHNDqPl5O?=
 =?us-ascii?Q?cmfqejxTNqN+tOyBDMqBQlEG/qHocjGsNaJxRFNufy6zRekTmJ4zdnHvK2z8?=
 =?us-ascii?Q?E7oKHICo4Tm2Jk/UnAJBWtP/pAqKn7JeG0dLPujTrHPITgVXas2B9WN5EQtj?=
 =?us-ascii?Q?EO/jU6sQzER47IfJvvK9qhosqKXfN1Ael8Ozl7gH3JqUVqMupgRkZadIevgE?=
 =?us-ascii?Q?tgF0UlgEwJDaPkDEaDBH2/WS0EmF2W5u/pp+8pskq4iHBVP74Sdpwzx1GbCj?=
 =?us-ascii?Q?SgaODlJIup2fsQbIpM0h6p4hUZMcewJ+EtL1GNdIgtTjARarPuRDNrGlscO+?=
 =?us-ascii?Q?UYjZuYzscn8YWnBFhXJkngQ0bMqJzd3CE/1I5Wkv2a/5YeIlrmbl4LWPBvpC?=
 =?us-ascii?Q?VTzDMkNiV0o/7P1HyfgCa6QCHmOrHyR1mvWyvVKSxhgLEL5c5PFANCgIEhdm?=
 =?us-ascii?Q?UIpYOT/JjIXKP6vB72s5rtWp8Wh6lQIBXRgODuafp2RiZKiakYlfwwmcu9Ew?=
 =?us-ascii?Q?Ce7TcT+aS/hDTVCbEQRnQNiJXCmV7A2kteQJ8kXKOVJEoGNEFUSsDWNqOPNi?=
 =?us-ascii?Q?TtUpcLeFIeXLvXnW1JQFy1O77vJ8l58W2vL1itCsXl6lt0CKK/THjOT/mhMJ?=
 =?us-ascii?Q?B3uTBkc7QsMmffKxAYNsAbw+3x/vGrTPUG6jbh0Gxvf6b3VRadrHtCkfRXc3?=
 =?us-ascii?Q?VwDryn4dq54AWva/GohnT4U50bif1HzPFmuLBO8tisW5bvsHsWSHfH5jLDlO?=
 =?us-ascii?Q?7o75EZp5kEy8lNNge/M3+X177uDLXosAsOnu3aemmLJTfAP0QNu9xqBj4hbQ?=
 =?us-ascii?Q?wZfHvp1q5CjOJlj776svbtRVrSNQhINS8asX3UZ5KH7+1QMrqd7eEfg+2kDB?=
 =?us-ascii?Q?3g0FK4jAhAUtz67y3Y1HUs6ppK4lTVK8nrec+2/JHTdD?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2b698f1-05b8-4cee-e7e7-08dacc33d02c
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Nov 2022 02:46:55.2799 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4eJ/niwhuczjkSx/v+to/2Lqa/GJIaEkeL1Y5CykHNnQT2bxE5SRoA44BGqJwonm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6858
Received-SPF: pass client-ip=2a01:111:f400:fe16::61a;
 envelope-from=MChang@suse.com;
 helo=EUR02-VI1-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Tue, 22 Nov 2022 02:52:05 -0000

Dear Daniel,

On Wed, Oct 26, 2022 at 04:52:09PM +0200, Daniel Kiper wrote:
> Hi,
> 
> We are getting closer to the 2.12 release. Sadly we still do not have
> many of important patch sets in the tree. So, I am going to spend more
> time on reviews in the following weeks. Below you can find my list of
> key patch sets which should land in the release:
>   - Dynamic allocation of memory regions and IBM vTPM v2,
>   - Unify ARM64 & RISC-V Linux Loader,
>   - Add support for LoongArch,
>   - plainmount: Support plain encryption mode,
>   - Glenn's tests fixes.
> 
> Of course all patches which got my RB or are under review will be merged too.
> 
> There is also "nice to have" list but I do not consider lack of this
> patch sets as release blockers:
>   - Add support for EFI file system transposition,
>   - term/serial: Add support for PCI serial devices,
>   - Add MMIO serial ports support and SPCR detection,
>   - Glenn's gdb patch set.
> 
> I hope I will be able to review and merge all patch sets from first list
> during November. Then if everything goes well we will make code freeze
> in December and release at the beginning of next year, preferably in January.
> 
> I am considering to not block merges for tests and documentation during
> code freeze.
> 
> If you have any comments on that plan please drop me a line.

Is there any chance to get argon2 support [1] in 2.12 ? Given the required
memory manager patch has been merged to allow allocating huge chunks of
data in heap, it seems all is ready to go now ?

This is the major feature brought by LUKS2 making it really a successor
to LUKS1 IMHO.

[1] https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00027.html

Thanks,
Michael

> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

