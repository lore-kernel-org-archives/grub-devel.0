Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h997B-0001Wz-BO
	for mharc-grub-devel@gnu.org; Wed, 27 Mar 2019 10:01:15 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58599)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h9974-0001Ro-SP
	for grub-devel@gnu.org; Wed, 27 Mar 2019 10:01:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h9973-0003h3-NS
	for grub-devel@gnu.org; Wed, 27 Mar 2019 10:01:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60767)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h9973-0003ei-7p
	for grub-devel@gnu.org; Wed, 27 Mar 2019 10:01:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34186 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000202AbfC0OBC (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 27 Mar 2019 15:01:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 27 Mar 2019 15:00:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] A workaround for clang problem assembling startup_raw.S
Message-ID: <20190327140059.wxjmnnzp4p5lrapa@tomti.i.net-space.pl>
References: <CAEaD8JO7HzreZvTV31p+oJK-JTzss6e272OW5UMrzRF0TUbEeA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JO7HzreZvTV31p+oJK-JTzss6e272OW5UMrzRF0TUbEeA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Mar 2019 14:01:12 -0000

On Tue, Mar 26, 2019 at 03:11:50PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> >From 5f64575630d30cba24f3c57a865d8f4b094690b7 Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@google.com>
> Date: Tue, 26 Mar 2019 14:56:59 +0100
> Subject: [PATCH] A workaround for clang problem assembling startup_raw.S
>
> Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
> ---
>  grub-core/boot/i386/pc/startup_raw.S | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/grub-core/boot/i386/pc/startup_raw.S
> b/grub-core/boot/i386/pc/startup_raw.S
> index 8bce7985c..28974821e 100644
> --- a/grub-core/boot/i386/pc/startup_raw.S
> +++ b/grub-core/boot/i386/pc/startup_raw.S
> @@ -118,7 +118,16 @@ LOCAL (codestart):
>
>  #include "../../../kern/i386/realmode.S"
>
> +/*
> + *
> + * This is a workaround for clang adding a section containing only .addrsig
> + * Since clang itself is unable to assemble this pseudo-opcode, just replace
> + * it with .text

Is .addrsig an empty section? If it is then OK. If no then is there any
chance to force clang to drop it instead of merging it with .text section?

Daniel

