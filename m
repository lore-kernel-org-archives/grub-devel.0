Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lr7Yz-0008Dn-2g
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2021 19:24:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46134)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mcroce@linux.microsoft.com>)
 id 1lr7Yy-0008Df-FQ
 for grub-devel@gnu.org; Wed, 09 Jun 2021 19:24:44 -0400
Received: from linux.microsoft.com ([13.77.154.182]:59606)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mcroce@linux.microsoft.com>) id 1lr7Yw-0006gM-Pi
 for grub-devel@gnu.org; Wed, 09 Jun 2021 19:24:44 -0400
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by linux.microsoft.com (Postfix) with ESMTPSA id B056F20B7188
 for <grub-devel@gnu.org>; Wed,  9 Jun 2021 16:24:40 -0700 (PDT)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B056F20B7188
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1623281080;
 bh=gpCQ2lQ7VxLeGoOUyoQJnyF1hzcnmCoL9f764neBDws=;
 h=References:In-Reply-To:From:Date:Subject:To:From;
 b=VzKnGGfi/MqxxlxZlmm/Q/6Xh7n2lfjE0TSXlElvcjWsXl4FDxEMhucB71Wv7lNVa
 TYFJB6sXxoBDaGxvlprH4OLDOH9L4cqx2WDONJFtSIq1G8rHCF9Iveue7vRJk5boTN
 2NYWJ/LjcTPqUZtoMw8ePhHTRjk8vN7ZXfatF4ew=
Received: by mail-pl1-f179.google.com with SMTP id b12so7578906plg.11
 for <grub-devel@gnu.org>; Wed, 09 Jun 2021 16:24:40 -0700 (PDT)
X-Gm-Message-State: AOAM530wdeCU1LEDvX9Mjts5BRaUN69cnGcUBxams5ZNRwP6WiW2bq3S
 NjCYpmNcPy1F5KVR4f8YOnBhd0lmlRxL7IpfO+o=
X-Google-Smtp-Source: ABdhPJz6Hg6Ep5+fxZtGjOgB38RAW65D1yWrs9u44c95BGRV2KocCsfOv0u6T2tsO38Ggs7as6nK0hGhz859DGf3CFI=
X-Received: by 2002:a17:90a:650b:: with SMTP id
 i11mr130317pjj.39.1623281080343; 
 Wed, 09 Jun 2021 16:24:40 -0700 (PDT)
MIME-Version: 1.0
References: <20201207233713.14617-1-mcroce@linux.microsoft.com>
In-Reply-To: <20201207233713.14617-1-mcroce@linux.microsoft.com>
From: Matteo Croce <mcroce@linux.microsoft.com>
Date: Thu, 10 Jun 2021 01:24:04 +0200
X-Gmail-Original-Message-ID: <CAFnufp2P8QHBBTGxU4J2dOiBM8tOYpR5-oxXhtiW=zxZhbLR3g@mail.gmail.com>
Message-ID: <CAFnufp2P8QHBBTGxU4J2dOiBM8tOYpR5-oxXhtiW=zxZhbLR3g@mail.gmail.com>
Subject: Re: [PATCH] templates: allow loading a Device Tree file from user conf
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=mcroce@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -197
X-Spam_score: -19.8
X-Spam_bar: -------------------
X-Spam_report: (-19.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 09 Jun 2021 23:24:44 -0000

On Tue, Dec 8, 2020 at 12:37 AM Matteo Croce <mcroce@linux.microsoft.com> wrote:
>
> From: Matteo Croce <mcroce@microsoft.com>
>
> Some machines rely on Device Tree for hardware discovery, so a
> .dtb file must be passed to the kernel.
>
> GRUB can do this via the `devicetree` command, but it's not possible
> to do this from the user configuration.
>
> Add a GRUB_DEVICETREE_FILE variable which holds the path of the .dtb
> file relative to the boot partition and, if present, adds the
> devicetree command to the menuentry.
>
> Signed-off-by: Matteo Croce <mcroce@microsoft.com>
> ---
>  util/grub-mkconfig.in   | 1 +
>  util/grub.d/10_linux.in | 5 +++++
>  2 files changed, 6 insertions(+)
>
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index d3e879b8e..3e15e6f20 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -228,6 +228,7 @@ export GRUB_DEFAULT \
>    GRUB_CMDLINE_NETBSD \
>    GRUB_CMDLINE_NETBSD_DEFAULT \
>    GRUB_CMDLINE_GNUMACH \
> +  GRUB_DEVICETREE_FILE \
>    GRUB_EARLY_INITRD_LINUX_CUSTOM \
>    GRUB_EARLY_INITRD_LINUX_STOCK \
>    GRUB_TERMINAL_INPUT \
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index e8b01c0d0..fb1bd30f5 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -143,6 +143,11 @@ linux_entry ()
>         echo    '$(echo "$message" | grub_quote)'
>         linux   ${rel_dirname}/${basename} root=${linux_root_device_thisversion} ro ${args}
>  EOF
> +  if [ -n "${GRUB_DEVICETREE_FILE}" ] && test -e "${dirname}/${GRUB_DEVICETREE_FILE}"; then
> +    sed "s/^/$submenu_indentation/" << EOF
> +       devicetree ${rel_dirname}/${GRUB_DEVICETREE_FILE}
> +EOF
> +  fi
>    if test -n "${initrd}" ; then
>      # TRANSLATORS: ramdisk isn't identifier. Should be translated.
>      message="$(gettext_printf "Loading initial ramdisk ...")"
> --
> 2.28.0
>

Hi,

any update on this?

Regards,
-- 
per aspera ad upstream

