Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUWsx-0003Fn-NB
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2021 11:47:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37664)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lUWsv-0003D9-PD
 for grub-devel@gnu.org; Thu, 08 Apr 2021 11:47:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35977)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lUWst-0008Hn-84
 for grub-devel@gnu.org; Thu, 08 Apr 2021 11:47:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58816 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2095877AbhDHPru (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Apr 2021 17:47:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Apr 2021 17:47:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH for 2.06] video/fbfill: use unsigned integers for
 width/height
Message-ID: <20210408154746.a6pf4prhw6oawsqz@tomti.i.net-space.pl>
References: <20210401152204.944340-1-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210401152204.944340-1-dja@axtens.net>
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
X-List-Received-Date: Thu, 08 Apr 2021 15:47:58 -0000

On Fri, Apr 02, 2021 at 02:22:04AM +1100, Daniel Axtens wrote:
> Since commit 7ce3259f67ac ("video/fb/fbfill: Fix potential integer
> overflow"), clang builds of grub-emu have failed with messages like:
>
> /usr/bin/ld: libgrubmods.a(libgrubmods_a-fbfill.o): in function `grub_video_fbfill_direct24':
> fbfill.c:(.text+0x28e): undefined reference to `__muloti4'
>
> This appears to be due to a weird quirk in how clang compiles
>
>   grub_mul (dst->mode_info->bytes_per_pixel, width, &rowskip)
>
> which is grub_mul (unsigned int, int, &grub_size_t).
>
> It looks like clang somewhere promotes everything to 128-bit maths
> before ultimately reducing down to 64 bit for grub_size_t. I think

Excerpt from [1]: These built-in functions promote the first two
operands into infinite precision signed type and perform addition on
those promoted operands. The result is then cast to the type the third
pointer argument points to and stored there.

Of course s/addition/multiplication/...

> this is because width is signed, and indeed converting width to an
> unsigned int makes the problem go away.
>
> This conversion also makes more sense generally:
>  - the caller of all the fbfill_directN functions is
>    grub_video_fb_fill_dispatch and it takes width and height as
>    unsigned ints already,
>  - it doesn't make sense to fill a negative width or height.
>
> Convert the width and height arguments and associated loop counters
> to unsigned ints.
>
> Fixes: 7ce3259f67ac ("video/fb/fbfill: Fix potential integer overflow")
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

[1] https://gcc.gnu.org/onlinedocs/gcc/Integer-Overflow-Builtins.html

