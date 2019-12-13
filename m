Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifqui-0005pc-F2
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 14:47:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59880)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1ifque-0005nU-VW
 for grub-devel@gnu.org; Fri, 13 Dec 2019 14:47:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1ifquc-0006bs-TI
 for grub-devel@gnu.org; Fri, 13 Dec 2019 14:47:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:60579)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ifquc-0006R9-HT
 for grub-devel@gnu.org; Fri, 13 Dec 2019 14:47:42 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50286 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1935860AbfLMSkF (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 13 Dec 2019 19:40:05 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 13 Dec 2019 19:40:03 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	grub-devel@gnu.org
Subject: Re: [PATCH] docs: Export `superusers` to apply to submenus
Message-ID: <20191213184003.qp2mgp63zoob77xz@tomti.i.net-space.pl>
References: <6c5ecc85-8ee9-ef92-8578-2a1bf5b7db30@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6c5ecc85-8ee9-ef92-8578-2a1bf5b7db30@molgen.mpg.de>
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
X-List-Received-Date: Fri, 13 Dec 2019 19:47:46 -0000

On Tue, Dec 10, 2019 at 01:04:05PM +0100, Paul Menzel wrote:
> Date: Tue, 10 Dec 2019 12:52:22 +0100
> Subject: [PATCH] docs: Export `superusers` to apply to submenus
>
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>  docs/grub.texi | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index c25ab7a5f..615c32d99 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -5715,9 +5715,10 @@ variable must be set to a list of usernames, separated by any of spaces,
>  commas, semicolons, pipes, or ampersands.  Superusers are permitted to use
>  the GRUB command line, edit menu entries, and execute any menu entry.  If
>  @samp{superusers} is set, then use of the command line and editing of menu
> -entries are automatically restricted to superusers. Setting @samp{superusers}
> -to empty string effectively disables both access to CLI and editing of menu
> -entries.
> +entries are automatically restricted to superusers. Note, the environment
> +variable needs to be exported to also affect the section defined by the
> +@samp{submenu} command (@pxref{submenu}). Setting @samp{superusers} to empty
> +string effectively disables both access to CLI and editing of menu entries.

I would add that note at the end of the paragraph. If you want you can
repost the patch. If not I will fix it before committing. Otherwise
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

