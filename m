Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1BHK-0007zr-Mg
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 14:28:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41666)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1BHG-0007zd-O7
 for grub-devel@gnu.org; Tue, 14 Jun 2022 14:28:34 -0400
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a]:33377)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1BHE-0000W0-9z
 for grub-devel@gnu.org; Tue, 14 Jun 2022 14:28:34 -0400
Received: by mail-qv1-xf2a.google.com with SMTP id 89so7098077qvc.0
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 11:28:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=QhXgEnJbNfHkD5CE3RH4Nej+RuHBkorHVz5XYGZ7IFo=;
 b=hrJKXMmgSHYNF9fKF5voaPkpQMtj7m1WUqzwrqIP3hbCLJDYgge/iB+MESPMWQvOfZ
 sTJEXKMzjQ9OoQ3H+NXFMZxb3Dma10ASDmSoJYnXe0YeotsDYAN/47bBzrfv0ZQf/a1W
 5pw+K8n/giqGhWintcpMg7l0hEnrLFcU/wi6HAh9ly1i9ZfPhanIbU88w3YUTAlG+GSJ
 5CeF1j4peLf163YJzSLPQ6myRkzHJ7uYsreUVsguOg7fu4J5mHfXnWSzLMNihMPMpSIU
 LmUzTHCMsPxCbaB6syKpO6YUCO5czDQTXvP5aFIMDAQP5CeXGGhGEgtxvZW+wMb4pBdb
 gAKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=QhXgEnJbNfHkD5CE3RH4Nej+RuHBkorHVz5XYGZ7IFo=;
 b=B9OYYOAb180/n0OweeAA7i6DjWMpzx3oVfEVY51Q3iKdgFUw5uZExScsOs2KPhEVpD
 Oo2K+pUMxueyO9TiWB8L0APMoVwhFlGeLjgtVmGDMfQ3c6z8uM6BBu1RFUwgzP0QWmRK
 UhA2kw5WIQ0C9wQeq8sImbUZy6jOIhpkQ5RtPZFrY0jagxQvPjlahSsyTAKxJUllODPj
 SldY0tQUkl/Fh02eK4GCBQNl34cdAyT5mAgtkE1q2fapGvd9aBgkj7oeq+4Rq7EzOgm8
 SEohOhDC0vQXr8Y/t6F8yh9/fCWfWf2FGWImKXIv8mBI6rJd5Qd4sx9Dy6cEjo5xeyUP
 Cnsg==
X-Gm-Message-State: AJIora9r+Ip+QM4hxwdi/4VzgsVbDNEGDddge3RVYctXbYTsTFBYKbVf
 QfBaNa+Q9NQ+51PtQWOEiX+a/TFoKJP+dQ==
X-Google-Smtp-Source: AGRyM1vRcnuy624SWbI7H9cnQe+nOHNiHwP4csrx+MoTbG+qbjVhK0rbGhosGfkezih3DhzbfSkcwg==
X-Received: by 2002:a05:6214:2a46:b0:46b:bacd:df1f with SMTP id
 jf6-20020a0562142a4600b0046bbacddf1fmr4970797qvb.3.1655231310846; 
 Tue, 14 Jun 2022 11:28:30 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 o7-20020ac841c7000000b0030515120916sm7447015qtm.44.2022.06.14.11.28.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Jun 2022 11:28:30 -0700 (PDT)
Date: Tue, 14 Jun 2022 13:28:22 -0500
From: Glenn Washburn <development@efficientek.com>
To: Josselin Poiret <dev@jpoiret.xyz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 2/2] devmapper/getroot: Set up cheated LUKS2
 cryptodisk mount from DM parameters
Message-ID: <20220614132822.6513098f@crass-HP-ZBook-15-G2>
In-Reply-To: <20220614134730.7439-3-dev@jpoiret.xyz>
References: <20220520192035.313b5ede@crass-HP-ZBook-15-G2>
 <20220614134730.7439-1-dev@jpoiret.xyz>
 <20220614134730.7439-3-dev@jpoiret.xyz>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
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
X-List-Received-Date: Tue, 14 Jun 2022 18:28:36 -0000

On Tue, 14 Jun 2022 15:47:30 +0200
Josselin Poiret <dev@jpoiret.xyz> wrote:

> This lets a LUKS2 cryptodisk have its cipher and hash filled out,
> otherwise they wouldn't be initialized if cheat mounted.
> ---
>  grub-core/osdep/devmapper/getroot.c | 91 ++++++++++++++++++++++++++++-
>  1 file changed, 90 insertions(+), 1 deletion(-)
> 
> diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmapper/getroot.c
> index 2bf4264cf..ac90761ea 100644
> --- a/grub-core/osdep/devmapper/getroot.c
> +++ b/grub-core/osdep/devmapper/getroot.c
> @@ -51,6 +51,8 @@
>  #include <grub/emu/misc.h>
>  #include <grub/emu/hostdisk.h>
>  
> +#include <grub/cryptodisk.h>
> +
>  static int
>  grub_util_open_dm (const char *os_dev, struct dm_tree **tree,
>  		   struct dm_tree_node **node)
> @@ -186,7 +188,6 @@ grub_util_pull_devmapper (const char *os_dev)
>        && lastsubdev)
>      {
>        char *grdev = grub_util_get_grub_dev (lastsubdev);
> -      dm_tree_free (tree);
>        if (grdev)
>  	{
>  	  grub_err_t err;
> @@ -194,7 +195,95 @@ grub_util_pull_devmapper (const char *os_dev)
>  	  if (err)
>  	    grub_util_error (_("can't mount encrypted volume `%s': %s"),
>  			     lastsubdev, grub_errmsg);
> +          if (strncmp (uuid, "CRYPT-LUKS2-", sizeof ("CRYPT-LUKS2-") - 1) == 0)
> +            {
> +              /* set LUKS2 cipher from dm parameters, since it is not
> +               * possible to determine the correct one without
> +               * unlocking, as there might be multiple segments.
> +               */
> +              grub_disk_t source;
> +              grub_cryptodisk_t cryptodisk;
> +              grub_addr_t start, length;
> +              char *target_type;
> +              char *params;
> +              const char *name;
> +              char *cipher, *cipher_mode;
> +              struct dm_task *dmt;
> +              char *seek_head, *c;
> +              unsigned int remaining;
> +
> +              source = grub_disk_open (grdev);
> +              cryptodisk = grub_cryptodisk_get_by_source_disk (source);
> +              grub_disk_close (source);
> +
> +              name = dm_tree_node_get_name (node);
> +
> +              grub_util_info ("populating parameters of cryptomount `%s' from DM device `%s'",
> +                              uuid, name);
> +
> +              dmt = dm_task_create (DM_DEVICE_TABLE);
> +              if (dmt == 0)
> +                grub_util_error (_("can't create dm task DM_DEVICE_TABLE"));
> +              if (dm_task_set_name (dmt, name) == 0)
> +                grub_util_error (_("can't set dm task name to `%s'"), name);
> +              if (dm_task_run (dmt) == 0)
> +                grub_util_error (_("can't run dm task for `%s'"), name);
> +              /* dm_get_next_target doesn't have any error modes, everything has
> +               * been handled by dm_task_run.
> +               */
> +              dm_get_next_target (dmt, NULL, &start, &length,
> +                                  &target_type, &params);
> +              if (strncmp (target_type, "crypt", sizeof ("crypt")) != 0)
> +                grub_util_error (_("dm target of type `%s' is not `crypt'"),
> +                                 target_type);
> +
> +              /* dm target parameters for dm-crypt is
> +               * <cipher> <key> <iv_offset> <device path> <offset> [<#opt_params> <opt_param1> ...]
> +               */
> +              c = params;
> +              remaining = grub_strlen (c);
> +
> +              /* first, get the cipher name from the cipher */
> +              if (!(seek_head = grub_memchr (c, '-', remaining)))
> +                grub_util_error (_("can't get cipher from dm-crypt parameters `%s'"),
> +                                 params);
> +              cipher = grub_strndup (c, seek_head - c);
> +              remaining -= seek_head - c + 1;
> +              c = seek_head + 1;
> +
> +              /* now, the cipher mode */
> +              if (!(seek_head = grub_memchr (c, ' ', remaining)))
> +                grub_util_error (_("can't get cipher mode from dm-crypt parameters `%s'"),
> +                                 params);
> +              cipher_mode = grub_strndup (c, seek_head - c);
> +              remaining -= seek_head - c + 1;
> +              c = seek_head + 1;
> +
> +              err = grub_cryptodisk_setcipher (cryptodisk, cipher, cipher_mode);
> +              if (err)
> +                {
> +                  grub_util_error (_("can't set cipher of cryptodisk `%s' to `%s' with mode `%s'"),
> +                                   uuid, cipher, cipher_mode);
> +                }

One small nit, Daniel will likely request that the curly braces be
removed above.

> +
> +              grub_free (cipher);
> +              grub_free (cipher_mode);
> +
> +              /* This is the only hash usable by PBKDF2, and we don't
> +               * have Argon2 support yet, so set it by default,
> +               * otherwise grub-probe would miss the required
> +               * abstraction
> +               */
> +              cryptodisk->hash = grub_crypto_lookup_md_by_name ("sha256");
> +              if (cryptodisk->hash == 0)
> +                {
> +                  grub_util_error (_("can't lookup hash sha256 by name"));
> +                }

Same here for curly braces.

> +
> +              dm_task_destroy (dmt);
> +            }
>  	}
> +      dm_tree_free (tree);
>        grub_free (grdev);
>      }
>    else

Other than that, looks good.

Glenn

