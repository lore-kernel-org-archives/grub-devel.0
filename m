Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xm1ea-0003ZY-8X
	for mharc-grub-devel@gnu.org; Wed, 05 Nov 2014 09:33:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36306)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xm1eY-0003Yx-9Z
	for grub-devel@gnu.org; Wed, 05 Nov 2014 09:33:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xm1eX-0006rr-23
	for grub-devel@gnu.org; Wed, 05 Nov 2014 09:33:42 -0500
Received: from mail-qa0-x22f.google.com ([2607:f8b0:400d:c00::22f]:54071)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xm1eW-0006rY-UL
	for grub-devel@gnu.org; Wed, 05 Nov 2014 09:33:40 -0500
Received: by mail-qa0-f47.google.com with SMTP id dc16so548777qab.34
	for <grub-devel@gnu.org>; Wed, 05 Nov 2014 06:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=qscNik4s1mT11KhoDlpnbgQJWFx5JCBTIuweKKi7fu0=;
	b=UGI+50k62ItmJuH7VjYWTzZm7O/NioxdtsNAeCxk8UGnnPgJDDV6UWKFkE/Akg46d7
	DmcBM0810sSN7CuQE8nOEftdKHcNqJELuHRnKVU/iKajMgazG0tcvcbZ7o927GhrnXUT
	cMdi196dJEJLQ7+6GXyO04/sky+pzM3SL790krDEvjUBBSfpyos35gfZtvfbhTwT5Z/b
	QiLJyZfJGi1nhJrjKF4/gpTIRl5jjw/YJb9SOEgj7vZJf5uTKnc0VO3YBysftsihDhdX
	wqNaDxrED5bPdnY6YchfoYt+u0eWOnhbEeYOvTCAzlVOn71lNMZ5RphY1bEd8eTCDClt
	zvZg==
MIME-Version: 1.0
X-Received: by 10.229.84.72 with SMTP id i8mr87242241qcl.7.1415198020164; Wed,
	05 Nov 2014 06:33:40 -0800 (PST)
Received: by 10.140.225.136 with HTTP; Wed, 5 Nov 2014 06:33:40 -0800 (PST)
In-Reply-To: <20141105125331.GB22224@bivouac.eciton.net>
References: <20141105125331.GB22224@bivouac.eciton.net>
Date: Wed, 5 Nov 2014 17:33:40 +0300
Message-ID: <CAA91j0VZTC00r4M58JPMse=Jqjw_vRbyoA352NdoEHA1rdQ=Ww@mail.gmail.com>
Subject: Re: [PATCH] efi: check *path non-null before grub_strrchr
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 05 Nov 2014 14:33:43 -0000

On Wed, Nov 5, 2014 at 3:53 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> The EFI version of grub_machine_get_bootlocation crops the boot image
> name back to the last / in order to get a directory path. However, it
> does not check that *name is actually set before calling grub_strrchr
> to do this, and neither does grub_strrchr before dereferencing a NULL
> pointer.
>

I wonder - do you actually have firmware that returns empty path?

> Parent function, grub_set_prefix_and_root, does check the pointer
> before using.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/kern/efi/init.c |   11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
> index 942ab02..e9c85de 100644
> --- a/grub-core/kern/efi/init.c
> +++ b/grub-core/kern/efi/init.c
> @@ -63,10 +63,13 @@ grub_machine_get_bootlocation (char **device, char
> **path)
>    if (!*device && grub_efi_net_config)
>      grub_efi_net_config (image->device_handle, device, path);
>
> -  /* Get the directory.  */
> -  p = grub_strrchr (*path, '/');
> -  if (p)
> -    *p = '\0';
> +  if (*path)
> +    {
> +      /* Get the directory.  */
> +      p = grub_strrchr (*path, '/');
> +      if (p)
> +        *p = '\0';
> +    }
>  }
>
>  void
> --
> 1.7.10.4
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

