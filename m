Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o94f9-0006jm-Vb
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2022 09:01:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47202)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o94eq-0006gE-L9
 for grub-devel@gnu.org; Wed, 06 Jul 2022 09:01:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34315)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o94eo-00044s-Op
 for grub-devel@gnu.org; Wed, 06 Jul 2022 09:01:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40152 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2112489AbiGFM7s (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Jul 2022 14:59:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Jul 2022 14:59:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: eugene@bright.gdn
Cc: phcoder@gmail.com, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkimage ignores compression option
Message-ID: <20220706125946.qyxhdgw2ug4ld2nf@tomti.i.net-space.pl>
References: <6ca8ea13-4fd7-9887-1310-644464dda433@bright.gdn>
 <CAEaD8JO-fTgHPf+hhNQ+24Q5CKYrc8EvVPb=86cSE7ttY68z9g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JO-fTgHPf+hhNQ+24Q5CKYrc8EvVPb=86cSE7ttY68z9g@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 06 Jul 2022 13:01:37 -0000

On Wed, Jun 15, 2022 at 11:25:55AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Documentation states that it works only on some platforms. Currently only on
> MIPS. i386-pc always uses lzma
>
> Le mer. 15 juin 2022, 00:39, Eugene Bright via Grub-devel <grub-devel@gnu.org>
> a écrit :
>      Option --compression doesn't affect the core image size.
>      Does it work at all?
>
>      Running it without compression `none`
>       > # grub-mkimage -v -O i386-pc -p /boot btrfs -C none | wc -c
>       > grub-mkimage: info: the total module size is 0x1a380.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
>       > grub-mkimage: info: locating the section .text at 0x0.
>       > grub-mkimage: info: locating the section .rodata at 0x5d14.
>       > grub-mkimage: info: locating the section .data at 0x6f40.
>       > grub-mkimage: info: locating the section .module_license at
>      0x77c0.
>       > grub-mkimage: info: locating the section .bss at 0x77e0.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.
>       > grub-mkimage: info: kernel_img=0x7f5fb6bc1010, kernel_size=0x77cf.
>       > grub-mkimage: info: the core size is 0x10092.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/
>      lzma_decompress.img.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.
>       > grub-mkimage: info: writing 0x200 bytes.
>       > grub-mkimage: info: writing 0x10ba2 bytes.
>       > grub-mkimage: error: cannot sync `stdout': Invalid argument.
>       > 69026
>
>      Running it without compression `xz`
>       > # grub-mkimage -v -O i386-pc -p /boot btrfs -C xz | wc -c
>       > grub-mkimage: info: the total module size is 0x1a380.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
>       > grub-mkimage: info: locating the section .text at 0x0.
>       > grub-mkimage: info: locating the section .rodata at 0x5d14.
>       > grub-mkimage: info: locating the section .data at 0x6f40.
>       > grub-mkimage: info: locating the section .module_license at
>      0x77c0.
>       > grub-mkimage: info: locating the section .bss at 0x77e0.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.
>       > grub-mkimage: info: kernel_img=0x7f42a5b1d010, kernel_size=0x77cf.
>       > grub-mkimage: info: the core size is 0x10092.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/
>      lzma_decompress.img.
>       > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.
>       > grub-mkimage: info: writing 0x200 bytes.
>       > grub-mkimage: info: writing 0x10ba2 bytes.
>       > grub-mkimage: error: cannot sync `stdout': Invalid argument.
>       > 69026
>
>      Is it a problem or am I missing something?
>
>      Compression could alleviate `core.img is unusually large.  It
>      won't fit in the embedding area.` issue.
>
>      https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00057.html

I want to add we no longer support small MBR gaps. More you can find here [1].
However, if you use Btrfs then this patch should help [2].

Daniel

[1] https://www.gnu.org/software/grub/manual/grub/grub.html#BIOS-installation
[2] http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=b0f06a81c6f31b6fa20be67a96b6683bba8210c9

