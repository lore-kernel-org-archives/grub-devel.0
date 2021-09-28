Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVDAA-0001S1-IA
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2021 09:28:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46300)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mVDA9-0001MU-Am
 for grub-devel@gnu.org; Tue, 28 Sep 2021 09:28:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58253)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mVDA5-0000E6-Ip
 for grub-devel@gnu.org; Tue, 28 Sep 2021 09:28:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49994 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2115642AbhI1N2e (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Sep 2021 15:28:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Sep 2021 15:28:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] Fix build error in binutils 2.36
Message-ID: <20210928132829.ydv4qqpks6njjpn4@tomti.i.net-space.pl>
References: <20210928055047.27144-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210928055047.27144-1-mchang@suse.com>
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
X-List-Received-Date: Tue, 28 Sep 2021 13:28:49 -0000

On Tue, Sep 28, 2021 at 01:50:47PM +0800, Michael Chang via Grub-devel wrote:
> The following procedure to build xen/pvgrub is broken.
>
>   git clone https://git.savannah.gnu.org/git/grub.git
>   cd grub
>   ./bootstrap
>   mkdir build-xen
>   cd build-xen
>   ../configure --with-platform=xen
>   make
>
> It fails with the message:
>
>   /usr/lib64/gcc/x86_64-suse-linux/10/../../../../x86_64-suse-linux/bin/ld:
>   section .note.gnu.property VMA [0000000000400158,0000000000400187]
>   overlaps section .bss VMA [000000000000f000,000000000041e1af]
>
> The most significant factor is that new assembler (gnu as) generates the
> .note.gnu.property section as default. This note section overlaps with
> .bss because it doesn't reposition with -Wl,-Ttext,0 with which the base
> address of .text section is set, rather the address of
> .note.gnu.property is calculated for some reason from 0x400000 where the
> elf executable defaults to start.
>
> Using -Ttext-segment doesn't help either, though it is said to set the
> address of the first byte of the text segment according to "man ld".
> What it actually does is to override the default 0x400000, aka the image
> base address, to something else. The entire process can be observed in
> the default linker script used by gcc [1]. Therefore we can't expect it
> to achieve the same thing as -Ttext given that the first segment where
> .text resides is offset by SIZEOF_HEADERS plus some sections may be
> preceding it within the first segment. The end result is .text always
> has to start with non-zero address with -Wl,-Ttext-segment,0 if using
> default linker script.
>
> It is also worth mentioning that binutils upstream apparently doesn't
> seem to consider this as a bug [2] and proposed to use
> -Wl,-Ttext-segment,0 which's not fruitful as what has been tested by
> gentoo [3].
>
> As long as grub didn't use ISA information encoded in
> .note.gnu.property, we can safely drop it via -Wa,-mx86-used-note=no
> assembler option to fix the linker error above.
>
> This is considered a better approach than using custom linker script to
> drop the .note.gnu.property section because object file manipulation can
> also be hampered one way or the other in that linker script may not be
> helpful. See also this commit removing the section in the process of
> objcopy.
>
>   6643507ce build: Fix GRUB i386-pc build with Ubuntu gcc
>
> [1] In /usr/lib64/ldscripts/elf_x86_64.x or use 'gcc -Wl,--verbose ...'
> PROVIDE (__executable_start = SEGMENT_START("text-segment", 0x400000));
> . = SEGMENT_START("text-segment", 0x400000) + SIZEOF_HEADERS;
>
> [2] Ref: https://sourceware.org/bugzilla/show_bug.cgi?id=27377
> [3] Ref: https://bugs.gentoo.org/787221
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

