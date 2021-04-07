Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUF8R-0005Nd-7i
	for mharc-grub-devel@gnu.org; Wed, 07 Apr 2021 16:50:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37906)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lUF8P-0005LC-4J
 for grub-devel@gnu.org; Wed, 07 Apr 2021 16:50:45 -0400
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e]:46775)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lUF8M-0004al-UQ
 for grub-devel@gnu.org; Wed, 07 Apr 2021 16:50:44 -0400
Received: by mail-oo1-xc2e.google.com with SMTP id
 125-20020a4a1a830000b02901b6a144a417so4853648oof.13
 for <grub-devel@gnu.org>; Wed, 07 Apr 2021 13:50:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=ChINn1Q9RhQdEt3XMQ9k5f2V28S3yNcE1R7bx8iCIOI=;
 b=JikbZSPt78h7m0dgIM/Lu8u5bNwDgR5RmrcPFcpDHKtiTCVgKvKEPddWPKJH7l9a53
 Y5VorZD9V33/AulXpN5P9Kz5norpmWvu4/hywLzIjFjCD8IUmIdC8Hknqfmsw1rJyjEM
 UrdTwjIs68y21AqpiJvQ+21Mc/Utuye7h5Q/1SOr3PW8qmYT4iCgtd37IrYfajgZmGHV
 il3SwSOT3eq+5xPYmOaXhrQGNFRE7xGrTVW9jU1yUvlfO7ACy37+3tz7oyQU+Rtb5Bwc
 fWeUzz4s8kyL2ufI/neH8XDpBwXcwgrKpeiaa9pLaffpuf/QOw8YSuejgzj548TKPWsO
 WkSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=ChINn1Q9RhQdEt3XMQ9k5f2V28S3yNcE1R7bx8iCIOI=;
 b=mdeLL1jxB/T2wNsv+pwNFhzecJqfhereViraMYh/IRYox2CLJygy9qhFhNRD4OAmAD
 Rkshb65+rDLqbyFdBaToMpw6eoaGOYrd46Sj7Q+iafo4s9hiuhYM5lBePwuR/SJAAopy
 owMhm8ndw2RKfu14ZaVqT+9Zb2aFr6Z2o30e+nmTZpYnEfslkQG47HnZwqjF9Pr7mO0E
 zkdsqhkBUN6q/UimyoId7R79s4eyEtrYSdlGBK4kk9sj749Oo+3+gmJnUMq9CxZBW243
 9icnh0zKC4sLYm6u7Lch/PCJJH0oNEYrQAvijs4bu/YYOsVf1HgbYK92gVc5gJ6rESzv
 t0LQ==
X-Gm-Message-State: AOAM530epx7ejMr0UApfTtlIBQBeIcfSKmMwzmUSuT0P4usx8MsFVIEe
 S4hjx7Krw46GpgpwU8sTcPWjs2hSijw9Aw==
X-Google-Smtp-Source: ABdhPJw3LluzUGGzh0aIjj1w7lge3T8E6E5taFNiGxzgNiZ3+yIZDyTosnvKGjNg9tjf+UsibTajSg==
X-Received: by 2002:a4a:e615:: with SMTP id f21mr4433293oot.91.1617828638712; 
 Wed, 07 Apr 2021 13:50:38 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:ab16:db00:8318:3d36:3347:eb95])
 by smtp.gmail.com with ESMTPSA id z17sm5645511ote.77.2021.04.07.13.50.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 07 Apr 2021 13:50:38 -0700 (PDT)
Date: Wed, 7 Apr 2021 15:50:32 -0500
From: Glenn Washburn <development@efficientek.com>
To: Andrew Cooper via Grub-devel <grub-devel@gnu.org>
Cc: Roger Pau =?UTF-8?B?TW9ubsOp?= <roger.pau@citrix.com>, Jan Beulich
 <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, Roman
 Shaposhnik <roman@zededa.com>, Xen-devel <xen-devel@lists.xenproject.org>
Subject: Re: multiboot2 and module2 boot issues via GRUB2
Message-ID: <20210407155032.6a83d0cb@crass-HP-ZBook-15-G2>
In-Reply-To: <a8c7fb60-7a95-1a99-4005-b04bcac4c2be@citrix.com>
References: <CAMmSBy8Wpwgj3V0U8OhsZCgyAxOjTeHDMt-Vw+om1koopmxTsg@mail.gmail.com>
 <23baec07-a3ae-949a-a1fb-09100efd53e5@citrix.com>
 <CAMmSBy96=FwR0zZy199e0YhFefgZj_PFOMiaB2nKjqdQvKufow@mail.gmail.com>
 <b5ed3a53-5152-aba1-820d-ccab72a82c61@suse.com>
 <YGWH89ubVe104Tnl@Air-de-Roger>
 <a8c7fb60-7a95-1a99-4005-b04bcac4c2be@citrix.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2e;
 envelope-from=development@efficientek.com; helo=mail-oo1-xc2e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 07 Apr 2021 20:50:45 -0000

On Thu, 1 Apr 2021 20:43:46 +0100
Andrew Cooper via Grub-devel <grub-devel@gnu.org> wrote:

> On 01/04/2021 09:44, Roger Pau Monn=C3=A9 wrote:
> > On Thu, Apr 01, 2021 at 09:31:07AM +0200, Jan Beulich wrote:
> >> On 01.04.2021 03:06, Roman Shaposhnik wrote:
> >>> And the obvious next question: is my EVE usecase esoteric enough
> >>> that I should just go ahead and do a custom GRUB patch or is
> >>> there a more general interest in this?
> >> Not sure if it ought to be a grub patch - the issue could as well
> >> be dealt with in Xen, by concatenating modules to form a monolithic
> >> initrd.
> > I would rather have it done in the loader than Xen, mostly because
> > it's a Linux boot specific format, and hence I don't think Xen
> > should have any knowledge about it.
> >
> > If it turns out to be impossible to implement on the loader side we
> > should consider doing it in Xen, but that's not my first option.
>=20
> Concatenating random things which may or may not be initrds is
> absolutely not something Xen should do.=C2=A0 We don't have enough context
> to do it safely/sensibly.
>=20
> Honestly, I like the idea of supporting something like this generally
> in grub.=C2=A0 Linux already commonly has initrd preparation prepending an
> uncompressed microcode CPIO archive, and I can see a usability
> advantage from maintaining the initrd fragments separately.
>=20
> Looking at the grub manual, this behaviour of the `initrd` command
> isn't even documented.=C2=A0 Perhaps that should be fixed first, and then
> maybe `module2_multi` added too?

If you mean that the concatenation of multiple initrds by the `initrd`
command isn't documented (not sure that's the behavior your'r referring
to), it actually has been recently documented (by me) and is in master.
You're probably looking at the last release (2.04) documentation, in
which it is indeed not documented. This should change soon after
release and the documentation gets updated accordingly.

Glenn

