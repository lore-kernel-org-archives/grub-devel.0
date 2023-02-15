Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSL59-00050N-7N
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2023 11:56:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pSL58-000507-HA
 for grub-devel@gnu.org; Wed, 15 Feb 2023 11:56:34 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pSL56-0005r1-S3
 for grub-devel@gnu.org; Wed, 15 Feb 2023 11:56:34 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42282 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2176069AbjBOQ42 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 15 Feb 2023 17:56:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 15 Feb 2023 17:56:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, kraxel@redhat.com
Subject: Re: [PATCH v1 1/2] efi: add grub_variable_with_attributes
Message-ID: <20230215165626.mflmiowz2sbmku6w@tomti.i.net-space.pl>
References: <20230116114053.3244249-1-osteffen@redhat.com>
 <20230116114053.3244249-2-osteffen@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230116114053.3244249-2-osteffen@redhat.com>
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Feb 2023 16:56:34 -0000

On Mon, Jan 16, 2023 at 12:40:52PM +0100, Oliver Steffen wrote:
> Add a function to the EFI module that allows setting EFI variables
> with specific attributes.
>
> This is useful for marking variables as volatile, for example.
>
> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> ---
>  grub-core/kern/efi/efi.c | 19 +++++++++++++------
>  include/grub/efi/efi.h   |  6 ++++++
>  2 files changed, 19 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index cf49d6357..96fa96c15 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -201,8 +201,8 @@ grub_efi_set_virtual_address_map (grub_efi_uintn_t memory_map_size,
>  }
>
>  grub_err_t
> -grub_efi_set_variable(const char *var, const grub_efi_guid_t *guid,
> -		      void *data, grub_size_t datasize)
> +grub_efi_set_variable_with_attributes(const char *var, const grub_efi_guid_t *guid,

Please add missing space before "(".

> +		      void *data, grub_size_t datasize, grub_uint32_t attributes)

s/grub_uint32_t attributes/grub_efi_uint32_t attributes/?

>  {
>    grub_efi_status_t status;
>    grub_efi_runtime_services_t *r;
> @@ -219,10 +219,7 @@ grub_efi_set_variable(const char *var, const grub_efi_guid_t *guid,
>
>    r = grub_efi_system_table->runtime_services;
>
> -  status = efi_call_5 (r->set_variable, var16, guid,
> -		       (GRUB_EFI_VARIABLE_NON_VOLATILE
> -			| GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS
> -			| GRUB_EFI_VARIABLE_RUNTIME_ACCESS),
> +  status = efi_call_5 (r->set_variable, var16, guid, attributes,
>  		       datasize, data);
>    grub_free (var16);
>    if (status == GRUB_EFI_SUCCESS)
> @@ -231,6 +228,16 @@ grub_efi_set_variable(const char *var, const grub_efi_guid_t *guid,
>    return grub_error (GRUB_ERR_IO, "could not set EFI variable `%s'", var);
>  }
>
> +grub_err_t
> +grub_efi_set_variable(const char *var, const grub_efi_guid_t *guid,

Again, missing space before "("...

> +		      void *data, grub_size_t datasize)
> +{
> +  return grub_efi_set_variable_with_attributes (var, guid, data, datasize,
> +			GRUB_EFI_VARIABLE_NON_VOLATILE
> +			| GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS
> +			| GRUB_EFI_VARIABLE_RUNTIME_ACCESS);
> +}
> +
>  grub_efi_status_t
>  grub_efi_get_variable_with_attributes (const char *var,
>  				       const grub_efi_guid_t *guid,
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index e61272de5..d7bf0765b 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -86,6 +86,12 @@ grub_efi_status_t EXPORT_FUNC (grub_efi_get_variable) (const char *variable,
>  						       grub_size_t *datasize_out,
>  						       void **data_out);
>  grub_err_t
> +EXPORT_FUNC (grub_efi_set_variable_with_attributes) (const char *var,
> +				     const grub_efi_guid_t *guid,
> +				     void *data,
> +				     grub_size_t datasize,
> +             grub_uint32_t attribute);
> +grub_err_t
>  EXPORT_FUNC (grub_efi_set_variable) (const char *var,
>  				     const grub_efi_guid_t *guid,
>  				     void *data,

Otherwise patch LGTM...

Daniel

