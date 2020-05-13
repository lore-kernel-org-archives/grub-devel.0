Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYuBT-0007Tu-CP
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 12:24:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46730)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYuBS-0007Sj-Fl
 for grub-devel@gnu.org; Wed, 13 May 2020 12:24:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39240)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYuBN-0008Ou-TN
 for grub-devel@gnu.org; Wed, 13 May 2020 12:24:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54850 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1950828AbgEMQYb (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 May 2020 18:24:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 May 2020 18:24:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [MULTIBOOT2 SPEC PATCH v3 3/4] multiboot2: Make example kernel
 build at least for i386
Message-ID: <20200513162428.o2fvck445yxiknwh@tomti.i.net-space.pl>
References: <20200508045049.397997-1-hun@n-dimensional.de>
 <20200508045049.397997-4-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200508045049.397997-4-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 11:53:35
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Wed, 13 May 2020 16:24:38 -0000

On Fri, May 08, 2020 at 06:50:48AM +0200, Hans Ulrich Niedermann wrote:
> The example kernel has assembly language boot code for both
> i386 and mips, but the mips assembly code used to be built
> unconditionally, even if the build is using non-mips build
> tools such as for x86_64 or i386.
>
> This makes the example kernel build at least for i386, both
> on i386 and on x86_64 hosts.
>
>   * renames the i386 boot code from boot.S to boot_i386.S
>     to go along with the mips boot code in boot_mips.S
>
>   * adds AC_CANONICAL_HOST to select the proper boot code:
>
>       * i386 if building on x86_64 (adds -m32) or on i[3456]86
>       * mips if building for mips*
>       * do not build the kernel if building for another system
>
>   * adds m4 quoting and uses AS_HELP_STRING use in configure.ac
>
>   * fixes the name of the constants used in boot_i386.S
>     to use the actual constant names from multiboot2.h
>
>   * documents both boot_i386.S and boot_mips.S in the
>     multiboot.texi page

May I ask you to split this patch into logical parts?

> Building the example kernel for mips still needs some work, as
> I have not managed to build for mips yet with either my
> mips64-linux-gnu cross-compilation toolchain on Fedora 32 or
> on my Debian 10.3 MIPS install running in qemu-system-mips.

This is not big deal. We can fix it later.

Daniel

