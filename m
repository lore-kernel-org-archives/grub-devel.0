Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lmHEm-0002qM-8S
	for mharc-grub-devel@gnu.org; Thu, 27 May 2021 10:43:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39386)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lmHEj-0002mY-Po
 for grub-devel@gnu.org; Thu, 27 May 2021 10:43:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56393)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lmHEg-0007YV-Tc; Thu, 27 May 2021 10:43:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38294 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1805001AbhE0Onn (ORCPT <rfc822;grub-devel@gnu.org> + 1 other);
 Thu, 27 May 2021 16:43:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 27 May 2021 16:43:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "Jan (janneke) Nieuwenhuizen" <janneke@gnu.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] grub-core: Build fixes for i386
Message-ID: <20210527144340.zgl2uewfjewypslo@tomti.i.net-space.pl>
References: <20210526181824.24221-1-janneke@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210526181824.24221-1-janneke@gnu.org>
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
X-List-Received-Date: Thu, 27 May 2021 14:43:50 -0000

On Wed, May 26, 2021 at 08:18:24PM +0200, Jan (janneke) Nieuwenhuizen wrote:
> This fixes cross-compiling to x86 (e.g., the Hurd) from x86-linux of
>
>     grub-core/lib/i386/relocator64.S
>
> This file has six sections that only build with a 64-bit assembler,
> yet only the first two sections had support for a 32-bit assembler;
> this patch completes this for the remaining sections.
>
> To reproduce, update the GRUB source description in your local Guix
> archive and run
>
>    ./pre-inst-env guix build --system=i686-linux --target=i586-pc-gnu grub
>
> or install an x86 cross-build environment on x86-linux (32-bit!) and
> configure to cross build and make, e.g., do something like
>
>     ./configure \
>        CC_FOR_BUILD=gcc \
>        --build=i686-unknown-linux-gnu \
>        --host=i586-pc-gnu
>     make
>
> Signed-off-by: Jan (janneke) Nieuwenhuizen <janneke@gnu.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> except these "empty"
line changes. Though I will fix them before committing...

Thank you for fixing this issue...

Daniel

