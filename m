Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjNke-0002hn-Mi
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 07:23:28 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42898)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjNkc-0002gF-MW
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:23:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjNka-0006rr-PQ
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:23:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:35742)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gjNkY-0006jk-Oh
	for grub-devel@gnu.org; Tue, 15 Jan 2019 07:23:24 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37334 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271432AbfAOMXS (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Jan 2019 13:23:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 15 Jan 2019 13:23:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Jon Masters <jcm@redhat.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
Subject: Re: [PATCH v3 1/4] mkimage: Simplify header size logic
Message-ID: <20190115122315.cmvwlr3qq2w5cvfl@tomti.i.net-space.pl>
References: <20190114152718.60629-1-agraf@suse.de>
	<20190114152718.60629-2-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190114152718.60629-2-agraf@suse.de>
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
X-List-Received-Date: Tue, 15 Jan 2019 12:23:27 -0000

On Mon, Jan 14, 2019 at 04:27:15PM +0100, Alexander Graf wrote:
> For EFI images, we always have the following layout:
>
>   [PE header]
>   [padding]
>   [first section (which also is the entry point)]
>
> Currently there are 2 places where we define how big header+padding are:
> in the .vaddr_offset member of our target image definition struct as well
> as in code in grub_install_generate_image().
>
> Remove the latter, so that we only have a single place to modify if we
> need to change the padding.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  util/mkimage.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
>
> diff --git a/util/mkimage.c b/util/mkimage.c
> index 353bb1098..88b991764 100644
> --- a/util/mkimage.c
> +++ b/util/mkimage.c
> @@ -1226,10 +1226,7 @@ grub_install_generate_image (const char *dir, const char *prefix,
>  	int header_size;
>  	int reloc_addr;
>
> -	if (image_target->voidp_sizeof == 4)
> -	  header_size = EFI32_HEADER_SIZE;
> -	else
> -	  header_size = EFI64_HEADER_SIZE;
> +	header_size = image_target->vaddr_offset;

After some thinking it seems to me that this patch is wrong and should
be dropped. It, at least, increases needlessly header size. More in the
comments for the other patches.

Daniel

