Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNfKo-00041q-Pm
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 11:47:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50606)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iNfKm-0003x9-0Q
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:47:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iNfKk-0003NL-Q1
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:47:31 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:41465)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iNfKk-0003N8-Jz
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:47:30 -0400
Received: by mail-ed1-x542.google.com with SMTP id a21so1984380edj.8
 for <grub-devel@gnu.org>; Thu, 24 Oct 2019 08:47:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=p7SVU7qYGW/2WU27+Mnw5MwG81q9+0R53BN+s6EFs2A=;
 b=D7/jY9qAi2C9gv/eQNRQyOplYMJ/CI+G1aUgHK49jNmlQhulaDzYBrJHVUKzc/0Hjg
 v17E3AtijEPiqLWVg0H+mBxHONItJ726yzfmxkb/bNXjMluf8xRwNQhWaRoE05oeLpTw
 BJT2qQ8qLhkVVpUcNU9ar20wreKRZXVgFpctoeRjt7GRqavMKS1jNcjnZbcs6zXZUAhW
 KAS7NEd8KqsZ37OooGcMBzmUnakRJAiXSv7PdS4bBmMR577ns4wT9CxiOBidXMZ41dAs
 rSnTV3sF34rmq8gMKp2FDFuJc+jdgCQMadeDj/CD0ACT+KULZJNquz7fgMtzlzUJFoQG
 x7Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=p7SVU7qYGW/2WU27+Mnw5MwG81q9+0R53BN+s6EFs2A=;
 b=hez1aIBnqHLPcuOMVJwDToVacixRmC7FfvLL9XL+iBSkeS3Hg6O6+KVdg0DuAsbs/2
 LYkMqKg8DWtdaBYgghIKaRXHIBQYtSDaDcHWtm5Yo8G8GheSvNep5D6POmDStOHp5hvj
 zf7RXsG6r6E6ZkZaUwuHLMAKwA1S8pHFtxUly6yqCgSqKMkN+L/W0W9xcDidHuDtzFx9
 oP0Do+T0Y0tUJTUhrx2wEGy58E1DuYalQGaoioG9YyVsXG17VmWLZpQgGTHL2D1YzHuT
 xvugoWwHig4gDR8W74E0ufRii3POLIzMKXyO/4y6yq0cVvnPHy5hjyYOtjTPUoiNuO1n
 ajhw==
X-Gm-Message-State: APjAAAUReuVmetPURgJqOx7he+eS+lmB+/fAIhCNI5Z1cg6Jv1if3JeS
 ILd3jENZBQNEdqrtXPkdJB8l47mr/sJa4JRlJG/uo0i/DH/nvA==
X-Google-Smtp-Source: APXvYqy5BdCjVyhIXMXn/f6uqnN+R2pvPXejDfPQcyLRuqvbe2d9gyBV8QH/YuSuOFI3fd0yMsvolD/CGHRNINYs9os=
X-Received: by 2002:a50:90a6:: with SMTP id c35mr3011004eda.22.1571932048050; 
 Thu, 24 Oct 2019 08:47:28 -0700 (PDT)
MIME-Version: 1.0
References: <20191018123901.13945-1-javierm@redhat.com>
In-Reply-To: <20191018123901.13945-1-javierm@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 24 Oct 2019 17:47:15 +0200
Message-ID: <CAEaD8JPXCTqJBKRZ-0aN28i7-AVPGTMqoN35QTZLoJaZCb6HYA@mail.gmail.com>
Subject: Re: [PATCH] Fix security issue when reading username and password
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Thu, 24 Oct 2019 15:47:33 -0000

This has been committed years ago:
https://git.savannah.gnu.org/cgit/grub.git/commit/grub-core/lib/crypto.c?id=451d80e52d851432e109771bb8febafca7a5f1f2
Please contact whoever you got your GRUB from

On Fri, Oct 18, 2019 at 2:39 PM Javier Martinez Canillas
<javierm@redhat.com> wrote:
>
> From: Hector Marco-Gisbert <hecmargi@upv.es>
>
>   This patch fixes two integer underflows at:
>     * grub-core/lib/crypto.c
>     * grub-core/normal/auth.c
>
> Resolves: CVE-2015-8370
>
> Signed-off-by: Hector Marco-Gisbert <hecmargi@upv.es>
> Signed-off-by: Ismael Ripoll-Ripoll <iripoll@disca.upv.es>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  grub-core/lib/crypto.c  | 2 +-
>  grub-core/normal/auth.c | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/lib/crypto.c b/grub-core/lib/crypto.c
> index ca334d5a40e..e6c78d16d39 100644
> --- a/grub-core/lib/crypto.c
> +++ b/grub-core/lib/crypto.c
> @@ -468,7 +468,7 @@ grub_password_get (char buf[], unsigned buf_size)
>           break;
>         }
>
> -      if (key == '\b')
> +      if (key == '\b' && cur_len)
>         {
>           if (cur_len)
>             cur_len--;
> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
> index 6be678c0de1..c35ce972473 100644
> --- a/grub-core/normal/auth.c
> +++ b/grub-core/normal/auth.c
> @@ -172,7 +172,7 @@ grub_username_get (char buf[], unsigned buf_size)
>           break;
>         }
>
> -      if (key == GRUB_TERM_BACKSPACE)
> +      if (key == GRUB_TERM_BACKSPACE && cur_len)
>         {
>           if (cur_len)
>             {
> --
> 2.21.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

