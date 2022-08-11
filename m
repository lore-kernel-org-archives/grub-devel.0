Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMDwv-0005uK-Jy
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 15:34:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38156)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMDwu-0005u0-Fu
 for grub-devel@gnu.org; Thu, 11 Aug 2022 15:34:32 -0400
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31]:38472)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMDws-0004eW-CL
 for grub-devel@gnu.org; Thu, 11 Aug 2022 15:34:32 -0400
Received: by mail-qv1-xf31.google.com with SMTP id l8so9354417qvr.5
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 12:34:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=XgnrbDIeQqNkJyM7ClqYqvAuSlBOJq3rLEoGNtLrVYU=;
 b=G/sD1HfgyxWzp6sxWJsQJR7KWHeYgSURYyilwm9dMT5hh2DceBUyhZ2zJau8XduzCZ
 n7gspZEWpr8xBfcsI2XMuxpmzA/nVJpl8Qyf8+bfm4Tqbv5QatzRhXQBd+vQxP74NyG3
 WB1VF8BLmgQqmJNo/DIeHrIZCeM5nJdEnxkCvnMF8/kAVgwKpPm7uYAkDRbkpHc3yol5
 ojOcOzCG0SAANIzGZ3wk0ITBQSmmyfr2Py4FHrZkqM1l4uUiS78oHUwu1H5rGtNC3a2y
 XgMzs0xl4AAYbYzo3NK7jHo7L0Va5ujEGv3I603n+CJP8puqlOD6+OOF68yy/9Unmkq3
 1NJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=XgnrbDIeQqNkJyM7ClqYqvAuSlBOJq3rLEoGNtLrVYU=;
 b=H1GM5RJjdRL2wVSi7ySKa1n+0a1CM8tBwTDAOJLRugBpIJGn8bfni/KwGtsbRkMVbK
 AaW/hJr0sSn0dUP46XCEOjKB9av8FcfLnL4Rx5pFto9pd9oCmdUnWErK/55Xn6mEIBEp
 vfwK+liSpJ3f2IUQWPtP0ckrEPfA5Q48IpbaYU3VNBggtTyV7OiGPFcMzd4vw5Z7pMDM
 1RH6UEZX0oMcJQreM0e6meXbUyKDhiczbtHErJuwOIgEi5aT1DpEkxHojQSaqEQogNBu
 kCQVSVMW9J9gxxWmC08h2vTdpou26EEDarpub+sRPbkPVg+Xql53kNFbitZtWp9wCAnh
 /3FA==
X-Gm-Message-State: ACgBeo3/zKkYitnz+DMpVSJqxfXBIDW4ZXREcWJLad7++XQ3MJPzDdYI
 PuETTONYYO5pHoL2LKxz3a2R+Xz8xu08cNfj
X-Google-Smtp-Source: AA6agR5z3j3c0TwMq8sOFBitB5X3LTRUI5fTIcP/YaCbeTFs9BXyxW2YnrzU64KRXMgfCJYlUbK32A==
X-Received: by 2002:ad4:5bac:0:b0:476:e02d:eccd with SMTP id
 12-20020ad45bac000000b00476e02deccdmr639074qvq.78.1660246469248; 
 Thu, 11 Aug 2022 12:34:29 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 l18-20020a37f912000000b006b5fe1c376fsm75492qkj.131.2022.08.11.12.34.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Aug 2022 12:34:29 -0700 (PDT)
Date: Thu, 11 Aug 2022 14:34:24 -0500
From: Glenn Washburn <development@efficientek.com>
To: Jordan Webb <jordan@getseam.com>, Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efi: Copy load_options into environment
Message-ID: <20220811143424.6fc91267@crass-HP-ZBook-15-G2>
In-Reply-To: <DA2FCCD2-34F3-4D61-91F7-CB8093253ECB@getseam.com>
References: <DA2FCCD2-34F3-4D61-91F7-CB8093253ECB@getseam.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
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
X-List-Received-Date: Thu, 11 Aug 2022 19:34:32 -0000

On Tue, 8 Dec 2020 20:39:50 -0600
Jordan Webb <jordan@getseam.com> wrote:

> When GRUB is loaded as an EFI application, it will copy the EFI
> LoadOptions into an environment variable called "efi_load_options" and
> export it.

I'm not familiar with EFI LoadOptions, however they don't seem to be a
string necessarily as implied below. The UEFI 2.9 spec in section 9.1
describes LoadOptions as:
  A pointer to the image=E2=80=99s binary load options. See the OptionalData
  parameter in the 1 section of the Boot Manager chapter for
  information on the source of the LoadOptions data."

So this does not sound like necessarily a string and its type is a void
pointer. Perhaps there should be a variable "efi_load_options_str" for
the stringified representation done below and the variable
"efi_load_options" variable should be for the raw binary data. I'm not
adamant about this, but I think it makes more sense.

Also, this variable(s) should be documented in docs/grub.texi.

>=20
> My use case for this is to pass along arguments generated by the
> Raspberry Pi's internal bootloader from U-Boot to GRUB to a Linux
> kernel, but I think it's something that could be generally useful to
> other people doing interesting things in EFI environments.

Needs SOB (Signed-off-by).

> ---
>  grub-core/kern/efi/init.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>=20
> diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
> index 2c31847bf..29281c3c5 100644
> --- a/grub-core/kern/efi/init.c
> +++ b/grub-core/kern/efi/init.c
> @@ -17,6 +17,7 @@
>   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>   */
> =20
> +#include <grub/charset.h>
>  #include <grub/efi/efi.h>
>  #include <grub/efi/console.h>
>  #include <grub/efi/disk.h>
> @@ -31,6 +32,10 @@ grub_addr_t grub_modbase;
>  void
>  grub_efi_init (void)
>  {
> +  grub_efi_loaded_image_t *image =3D NULL;
> +  int len;
> +  char *load_options;
> +
>    grub_modbase =3D grub_efi_modules_addr ();
>    /* First of all, initialize the console so that GRUB can display
>       messages.  */
> @@ -43,6 +48,14 @@ grub_efi_init (void)
>  	      0, 0, 0, NULL);
> =20
>    grub_efidisk_init ();
> +
> +  /* Copy EFI load options into environment */
> +  image =3D grub_efi_get_loaded_image (grub_efi_image_handle);

Should only do the following if the above does not error.

> +  len =3D image->load_options_size / sizeof (grub_efi_char16_t);
> +  load_options =3D grub_malloc (len * sizeof (char));

Error check that grub_malloc returns a good pointer.

Also, I believe it should be (len + 1) so that the NULL byte written
below is not out of bounds.

> +  *grub_utf16_to_utf8 ((grub_uint8_t *) load_options, image->load_option=
s, len) =3D '\0';
> +  grub_env_set("efi_load_options", load_options);
> +  grub_env_export("efi_load_options");

Space before '(' for both lines above.

Glenn

>  }
> =20
>  void (*grub_efi_net_config) (grub_efi_handle_t hnd,

