Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZHvn-0000fy-Lq
	for mharc-grub-devel@gnu.org; Mon, 06 Mar 2023 15:59:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pZHvm-0000fo-6Q
 for grub-devel@gnu.org; Mon, 06 Mar 2023 15:59:38 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pZHvk-0002bo-GI
 for grub-devel@gnu.org; Mon, 06 Mar 2023 15:59:37 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36262 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2174540AbjCFU70 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 6 Mar 2023 21:59:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 6 Mar 2023 21:59:23 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Atish Patra <atishp@atishpatra.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, glin@suse.com,
 mchang@suse.com
Subject: Re: strange grub error on ARM64
Message-ID: <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
References: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 06 Mar 2023 20:59:38 -0000

Adding Gary and Michael...

Gary, Michael, could you help with this? Or at least forward this email
to folks who may help...

Daniel

On Mon, Mar 06, 2023 at 10:56:52AM -0800, Atish Patra wrote:
> Hi,
> I am working on a cross-architecture cleanup series that removes the
> arch specific headers from RISC-V, ARM, ARM64 and unifies the linux
> loader on ARM64 & Linux.
>
> The v7 version can be found here.
> https://lists.gnu.org/archive/html/grub-devel/2023-02/msg00046.html
>
> It had a few bugs which are fixed and can be found here.
>
> Here are the patches
> https://github.com/atishp04/grub/commits/riscv_uefi_v8
>
> Anybody with ARM64 and/or test setup: Can you please do a quick test
> to see if you see similar or any other failure ?
>
> I noticed a very strange error during ARM64 testing. I have probably
> done something stupid during the grub build
> as I can reproduce this with upstream grub as well.
>
> I was trying to boot an OpenSuse image in qemu virt machine for ARM64 as per
> the instructions[1]. The stock grub image works fine however my custom
> build fails to boot
> and drops to the grub command line. It seems the grub detects the disk
> but doesn't read the root partition correctly on my cross-compiled image.
> It has one additional directory ("@") which I don't see when I mount
> the disk. it doesn't list any files as well.
> ============= Cross compiled grub image =====================
> grub> ls -l (hd0,gpt3)/
> DIR          20230302080325 @/
>
> grub> ls -l (hd0,gpt3)/@/
> DIR          20230302080326 boot/
> DIR         srv/
> DIR          20230302080326 usr/
> DIR         opt/
> DIR          20230302080326 home/
> DIR         var/
> DIR         tmp/
> DIR         root/
>
> grub> ls -l (hd0,gpt3)/@/boot/
> DIR          20230302080326 grub2/
>
> grub>
> ============= Stock grub image from the OpenSuse image=====================
> grub> ls (hd0,gpt3)/
> dev/ run/ boot/ config.partids lib sbin srv/ usr/ opt/ config.bootoptions lib64
> .snapshots/ bin home/ etc/ var/ tmp/ sys/ mnt/ proc/ root/
>
> The same build steps works fine for RISC-V for OpenSuse image though.
> However, I couldn't figure out what it was. Any help is appreciated.
>
> [1] https://en.opensuse.org/openSUSE:AArch64
>
> --
> Regards,
> Atish

