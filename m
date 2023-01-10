Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFJEG-0007aW-VG
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 13:20:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFJEE-0007ZE-RL
 for grub-devel@gnu.org; Tue, 10 Jan 2023 13:20:06 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFJEC-0006c5-9V
 for grub-devel@gnu.org; Tue, 10 Jan 2023 13:20:06 -0500
Received: by mail-pj1-x102e.google.com with SMTP id bj3so10052271pjb.0
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 10:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=hauZF/IJlxkklzoqg70kU3EZpc89BOUazCTQ0E7GtEI=;
 b=EpmzJP62cNngtFFtZ3T8n5TZhAsZhA952m84Ug90g+VUhUH3r2besrvmynkLCCPmfM
 m+4xpCa2wp8LhYWMVugSzCJgi2LWESXRp+AmI1KOOExuQ+uk/FEqppQId8OFBZm3Ws7T
 SPyQG/DdPzsYHNtKUIikggtEQA3ARGsuII2g9vhsbaCutpulMU5IA4ZtlbeivRl+Tdci
 ehY8p2wrvOof8bqTbFhz/ipnWvgnhKpfpggrgGZFWUx6z/pnpqcA7y41XqLnjiC1ueOJ
 Fyg4UJVu41JcoGCjkFfAI9dd4PTtmkAOdDAg5t6ZNq4JIRo0LuvTxCtNVE7n2S4UrNGW
 IHXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=hauZF/IJlxkklzoqg70kU3EZpc89BOUazCTQ0E7GtEI=;
 b=Npr9EFZckl1UDLclFCm3I5HvsWPfLfboxh4q14MSJyAoHwxiG7XH3MwrHju52lETMw
 9705faQ2BDbQokp/5+glCSDOh6Rw7vALEhFTy4mw4YPQaa9Zn44bFQ0Y4kH+k07sVL51
 6g7QI5twHsu6fTA+pdIMdl5dWv9QNOnAGNwNQNUNE1CJkkTFLmfMr6zP/UYGLRKcI0iz
 Y5Wcsv70O+DxTXac120lHsike5J8IHrKbzFWm8LqlfbK6507YuHcxIK1eUC2n7WYJqli
 hitYh8BEWgO5vUaM2kCEkeKTVVpYC/72r5leJ8W5OjBEb4PMV7TjsHaLut+nTdRZGTNF
 7PEw==
X-Gm-Message-State: AFqh2krNnMD4pFJURfJ553dlWPA8nTjL7bMV6vTMtiNDfUUcPicPBn/1
 4chbkCpYfu5CRwgdAMSwA3S6HVg90xCYwjcA
X-Google-Smtp-Source: AMrXdXv8IXa4ett5mGX70hGJ1x218p4ixWPvhJLxzWGT5i3VRiYXMiuWFPAZDuO85JCJriWqKLvvDw==
X-Received: by 2002:a17:902:cf41:b0:192:82d4:f9b2 with SMTP id
 e1-20020a170902cf4100b0019282d4f9b2mr56716228plg.7.1673374800627; 
 Tue, 10 Jan 2023 10:20:00 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 l10-20020a170903244a00b0019334350ce6sm4311065pls.244.2023.01.10.10.19.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 10:20:00 -0800 (PST)
Date: Tue, 10 Jan 2023 12:19:53 -0600
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "dkiper@net-space.pl"
 <dkiper@net-space.pl>
Subject: Re: [PATCH v8 1/1] plainmount: Support plain encryption mode
Message-ID: <20230110121953.1bee258e@crass-HP-ZBook-15-G2>
In-Reply-To: <0Qcs75cDPyZfsiuxG6njat8bl8S2RLSEPOyQNBGr3vGUBziWT8GCHRUMp9nrKqqR2J9ThXBQys_UQ21Zkm61j2RNO1fDJp_LttHDm2eqjfI=@fomin.one>
References: <Pian8HpJegzocpJKHjWe98E1W8p1DlME3xI7znFsEdSHczFuhwxc9MpDvocwBzn7F1mFW0D2Lz3ak_Udhq7zguuw2CJ_Ntgy9Z6pVVCW7fY=@fomin.one>
 <20221201150046.093d61f4@crass-HP-ZBook-15-G2>
 <3fIZJQVSGi0Q_eyZ7CvJppLpelCcx9lgm1OeHzGjU2Va9mdeCH-J9TXdebbdgE7PN4s_qDesWKgbXHItgrnT6_HlhUvRt_wYtYEDgnmvjsY=@fomin.one>
 <20221223195447.2c340af9@crass-HP-ZBook-15-G2>
 <20221223200933.3deeaf81@crass-HP-ZBook-15-G2>
 <0Qcs75cDPyZfsiuxG6njat8bl8S2RLSEPOyQNBGr3vGUBziWT8GCHRUMp9nrKqqR2J9ThXBQys_UQ21Zkm61j2RNO1fDJp_LttHDm2eqjfI=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 10 Jan 2023 18:20:07 -0000

On Wed, 28 Dec 2022 18:05:11 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ------- Original Message -------
> On Saturday, December 24th, 2022 at 2:09 AM, Glenn Washburn
> <development@efficientek.com> wrote:
> >=20
> > On Fri, 23 Dec 2022 19:54:47 -0600
> > Glenn Washburn development@efficientek.com wrote:
> >=20
> > > On Fri, 02 Dec 2022 17:11:23 +0000
> > > Maxim Fomin maxim@fomin.one wrote:
> > >=20
> > > > ------- Original Message -------
> > > > On Friday, December 2nd, 2022 at 0:00, Glenn Washburn
> > > > development@efficientek.com wrote:
> > > >=20
> > > > > I'm now compiling this patch and found a few compile issues
> > > > > below. You're compile testing this right?
> > > >=20
> > > > First versions of the patch were tested in pure grub src
> > > > directory. Later I switched to directly making and installing
> > > > GRUB package for my distro using its source script syntax. It
> > > > seems this process was affected by environment options which
> > > > hided these errors/warnings.
> > > >=20
> > > > I test the patch on my two old laptops - one with UEFI BIOS
> > > > (x86_64-efi) and one is pre-UEFI (i386-pc). I was compiling
> > > > i386-pc target too, because otherwise the second laptop was
> > > > unbootable. During i386-pc compilation I noticed some warnings
> > > > related to 'PRIuGRUB_XXX' macros which were absent during efi
> > > > target compilation. I noticed that there are similar warnings
> > > > in other modules and decided that there are issues with
> > > > 'PRIuGRUB_XXX' macros at i386-pc platform at global level. In
> > > > any case, these issues didn't cause compilation fail in my
> > > > working environment because I would not be able to compile and
> > > > boot pre-UEFI lap. Do you use -Werror?
> > >=20
> > > I didn't see this until just now. In case you're still
> > > interested, no I don't use -Werror or any special compiler flags.
> > > And I'm using gcc version 10.2.1 from a Debian 11 container.
> >=20
> >=20
> > Correction, -Werror is being used. Perhaps that's a default compiler
> > flag on Debian systems.
> >=20
> > Glenn
> >=20
>=20
> This explains why you have found these issues. However, it does not
> explain how you can compile grub with -Werror because currently there
> are following warnings in x86_64-efi mode:
> grub-core/lib/libgcrypt-grub/mpi/mpi-internal.h:150:24: warning:
> variable =E2=80=98_ql=E2=80=99 set but not used [-Wunused-but-set-variabl=
e]
> grub-core/lib/libgcrypt-grub/mpi/mpih-div.c:53:9: warning: variable
> =E2=80=98dummy=E2=80=99 set but not used [-Wunused-but-set-variable]

Ok I looked at this a little more, I'm getting these warnings when
compiling the speedtest module. They are not being treated as errors.
By default GRUB will use -Werror when building the target, unless
--disable-werror is specified. However, the gcc command for the
speedtest module doesn't have -Werror but a bunch of -W* and does not
include -Wunused-but-set-variable, which is why the compile doesn't
error. So it seems that -Werror is being changed to constituent -W*
options and some -W* are left out in my case (haven't found where this
happens yet). I'm not setting any CFLAGS that might affect this, are
you? Since, I've not seen anyone else complaining about it here, I
suspect this is something odd about your build environment.

What is your build environment? (distro, GCC version)

>=20
> When I was working with the patch earlier this year I remember having
> these and several more warnings which prevented me from using
> -Werror. Back then I have removed the switch and have forgotten about
> this issue completely.

Did you remove the switch by using the --disable-werror configure
option? If not, how?

Glenn

>=20
> Best regards,
> Maxim Fomin
>=20

