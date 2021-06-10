Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lrK9o-0002qt-G7
	for mharc-grub-devel@gnu.org; Thu, 10 Jun 2021 08:51:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32968)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1lrK9n-0002oY-3D
 for grub-devel@gnu.org; Thu, 10 Jun 2021 08:51:35 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:36988)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dimitri.ledkov@canonical.com>) id 1lrK9k-00019m-W1
 for grub-devel@gnu.org; Thu, 10 Jun 2021 08:51:34 -0400
Received: from mail-io1-f72.google.com ([209.85.166.72])
 by youngberry.canonical.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.93)
 (envelope-from <dimitri.ledkov@canonical.com>) id 1lrK9d-0003VY-Rp
 for grub-devel@gnu.org; Thu, 10 Jun 2021 12:51:25 +0000
Received: by mail-io1-f72.google.com with SMTP id
 u15-20020a6b490f0000b0290447d9583f14so16955044iob.20
 for <grub-devel@gnu.org>; Thu, 10 Jun 2021 05:51:25 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=mMORZ6m7mTqWR6WCWcEqIkdizRIcN9reKvcntRVFAfc=;
 b=nJi3ZQZvhkszAE/8cxF+szqW60KNpLI93QFW/HwOjxtiBu/EVUhuXiB+1ihaj5GKzt
 BPJ47tXJH3/evAVMHdm1lKEzZBFireZI/BxxMdrraOHFnOghbaZp2PDN+uOtZqlNeKO9
 EAOlq178iEpaHWeitfjGO5edZsPGCuWaUrvhyYzWFUnkH7z5Blh8MXoUQ2f9F6VUVLRx
 K1YIrofHHCqeMn5o7jQrA6JaGAcLKmWPZ4d+BxUkvyfNMavu01+HZBjdTMmJLEFatNH9
 LJjtKIJxoa0Vy2Sdvr2tfOuIGD4qj6kwMu0rpdrhsx/7zhTSuI6KYnKCJZGXM7NgD/c6
 2/nQ==
X-Gm-Message-State: AOAM533RVArLDvQ2yCp2Pjxy5Gtby0rSazHPBtbgxT9pwZhkFI0rPwRy
 Pe+bvk908w80CPaXoBeEtXIwRtuHCpgrkWM7fVdC2cM51g/IVQFvgQmmUP5DU7papLHMpeSBj8G
 oomzigw62qo3HJ5B6v+fzXbT5Y4VecOYdrtVeRD3ttR/z
X-Received: by 2002:a05:6602:140e:: with SMTP id
 t14mr3780750iov.42.1623329484724; 
 Thu, 10 Jun 2021 05:51:24 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJy+R3QwZb0UPm3ZTZHUup2Fhs9tkkHHRlz4CR2Lren5TDphn20x3/w3KtoMdI84/G7cEn+AdwtTxeVUmalKP6s=
X-Received: by 2002:a05:6602:140e:: with SMTP id
 t14mr3780734iov.42.1623329484443; 
 Thu, 10 Jun 2021 05:51:24 -0700 (PDT)
MIME-Version: 1.0
References: <20201207233713.14617-1-mcroce@linux.microsoft.com>
In-Reply-To: <20201207233713.14617-1-mcroce@linux.microsoft.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Thu, 10 Jun 2021 13:50:48 +0100
Message-ID: <CADWks+ac-QGLf9XfMVMJ9m7BUiwqPYBO97QuYvpP+W_fx6P5kQ@mail.gmail.com>
Subject: Re: [PATCH] templates: allow loading a Device Tree file from user conf
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=dimitri.ledkov@canonical.com; helo=youngberry.canonical.com
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 10 Jun 2021 12:51:35 -0000

Hi,

I have proposed a more generic patch to handle devicetree stanaza
before see https://lists.gnu.org/archive/html/grub-devel/2019-05/msg00121.html

Fedora separately ships a similarish patch as well

I have no idea why many distributions ship integration to generate
devicetree commands in grub.cfg and yet such patch is not yet in
upstream grub.

I recommend you to look at Ubuntu or Fedora patches to handle
devicetree command generation.

On Mon, Dec 7, 2020 at 11:37 PM Matteo Croce <mcroce@linux.microsoft.com> wrote:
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
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards,

Dimitri.

