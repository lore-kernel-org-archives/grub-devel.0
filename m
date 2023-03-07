Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZNtS-0000Et-4T
	for mharc-grub-devel@gnu.org; Mon, 06 Mar 2023 22:21:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pZNtQ-0000Dr-Hr
 for grub-devel@gnu.org; Mon, 06 Mar 2023 22:21:36 -0500
Received: from mail-vi1eur03on2073.outbound.protection.outlook.com
 ([40.107.103.73] helo=EUR03-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pZNtO-0001Qh-Fb
 for grub-devel@gnu.org; Mon, 06 Mar 2023 22:21:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NI5j6wLrlxmpoT/QagylGxgz2fXuVruGllmOqTTTzBO3bPaPIYuWKLvRIz94eMPXlxEKSudqxtjRlUcuRiHB/J6r3d6+yDMcVtpj0E5ygAeJZ6M5yulBgLBGkPMOtRdb1ZIT0kDv1Z/2DhSnfEYjqODvTPVvU+Uxcwr/n0Qfk+Y52Xuxg0QjKwpv/HLqY9wDnUpAD9TiCCY7Dz9XUovz00W58CCszXyxt2iJuY0rlPIQbapobTtAZANB6eSZi8kmZTth45lNb9G8GcnxsXL9/P3Psa7O2Og4CUOwKQ/F4zRcPaBk52/GCj4n9WTTKHimeficqJqCkE3LaauYPzXW6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aVg/e9rDveV69/l/yiVwoFiUh/QFpXLA5SS0Uof3wpU=;
 b=AOqnH0NgDiXe/ykPtCoQZf4HGsh87InHNtpsdpYREN2YT7oYspQ57vA3MZ7A2nHolVFqTLoaz84g+8GyuX5ddxZlRbfRBFdXH92HUID4jRbLRASNOasQcBD4JB78gMuZ/WZfSyXCoeKm33nGv7vd/hXiDN0XvNmCfjz3Uqn2sY6jRE2AEVrymiEiRRr4IDZ3HOi76zBBEtjheMhynW2fqCGAjgx5WwvPQpbbTLcESEzaN9nH0h5qXqi0a0M1qfAyER0E6KHyzkSTC7+0cFvGvhFFlH3eoUYYf0tDuS/QIlNnRJ8AYbtsV8LKJYUgcfkwK8japcRFPYPhwsDXEt6NJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aVg/e9rDveV69/l/yiVwoFiUh/QFpXLA5SS0Uof3wpU=;
 b=AirgcxJdYlsyo9zVRPC26YseSsP93wT1oZjM9XreXpPbEfJJjyuzaIRF6UAn3Ez6ZoDvihQLc9meHUlk4nSNLIhkNvvbZps4YooKCrYZAaIB+M3iocOOmq1PXIxKN6n1MsgIRoHRrPwVbbLkAtS7w+bYATIzGbn3TX+Xa7jEJiiXdit57go8+7b4Fqu4vNDf4giC6OhKA6LBLkJe3Jj00YGAOi5Q3SQ54vrUDUDaUG8idKGSP5Cw6iwDJOLVvVyIq7IGOT8wx7tHyprg+c60q89z7W9DM/DSjKcpsdKJKugV3onX+T47AbrFZDpcWeasX3TnOM0XDNRajMm3gn7oRg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DBBPR04MB7932.eurprd04.prod.outlook.com (2603:10a6:10:1ef::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6156.29; Tue, 7 Mar
 2023 03:21:30 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6156.029; Tue, 7 Mar 2023
 03:21:30 +0000
Date: Tue, 7 Mar 2023 11:21:20 +0800
From: Michael Chang <mchang@suse.com>
To: Atish Patra <atishp@atishpatra.org>
Cc: Fabian Vogt <fvogt@suse.de>, grub-devel@gnu.org, glin@suse.com,
 Daniel Kiper <dkiper@net-space.pl>
Subject: Re: strange grub error on ARM64
Message-ID: <20230307031741.3i5tcmxzeiecxcmj@lore>
References: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
 <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
 <3222720.44csPzL39Z@fabians-envy>
 <CAOnJCUK1BNapzrL3J-tRXjei_49HfMoedttMQtSM=fOog+ZNhg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOnJCUK1BNapzrL3J-tRXjei_49HfMoedttMQtSM=fOog+ZNhg@mail.gmail.com>
X-ClientProxiedBy: TYAPR04CA0005.apcprd04.prod.outlook.com
 (2603:1096:404:15::17) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|DBBPR04MB7932:EE_
X-MS-Office365-Filtering-Correlation-Id: 47604051-d0f7-41ad-2656-08db1ebb0b85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: pIQs1yoVhhnIhsuvaXaMZF0va0+QxDMpvFwjphdHEeIaXduG4bvRfJQ7BF7TeletNbF3AydEDJhbexqNBP7/JLCAIGuqYgp8Rduvtfy7cGC5sldygZGuBB6w2BTx7Bcv1T1sezKtBBDxCWUFa6+1GxUbHoX1JWoCiKM2IqFQqDQTk03FRWBB2YOuwzWWKzOemRcFxDLHihWBCYJD5G86Lf1sFGbzlUNjJC0X4R4dJ0uCe3aaFroFQOsKbCGiLJYAMVUr+LEO+LMrDvKWKJePQ4aunk1ZxEbnspgGUfhewPFeDcNHrYy3d1Rj2K2BbBc/kfj1zYYEKxZ/u6SF5jdy7WHM8H3Q1V/8gcATlavv1dOwX2G51NxZxS12C/06ncHH7eX5O880f+62m8O5pWf72stjPzLTP8l89S7AyOcOetKpzz/BAjsprl4BfXTAI4iBbLhofeYqFT8vYjjkPGOa3O+DFt12PIo20Y4CYCb0qjN3zWpCz2YUyRVyFJKmASVjh+Bo7v0Ne1+EH/olLy43Xvf8VlMjPY1aNDaZ5MbD1U0WZtmAjKuf7417QSyYNZJI1h3IaIKFrXLrfShU+evREmlo8IsexnektBR0vp5ua8R4kPNyko9hjfSYDA6EoeufLJGnE2cMd3eZl9MpKA/pE08t3iPcMPUYCU9l2PpLjDc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(346002)(136003)(376002)(366004)(39860400002)(396003)(451199018)(2906002)(5660300002)(8936002)(41300700001)(4326008)(66476007)(66556008)(66946007)(6916009)(83380400001)(8676002)(316002)(54906003)(6666004)(478600001)(6486002)(966005)(53546011)(1076003)(6506007)(6512007)(86362001)(186003)(9686003)(33716001)(66574015)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z21HUzdaM0N0S2Jyd1J6eVhPNFdFOEpqZ01wclZJOEFGUUk1MUx3NFlGbVRj?=
 =?utf-8?B?Y3JBTERGcGhDVXJQOUo3bWlrVzV0cDhpTTVEcGYvZzIyT2gxZHlSMWRFQXJN?=
 =?utf-8?B?UFF6QWF6bjNMSTFJWVdVK21UUC9EQ0Vhb3BURHRsaFdpMHpFVDhtUjhUT3lE?=
 =?utf-8?B?S1RaWE5aV25peVBXa0hSZVVlaHdiT2JTVEN0bmxCMHdOeFFqRkw2T2xlM1RF?=
 =?utf-8?B?bXVZdCtSUUZHbFJpZlQ4TS9GRGxaVkdiaVU4SmZVd25SdFU3c1ZramYrTFpC?=
 =?utf-8?B?dGZ2NVNhczB0TjVudXZmK2w3citSUjJZMTBKL3UvbzJjd2NyMU55S2RMOHlZ?=
 =?utf-8?B?WFpnWWRxVkpZVCtxWFBpSUFOMTVIbWhRTVZvbzZvRzY2bEYrT0ZUWURhNDJt?=
 =?utf-8?B?Ny9oMWoxSTY1Qk02Y3BZWUU3Z1NBWkNUVGxCSDJ2aTlSdGlyaWI1ZjVtcXhB?=
 =?utf-8?B?SXA1Yzd1Y0dkNmZocjdsd2E4c1BMTnErRzRDOTR5V0k4blVVY1RFV21WcVRp?=
 =?utf-8?B?TURjN3B3bWlNcEhCRWprNUxNVnlUdmFOZHliVFJsWTRXQTd0VlNSZlFWNVNO?=
 =?utf-8?B?TlZVaFdoWWRRcWd2a3VheDl0VlVDcm9kSjZ2VlRSQ1dkVDNJNG5YSGYxb3g5?=
 =?utf-8?B?aWQ2N1UzYStHczJ5YnVmQTFlVDJKb2p1OHZ4RGdYWXE5aHVZUzY1K2RPdnFE?=
 =?utf-8?B?T0JYeWdNN0djVzArbWhDc2RDcEd0bi8wY0lIcVdzVS81TmVPQ2xHaDd2MnVh?=
 =?utf-8?B?d2Z1dEFsSnE0ZXhFQVNzbDRjeDBJZXpUQVBKaWdxTHNCb2t0Rk54bVZOeGhN?=
 =?utf-8?B?SVZiWWNXU1FSR3pleDQ0NTJNYXIwWXBOQ0p6QU1Sem45dDJnSmdaT1J5QlJR?=
 =?utf-8?B?ZnROaHl1N1lpbFdyZnpJWFBRZFNoSWxlMzlNQURQbkJkRGZiKzFJdnk3QVhS?=
 =?utf-8?B?T0I2eHVKTEhaeElnUUhKM1I4UVpmTkdnamkvVkxMZE9vVFdTdS9lbThyUzRI?=
 =?utf-8?B?dVNLaWhldzBYd2ZST1hqQU9yZ0RCWUUzV0NYUE1CZmswbUgrSkxEanMvM0Ez?=
 =?utf-8?B?QnFiSm1sWlNvUWR3SmdBTWRrVS9PYUVwMDFQRTJLc3NBUW80N3hyUnBremlL?=
 =?utf-8?B?dFh4eXlrSCtoZldhN0h1bnlwQUl1bi9NU1ZTbmtWL2pzaitESVJvTXJkczM4?=
 =?utf-8?B?SStNZWRaVWZkWEMxTXVxWWJHbjk2ZzJTVVF1eWs3eGV2SnhBbU1NdnpReVdX?=
 =?utf-8?B?dnhreEk0QWNrdnBVS1lWTnZ2U3VvUWFCcFBmK0ZXRHFHZXNpQndWQmJUNXdz?=
 =?utf-8?B?VkoxejlJRlovd0o3c0h2R0M4dEdRbmJMNU43dENOUW9xMHBJUzZnZFp6MjhJ?=
 =?utf-8?B?S2ZlM1lTUmlqYmtaSER2cllwbE83MnZjZ1lUck1tWER1eUlkRVVuYy9qRU9E?=
 =?utf-8?B?bDU5Y0hyTzhTNEc5NE5XVjM0YlBkM0NyQXVqNTQvWkU5VEtXaU1XQ2d0SEZm?=
 =?utf-8?B?a1ppWXJ6aHhYcE4wVHM1Mmx4c1FJanU0Njdyam8xVk9YYkJXdjFNZkI1N3VB?=
 =?utf-8?B?VDhJR0FzVW5CUVhPRFpGamtHNXZZZXpNN1VNdjJCeGd2MDUwb0lMNmxNb3dX?=
 =?utf-8?B?QW5TeC9ZRWR5QnpTcGlmZW5TV1V4MkY2U1hQTHJtWHlKbU9CSDU3ellNbFFk?=
 =?utf-8?B?a3BhaVlrMnoyRWh5b0twbWhoWUgyQUt3Zm1JN3RLR0M4eDgxL0dmTmQydWtl?=
 =?utf-8?B?VHN6dStBL082c2kydldaMzJPRDBpRkNCTG9seEo1dzBKd0UzNUJnOXdDU0NX?=
 =?utf-8?B?TTkvVjFOOXdMRWJ5VU05VTdWVURMS0RuUzd2ZHlXMDlWY21NL3lpbTIwMEhj?=
 =?utf-8?B?OFdJY1R1dHFLQzBzdm81cW9McUkvNWNXczR3bk5ncnpXWVJOOFZUQ0V1eUg0?=
 =?utf-8?B?T2V0U0wydkhJOG1VUEVmYjgwZGltMzQyYlJrUXB6dFhOVnh2VHlEVmhGNDJs?=
 =?utf-8?B?Nno2U1NXVXByWVZTREhWSnIyZjNEQmNNYlRPZzk0WjlvRkcwb1FjTG1WWE5y?=
 =?utf-8?B?eWZXYUZxcUtUV1ArQWl2Y0pZTlliNjRrM29pUGFCdlBVYXJzbWZ0bXBzUHh3?=
 =?utf-8?B?U3d1OGcrYTRLbnZPbFhSV0tZR0VESVgzUW9PbFpTR2NGbjczWlJWZk5TN3Zy?=
 =?utf-8?Q?JsMqurh8AeFcNFzNqHmEInb19he6ninYE5gJlIu8EvsR?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47604051-d0f7-41ad-2656-08db1ebb0b85
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Mar 2023 03:21:30.7955 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cgBl0uLHTRLFdwJfzsLW1eFjJNGMtuwBVcz1y0ckCBL0+xlgq3TR31iV2pb2CRxe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7932
Received-SPF: pass client-ip=40.107.103.73; envelope-from=MChang@suse.com;
 helo=EUR03-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Tue, 07 Mar 2023 03:21:36 -0000

On Mon, Mar 06, 2023 at 04:22:53PM -0800, Atish Patra wrote:
> On Mon, Mar 6, 2023 at 1:25 PM Fabian Vogt <fvogt@suse.de> wrote:
> >
> > Hi,
> >
> > Am Montag, 6. März 2023, 21:59:23 CET schrieb Daniel Kiper:
> > > Adding Gary and Michael...
> > >
> > > Gary, Michael, could you help with this? Or at least forward this email
> > > to folks who may help...
> > >
> > > Daniel
> > >
> > > On Mon, Mar 06, 2023 at 10:56:52AM -0800, Atish Patra wrote:
> > > > Hi,
> > > > I am working on a cross-architecture cleanup series that removes the
> > > > arch specific headers from RISC-V, ARM, ARM64 and unifies the linux
> > > > loader on ARM64 & Linux.
> > > >
> > > > The v7 version can be found here.
> > > > https://lists.gnu.org/archive/html/grub-devel/2023-02/msg00046.html
> > > >
> > > > It had a few bugs which are fixed and can be found here.
> > > >
> > > > Here are the patches
> > > > https://github.com/atishp04/grub/commits/riscv_uefi_v8
> > > >
> > > > Anybody with ARM64 and/or test setup: Can you please do a quick test
> > > > to see if you see similar or any other failure ?
> > > >
> > > > I noticed a very strange error during ARM64 testing. I have probably
> > > > done something stupid during the grub build
> > > > as I can reproduce this with upstream grub as well.
> > > >
> > > > I was trying to boot an OpenSuse image in qemu virt machine for ARM64 as per
> > > > the instructions[1]. The stock grub image works fine however my custom
> > > > build fails to boot
> > > > and drops to the grub command line. It seems the grub detects the disk
> > > > but doesn't read the root partition correctly on my cross-compiled image.
> > > > It has one additional directory ("@") which I don't see when I mount
> > > > the disk. it doesn't list any files as well.
> >
> > What you see is the expected behaviour with upstream GRUB.
> > The btrfs volume contains various subvolumes below @ which are mounted into the
> > root file system at various points. The root filesystem itself is at
> > @/.snapshots/<number>/snapshot/ and set as the default subvolume. That's what
> > is mounted in a running system if you pass default flags. To see the same as
> > GRUB, you can do mount -o subvolume=/ /dev/foo3 /mnt.
> >
> 
> Thanks!! Thank god I am not crazy as I thought I was ;)
> 
> > Downstream there's a patch (and multiple related ones) that makes GRUB mount
> > the default subvolume instead of the root of the filesystem:
> > https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-btrfs-03-follow_default.patch?expand=1&rev=285
> >
> 
> Is this the only patch or I need to pull all the patches on that tree
> to make it work ?

You'll need other patch so that files not in default subvolume can be
accessed through mount at grub's runtime, also to enable automatic setup
via the utility grub-(install|mkconfig).

> 
> Is there an easy way to test upstream grub stuff on ARM64 in case I
> need to pull more dependent patches to make it work?

You can also use rpm from this Open Build Service (OBS) project:

https://build.opensuse.org/package/show/home:michael-chang:grub:devel/grub2

It is for merging upstream git with SUSE patches rebased regularly per
month convenient to catch early build failure, find regression, try out
new feature and so on.

Thanks,
Michael

> 
> > The design of the "Boot into Snapshot" functionality relies on this.
> >
> > > > ============= Cross compiled grub image =====================
> > > > grub> ls -l (hd0,gpt3)/
> > > > DIR          20230302080325 @/
> > > >
> > > > grub> ls -l (hd0,gpt3)/@/
> > > > DIR          20230302080326 boot/
> > > > DIR         srv/
> > > > DIR          20230302080326 usr/
> > > > DIR         opt/
> > > > DIR          20230302080326 home/
> > > > DIR         var/
> > > > DIR         tmp/
> > > > DIR         root/
> > > >
> > > > grub> ls -l (hd0,gpt3)/@/boot/
> > > > DIR          20230302080326 grub2/
> > > >
> > > > grub>
> > > > ============= Stock grub image from the OpenSuse image=====================
> > > > grub> ls (hd0,gpt3)/
> > > > dev/ run/ boot/ config.partids lib sbin srv/ usr/ opt/ config.bootoptions lib64
> > > > .snapshots/ bin home/ etc/ var/ tmp/ sys/ mnt/ proc/ root/
> > > >
> > > > The same build steps works fine for RISC-V for OpenSuse image though.
> > > > However, I couldn't figure out what it was. Any help is appreciated.
> >
> > It's possible that it does not use snapshot or not even btrfs.
> >
> > Cheers,
> > Fabian
> >
> > > > [1] https://en.opensuse.org/openSUSE:AArch64
> > > >
> > > > --
> > > > Regards,
> > > > Atish
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> 
> 
> -- 
> Regards,
> Atish

