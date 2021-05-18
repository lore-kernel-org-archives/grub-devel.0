Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lj0gU-00079U-Kr
	for mharc-grub-devel@gnu.org; Tue, 18 May 2021 10:26:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48634)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lj0gT-00078x-1q
 for grub-devel@gnu.org; Tue, 18 May 2021 10:26:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:44767)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lj0gG-0000g2-Nw; Tue, 18 May 2021 10:26:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51848 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2103660AbhERO0j (ORCPT <rfc822;grub-devel@gnu.org> + 1 other);
 Tue, 18 May 2021 16:26:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 18 May 2021 16:26:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: "Jan (janneke) Nieuwenhuizen" <janneke@gnu.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2] grub-core: Build fixes for i386
Message-ID: <20210518142637.oddkxfvmjkmlqrmq@tomti.i.net-space.pl>
References: <20210518104733.23391-1-janneke@gnu.org>
 <0192eab1-1035-694b-0656-8d59b4352dd5@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0192eab1-1035-694b-0656-8d59b4352dd5@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Tue, 18 May 2021 14:26:57 -0000

Hey Adrian,

On Tue, May 18, 2021 at 12:58:07PM +0200, John Paul Adrian Glaubitz wrote:
> Hello Jan!
>
> On 5/18/21 12:47 PM, Jan (janneke) Nieuwenhuizen wrote:
> > or install an x86 cross-build environment on x86-linux (32bit!) and
> > configure to cross build and make, e.g., do something like
>
> Are we talking about a toolchain which exclusively supports 32-bit builds
> only? If yes, wouldn't it make sense to exclude the whole file relocator64.S?
>
> I think hacking the opcodes into the assembly sources directly to allow assembling
> the assembly source file with a pure 32-bit assembler seems like a crude workaround
> that I wouldn't use in an upstream source tree.
>
> It seems the issue is more that you are trying to build 64-bit code with a toolchain
> which exclusively supports 32-bit code which I'm not sure is something that can be
> officially supported.

When I was looking at the issue first time I thought in the same way.
Though after some thinking I realized that it is perfectly valid to
start 64-bit kernel from 32-bit bootloader which was build in 32-bit
environment. So, I think it makes sense to take that patch, which is not
very complicated and does not introduce anything which did not exist
earlier in the relocator64.S, even a such scenario is not very common
today.

Daniel

