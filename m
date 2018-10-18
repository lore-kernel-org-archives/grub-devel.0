Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD41p-0007fI-5v
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 04:51:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59364)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gD41m-0007dn-FU
	for grub-devel@gnu.org; Thu, 18 Oct 2018 04:51:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gD41i-0007jr-Dp
	for grub-devel@gnu.org; Thu, 18 Oct 2018 04:51:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37487)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gD41e-0007El-G4
	for grub-devel@gnu.org; Thu, 18 Oct 2018 04:51:28 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1874637AbeJRIsd (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 18 Oct 2018 10:48:33 +0200
Date: Thu, 18 Oct 2018 10:48:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ignat Korchagin <ignat@cloudflare.com>
Subject: Re: [PATCH v2 1/2] efi: add function to read EFI variables with
	attributes
Message-ID: <20181018084833.GA319@router-fw-old.i.net-space.pl>
References: <20181017145905.GE25306@router-fw-old.i.net-space.pl>
	<20181017180146.18299-1-ignat@cloudflare.com>
	<20181017180146.18299-2-ignat@cloudflare.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181017180146.18299-2-ignat@cloudflare.com>
User-Agent: Mutt/1.3.28i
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
X-List-Received-Date: Thu, 18 Oct 2018 08:51:35 -0000

On Wed, Oct 17, 2018 at 06:01:45PM +0000, Ignat Korchagin wrote:

May I ask you to add a few words here why this change is needed.

> Signed-off-by: Ignat Korchagin <ignat@cloudflare.com>
> ---
>  grub-core/kern/efi/efi.c | 13 +++++++++++--
>  include/grub/efi/efi.h   |  4 ++++
>  2 files changed, 15 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index 708581fcb..5f7d1478f 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -224,7 +224,16 @@ grub_efi_set_variable(const char *var, const grub_efi_guid_t *guid,
>
>  void *
>  grub_efi_get_variable (const char *var, const grub_efi_guid_t *guid,
> -		       grub_size_t *datasize_out)
> +                       grub_size_t *datasize_out)
> +{
> +  return grub_efi_get_variable_with_attributes (var, guid, datasize_out, NULL);
> +}
> +
> +void *
> +grub_efi_get_variable_with_attributes (const char *var,
> +                                       const grub_efi_guid_t *guid,
> +                                       grub_size_t *datasize_out,
> +                                       grub_efi_uint32_t *attributes)

Please put grub_efi_get_variable_with_attributes() before
grub_efi_get_variable().

>  {
>    grub_efi_status_t status;
>    grub_efi_uintn_t datasize = 0;
> @@ -260,7 +269,7 @@ grub_efi_get_variable (const char *var, const grub_efi_guid_t *guid,
>        return NULL;
>      }
>
> -  status = efi_call_5 (r->get_variable, var16, guid, NULL, &datasize, data);
> +  status = efi_call_5 (r->get_variable, var16, guid, attributes, &datasize, data);
>    grub_free (var16);
>
>    if (status == GRUB_EFI_SUCCESS)
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 2c6648d46..727722797 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -77,6 +77,10 @@ grub_err_t EXPORT_FUNC (grub_efi_set_virtual_address_map) (grub_efi_uintn_t memo
>  void *EXPORT_FUNC (grub_efi_get_variable) (const char *variable,
>  					   const grub_efi_guid_t *guid,
>  					   grub_size_t *datasize_out);
> +void *EXPORT_FUNC (grub_efi_get_variable_with_attributes) (const char *variable,
> +                                                           const grub_efi_guid_t *guid,
> +                                                           grub_size_t *datasize_out,
> +                                                           grub_efi_uint32_t *attributes);

Same here.

If you do everything which I have asked for you can add
  Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

