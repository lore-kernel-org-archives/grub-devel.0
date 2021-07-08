Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m1SjA-000102-1M
	for mharc-grub-devel@gnu.org; Thu, 08 Jul 2021 08:02:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54736)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1m1Sj2-0000wq-VQ
 for grub-devel@gnu.org; Thu, 08 Jul 2021 08:01:54 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:41206)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1m1Siy-0003y6-Ir
 for grub-devel@gnu.org; Thu, 08 Jul 2021 08:01:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1625745703;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UTvCIx0QeAAMXgXylf83iESD/Iyis+uxA2pPOE3nTQk=;
 b=Odh6PB79kvVxAdRUcKXrwXId1P9m2DdKJC7dMdNgnRywre5recKVK0vi6EK1E1oZR1fIBY
 CXRZbDrCELIeZLRiareKMJkGP0Yzqtn/C2S1fmqBrARDZ4t3/dBYh2M1O+LqYEJP9OmlDc
 TsGwxdhILTCgo0ZcK7B/1zz2R/TNEoQ=
Received: from EUR04-HE1-obe.outbound.protection.outlook.com
 (mail-he1eur04lp2057.outbound.protection.outlook.com [104.47.13.57]) (Using
 TLS) by relay.mimecast.com with ESMTP id de-mta-8-lUTKGov3O6yErD9u2GlO1w-1;
 Thu, 08 Jul 2021 14:01:42 +0200
X-MC-Unique: lUTKGov3O6yErD9u2GlO1w-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=b8fDFzgXOgIklaZ0qy7hVzF3W4POghT7dWIC7utUDdYGKtB916e5iNS6bnJTDeoqhw7DnBmpY1TmzgBX4q9n8Ccm/T4Qd1RGHiNHQe9HE0Nyu2rc0GEeOqps4ML4h6Af8gCogOZtaoImRkrtXxuFlhRdwAhIC93eNt4hEepiE8hocv4uycciyD4YKECz/2lP9uezE358KMGasRQ8Xr1q2hszkzu8+Ju/4vsOQ9KVAyTZuuMisEEtanYCzG1RJgbKb9hqlALWeDqnodVOYfcuOZOG90sZnWzdqyIq4bILPNnWOYPw7k+jhX9IjIShUo/hBj4nmKjn+qvKhKWLVGZJeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UTvCIx0QeAAMXgXylf83iESD/Iyis+uxA2pPOE3nTQk=;
 b=GAel88GxC4AlG6mETdwyHhaxO/k4OFdKhBVmjxJN8mUpMCIj5NY9nT3NiQ4vgphSNcwdf0GmQ/5MkGvHcZ3/26N57BlwPYMT/C3uc1N+QAM5S0bQt3+sVxyqLqVwMxsKkoAElbGQ7pWRY6MSjj1cRRS46aNiiTqtykx8Hw4D3ffqPzLWahLMrXaZ4pEgntiwdFmawhAfYdbnsf+i4gdq3HJD4uUaL6NQYGs268gG1LYhol8bsIZ5TYNU22QUWorH4vzgIICUBZgptwnssnAst3Q3k+lhFxVNuP+E3FYwjZ0NuqTHguk/SIUETD6xiqnipFMVbMhipFE14o+NkPFIwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DU2PR04MB8600.eurprd04.prod.outlook.com (2603:10a6:10:2db::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.20; Thu, 8 Jul
 2021 12:01:40 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::245b:a7da:fcc:25a1]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::245b:a7da:fcc:25a1%4]) with mapi id 15.20.4287.035; Thu, 8 Jul 2021
 12:01:40 +0000
Date: Thu, 8 Jul 2021 20:01:31 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>, nd <nd@arm.com>
Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later version
Message-ID: <20210708120131.GA15135@mercury>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <CANBHLUiSpy0AAobdv7RvH4iRE6HkLm2fooz+GDQiFjrO39_Z3A@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANBHLUiSpy0AAobdv7RvH4iRE6HkLm2fooz+GDQiFjrO39_Z3A@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: TY2PR04CA0014.apcprd04.prod.outlook.com
 (2603:1096:404:f6::26) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from localhost (36.226.47.79) by
 TY2PR04CA0014.apcprd04.prod.outlook.com (2603:1096:404:f6::26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4308.21 via Frontend Transport; Thu, 8 Jul 2021 12:01:39 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: d9eaf372-6f8f-4069-adaa-08d942082555
X-MS-TrafficTypeDiagnostic: DU2PR04MB8600:
X-Microsoft-Antispam-PRVS: <DU2PR04MB8600A2C931EBE689109E8580AB199@DU2PR04MB8600.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: uHxBjRAMPxbV7+lpbgCSeMKjj6AwN0vCD1OGK8uxSGj3gV9P6FE+eW0F0YjlJuxfM7fw1E5c9JjNtPiAs+B99NHsh7IO1HX20gGH3j95zb/LbBNDv7UT1/i3MUyxLJLvdr8XqlhB0YgDmUmuXPTthurnp2uorJLIYHcWbGkwDLr0CyuGmqS2vwI1fd+t0xCn5LbPMicxgoNRVgX7LkPnVqBcB4kU4MV/OS+Spw3pRWmRaHWg9Xfqh73f7eHm1iRjeToJQIQ2aZBmtCdwDhX9/cF3mxuvKijrc6l4y84j9MxDiU8iBckC+oKp1LGuatQTJoI8s0bgfhgtWSzIWaRZEmqgPY4ggqGECOGCP8Tv/2HEFQIrEtxKYc/cOpsvCpdfs0J0yiYTBduHdlkZIYmZQ8KohQBOSoTc51c14tf9dEpiG6+jSgxksMD05BNoWCuiJKKaCUaSiOXdrs17Z6ms7pFSvTjIYw5lHRJzqgVK/D7Pd3FoBngBYuqFjPYx0cIiExsk7QmS8mHSs7qn7hkE/BMD/lDHcwD8Vj3/boGE7VzEiaFaKKqM8oZfVTYvbjf2orRXvv6KQzz43PsZOe4Zw8ylxlKfarrlsyPAs7JD917y6+0oQIttkM0DwnPygZqMxgdhwp/9lq9FjmzvTnsE5uQ2WaoP3R/I8WFgg2DYczSf1bBUPUWWZN4U1wT+ZC/LL9IlttInbTLS1oix/27DBN+qt3+++DydHK4GMNhBAIjbmJDLPXpzA0/uAHv21tRHZ892QATuChuOlsEA8eYMvg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(7916004)(366004)(346002)(136003)(39850400004)(376002)(396003)(966005)(30864003)(478600001)(6666004)(33656002)(86362001)(66946007)(66476007)(33716001)(66556008)(83380400001)(956004)(9686003)(6496006)(2906002)(26005)(54906003)(5660300002)(6486002)(6916009)(8676002)(38100700002)(8936002)(1076003)(316002)(19627235002)(186003)(4326008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pRhMUPYqKgef71GP0nZLKtVhxK1axcxc5JApBxz7vXlpwrIFZu4rNGZP4151?=
 =?us-ascii?Q?tJTl16Sj5zqOrRTZTbLOMLtGCe3lBkPwCi9uSQm3PxY97Nl1vpG7VTmVyxi/?=
 =?us-ascii?Q?wz1VTnvbLiyR7musvK4X8m9x0Ukm71To0GnMqNuYcxPoGmQa+0If9mjzoiWY?=
 =?us-ascii?Q?T6c3DXSTZ5wd+Xe2bz0UY3g/xbYiqPY/oH26jG+Cd26KW7qnOLGISrOUz/2f?=
 =?us-ascii?Q?ecxNm2O5Vywc5ggjJr93ajnxI1wGfzpZX/CH9dGjpJNXvC7iT3w28yfRkZ2k?=
 =?us-ascii?Q?+Ex/bQsXMxKiJS/BNgYBfYNPdagnjiOhjZLGlv4JAMqKHATIW7L4YrJcihWA?=
 =?us-ascii?Q?MxavKCpBsILmzo1bo1G2Nv4/7wXCJpyVr0oH9aoeKLNoOinOEYleSim0Yw77?=
 =?us-ascii?Q?Tv2+IiLnIdAxdYbxSZb++/z4r+j6IOI4PlvO6VYT8xuavaqo4HyoALwZ8rBU?=
 =?us-ascii?Q?e2ElCgUAQGi/BbpMlqcXqUcs4ELbqFmUQ6G7mMsclqFDOSoiP95b3VPf6s5e?=
 =?us-ascii?Q?wyqybkg4ebdQ4tfLuswJOgBC4Ms5i6zkpIultFv3imy2cP5u1kxEWijHuFrY?=
 =?us-ascii?Q?7/OsBzkfrHswDx9w0uWa0E0a0CSZEEzrfFssaDp0MbYTNP3Y5ZIMS7jhO5j0?=
 =?us-ascii?Q?6y6iG8M5l4PRWWjV1jzofx48nE05Z65OQ3SaXyJc1Eul+IaXv8T/gIUFOn35?=
 =?us-ascii?Q?w0mOHrO1b+aTSCP22ZmiIrmJFAqGFzz5JXy9myLSdoNpVuEthvjYpM8UIu3N?=
 =?us-ascii?Q?IMlh9Rx/mnnOHgdj7Yoc0z3NGqCIuydB9tP3Og6b71QsoUQXZfyq86U4FAj3?=
 =?us-ascii?Q?XjsG39rriQcKrJgxay2W6UwishloxOyvbkwml0e3PciHSXF91VxJ/QNv/9Tj?=
 =?us-ascii?Q?3Sft8wPC/rc5BL5Am9NEWYXXiNO/wXEVNMbyr3nPvAQNKpABAzC4l0/S/fp8?=
 =?us-ascii?Q?zptnDFbQ+JcQehfSyG1KPSe+6CPL3J23YjCbitXdUsgQOKefyT3ZS8pFDvWe?=
 =?us-ascii?Q?3NH2F1tYjcKPnDIpZGx4a4vRv4GKuQ/1tvDTTePDHvp9ViR+ztNh5OBsw/iD?=
 =?us-ascii?Q?npLEVzIjOeOzfvCn/W7ZubhWRms599/LDCqqo/9563xVfS606PjulSQuIDEi?=
 =?us-ascii?Q?aRVdKJxEbzSP1LJNI0NPUKgd0Crt/yTs2maeto+twtH87jkRE1PEAf8kAhcD?=
 =?us-ascii?Q?jA0yNdydMjpR2lspXiL29elrINDgpNnaQWMDUNAAKT1Do4eAgcYTRMBEPQAN?=
 =?us-ascii?Q?vLziH4p5qQel2oMydwta5NM7lTm6JttQ6fh4NqlHuhy6OJYC/OnROTu2bmi6?=
 =?us-ascii?Q?IjE8BSGZlxvnaCKhZjs3IZ7p?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9eaf372-6f8f-4069-adaa-08d942082555
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Jul 2021 12:01:40.6365 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X4Wev5nqb+J5mNtoobxrwmeMOhlxrdRSwLT6Glw8memeCpMjPtyBI1hihDVtlB4E
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8600
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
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
X-List-Received-Date: Thu, 08 Jul 2021 12:01:54 -0000

Hi Dimitri,

On Thu, Jul 08, 2021 at 11:51:25AM +0100, Dimitri John Ledkov wrote:
> Hi,
> 
> The below mentioned commands are useful. Hence we need to debug this
> further and establish further details about your setup.

I think the problem here is that arm64 already uses LoadImage to verify
the kernel image so the shim lock is not really required. IMHO the
lockdown verifier should be relaxed for the arm platform as always will
be a verifier (LoadImage) used to booting the kernel.

Thanks,
Michael

> 
> 1) which keys are in DB? ( mokutil --db --list-enrolled )
> 
> 2) which keys are used to sign grub image? ( sbverify --list grub*.efi )
> 
> 3) which keys are used to sign grub image? ( sbverify --list Image )
> 
> 4) since shim verifier was not disabled during grub mkimage build, which
> Shim did you compile, with what toolchain, and which keys was it signed
> with?
> 
> 5) if you don't want to use Shim (and loose ability for users to enroll
> their own machine owner key, and revoke grub via sbat revocation - if
> underlying firmware can do those things i.e. secure edk2 builds), you must
> create grub image with disable shim lock verifier option.
> 
> 6) if you do not want to sbsign kernel image using secureboot keys, you can
> alternative provide detached gpg signature and create grub image with a gpg
> public key built-in.
> 
> 8) maybe there is some other way to verify kernel, i.e. you could implement
> a new verifier module that that use calls to a prior stage bootloader or
> firmware to verify kernel authenticity.
> 
> 9) if you do not want to sign kernel at all in any way, you must disable
> secureboot at either firmware level (SecureBoot variable) or
> shim/grub/linux-only level (MokSBState see mokutil --disable-validation).
> Because if firmware SecureBoot is on, and mokutil validation is on, loading
> unverifiable kernels is not supported in grub 2.06 thanks to implementing
> lockdown.
> 
> If the kernel is expected to be verifiable and yet fails to verify please
> provide further details. We have experienced buggy compilers, binutils,
> sbsign tooling which would produce invalid / unverifiable signatures in the
> past. Also we have seen buggy firmware that fail to verify correctly signed
> binaries.
> 
> On Thu, 8 Jul 2021, 08:05 Sayanta Pattanayak, <Sayanta.Pattanayak@arm.com>
> wrote:
> 
> > Hi Daniel,
> >
> > Thanks for your reply and hope you had a great vacation.
> > We use Upstream 2.06 tagged version. Mentioning below the Build Commands
> > and Console Output.
> >
> > >-----Original Message-----
> > >From: Daniel Kiper <dkiper@net-space.pl>
> > >Sent: Wednesday, July 7, 2021 6:45 PM
> > >To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
> > >Cc: grub-devel@gnu.org; nd <nd@arm.com>; javierm@redhat.com;
> > >xnox@ubuntu.com; pjones@redhat.com; leif@nuviainc.com
> > >Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later
> > version
> > >
> > >Hi Sayanta,
> > >
> > >Sorry for late reply but I am just recovering after vacation...
> > >
> > >CC-ing Javier, Dimitri, Peter and Leif.
> > >
> > >On Thu, Jul 01, 2021 at 03:23:03PM +0000, Sayanta Pattanayak wrote:
> > >> Hi All,
> > >> I am new to grub and UEFI secure boot and so a beginners question.
> > >> UEFI secureboot on a Arm64 platform works fine with Grub 2.04 version.
> > >> The linux kernel image is authenticated and loaded. But the same with
> > >> Grub 2.06 version does not progress - following error messages are
> > >> displayed.
> > >>
> > >> error: shim_lock protocol not found.
> > >> error: you need to load the kernel first.
> > >>
> > >> With reference of
> > >> "https://www.mail-archive.com/help-grub@gnu.org/msg05375.html",
> > >> created Grub image with "--disable-shim-lock" option. This change
> > >> solved the "shim_lock" error but then the following error message
> > >> started appearing-
> > >>
> > >> error: verification requested but nobody cares: /Image.
> > >> error: you need to load the kernel first.
> > >> Press any key to continue...
> > >>
> > >> A large set of patches addressing bootHole vulnerability
> > >> (https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00007.html)
> > >> have been merged in the Grub 2.06 version. Does this change the way
> > >> images are signed or is there any other change introduced that
> > >> required UEFI secure boot to be handled differently on the platform.
> > >>
> > >> Request any suggestion that would help validate UEFI secure boot with
> > >> Grub 2.06 and later version.
> > >
> > >Do you use GRUB 2.06 upstream or a Linux distribution variant? If upstream
> > >could you provide us commands used to build the GRUB and console output
> > >when debug is enabled, i.e. "set debug=all"?
> > >
> >
> >
> > Commands used -
> >
> > ./autogen.sh
> > ./configure
> > STRIP=gcc-arm-10.2-2020.11-x86_64-aarch64-none-linux-gnu/bin/aarch64-none-linux-gnu-strip
> > --target=aarch64-none-linux-gnu --with-platform=efi --prefix=grub/output/
> > --disable-werror
> > Make
> > make -j $PARALLELISM install
> > output/bin/grub-mkimage -v -c ${GRUB_PLAT_CONFIG_FILE} -o
> > output/grubaa64.efi -O arm64-efi -p "" part_gpt part_msdos ntfs ntfscomp
> > hfsplus fat ext2 normal chain boot configfile linux help part_msdos
> > terminal terminfo configfile lsefi search normal gettext loadenv read
> > search_fs_file search_fs_uuid search_label
> >
> >
> >
> > Following is the console output when "--disable-shim-lock" Not used -
> >
> > [2J[04D[=3h[2J[09DPress ESCAPE for boot options ...........[Bds]Booting
> > UEFI Non-Block Boot Device [Bds]Booting UEFI Misc Device [Bds]Booting UEFI
> > Misc Device 2 Installed Fat filesystem on FE6E9318 Loading driver at
> > 0x000F9264000 EntryPoint=0x000F9265000 Loading driver at 0x000F9264000
> > EntryPoint=0x000F9265000 [0m[30m[47mWelcome to GRUB!
> >
> > [0m[37m[40mscript/script.c:65: free 0x81fff49d60
> > script/script.c:65: free 0x81fff49da0
> > script/script.c:65: free 0x81fff49de0
> > script/script.c:65: free 0x81fff497c0
> > script/script.c:65: free 0x81fff49820
> > script/script.c:65: free 0x81fff49860
> > script/script.c:65: free 0x81fff498c0
> > script/script.c:65: free 0x81fff49920
> > script/script.c:65: free 0x81fff49b40
> > script/script.c:65: free 0x81fff49960
> > script/script.c:65: free 0x81fff499a0
> > script/script.c:65: free 0x81fff49a00
> > script/script.c:65: free 0x81fff49a40
> > script/script.c:65: free 0x81fff49c20
> > script/script.c:65: free 0x81fff49c80
> > script/script.c:65: free 0x81fff49cc0
> > script/lexer.c:336: token 288 text [set]
> > script/script.c:50: malloc 0x81fff49cc0
> > script/script.c:50: malloc 0x81fff49c80
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49c20
> > script/lexer.c:336: token 289 text [term=]
> > script/script.c:50: malloc 0x81fff49a40
> > script/script.c:50: malloc 0x81fff49a00
> > script/lexer.c:336: token 289 text [vt100]
> > script/script.c:50: malloc 0x81fff499a0
> > script/script.c:50: malloc 0x81fff49960
> > script/lexer.c:336: token 289 text []
> > script/script.c:50: malloc 0x81fff49900
> > script/script.c:50: malloc 0x81fff498c0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49860
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff49800
> > script/script.c:50: malloc 0x81fff497c0
> > script/script.c:198: cmdline
> > script/script.c:50: malloc 0x81fff49760
> > script/lexer.c:336: token 0 text []
> > script/script.c:50: malloc 0x81fff49de0
> > script/script.c:50: malloc 0x81fff49da0
> > script/script.c:294: append command
> > script/script.c:50: malloc 0x81fff49d60
> > kern/verifiers.c:212: string: set term=vt100, type: 2
> > script/script.c:65: free 0x81fff49d60
> > script/script.c:65: free 0x81fff49da0
> > ...
> >
> > script/script.c:294: append command
> > script/script.c:50: malloc 0x81fff49d60
> > kern/verifiers.c:212: string: set timeout=1, type: 2
> > script/script.c:65: free 0x81fff49d60
> > ...
> >
> > script/script.c:65: free 0x81fff49cc0
> > script/lexer.c:336: token 288 text [search]
> > script/script.c:50: malloc 0x81fff49de0
> > script/script.c:50: malloc 0x81fff49c60
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49c00
> > script/lexer.c:336: token 289 text [--set=root]
> > script/script.c:50: malloc 0x81fff49a20
> > script/script.c:50: malloc 0x81fff499e0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49980
> > script/lexer.c:336: token 289 text [--fs-uuid]
> > script/script.c:50: malloc 0x81fff49920
> > script/script.c:50: malloc 0x81fff498e0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49880
> > script/lexer.c:336: token 289 text [535add81-5875-4b4a-b44a-464aee5f5cbd]
> > script/script.c:50: malloc 0x81fff496e0
> > script/script.c:50: malloc 0x81fff49680
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49620
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff495c0
> > script/script.c:50: malloc 0x81fff49580
> > script/script.c:198: cmdline
> > script/script.c:50: malloc 0x81fff49520
> > script/lexer.c:336: token 0 text []
> > script/script.c:50: malloc 0x81fff49d80
> > script/script.c:50: malloc 0x81fff49d40
> > script/script.c:294: append command
> > script/script.c:50: malloc 0x81fff49d00
> > kern/verifiers.c:212: string: search --set=root --fs-uuid
> > 535add81-5875-4b4a-b44a-464aee5f5cbd, type: 2
> > disk/efi/efidisk.c:413: iterating hd0
> > kern/disk.c:196: Opening `hd0'...
> > disk/efi/efidisk.c:482: opening hd0
> > disk/efi/efidisk.c:511: m = 0xfe6e8dc0, last block = 6efff, block size =
> > 200, io align = 0
> > disk/efi/efidisk.c:531: opening hd0 succeeded
> > kern/fs.c:56: Detecting ext2...
> > kern/fs.c:78: ext2 detection failed.
> > kern/fs.c:56: Detecting fat...
> > kern/fs.c:78: fat detection failed.
> > kern/fs.c:56: Detecting hfsplus...
> > kern/fs.c:78: hfsplus detection failed.
> > kern/fs.c:56: Detecting ntfs...
> > kern/fs.c:78: ntfs detection failed.
> > kern/disk.c:295: Closing `hd0'.
> > disk/efi/efidisk.c:540: closing hd0
> > kern/disk.c:196: Opening `hd0'...
> > disk/efi/efidisk.c:482: opening hd0
> > disk/efi/efidisk.c:511: m = 0xfe6e8dc0, last block = 6efff, block size =
> > 200, io align = 0
> > disk/efi/efidisk.c:531: opening hd0 succeeded
> > partmap/gpt.c:93: Read a valid GPT header
> > partmap/gpt.c:115: GPT entry 0: start=2048, length=40959
> > partmap/msdos.c:184: partition 0: flag 0x0, type 0x0, start 0x0, len 0x0
> > partmap/msdos.c:184: partition 1: flag 0x0, type 0x0, start 0x0, len 0x0
> > partmap/msdos.c:184: partition 2: flag 0x0, type 0x0, start 0x0, len 0x0
> > partmap/msdos.c:184: partition 3: flag 0x0, type 0x0, start 0x0, len 0x0
> > partmap/gpt.c:115: GPT entry 1: start=43008, length=409599
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xa800 from hd0
> > kern/disk.c:295: Closing `hd0'.
> > disk/efi/efidisk.c:540: closing hd0
> > kern/disk.c:196: Opening `hd0,gpt2'...
> > disk/efi/efidisk.c:482: opening hd0
> > disk/efi/efidisk.c:511: m = 0xfe6e8dc0, last block = 6efff, block size =
> > 200, io align = 0
> > disk/efi/efidisk.c:531: opening hd0 succeeded
> > partmap/gpt.c:93: Read a valid GPT header
> > partmap/gpt.c:115: GPT entry 0: start=2048, length=40959
> > partmap/gpt.c:115: GPT entry 1: start=43008, length=409599
> > kern/fs.c:56: Detecting ext2...
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xaa00 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xac00 from hd0
> > kern/disk.c:295: Closing `hd0'.
> > disk/efi/efidisk.c:540: closing hd0
> > script/script.c:65: free 0x81fff49d00
> > script/script.c:65: free 0x81fff49d40
> > ...
> >
> > script/script.c:65: free 0x81fff49de0
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff49cc0
> > script/script.c:50: malloc 0x81fff49c80
> > script/lexer.c:336: token 0 text []
> > script/script.c:50: malloc 0x81fff49de0
> > script/script.c:50: malloc 0x81fff49da0
> > script/script.c:65: free 0x81fff49da0
> > script/script.c:65: free 0x81fff49de0
> > script/script.c:65: free 0x81fff49c80
> > script/script.c:65: free 0x81fff49cc0
> > script/lexer.c:336: token 288 text [menuentry]
> > script/script.c:50: malloc 0x81fff49cc0
> > script/script.c:50: malloc 0x81fff49c80
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49c20
> > script/lexer.c:336: token 289 text []
> > script/script.c:50: malloc 0x81fff49a40
> > script/script.c:50: malloc 0x81fff49a00
> > script/lexer.c:336: token 289 text [SGI-575 BusyBox]
> > script/script.c:50: malloc 0x81fff499a0
> > script/script.c:50: malloc 0x81fff49960
> > script/lexer.c:336: token 289 text []
> > script/script.c:50: malloc 0x81fff49900
> > script/script.c:50: malloc 0x81fff498c0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49860
> > script/lexer.c:336: token 266 text [{]
> > script/script.c:50: malloc 0x81fff49800
> > script/script.c:50: malloc 0x81fff497c0
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff49640
> > script/script.c:50: malloc 0x81fff49600
> > script/lexer.c:336: token 288 text [linux]
> > script/script.c:50: malloc 0x81fff494e0
> > script/script.c:50: malloc 0x81fff494a0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49440
> > script/lexer.c:336: token 289 text [/Image]
> > script/script.c:50: malloc 0x81fff49320
> > script/script.c:50: malloc 0x81fff492e0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49280
> > script/lexer.c:336: token 289 text [acpi=force]
> > script/script.c:50: malloc 0x81fff49220
> > script/script.c:50: malloc 0x81fff491e0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49180
> > script/lexer.c:336: token 289 text [console=ttyAMA0,115200]
> > script/script.c:50: malloc 0x81fff49120
> > script/script.c:50: malloc 0x81fff490c0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49060
> > script/lexer.c:336: token 289 text [ip=dhcp]
> > script/script.c:50: malloc 0x81fff49000
> > script/script.c:50: malloc 0x81fff48fc0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff48f60
> > script/lexer.c:336: token 289 text
> > [root=PARTUUID=9c53a91b-e182-4ff1-aeac-6ee2c432ae94]
> > script/script.c:50: malloc 0x81fff48da0
> > script/script.c:50: malloc 0x81fff48d20
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff48cc0
> > script/lexer.c:336: token 288 text [rootwait]
> > script/script.c:50: malloc 0x81fff48c60
> > script/script.c:50: malloc 0x81fff48c20
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff48bc0
> > script/lexer.c:336: token 288 text [verbose]
> > script/script.c:50: malloc 0x81fff48b60
> > script/script.c:50: malloc 0x81fff48b20
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff48ac0
> > script/lexer.c:336: token 288 text [debug]
> > script/script.c:50: malloc 0x81fff48a60
> > script/script.c:50: malloc 0x81fff48a20
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff489c0
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff48960
> > script/script.c:50: malloc 0x81fff48920
> > script/script.c:198: cmdline
> > script/script.c:50: malloc 0x81fff488c0
> > script/script.c:294: append command
> > script/script.c:50: malloc 0x81fff48880
> > script/lexer.c:336: token 288 text [initrd]
> > script/script.c:50: malloc 0x81fff48720
> > script/script.c:50: malloc 0x81fff486e0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff48680
> > script/lexer.c:336: token 289 text [/ramdisk-busybox.img]
> > script/script.c:50: malloc 0x81fff48620
> > script/script.c:50: malloc 0x81fff485c0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff48560
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff48500
> > script/script.c:50: malloc 0x81fff484c0
> > script/script.c:198: cmdline
> > script/script.c:50: malloc 0x81fff48460
> > script/script.c:294: append command
> > script/lexer.c:336: token 267 text [}]
> > script/script.c:50: malloc 0x81fff48300
> > script/script.c:50: malloc 0x81fff482c0
> > script/script.c:50: malloc 0x81fff481e0
> > script/script.c:50: malloc 0x81fff49760
> > script/script.c:50: malloc 0x81fff48100
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff48040
> > script/script.c:198: cmdline
> > script/script.c:50: malloc 0x81fff47fe0
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff47f80
> > script/script.c:50: malloc 0x81fff47f40
> > script/lexer.c:336: token 0 text []
> > script/script.c:50: malloc 0x81fff48400
> > script/script.c:50: malloc 0x81fff483c0
> > script/script.c:294: append command
> > script/script.c:50: malloc 0x81fff47f00
> > kern/verifiers.c:212: string: menuentry SGI-575 BusyBox {
> >         linux /Image acpi=force console=ttyAMA0,115200 ip=dhcp
> > root=PARTUUID=9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbose debug
> >         initrd /ramdisk-busybox.img
> > }, type: 2
> > script/script.c:65: free 0x81fff47f00
> > script/script.c:65: free 0x81fff483c0
> > script/script.c:65: free 0x81fff48400
> > script/script.c:65: free 0x81fff47f40
> > ...
> >
> > script/script.c:65: free 0x81fff49440
> > script/script.c:65: free 0x81fff494a0
> > script/script.c:65: free 0x81fff494e0
> > script/script.c:65: free 0x81fff49600
> > script/script.c:65: free 0x81fff49640
> > kern/disk.c:295: Closing `hd0'.
> > disk/efi/efidisk.c:540: closing hd0
> > [0m[30m[40m[2J[01;01H[0m[37m[40m[02;30HGNU GRUB  version 2.11
> >
> > [01C/----------------------------------------------------------------------------\[05;02H|[76C|[06;02H|[76C|[07;02H|[76C|[08;02H|[76C|[09;02H|[76C|[10;02H|[76C|[11;02H|[76C|[12;02H|[76C|[13;02H|[76C|[14;02H|[76C|[15;02H|[76C|[16;02H|[76C|[17;02H|[76C|[18;02H\----------------------------------------------------------------------------/[19;02H[20;02H
> >    Use the ^ and v keys to select which entry is highlighted.
> >       Press enter to boot the selected OS, `e' to edit the commands
> >       before booting or `c' for a command-line.
> >  [05;80H
> > [0m[30m[47m[05;03H*SGI-575 BusyBox
> >                     [0m[37m[40m[01D[06;03H
> >                                           [01D[07;03H
> >                                                       [01D[08;03H
> >
> > [01D[09;03H
> >             [01D[10;03H
> >                         [01D[11;03H
> >                                     [01D[12;03H
> >                                                 [01D[13;03H
> >                                                             [01D[14;03H
> >
> > [01D[15;03H
> >             [01D[16;03H
> >                         [01D[17;03H
> >                                     [01D[02C
> > [05;78H[23;01H   The highlighted entry will be executed automatically in
> > 1s.                 [05;78H[23;01H   The highlighted entry will be executed
> > automatically in 0s.                 [05;78H[0m[30m[40m[2J[01;01H[0m[37m[40m
> >   Booting `SGI-575 BusyBox'
> >
> > script/lexer.c:336: token 288 text [setparams]
> > script/script.c:50: malloc 0x81fff4a6a0
> > script/script.c:50: malloc 0x81fff4a660
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff4a600
> > script/lexer.c:336: token 289 text []
> > script/script.c:50: malloc 0x81fff4a420
> > script/script.c:50: malloc 0x81fff4a3e0
> > script/lexer.c:336: token 289 text [SGI-575 BusyBox]
> > script/script.c:50: malloc 0x81fff4a380
> > script/script.c:50: malloc 0x81fff4a340
> > script/lexer.c:336: token 289 text []
> > script/script.c:50: malloc 0x81fff4a2e0
> > script/script.c:50: malloc 0x81fff4a2a0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff4a240
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff4a1e0
> > script/script.c:50: malloc 0x81fff4a1a0
> > script/script.c:198: cmdline
> > script/script.c:50: malloc 0x81fff4a140
> > script/lexer.c:336: token 0 text []
> > script/script.c:50: malloc 0x81fff4a7c0
> > script/script.c:50: malloc 0x81fff4a780
> > script/script.c:294: append command
> > script/script.c:50: malloc 0x81fff4a740
> > kern/verifiers.c:212: string: setparams SGI-575 BusyBox, type: 2
> > script/script.c:65: free 0x81fff4a740
> > script/script.c:65: free 0x81fff4a780
> > ...
> >
> > script/script.c:65: free 0x81fff4a660
> > script/script.c:65: free 0x81fff4a6a0
> > script/lexer.c:336: token 288 text [linux]
> > script/script.c:50: malloc 0x81fff4a7c0
> > script/script.c:50: malloc 0x81fff4a5c0
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff4a560
> > script/lexer.c:336: token 289 text [/Image]
> > script/script.c:50: malloc 0x81fff4a380
> > script/script.c:50: malloc 0x81fff4a340
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff4a2e0
> > script/lexer.c:336: token 289 text [acpi=force]
> > script/script.c:50: malloc 0x81fff4a280
> > script/script.c:50: malloc 0x81fff4a240
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff4a1e0
> > script/lexer.c:336: token 289 text [console=ttyAMA0,115200]
> > script/script.c:50: malloc 0x81fff4a180
> > script/script.c:50: malloc 0x81fff4a120
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff4a0c0
> > script/lexer.c:336: token 289 text [ip=dhcp]
> > script/script.c:50: malloc 0x81fff4a060
> > script/script.c:50: malloc 0x81fff4a020
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49fc0
> > script/lexer.c:336: token 289 text
> > [root=PARTUUID=9c53a91b-e182-4ff1-aeac-6ee2c432ae94]
> > script/script.c:50: malloc 0x81fff49d00
> > script/script.c:50: malloc 0x81fff49c80
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49c20
> > script/lexer.c:336: token 288 text [rootwait]
> > script/script.c:50: malloc 0x81fff49bc0
> > script/script.c:50: malloc 0x81fff49b80
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49b20
> > script/lexer.c:336: token 288 text [verbose]
> > script/script.c:50: malloc 0x81fff49ac0
> > script/script.c:50: malloc 0x81fff49a80
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49a20
> > script/lexer.c:336: token 288 text [debug]
> > script/script.c:50: malloc 0x81fff499c0
> > script/script.c:50: malloc 0x81fff49980
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff49920
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff498c0
> > script/script.c:50: malloc 0x81fff49880
> > script/script.c:198: cmdline
> > script/script.c:50: malloc 0x81fff49820
> > script/lexer.c:336: token 0 text []
> > script/script.c:50: malloc 0x81fff4a760
> > script/script.c:50: malloc 0x81fff4a720
> > script/script.c:294: append command
> > script/script.c:50: malloc 0x81fff4a6e0
> > kern/verifiers.c:212: string: linux /Image acpi=force
> > console=ttyAMA0,115200 ip=dhcp
> > root=PARTUUID=9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbose debug,
> > type: 2
> > kern/disk.c:196: Opening `hd0,gpt2'...
> > disk/efi/efidisk.c:482: opening hd0
> > disk/efi/efidisk.c:511: m = 0xfe6e8dc0, last block = 6efff, block size =
> > 200, io align = 0
> > disk/efi/efidisk.c:531: opening hd0 succeeded
> > partmap/gpt.c:93: Read a valid GPT header
> > partmap/gpt.c:115: GPT entry 0: start=2048, length=40959
> > partmap/gpt.c:115: GPT entry 1: start=43008, length=409599
> > kern/fs.c:56: Detecting ext2...
> > kern/verifiers.c:88: file: /Image type: 3
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc40 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc80 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xccc0 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd00 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcd40 from hd0
> > ...
> >
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1db80 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dbc0 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc00 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc40 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dc80 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dcc0 from hd0
> > disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0x1dd00 from hd0
> > kern/disk.c:295: Closing `hd0'.
> > disk/efi/efidisk.c:540: closing hd0
> > error: shim_lock protocol not found.
> > script/script.c:65: free 0x81fff4a6e0
> > script/script.c:65: free 0x81fff4a720
> > script/script.c:65: free 0x81fff4a760
> > script/script.c:65: free 0x81fff49820
> > ...
> >
> > script/script.c:65: free 0x81fff4a560
> > script/script.c:65: free 0x81fff4a5c0
> > script/script.c:65: free 0x81fff4a7c0
> > script/lexer.c:336: token 288 text [initrd]
> > script/script.c:50: malloc 0x81fff4a660
> > script/script.c:50: malloc 0x81fff4a620
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff4a5c0
> > script/lexer.c:336: token 289 text [/ramdisk-busybox.img]
> > script/script.c:50: malloc 0x81fff4a3e0
> > script/script.c:50: malloc 0x81fff4a380
> > script/script.c:163: arglist
> > script/script.c:50: malloc 0x81fff4a320
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff4a2c0
> > script/script.c:50: malloc 0x81fff4a280
> > script/script.c:198: cmdline
> > script/script.c:50: malloc 0x81fff4a220
> > script/lexer.c:336: token 0 text []
> > script/script.c:50: malloc 0x81fff4a780
> > script/script.c:50: malloc 0x81fff4a740
> > script/script.c:294: append command
> > script/script.c:50: malloc 0x81fff4a700
> > kern/verifiers.c:212: string: initrd /ramdisk-busybox.img, type: 2
> > error: you need to load the kernel first.
> > script/script.c:65: free 0x81fff4a700
> > script/script.c:65: free 0x81fff4a740
> > script/script.c:65: free 0x81fff4a780
> > ...
> >
> > script/script.c:65: free 0x81fff4a660
> > script/lexer.c:336: token 259 text []
> > script/script.c:50: malloc 0x81fff4a6a0
> > script/script.c:50: malloc 0x81fff4a660
> > script/lexer.c:336: token 0 text []
> > script/script.c:50: malloc 0x81fff4a7c0
> > script/script.c:50: malloc 0x81fff4a780
> > script/script.c:65: free 0x81fff4a780
> > script/script.c:65: free 0x81fff4a7c0
> > script/script.c:65: free 0x81fff4a660
> > script/script.c:65: free 0x81fff4a6a0
> >
> > Press any key to continue...
> >
> > >Daniel
> >
> > Thanks,
> > Sayanta
> >

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


