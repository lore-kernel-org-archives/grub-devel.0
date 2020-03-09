Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBGIB-0003Et-TF
	for mharc-grub-devel@gnu.org; Mon, 09 Mar 2020 07:09:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45442)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jBGI7-0003Ef-Lx
 for grub-devel@gnu.org; Mon, 09 Mar 2020 07:09:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jBGI6-0000fG-L6
 for grub-devel@gnu.org; Mon, 09 Mar 2020 07:09:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54482)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jBGI6-0000d5-A6
 for grub-devel@gnu.org; Mon, 09 Mar 2020 07:09:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35720 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1945533AbgCILJj (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 9 Mar 2020 12:09:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 9 Mar 2020 12:09:36 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Olaf Hering <olaf@aepfle.de>,
 Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH 1/2] build: Fix option to explicitly disable memory
 debugging
Message-ID: <20200309110936.ywgoglmvg2y7lmiq@tomti.i.net-space.pl>
References: <cover.1583584285.git.ps@pks.im>
 <ac2ba1a933732086633927f7423002c928d7adff.1583584285.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ac2ba1a933732086633927f7423002c928d7adff.1583584285.git.ps@pks.im>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 09 Mar 2020 11:09:50 -0000

On Sat, Mar 07, 2020 at 05:29:08PM +0100, Patrick Steinhardt wrote:
> The memory management system supports a debug mode that can be enabled
> at build time by passing "--enable-mm-debug" to the configure script.
> Passing the option will cause us define MM_DEBUG as expected, but in
> fact the reverse option "--disable-mm-deubg" will do the exact same
> thing and also set up the define. This currently causes the build of
> "lib/gnulib/base64.c" to fail as it tries to use `grub_debug_malloc()`
> and `grub_debug_free()` even though both symbols aren't defined.
>
> Seemingly, `AC_ARG_ENABLE()` will always execute the third argument if
> either the positive or negative option was passed. Let's thus fix the
> issue by moving the call to`AC_DEFINE()` into an explicit `if test
> $xenable_mm_debug` block, similar to how other defines work.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

