Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o9pdx-0000mt-6Z
	for mharc-grub-devel@gnu.org; Fri, 08 Jul 2022 11:11:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35390)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1o9pdv-0000mi-LK
 for grub-devel@gnu.org; Fri, 08 Jul 2022 11:11:43 -0400
Received: from woodpecker.gentoo.org
 ([2001:470:ea4a:1:5054:ff:fec7:86e4]:40961 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1o9pdr-0000lb-6I
 for grub-devel@gnu.org; Fri, 08 Jul 2022 11:11:43 -0400
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-3137316bb69so200929507b3.10
 for <grub-devel@gnu.org>; Fri, 08 Jul 2022 08:11:31 -0700 (PDT)
X-Gm-Message-State: AJIora+WtDNaW6y/6uVqWyMBymKOBx9My+MvIyNKM8Y4OsOcmMomZ2Ji
 uzlsTIDMbshc7DYPgX0sRBqJUky+Qu5S6aOzyGg=
X-Google-Smtp-Source: AGRyM1vxWwCwN8RnhJ/EekTsuF6WA35GvkOjXLxXQAsF1KcDk+IWIMBvz9T7yvQlLVe2V+60HNOi6Dnbu9e/uQ8E4Ew=
X-Received: by 2002:a81:1443:0:b0:31c:918d:a7b0 with SMTP id
 64-20020a811443000000b0031c918da7b0mr4389423ywu.46.1657293089663; Fri, 08 Jul
 2022 08:11:29 -0700 (PDT)
MIME-Version: 1.0
References: <d700463b3350785961f55a4b4314e0e02549427e.1655244900.git.nvinson234@gmail.com>
 <20220624162850.ahxddr3hld6khxgx@tomti.i.net-space.pl>
 <8ccbc9dc-3327-f2ea-8309-17d88dce67c7@gmail.com>
In-Reply-To: <8ccbc9dc-3327-f2ea-8309-17d88dce67c7@gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Fri, 8 Jul 2022 11:11:18 -0400
X-Gmail-Original-Message-ID: <CAJ0EP43Lno8Auca=55i40v-Jz-bCXKPV5t==TtF69N6B=ThVFA@mail.gmail.com>
Message-ID: <CAJ0EP43Lno8Auca=55i40v-Jz-bCXKPV5t==TtF69N6B=ThVFA@mail.gmail.com>
Subject: Re: [PATCH] configure.ac: warn if stack-protector not allowed
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 08 Jul 2022 15:11:43 -0000

On Fri, Jun 24, 2022 at 2:12 PM Nicholas Vinson <nvinson234@gmail.com> wrote:
>
> On 6/24/22 12:28, Daniel Kiper wrote:
> > Adding Chris...
> >
> > On Tue, Jun 14, 2022 at 06:19:00PM -0400, Nicholas Vinson wrote:
> >> Previous version of configure.ac would error out when
> >> --enable-stack-protector was given and a selected GRUB platform did not
> >> support the flag.  The new behavior is to warn that the flag is not
> >> supported and force disable it for that platform.
> >
> > Could you explain why do we need this change? I think it is safer to
> > fail in this case than warn.
>
> What happened is I tried to modify Gentoo's GRUB ebuild so it would
> unconditionally pass --enable-stack-protector to configure. However, the
> ebuild also has a GRUB_PLATFORMS variable which allows it to build for
> multiple GRUB platforms simultaneously for. For me the value of that
> variable is set to "pc efi-64". Therefore, when I tried to install GRUB
> the build would fail because the GRUB "pc" platform does not support
> --enable-stack-protector.

If desired, I could add a USE flag and associated logic to the Gentoo
ebuild to support this. Please file a bug at https://bugs.gentoo.org/
if that is something you would like to see.

