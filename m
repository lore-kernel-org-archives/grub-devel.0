Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKQp6-0003vP-4p
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 14:13:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33774)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKQp3-0003pJ-1h
 for grub-devel@gnu.org; Fri, 03 Apr 2020 14:13:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKQow-0000Gf-IG
 for grub-devel@gnu.org; Fri, 03 Apr 2020 14:13:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50055)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKQou-000065-D8
 for grub-devel@gnu.org; Fri, 03 Apr 2020 14:13:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46100 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944759AbgDCSNV (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 20:13:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 20:13:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>
Subject: Re: [PATCH 05/10] efi/console: Implement getkeystatus() support
Message-ID: <20200403181317.bvbnvrexrb3sulqk@tomti.i.net-space.pl>
References: <20200313191405.827005-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200313191405.827005-1-javierm@redhat.com>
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
X-List-Received-Date: Fri, 03 Apr 2020 18:13:42 -0000

On Fri, Mar 13, 2020 at 08:14:05PM +0100, Javier Martinez Canillas wrote:
> From: Hans de Goede <hdegoede@redhat.com>
>
> Implement getkeystatus() support.

This commit misses explanation why this patch is needed.

> Note that if a non-modifier key gets pressed and repeated calls to
> getkeystatus() are made then it will return the modifier status at the
> time of the non-modifier key, until that key-press gets consumed by a
> getkey() call.
>
> This is a side-effect of how the EFI simple-text-input protocol works
> and cannot be avoided.
>
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> ---
>
>  grub-core/term/efi/console.c | 34 ++++++++++++++++++++++++++++++++++
>  1 file changed, 34 insertions(+)
>
> diff --git a/grub-core/term/efi/console.c b/grub-core/term/efi/console.c
> index 11f85e84790..0e909c30ae1 100644
> --- a/grub-core/term/efi/console.c
> +++ b/grub-core/term/efi/console.c
> @@ -293,6 +293,39 @@ grub_console_getkey_ex(struct grub_term_input *term)
>    return key;
>  }
>
> +static int
> +grub_console_getkeystatus(struct grub_term_input *term)

Missing space after function name...

Otherise you can add Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

