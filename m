Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nCC1J-0007zn-UK
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2022 21:57:22 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41980)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCC1H-0007zd-1q
 for grub-devel@gnu.org; Mon, 24 Jan 2022 21:57:19 -0500
Received: from [2607:f8b0:4864:20::1036] (port=41473
 helo=mail-pj1-x1036.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCC1D-0005LM-5c
 for grub-devel@gnu.org; Mon, 24 Jan 2022 21:57:17 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 b1-20020a17090a990100b001b14bd47532so1294384pjp.0
 for <grub-devel@gnu.org>; Mon, 24 Jan 2022 18:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=dOOzNQ4pUA7SeMZmVPgvPpmgH2FNReabwF8Gb3wdvlA=;
 b=VlNs1MepDruCRKpOp1IhHJyTX0rwTv8a/5yRhjRqPbNbU05uPC0QGGnUNo15KKHRuj
 dedUL4JcHPGWPv2Tqk+mdoxOsxLxmfWXff3rpUb1kSzYogp1tERRiMwPjMR0YpnrbTWV
 WyqjsPcRE2OsY2KELPwRHTj5SVjDZeevTSgF2T6EkCDQKAjvRaCps/ydyZxRB5vYNGJ0
 mhSkRQlwkFGoijHdWeGzi/Tg6ipNw6Th9/lxEsinMng0lajRcYsq28O8ceL436p4Rlz3
 cafmAFKI5Pm/Hsxc44/nOCkEZNKej8N5IZ4pAuFR+siH3lShgNMmBNkCri877gFwcCc3
 +hTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=dOOzNQ4pUA7SeMZmVPgvPpmgH2FNReabwF8Gb3wdvlA=;
 b=O0Bg9dCNdPDXl9cgAhXHw2wxro+df68cy+N0XuLpfv7Y/BIh9ziqEftcelgFXOsKuS
 MMT9cWVQIz9ReudETSfT5DHMlB9l8JoEI3nun0pT2F0Y9KTwfCU/f3o080LRzKmxNIMf
 xqE8U05C/WiyS1TlfuihUkkF5rkBt+Dk4CY8u8bPgVyxUXjtZSTVE505kPBBJlaqkbni
 Dr8Jqgf3M9ORWvqI+1Frh3c4kfrCmXzjjWeraIUgQfLVoZ7GpNsE6Kee+WlPWTM/T9sL
 uhmieEacKzgeIAi6Y8YBufl303M7KDY2twzAgEnCJGZJxhjkP8HD5gHvu4+d8QQZeoiE
 +leA==
X-Gm-Message-State: AOAM532JPinzsG8gnfjxS0Ke2HmcKfXAvba+swxO+9Zy7ggtsaYYWeCw
 K7b04ojb1IkumeJl87AM4KQlXwx85s0KZw==
X-Google-Smtp-Source: ABdhPJx/WE090okvBABmVHDfrXzo1uRMTMMlmseMcIjweQCu8K9BkYwZRv4/5yTHJrI5C9wCJ1rT6Q==
X-Received: by 2002:a17:90b:1c91:: with SMTP id
 oo17mr1372104pjb.104.1643079433333; 
 Mon, 24 Jan 2022 18:57:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id u18sm699170pfk.14.2022.01.24.18.57.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Jan 2022 18:57:12 -0800 (PST)
Date: Mon, 24 Jan 2022 20:54:52 -0600
From: Glenn Washburn <development@efficientek.com>
To: Hernan Gatta <hegatta@linux.microsoft.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/5] protectors: Add key protectors framework
Message-ID: <20220124205452.1335b886@crass-HP-ZBook-15-G2>
In-Reply-To: <1643033538-19024-2-git-send-email-hegatta@linux.microsoft.com>
References: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
 <1643033538-19024-2-git-send-email-hegatta@linux.microsoft.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::1036
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1036.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 25 Jan 2022 02:57:20 -0000

On Mon, 24 Jan 2022 06:12:14 -0800
Hernan Gatta <hegatta@linux.microsoft.com> wrote:

> From: Hernan Gatta <hegatta@microsoft.com>
> 
> A key protector encapsulates functionality to retrieve an unlocking key for a
> fully-encrypted disk from a specific source. A key protector module registers
> itself with the key protectors framework when it is loaded and unregisters when
> unloaded. Additionally, a key protector may accept parameters that describe how
> it should operate.
> 
> The key protectors framework, besides offering registration and unregistration
> functions, also offers a one-stop routine for finding and invoking a key
> protector. This method accepts a formatted string with the name of a key
> protector followed optionally by colon-separated, key protector-specific
> parameters. If a key protector with the specified name exists and if an
> unlocking key is successfully retrieved by the latter, the function returns to
> the caller the retrieved key and its length.
> 
> Signed-off-by: Hernan Gatta <hegatta@linux.microsoft.com>
> ---
>  grub-core/Makefile.am       |  1 +
>  grub-core/Makefile.core.def |  1 +
>  grub-core/kern/protectors.c | 98 +++++++++++++++++++++++++++++++++++++++++++++
>  include/grub/protector.h    | 55 +++++++++++++++++++++++++
>  4 files changed, 155 insertions(+)
>  create mode 100644 grub-core/kern/protectors.c
>  create mode 100644 include/grub/protector.h
> 
> diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
> index ee88e44..f78cd9d 100644
> --- a/grub-core/Makefile.am
> +++ b/grub-core/Makefile.am
> @@ -90,6 +90,7 @@ endif
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/mm.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/parser.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/partition.h
> +KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/protector.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/stack_protector.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/term.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/time.h
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 8022e1c..e4ae78b 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -138,6 +138,7 @@ kernel = {
>    common = kern/misc.c;
>    common = kern/parser.c;
>    common = kern/partition.c;
> +  common = kern/protectors.c;
>    common = kern/rescue_parser.c;
>    common = kern/rescue_reader.c;
>    common = kern/term.c;
> diff --git a/grub-core/kern/protectors.c b/grub-core/kern/protectors.c
> new file mode 100644
> index 0000000..2df0c60
> --- /dev/null
> +++ b/grub-core/kern/protectors.c
> @@ -0,0 +1,98 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2022 Microsoft Corporation
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/list.h>
> +#include <grub/misc.h>
> +#include <grub/mm.h>
> +#include <grub/protector.h>
> +
> +struct grub_key_protector *grub_key_protectors = NULL;
> +
> +grub_err_t
> +grub_key_protector_register (struct grub_key_protector *protector)
> +{
> +  if (!protector || !protector->name || !grub_strlen(protector->name))
> +    return GRUB_ERR_BAD_ARGUMENT;
> +
> +  if (grub_key_protectors &&
> +      grub_named_list_find (GRUB_AS_NAMED_LIST (grub_key_protectors),
> +                            protector->name))
> +    return GRUB_ERR_BAD_ARGUMENT;
> +
> +  grub_list_push (GRUB_AS_LIST_P (&grub_key_protectors),
> +                  GRUB_AS_LIST (protector));
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +grub_err_t
> +grub_key_protector_unregister (struct grub_key_protector *protector)
> +{
> +  if (!protector)
> +    return GRUB_ERR_BAD_ARGUMENT;
> +
> +  grub_list_remove (GRUB_AS_LIST (protector));
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +grub_err_t
> +grub_key_protector_recover_key (char *args, grub_uint8_t **key,
> +                                grub_size_t *key_size)
> +{
> +  char *first_separator = NULL;
> +  char *protector_args = NULL;
> +  struct grub_key_protector *protector = NULL;
> +
> +  if (!grub_key_protectors)
> +    return GRUB_ERR_OUT_OF_RANGE;
> +
> +  if (!args || !grub_strlen (args))
> +    return GRUB_ERR_BAD_ARGUMENT;
> +
> +  /* Find the position of the first parameter separator: the stuff before it is
> +   * the name of the requested key protector and the stuff after it are the
> +   * parameters for said key protector, if any. */
> +  first_separator = grub_strchr (args, ':');
> +  if (first_separator)
> +    {
> +      /* Reject a separator at the very beginning. */
> +      if (first_separator == args)
> +        return GRUB_ERR_BAD_ARGUMENT;
> +
> +      /* Having a lone colon after the name of the key protector with no
> +       * further parameters thereafter does not make any sense. */
> +      if (*(first_separator + 1) == '\0')
> +        return GRUB_ERR_BAD_ARGUMENT;

This should be allowed, its an unnecessary restriction. For instance,
it prevents building this string without logic to determine if a colon
is needed or not. Instead of this if block, I suggest having...

> +
> +      /* Consume the colon, effectively splitting 'args' in two. */
> +      first_separator[0] = '\0';
> +

... here, an if with the opposite conditional.

if (*(first_separator + 1) != '\0')

> +      /* The protector-specific arguments are after the first colon. */
> +      protector_args = first_separator + 1;
> +    }
> +
> +  /* Try to find a key protector with the specified name. */
> +  protector = grub_named_list_find (GRUB_AS_NAMED_LIST (grub_key_protectors),
> +                                    args);
> +  if (!protector)
> +    return GRUB_ERR_OUT_OF_RANGE;
> +
> +  /* 'protector_args' may be NULL. */
> +  return protector->recover_key (protector_args, key, key_size);
> +}
> diff --git a/include/grub/protector.h b/include/grub/protector.h
> new file mode 100644
> index 0000000..d445a33
> --- /dev/null
> +++ b/include/grub/protector.h
> @@ -0,0 +1,55 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2022 Microsoft Corporation
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#ifndef GRUB_PROTECTOR_HEADER
> +#define GRUB_PROTECTOR_HEADER 1
> +
> +#include <grub/err.h>
> +#include <grub/types.h>
> +
> +enum grub_key_protector_flags
> +  {
> +    GRUB_KEY_PROTECTOR_FLAG_NONE = 0,
> +    GRUB_KEY_PROTECTOR_FLAG_REPEATABLE = 1 << 0
> +  };
> +
> +struct grub_key_protector
> +{
> +  struct grub_key_protector *next;
> +  struct grub_key_protector **prev;
> +
> +  const char *name;
> +  enum grub_key_protector_flags flags;
> +
> +  grub_err_t (*recover_key) (char *args, grub_uint8_t **key,
> +                             grub_size_t *key_size);
> +};
> +
> +extern struct grub_key_protector *EXPORT_VAR (grub_key_protectors);
> +
> +grub_err_t
> +EXPORT_FUNC (grub_key_protector_register) (struct grub_key_protector *protector);
> +
> +grub_err_t
> +EXPORT_FUNC (grub_key_protector_unregister) (struct grub_key_protector *protector);
> +
> +grub_err_t
> +EXPORT_FUNC (grub_key_protector_recover_key) (char args[], grub_uint8_t **key,
> +                                              grub_size_t *key_size);
> +
> +#endif /* ! GRUB_PROTECTOR_HEADER */

Glenn

