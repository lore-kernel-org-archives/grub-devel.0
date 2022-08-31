Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTPRK-00030g-90
	for mharc-grub-devel@gnu.org; Wed, 31 Aug 2022 11:15:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42612)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1oTPRD-0002zz-Iv
 for grub-devel@gnu.org; Wed, 31 Aug 2022 11:15:33 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:54238)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1oTPR7-0005yg-N1
 for grub-devel@gnu.org; Wed, 31 Aug 2022 11:15:31 -0400
Received: from mail-io1-f72.google.com (mail-io1-f72.google.com
 [209.85.166.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E09363F486
 for <grub-devel@gnu.org>; Wed, 31 Aug 2022 15:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1661958921;
 bh=DwhdLvJNdBE9olh0H7/yMOajtv7itJn4lhDgE5gAXpU=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=HzxPcSSOdnBbsvhSVwJCvTx7Kae76VLNVgM6pqbhlOPl7zNzbkWVtB7nIikkbqhhQ
 rVTHI7R1BZz9egmRXtxVkl9UNJ+SF/bVr+oNQuf5fuswIUGNTPrHnYkt0CihGNr2Sl
 jipncoW7lECjihfcie2PSZv5nnbseV6DNvBqZtnaAxOW9NkhjdGfC9q6j4WJeZs5qY
 ROwmZo5bcxm22nIRo0tiPAU33P35ubOIBxuM+mG3BMmkXpC8E4H6zuYuP8yABwG+MU
 stkCUW6ItLSOKtrExZhUV3feHbMsFlJ4sqWZKYXrd0vsU8nby6+LobjL5l2CwtUFMq
 KYxCTvij/UPOA==
Received: by mail-io1-f72.google.com with SMTP id
 x9-20020a056602210900b006897b3869e4so8888871iox.16
 for <grub-devel@gnu.org>; Wed, 31 Aug 2022 08:15:21 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc;
 bh=DwhdLvJNdBE9olh0H7/yMOajtv7itJn4lhDgE5gAXpU=;
 b=0+tTLlTwRHiQcrJxfUBel/qfErJcqaLIxyv/sBlZUvwOBdBfERahtG9OTsUs9tQmVc
 gXgnNyDW0DOQ7yTz0WjUdNW1SDeO6rKpHKbwuYy9X3tqiRrrKqKLIkmM66lqMaDHN/B2
 C0QJ9AzQKI+kfku3PEPHqf0/ICzBNzKRyXiAw8ZaB/Dl2BmpqVwuv5eY6waybpvxccMS
 QVWA6X99n242778awXzfy5n3kcuswNmcBiUYCCo3C1quaGxY3Fj7lQ406JA7M9Im/NPA
 y/EVZf8sfqDxGFhTnMyFbAeO9U6rUuxClVHG03MQt5QdbcUyrRmmuvLEAXmlJLHVfqPm
 lzGg==
X-Gm-Message-State: ACgBeo1TArRgXT2S/Hq1prkCS/ger0kznfeWtC+EUmCR+kWylwyrbE0h
 mtVtvtnqd2eTCXW2yX9R2jH2AJ1lFQJ3/7GCNtHJYW56s+LfxSalMncPkvB/05h/h+JxjvR/ndi
 AE6rbDL79HQE+aOro4V8lQDaT3T/z/67uGwjhwcSoYrY8
X-Received: by 2002:a05:6638:3e96:b0:349:d720:7ff4 with SMTP id
 ch22-20020a0566383e9600b00349d7207ff4mr14848149jab.104.1661958919053; 
 Wed, 31 Aug 2022 08:15:19 -0700 (PDT)
X-Google-Smtp-Source: AA6agR5mX7QUfv/+wKRY21BhxFs6oia3LMs5CUYqhjIJEFhu0C8Zm+QVlcUpdDZvZZ+TU3bwa97Km7jAtBqbcBzA8jU=
X-Received: by 2002:a05:6638:3e96:b0:349:d720:7ff4 with SMTP id
 ch22-20020a0566383e9600b00349d7207ff4mr14848141jab.104.1661958918814; Wed, 31
 Aug 2022 08:15:18 -0700 (PDT)
MIME-Version: 1.0
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
In-Reply-To: <jlgtu5tbi6e.fsf@redhat.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Wed, 31 Aug 2022 16:14:42 +0100
Message-ID: <CADWks+bTwMYP4FUnxhOcAGjMF9BU2gdk1hzgDp7mginzTOs19A@mail.gmail.com>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Philip_M=C3=BCller?= <philm@manjaro.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>, 
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 31 Aug 2022 15:15:36 -0000

On Tue, 30 Aug 2022 at 21:22, Robbie Harwood <rharwood@redhat.com> wrote:
>
> Philip M=C3=BCller <philm@manjaro.org> writes:
>
> >> Hello Robbie, hello Daniel,
> >>
> >> with the commit 26031d3b101648352e4e427f04bf69d320088e77
> >> 30_uefi-firmware will always call `fwsetup --is-supported' to check
> >> if the system supports EFI or not. However most installed grub
> >> versions on MBR don't support the '--is-supported' flag and crash the
> >> menu creation routine.
> >>
> >> Arch Linux is tracking the issue here: https://bugs.archlinux.org/task=
/75701
> >>
> >> What would be the best approach with older installations of grub via
> >> grub-install not having to reinstall grub to MBR as some users don't
> >> even know on how to install grub properly as that job a graphical
> >> installer does.
> >
> > Hi all,
>
> Adding grub-devel to CC.
>
> > I looked into the '30_uefi-firmware' changes a little more and also
> > commented my findings at the Arch-Bugtracker:
> > https://bugs.archlinux.org/task/75701#comment210684
> >
> > Before Menu changes we simply had this:
> >
> > ### BEGIN /etc/grub.d/30_uefi-firmware ###
> > menuentry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firmware'=
 {
> >    fwsetup
> > }
> > ### END /etc/grub.d/30_uefi-firmware ###
> >
> > After Menu changes we went to that:
> >
> > ### BEGIN /etc/grub.d/30_uefi-firmware ###
> > fwsetup --is-supported
> > if [ "$grub_platform" =3D "efi" -a "$?" =3D 0 ]; then
> >    menuentry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firmwa=
re' {
> >      fwsetup
> >    }
> > fi

above code looks buggy to me. As far as I understand fwsetup only
works on EFI grub_platform, and thus originally the menu entry and
fwsetup call was scoped under efi platform. thus there should be two
if conditions, not one:

if [ "$grub_platform" =3D "efi" ]; then
fwsetup --is-supported
if [ "$?" =3D 0 ]; then
menuetry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firmware' {
fwsetup
}
fi
fi

This way the code continues to work correctly on bios platforms
(skipped completely), and on EFI like platforms fwsetup menu entry is
only shown if fwsetup --is-supported executes successfully.

the optimisation of having two conditionals evaluated together, whilst
efficient, is wrong given cross grub platform compatibilities desires.

This fwsetup has never before been executed on bios platform, and we
should not be introducing this.

> > ### END /etc/grub.d/30_uefi-firmware ###
> >
> > So 0eb684e8bfb0a9d2d42017a354740be25947babe I get and
> > 26031d3b101648352e4e427f04bf69d320088e77 tries to improve things,
> > however doesn't count in what will happen if 'fwsetup' is not supportin=
g
> > the flag. It may either crash due to
> > 1e79bbfbda24a08cb856ff30f8b1bec460779b91 or start UEFI firmware instead=
.
>
> Why doesn't grub on the MBR get updated when you install a new grub
> package?  That seems like the real issue here - what am I missing?
>
> Regardless, if we can't count on fwsetup being updated, then I think we
> need to go back to the original version of my patch which doesn't have
> --is-supported.
>
> > Simply don't break user-space when older grub got installed to MBR.
> > Somehow this idea needs some more thinking and a solution for that
> > case too.
>
> Sure, what do you suggest?
>
> Be well,
> --Robbie
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
okurrr,

Dimitri

