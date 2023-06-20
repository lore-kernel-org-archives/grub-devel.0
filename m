Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qBfKv-0007Na-0M
	for mharc-grub-devel@gnu.org; Tue, 20 Jun 2023 13:40:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pjones@redhat.com>) id 1qBfKs-0007MT-Ss
 for grub-devel@gnu.org; Tue, 20 Jun 2023 13:40:11 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pjones@redhat.com>) id 1qBfKq-0001M3-CL
 for grub-devel@gnu.org; Tue, 20 Jun 2023 13:40:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1687282801;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=m2bgIXvHnvoUgwB79ZxK35YiacF4M3uU0gJanUWkRhA=;
 b=PnSgfSv5pWBS0eL37Q17FpYQbLUy2VgdDdoPGgOz9HXkmEk4uU3r/GQwib6/DAy3ya+aK6
 wPEinEwxJqD4y5Of4R8JnauLV88fCqkPLCXw4NVLkCP2KzzoupBoP0jd0jQAQc24mKexA5
 zuLLguEBBr5phvITDiwAcETIHcSyCHg=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-164-wMJfag6TOAe470oxN2ScWw-1; Tue, 20 Jun 2023 13:38:39 -0400
X-MC-Unique: wMJfag6TOAe470oxN2ScWw-1
Received: from smtp.corp.redhat.com (int-mx09.intmail.prod.int.rdu2.redhat.com
 [10.11.54.9])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 85AD890A908;
 Tue, 20 Jun 2023 17:38:38 +0000 (UTC)
Received: from redhat.com (unknown [10.2.16.209])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 2124D492B01;
 Tue, 20 Jun 2023 17:38:38 +0000 (UTC)
Date: Tue, 20 Jun 2023 13:38:36 -0400
From: Peter Jones <pjones@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: antiz@archlinux.org, ardb@kernel.org, development@efficientek.com, 
 list@eworm.de
Subject: Re: [PATCH] efi: Add missing __grub_efi_api attributes
Message-ID: <2f50c26c-da56-4824-86a9-15dbb699b4f2@uncooperative.org>
References: <20230615144500.13001-1-daniel.kiper@oracle.com>
MIME-Version: 1.0
In-Reply-To: <20230615144500.13001-1-daniel.kiper@oracle.com>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.9
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pjones@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 20 Jun 2023 17:40:11 -0000

On Thu, Jun 15, 2023 at 04:45:00PM +0200, Daniel Kiper wrote:
> The commit bb4aa6e06 (efi: Drop all uses of efi_call_XX() wrappers) did
> not add some __grub_efi_api attributes to the EFI calls. Lack of them
> led to hangs on x86_64-efi target. So, let's add missing __grub_efi_api
> attributes.
> 
> Fixes: bb4aa6e06 (efi: Drop all uses of efi_call_XX() wrappers)
> 
> Reported-by: Christian Hesse <list@eworm.de>
> Reported-by: Robin Candau <antiz@archlinux.org>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>

These all look like correct additions to me.

Reviewed-by: Peter Jones <pjones@redhat.com>

> ---
>  include/grub/efi/cc.h              | 30 ++++++++++++++--------------
>  include/grub/efi/console_control.h | 16 +++++++--------
>  include/grub/efi/graphics_output.h | 32 +++++++++++++++---------------
>  include/grub/efi/uga_draw.h        | 40 +++++++++++++++++++-------------------
>  4 files changed, 59 insertions(+), 59 deletions(-)
> 
> diff --git a/include/grub/efi/cc.h b/include/grub/efi/cc.h
> index 896030689..978e0cdfe 100644
> --- a/include/grub/efi/cc.h
> +++ b/include/grub/efi/cc.h
> @@ -124,27 +124,27 @@ typedef struct grub_efi_cc_boot_service_capability grub_efi_cc_boot_service_capa
>  struct grub_efi_cc_protocol
>  {
>    grub_efi_status_t
> -  (*get_capability) (struct grub_efi_cc_protocol *this,
> -		     grub_efi_cc_boot_service_capability_t *ProtocolCapability);
> +  (__grub_efi_api *get_capability) (struct grub_efi_cc_protocol *this,
> +				    grub_efi_cc_boot_service_capability_t *ProtocolCapability);
>  
>    grub_efi_status_t
> -  (*get_event_log) (struct grub_efi_cc_protocol *this,
> -		    grub_efi_cc_event_log_format_t EventLogFormat,
> -		    grub_efi_physical_address_t *EventLogLocation,
> -		    grub_efi_physical_address_t *EventLogLastEntry,
> -		    grub_efi_boolean_t *EventLogTruncated);
> +  (__grub_efi_api *get_event_log) (struct grub_efi_cc_protocol *this,
> +				   grub_efi_cc_event_log_format_t EventLogFormat,
> +				   grub_efi_physical_address_t *EventLogLocation,
> +				   grub_efi_physical_address_t *EventLogLastEntry,
> +				   grub_efi_boolean_t *EventLogTruncated);
>  
>    grub_efi_status_t
> -  (*hash_log_extend_event) (struct grub_efi_cc_protocol *this,
> -			    grub_efi_uint64_t Flags,
> -			    grub_efi_physical_address_t DataToHash,
> -			    grub_efi_uint64_t DataToHashLen,
> -			    grub_efi_cc_event_t *EfiCcEvent);
> +  (__grub_efi_api *hash_log_extend_event) (struct grub_efi_cc_protocol *this,
> +					   grub_efi_uint64_t Flags,
> +					   grub_efi_physical_address_t DataToHash,
> +					   grub_efi_uint64_t DataToHashLen,
> +					   grub_efi_cc_event_t *EfiCcEvent);
>  
>    grub_efi_status_t
> -  (*map_pcr_to_mr_index) (struct grub_efi_cc_protocol *this,
> -			  grub_efi_uint32_t PcrIndex,
> -			  grub_efi_cc_mr_index_t *MrIndex);
> +  (__grub_efi_api *map_pcr_to_mr_index) (struct grub_efi_cc_protocol *this,
> +					 grub_efi_uint32_t PcrIndex,
> +					 grub_efi_cc_mr_index_t *MrIndex);
>  };
>  typedef struct grub_efi_cc_protocol grub_efi_cc_protocol_t;
>  
> diff --git a/include/grub/efi/console_control.h b/include/grub/efi/console_control.h
> index bb5fd038e..008ac5896 100644
> --- a/include/grub/efi/console_control.h
> +++ b/include/grub/efi/console_control.h
> @@ -41,18 +41,18 @@ typedef enum grub_efi_screen_mode grub_efi_screen_mode_t;
>  struct grub_efi_console_control_protocol
>  {
>    grub_efi_status_t
> -  (*get_mode) (struct grub_efi_console_control_protocol *this,
> -	       grub_efi_screen_mode_t *mode,
> -	       grub_efi_boolean_t *uga_exists,
> -	       grub_efi_boolean_t *std_in_locked);
> +  (__grub_efi_api *get_mode) (struct grub_efi_console_control_protocol *this,
> +			      grub_efi_screen_mode_t *mode,
> +			      grub_efi_boolean_t *uga_exists,
> +			      grub_efi_boolean_t *std_in_locked);
>  
>    grub_efi_status_t
> -  (*set_mode) (struct grub_efi_console_control_protocol *this,
> -	       grub_efi_screen_mode_t mode);
> +  (__grub_efi_api *set_mode) (struct grub_efi_console_control_protocol *this,
> +			      grub_efi_screen_mode_t mode);
>  
>    grub_efi_status_t
> -  (*lock_std_in) (struct grub_efi_console_control_protocol *this,
> -		  grub_efi_char16_t *password);
> +  (__grub_efi_api *lock_std_in) (struct grub_efi_console_control_protocol *this,
> +				 grub_efi_char16_t *password);
>  };
>  typedef struct grub_efi_console_control_protocol grub_efi_console_control_protocol_t;
>  
> diff --git a/include/grub/efi/graphics_output.h b/include/grub/efi/graphics_output.h
> index e4388127c..044e786b8 100644
> --- a/include/grub/efi/graphics_output.h
> +++ b/include/grub/efi/graphics_output.h
> @@ -83,26 +83,26 @@ struct grub_efi_gop_mode
>  struct grub_efi_gop;
>  
>  typedef grub_efi_status_t
> -(*grub_efi_gop_query_mode_t) (struct grub_efi_gop *this,
> -			      grub_efi_uint32_t mode_number,
> -			      grub_efi_uintn_t *size_of_info,
> -			      struct grub_efi_gop_mode_info **info);
> +(__grub_efi_api *grub_efi_gop_query_mode_t) (struct grub_efi_gop *this,
> +					     grub_efi_uint32_t mode_number,
> +					     grub_efi_uintn_t *size_of_info,
> +					     struct grub_efi_gop_mode_info **info);
>  
>  typedef grub_efi_status_t
> -(*grub_efi_gop_set_mode_t) (struct grub_efi_gop *this,
> -			    grub_efi_uint32_t mode_number);
> +(__grub_efi_api *grub_efi_gop_set_mode_t) (struct grub_efi_gop *this,
> +					   grub_efi_uint32_t mode_number);
>  
>  typedef grub_efi_status_t
> -(*grub_efi_gop_blt_t) (struct grub_efi_gop *this,
> -		       void *buffer,
> -		       grub_efi_uintn_t operation,
> -		       grub_efi_uintn_t sx,
> -		       grub_efi_uintn_t sy,
> -		       grub_efi_uintn_t dx,
> -		       grub_efi_uintn_t dy,
> -		       grub_efi_uintn_t width,
> -		       grub_efi_uintn_t height,
> -		       grub_efi_uintn_t delta);
> +(__grub_efi_api *grub_efi_gop_blt_t) (struct grub_efi_gop *this,
> +				      void *buffer,
> +				      grub_efi_uintn_t operation,
> +				      grub_efi_uintn_t sx,
> +				      grub_efi_uintn_t sy,
> +				      grub_efi_uintn_t dx,
> +				      grub_efi_uintn_t dy,
> +				      grub_efi_uintn_t width,
> +				      grub_efi_uintn_t height,
> +				      grub_efi_uintn_t delta);
>  
>  struct grub_efi_gop
>  {
> diff --git a/include/grub/efi/uga_draw.h b/include/grub/efi/uga_draw.h
> index a31f2672e..1ea157a7e 100644
> --- a/include/grub/efi/uga_draw.h
> +++ b/include/grub/efi/uga_draw.h
> @@ -46,30 +46,30 @@ struct grub_efi_uga_pixel
>  struct grub_efi_uga_draw_protocol
>  {
>    grub_efi_status_t
> -  (*get_mode) (struct grub_efi_uga_draw_protocol *this,
> -	       grub_uint32_t *width,
> -	       grub_uint32_t *height,
> -	       grub_uint32_t *depth,
> -	       grub_uint32_t *refresh_rate);
> +  (__grub_efi_api *get_mode) (struct grub_efi_uga_draw_protocol *this,
> +			      grub_uint32_t *width,
> +			      grub_uint32_t *height,
> +			      grub_uint32_t *depth,
> +			      grub_uint32_t *refresh_rate);
>  
>    grub_efi_status_t
> -  (*set_mode) (struct grub_efi_uga_draw_protocol *this,
> -	       grub_uint32_t width,
> -	       grub_uint32_t height,
> -	       grub_uint32_t depth,
> -	       grub_uint32_t refresh_rate);
> +  (__grub_efi_api *set_mode) (struct grub_efi_uga_draw_protocol *this,
> +			      grub_uint32_t width,
> +			      grub_uint32_t height,
> +			      grub_uint32_t depth,
> +			      grub_uint32_t refresh_rate);
>  
>    grub_efi_status_t
> -  (*blt) (struct grub_efi_uga_draw_protocol *this,
> -	  struct grub_efi_uga_pixel *blt_buffer,
> -	  enum grub_efi_uga_blt_operation blt_operation,
> -	  grub_efi_uintn_t src_x,
> -	  grub_efi_uintn_t src_y,
> -	  grub_efi_uintn_t dest_x,
> -	  grub_efi_uintn_t dest_y,
> -	  grub_efi_uintn_t width,
> -	  grub_efi_uintn_t height,
> -	  grub_efi_uintn_t delta);
> +  (__grub_efi_api *blt) (struct grub_efi_uga_draw_protocol *this,
> +			 struct grub_efi_uga_pixel *blt_buffer,
> +			 enum grub_efi_uga_blt_operation blt_operation,
> +			 grub_efi_uintn_t src_x,
> +			 grub_efi_uintn_t src_y,
> +			 grub_efi_uintn_t dest_x,
> +			 grub_efi_uintn_t dest_y,
> +			 grub_efi_uintn_t width,
> +			 grub_efi_uintn_t height,
> +			 grub_efi_uintn_t delta);
>  };
>  typedef struct grub_efi_uga_draw_protocol grub_efi_uga_draw_protocol_t;
>  
> -- 
> 2.11.0
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

-- 
        Peter


