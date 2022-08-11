Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMAw7-0002Bs-F8
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 12:21:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60240)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMAw5-0002BO-JI
 for grub-devel@gnu.org; Thu, 11 Aug 2022 12:21:29 -0400
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c]:43750)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMAw3-0000yQ-Nz
 for grub-devel@gnu.org; Thu, 11 Aug 2022 12:21:29 -0400
Received: by mail-qt1-x82c.google.com with SMTP id a4so9174092qto.10
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 09:21:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=LPdZClIFvQngSU7AR5+2MSR4di61g0yMv9rRj3d4fDA=;
 b=wZ5XV7XNz4Yo3orKy9J85DM0fiUvqO7hDA1a3vbzI5FcG3amm5wAsMu3fMIWf039L2
 9ImMBXIvzvK+dkPNMrbfpQItlTNxQQj5va3Lp0TJubBEqWP/WLNEsrpUd/LFExXyZbm6
 vV8uf0zGQskJTN2+189sP2Z6v5AOTgx9L6NvbeVNJlWZQl5pWpkSJd3clTVjF/KlisZh
 puoNvySzdGyFANOdRnWUZgAMZeXLWJd1RLmd2whf/JszlDuth76A+ekr42Nh+uIjaJ2f
 umHO+pEzqq09zEeSXOXUjrEF22CazP4eOWBy5rlQJm67A6+/1CKnNmtHjsWNECbyKoNx
 jrXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=LPdZClIFvQngSU7AR5+2MSR4di61g0yMv9rRj3d4fDA=;
 b=GQq7rmjXsLObMlrpTmAHmOqVVx+2fktcsOo9V4T8RXv5wXlQe0+CYP8nXgHq/4cA5T
 KmfVKoo5T/435ynjxgjZvHO80IomMaIV2DcX0Z6MDTkXh9rddrmWqXT5JoUCUlBbVa/a
 D134C0ElJilWnWdm3GgfCP+MV6GctSMfkVKc2Y1fpfzJxJ+RICmZ/8gGxkSXlOgvsCgA
 7SzvnyGsjmeOPH7BbxvJNSGiMO6mDeFwPnfZ1xxrnR8ozFLn3QVPHQtqk2qNlFt/eJl6
 /5PrP6Be4jhrywigUEU3BaAgl1+myWcDYv0K5Atj3GvESWCrnysknPipGuoFq60Invgo
 lYaA==
X-Gm-Message-State: ACgBeo09s2wCU/E2VMYXoGv+6iWNZiWJ8HhCn+vbAwU+kFOsQEYeGT0J
 YKyEbHEYtJ+wMZB01+l0RVOtMg==
X-Google-Smtp-Source: AA6agR680WwhBsP2LZcP+BWOIe/Xl0h5zrofGk5Jtt0pMPkiM6rFrqW9t/Rmu/zZI10vPmPrZR3AIg==
X-Received: by 2002:a05:622a:110b:b0:341:be9f:3039 with SMTP id
 e11-20020a05622a110b00b00341be9f3039mr29062699qty.292.1660234886384; 
 Thu, 11 Aug 2022 09:21:26 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 z11-20020a05622a124b00b003434f911f78sm1895247qtx.33.2022.08.11.09.21.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Aug 2022 09:21:25 -0700 (PDT)
Date: Thu, 11 Aug 2022 11:21:21 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Paul Menzel <pmenzel@molgen.mpg.de>, Gerd Hoffmann
 <kraxel@redhat.com>
Subject: Re: [PATCH v3] efi: Add efitextmode command for getting/setting the
 text mode resolution
Message-ID: <20220811112121.35f9252a@crass-HP-ZBook-15-G2>
In-Reply-To: <20220810135552.swkk7pvl3p6mgy6w@tomti.i.net-space.pl>
References: <20220722071633.1287796-1-development@efficientek.com>
 <20220802153913.t32t7dvkh4o7ssjc@tomti.i.net-space.pl>
 <20220810135552.swkk7pvl3p6mgy6w@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 11 Aug 2022 16:21:29 -0000

On Wed, 10 Aug 2022 15:55:52 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Aug 02, 2022 at 05:39:13PM +0200, Daniel Kiper wrote:
> > On Fri, Jul 22, 2022 at 02:16:33AM -0500, Glenn Washburn wrote:
> > > This command is meant to behave similarly to the 'mode' command of the EFI
> > > Shell application. In addition to allowing mode selection by giving the
> > > number of columns and rows as arguments, the command allows specifying the
> > > mode number to select the mode. Also supported are the arguments "min" and
> > > "max", which set the mode to the minimum and maximum mode respectively as
> > > calculated by the columns * rows of that mode.
> > >
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> I had to add the following fix on top of your patch.
> 
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index b1cd036f4..1ef404622 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -536,13 +536,13 @@ typedef char grub_efi_boolean_t;
>  #if GRUB_CPU_SIZEOF_VOID_P == 8
>  typedef grub_int64_t grub_efi_intn_t;
>  typedef grub_uint64_t grub_efi_uintn_t;
> -#define PRIxGRUB_EFI_UINTN_T "lx"
> -#define PRIuGRUB_EFI_UINTN_T "lu"
> +#define PRIxGRUB_EFI_UINTN_T	PRIxGRUB_UINT64_T
> +#define PRIuGRUB_EFI_UINTN_T	PRIuGRUB_UINT64_T
>  #else
>  typedef grub_int32_t grub_efi_intn_t;
>  typedef grub_uint32_t grub_efi_uintn_t;
> -#define PRIxGRUB_EFI_UINTN_T "x"
> -#define PRIuGRUB_EFI_UINTN_T "u"
> +#define PRIxGRUB_EFI_UINTN_T	PRIxGRUB_UINT32_T
> +#define PRIuGRUB_EFI_UINTN_T	PRIuGRUB_UINT32_T
>  #endif
>  typedef grub_int8_t grub_efi_int8_t;
>  typedef grub_uint8_t grub_efi_uint8_t;
> @@ -550,8 +550,8 @@ typedef grub_int16_t grub_efi_int16_t;
>  typedef grub_uint16_t grub_efi_uint16_t;
>  typedef grub_int32_t grub_efi_int32_t;
>  typedef grub_uint32_t grub_efi_uint32_t;
> -#define PRIxGRUB_EFI_UINT32_T "x"
> -#define PRIuGRUB_EFI_UINT32_T "u"
> +#define PRIxGRUB_EFI_UINT32_T	PRIxGRUB_UINT32_T
> +#define PRIuGRUB_EFI_UINT32_T	PRIuGRUB_UINT32_T
>  typedef grub_int64_t grub_efi_int64_t;
>  typedef grub_uint64_t grub_efi_uint64_t;
>  typedef grub_uint8_t grub_efi_char8_t;
> 
> Otherwise one of Windows builds has been broken.

Ok, thanks. I didn't check windows builds.

Glenn

