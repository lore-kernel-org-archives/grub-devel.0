Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXgzt-00020e-P3
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2022 06:49:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59476)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <felipe.contreras@gmail.com>)
 id 1oXgzo-0001yK-Jh
 for grub-devel@gnu.org; Mon, 12 Sep 2022 06:48:57 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:37643)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <felipe.contreras@gmail.com>)
 id 1oXgzm-0002om-B5
 for grub-devel@gnu.org; Mon, 12 Sep 2022 06:48:55 -0400
Received: by mail-ed1-x533.google.com with SMTP id a41so256459edf.4
 for <grub-devel@gnu.org>; Mon, 12 Sep 2022 03:48:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date;
 bh=q3w+NihtdfautgK8lvWTrB6NOgJv3BUF7lpHh0l7gmY=;
 b=G87VFjvrOzuT2thUzSFmOr9aRsS7kA0CSyCuvcHRDdt745ukb+8iataEgSZpcdBFFK
 Gwf566H+/4i7EwLqBF58sER4Z0nUg1MWJVqJML9W96tASNCfftYKpE5qDr95KPh3GysX
 ubfmS4PQ6fC3Ns72D9BN4sfCvHWSsvFvjYHalRrVdtTiHrdcuQgAtS/ad6K2O46tDsj8
 nS/ggsZ+ofQbAnA+UtiNQXrDDjy/qnM5dc00gdo6esUKvpKbGc36OH5h9A3z/etltRW6
 IGZUthsxmQV+iQS7V7nxnQY4fJslx26V9rOq81Bl41lrKoabjkjd2SrQjue/+6Ihx7Df
 5z6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date;
 bh=q3w+NihtdfautgK8lvWTrB6NOgJv3BUF7lpHh0l7gmY=;
 b=sEK+YLF9JIjXu4Jb383SVI5sVtXpFZJfwGBCg/oO6k6uWph5TIF/FEfEqBhA3V+A7R
 YEwka8Xkw8hysxqXlZ7dVnMJnPglEUifmbqXYZXvCT5LNgM1VRjPhiBrbsO6IEHCiSfR
 IVnCN4Gj853medke2idksip9Gp2amPielv1B7jt2XPJrg4v2ncsUrMI5T6OTVvRdbvXP
 LHc666LyARwz2GGTWPor4BoH1JogzzlKvVGBHAmPY4GIRgPXKMBwFxywTKnikR9+zpSo
 t4i3KA765j7d0ly5F7ER5wrTcseva6j+qIFG+jTPTAeiWed54YZe7rVciQXJ0BP2yOX0
 K9Pg==
X-Gm-Message-State: ACgBeo0dUZIUsp105eirhYrMvNsJ6JFySl5vfHtyOHBLgBVgbczc3hiH
 4HcbXZHTsMmzpat4qeigmeyuSW71+NlD9COfCcs=
X-Google-Smtp-Source: AA6agR40cl9YWuXjvp1PK9xI5sRnsQDOKxvXO2l420foy73QfxpAN57IbrJwAkRlTrz2K+AAHMQzElA1OwdfvqB81No=
X-Received: by 2002:aa7:cc8a:0:b0:446:7668:2969 with SMTP id
 p10-20020aa7cc8a000000b0044676682969mr5511016edt.206.1662979731715; Mon, 12
 Sep 2022 03:48:51 -0700 (PDT)
MIME-Version: 1.0
References: <20220910144833.2986-1-felipe.contreras@gmail.com>
 <jlgsfkwubv0.fsf@redhat.com>
In-Reply-To: <jlgsfkwubv0.fsf@redhat.com>
From: Felipe Contreras <felipe.contreras@gmail.com>
Date: Mon, 12 Sep 2022 05:48:40 -0500
Message-ID: <CAMP44s38hqVm4SN3wCoKgdnPbbAv9EbFjbij0p2c1=ee6C_EgQ@mail.gmail.com>
Subject: Re: [PATCH] efi: add feature_efifwsetup_check
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, Javier Martinez Canillas <javierm@redhat.com>, 
 Dimitri John Ledkov <xnox@ubuntu.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=felipe.contreras@gmail.com; helo=mail-ed1-x533.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-List-Received-Date: Mon, 12 Sep 2022 10:48:57 -0000

On Mon, Sep 12, 2022 at 5:27 AM Robbie Harwood <rharwood@redhat.com> wrote:
>
> Felipe Contreras <felipe.contreras@gmail.com> writes:
>
> > In commit 26031d3b1 (efi: Don't display a uefi-firmware entry if it's
> > not supported, 2022-08-18) an unconditional call to `fwsetup
> > --is-supported` was added which causes the system to reboot if
> > `grub-install` hasn't been run because `fwsetup` doesn't have the new
> > option.
> >
> > This is a huge regression.
> >
> > To make sure `fwsetup --is-supported` works we add a new feature that
> > only newer GRUB installations have: feature_efifwsetup_check.
> >
> > If the feature is available the current behavior is maintained (`fwsetup
> > --is-supported`) but if it's not available the behavior before 26031d3b1
> > is maintained (unconditionally show the menu entry on EFI platforms).
> >
> > Also do this only on the EFI platform as Dimitri John Ledkov suggested.
> >
> > Cc: Javier Martinez Canillas <javierm@redhat.com>
> > Cc: Robbie Harwood <rharwood@redhat.com>
> > Cc: Dimitri John Ledkov <xnox@ubuntu.com>
> > Signed-off-by: Felipe Contreras <felipe.contreras@gmail.com>
> > ---
> >  grub-core/normal/main.c         |  2 +-
> >  util/grub.d/30_uefi-firmware.in | 16 +++++++++++-----
> >  2 files changed, 12 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> > index cb0e8e7fd..072e8e681 100644
> > --- a/grub-core/normal/main.c
> > +++ b/grub-core/normal/main.c
> > @@ -506,7 +506,7 @@ static const char *features[] = {
> >    "feature_chainloader_bpb", "feature_ntldr", "feature_platform_search_hint",
> >    "feature_default_font_path", "feature_all_video_module",
> >    "feature_menuentry_id", "feature_menuentry_options", "feature_200_final",
> > -  "feature_nativedisk_cmd", "feature_timeout_style"
> > +  "feature_nativedisk_cmd", "feature_timeout_style", "feature_efifwsetup_check"
> >  };
> >
> >  GRUB_MOD_INIT(normal)
> > diff --git a/util/grub.d/30_uefi-firmware.in b/util/grub.d/30_uefi-firmware.in
> > index c1731e5bb..c23d84741 100644
> > --- a/util/grub.d/30_uefi-firmware.in
> > +++ b/util/grub.d/30_uefi-firmware.in
> > @@ -31,10 +31,16 @@ LABEL="UEFI Firmware Settings"
> >  gettext_printf "Adding boot menu entry for UEFI Firmware Settings ...\n" >&2
> >
> >  cat << EOF
> > -fwsetup --is-supported
> > -if [ "\$grub_platform" = "efi" -a "\$?" = 0 ]; then
> > -     menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
> > -             fwsetup
> > -     }
> > +if [ "\$grub_platform" = "efi" ]; then
> > +  if [ "\$feature_efifwsetup_check" = "y" ] ; then
> > +    fwsetup --is-supported
> > +  else
> > +    true
> > +  fi
> > +  if [ "\$?" = 0 ]; then
> > +       menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
> > +               fwsetup
> > +       }
> > +  fi
> >  fi
> >  EOF
> > --
> > 2.37.3
>
> Thanks for your interest, but I prefer Javier's proposed approach.

Just to be clear: Javier's patch will *always* show a menu entry for
UEFI firmware UI, even if the machine doesn't support it, so the user
will click the entry, and an error will appear.

And also will make it so nothing uses `fwsetup --is-supported`. Should
the option be removed then?

-- 
Felipe Contreras

