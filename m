Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oVKuk-0004v3-Ml
	for mharc-grub-devel@gnu.org; Mon, 05 Sep 2022 18:49:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45986)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oVKui-0004tr-B4
 for grub-devel@gnu.org; Mon, 05 Sep 2022 18:49:56 -0400
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35]:33321)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oVKug-00083E-8S
 for grub-devel@gnu.org; Mon, 05 Sep 2022 18:49:56 -0400
Received: by mail-qv1-xf35.google.com with SMTP id d1so7226045qvs.0
 for <grub-devel@gnu.org>; Mon, 05 Sep 2022 15:49:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date; bh=Tsm5ctnmCcCc0juJ7tHyhPST0gG/kxMZek/7YeXWOLo=;
 b=WfJtLDzyiYTcaNo/PXI+XoGQouGOQ55zStIi2HVP5fej5LvEjoBDpUAB2c5XcMxNKY
 OxfuTG3pK5ju5vrq1zitgMEqwnXFPxDL5GJdmR7LQWFI7/Ifh7HmbV7uTaIcCH9oogH/
 H4MrIa4MeQjW6SAG9oa5bMQMiA225LTytdCaYjjlMeruN1ZiIK0Y4XUa7UG6Ye/VZaN0
 xh1SKpQAcNgJ9UTcKWOhU5vwX/Gxvx5k9fepEdjDzURIZQaUgFzaV2jNA5f7ySZwdhj7
 Ec6OAJNW1oCPXpjI8okToTnHzCj8Xeg4wCrRxSrsU+qN+SJTV4NUqZrfxeJr9qSp/kdz
 QKmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date;
 bh=Tsm5ctnmCcCc0juJ7tHyhPST0gG/kxMZek/7YeXWOLo=;
 b=RpZG3yn3LNP6jS4o58eIzeAHdjtEo700FF8aV6oDbOGWb/GZW52VZgflVtE0NlurmN
 0A8oOqxdvaVrJCVWHwLH+qGv9kOXp/haBcKmuZOjDluYrobxTKCzxhZF+YAV/ce2VweA
 CM7vwgduGmcu8/2tD5Sh1DTHyLimhF/QnDrjg2CPoOZFwGGosfivcb7AXRXRBA4JOo+S
 eyRa1L1wPbG51/1yB40MWt45IILcXduPheSR4RLer5RyvWYqoWoYjebEMHQK9APmAQbp
 KQ1OErU6QvgMvrqpEXgXLSPzq4R58MBsvyhYDdb87PKmKZ4T2WqXjlGyFa1Quvp2a1t8
 V16w==
X-Gm-Message-State: ACgBeo3VZlGvb6UYfHRnKtVq6g2W3lPTcX9BeTHE/hYNAGA89FJySpga
 OeIp4w5hXx5Z/Id5kBsG8brVVA==
X-Google-Smtp-Source: AA6agR6OAuUmta1ZJ3oPKvWZw5T6pqZijfZ4XhDLYCoWjL5kwAKv2IKmpn2gegJxjeX3t9cek4pRlA==
X-Received: by 2002:a05:6214:622:b0:4aa:9e48:d469 with SMTP id
 a2-20020a056214062200b004aa9e48d469mr898570qvx.65.1662418193018; 
 Mon, 05 Sep 2022 15:49:53 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 u17-20020a05620a431100b006b9c355ed75sm9300800qko.70.2022.09.05.15.49.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 Sep 2022 15:49:52 -0700 (PDT)
Date: Mon, 5 Sep 2022 17:49:47 -0500
From: Glenn Washburn <development@efficientek.com>
To: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Philip
 =?UTF-8?B?TcO8bGxlcg==?= <philm@manjaro.org>, Daniel Kiper
 <daniel.kiper@oracle.com>, Javier Martinez Canillas <javierm@redhat.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's
 not supported
Message-ID: <20220905174947.2508aa72@crass-HP-ZBook-15-G2>
In-Reply-To: <CADWks+bTwMYP4FUnxhOcAGjMF9BU2gdk1hzgDp7mginzTOs19A@mail.gmail.com>
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CADWks+bTwMYP4FUnxhOcAGjMF9BU2gdk1hzgDp7mginzTOs19A@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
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
X-List-Received-Date: Mon, 05 Sep 2022 22:49:56 -0000

On Wed, 31 Aug 2022 16:14:42 +0100
Dimitri John Ledkov <dimitri.ledkov@canonical.com> wrote:

> On Tue, 30 Aug 2022 at 21:22, Robbie Harwood <rharwood@redhat.com> wrote:
> >
> > Philip M=C3=BCller <philm@manjaro.org> writes:
> >
> > >> Hello Robbie, hello Daniel,
> > >>
> > >> with the commit 26031d3b101648352e4e427f04bf69d320088e77
> > >> 30_uefi-firmware will always call `fwsetup --is-supported' to check
> > >> if the system supports EFI or not. However most installed grub
> > >> versions on MBR don't support the '--is-supported' flag and crash the
> > >> menu creation routine.
> > >>
> > >> Arch Linux is tracking the issue here: https://bugs.archlinux.org/ta=
sk/75701
> > >>
> > >> What would be the best approach with older installations of grub via
> > >> grub-install not having to reinstall grub to MBR as some users don't
> > >> even know on how to install grub properly as that job a graphical
> > >> installer does.
> > >
> > > Hi all,
> >
> > Adding grub-devel to CC.
> >
> > > I looked into the '30_uefi-firmware' changes a little more and also
> > > commented my findings at the Arch-Bugtracker:
> > > https://bugs.archlinux.org/task/75701#comment210684
> > >
> > > Before Menu changes we simply had this:
> > >
> > > ### BEGIN /etc/grub.d/30_uefi-firmware ###
> > > menuentry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firmwar=
e' {
> > >    fwsetup
> > > }
> > > ### END /etc/grub.d/30_uefi-firmware ###
> > >
> > > After Menu changes we went to that:
> > >
> > > ### BEGIN /etc/grub.d/30_uefi-firmware ###
> > > fwsetup --is-supported
> > > if [ "$grub_platform" =3D "efi" -a "$?" =3D 0 ]; then
> > >    menuentry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firm=
ware' {
> > >      fwsetup
> > >    }
> > > fi
>=20
> above code looks buggy to me. As far as I understand fwsetup only
> works on EFI grub_platform, and thus originally the menu entry and
> fwsetup call was scoped under efi platform. thus there should be two
> if conditions, not one:
>=20
> if [ "$grub_platform" =3D "efi" ]; then
> fwsetup --is-supported
> if [ "$?" =3D 0 ]; then
> menuetry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firmware' {
> fwsetup
> }
> fi
> fi

I agree there's a bug, but I don't think its what is mentioned. The bug
is that $? is not set to 1 when a command does not exist. So in
i386-pc, where there is no fwsetup, executing "fwsetup --is-supported"
will fail because there is no command fwsetup. And $? should be set to
1 in this case, which would allow the existing code to work as expected.

Even if we fix the bug I mention, I support the above suggested change
because its easier to read.

>=20
> This way the code continues to work correctly on bios platforms
> (skipped completely), and on EFI like platforms fwsetup menu entry is
> only shown if fwsetup --is-supported executes successfully.
>=20
> the optimisation of having two conditionals evaluated together, whilst
> efficient, is wrong given cross grub platform compatibilities desires.
>=20
> This fwsetup has never before been executed on bios platform, and we
> should not be introducing this.

And it never will be because its never built for the BIOS platform.
GRUB will error with "error: [16] can't find command `fwsetup'.".

Glenn

>=20
> > > ### END /etc/grub.d/30_uefi-firmware ###
> > >
> > > So 0eb684e8bfb0a9d2d42017a354740be25947babe I get and
> > > 26031d3b101648352e4e427f04bf69d320088e77 tries to improve things,
> > > however doesn't count in what will happen if 'fwsetup' is not support=
ing
> > > the flag. It may either crash due to
> > > 1e79bbfbda24a08cb856ff30f8b1bec460779b91 or start UEFI firmware inste=
ad.
> >
> > Why doesn't grub on the MBR get updated when you install a new grub
> > package?  That seems like the real issue here - what am I missing?
> >
> > Regardless, if we can't count on fwsetup being updated, then I think we
> > need to go back to the original version of my patch which doesn't have
> > --is-supported.
> >
> > > Simply don't break user-space when older grub got installed to MBR.
> > > Somehow this idea needs some more thinking and a solution for that
> > > case too.
> >
> > Sure, what do you suggest?
> >
> > Be well,
> > --Robbie
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20

