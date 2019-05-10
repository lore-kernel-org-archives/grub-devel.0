Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP3tX-0001IV-36
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 07:40:55 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40604)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3tT-0001FS-NT
	for grub-devel@gnu.org; Fri, 10 May 2019 07:40:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3tQ-0007l3-LD
	for grub-devel@gnu.org; Fri, 10 May 2019 07:40:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38916)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hP3tP-0007Xr-Iy
	for grub-devel@gnu.org; Fri, 10 May 2019 07:40:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34116 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1906288AbfEJLkl (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 10 May 2019 13:40:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 10 May 2019 13:40:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vincent Legoll <vincent.legoll@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix error message about the wrong command having failed:
	mformat instead of mcopy
Message-ID: <20190510114039.bkw6dfbbooqr6rg7@tomti.i.net-space.pl>
References: <20190427232149.29609-1-vincent.legoll@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190427232149.29609-1-vincent.legoll@gmail.com>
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
X-List-Received-Date: Fri, 10 May 2019 11:40:52 -0000

On Sun, Apr 28, 2019 at 01:21:49AM +0200, Vincent Legoll wrote:
> ---
>  util/grub-mkrescue.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/util/grub-mkrescue.c b/util/grub-mkrescue.c
> index 21e5ce4e4..ce2cbc4f1 100644
> --- a/util/grub-mkrescue.c
> +++ b/util/grub-mkrescue.c
> @@ -815,7 +815,7 @@ main (int argc, char *argv[])
>  	grub_util_error ("`%s` invocation failed\n", "mformat");
>        rv = grub_util_exec ((const char * []) { "mcopy", "-s", "-i", efiimgfat, efidir_efi, "::/", NULL });
>        if (rv != 0)
> -	grub_util_error ("`%s` invocation failed\n", "mformat");
> +	grub_util_error ("`%s` invocation failed\n", "mcopy");
>        xorriso_push ("--efi-boot");
>        xorriso_push ("efi.img");
>        xorriso_push ("-efi-boot-part");

May I add your SOB? If yes then Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

