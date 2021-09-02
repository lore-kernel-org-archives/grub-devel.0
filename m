Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLl4c-0005sg-6h
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 07:40:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50800)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mLl4Z-0005oX-Rd
 for grub-devel@gnu.org; Thu, 02 Sep 2021 07:40:00 -0400
Received: from mail-ua1-x92e.google.com ([2607:f8b0:4864:20::92e]:43548)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mLl4W-0005O0-Vz
 for grub-devel@gnu.org; Thu, 02 Sep 2021 07:39:58 -0400
Received: by mail-ua1-x92e.google.com with SMTP id j31so718353uad.10
 for <grub-devel@gnu.org>; Thu, 02 Sep 2021 04:39:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=bFlzq1UreVql7YJl0CDolh2xodXzrJnC7QK9wJxF3Iw=;
 b=IsHBfau4bTTxIIIoM7Vqa1YCCKWDqOeNJ/cnOFq6jRHVESbxFiOzkSGEkAFhsdcFrc
 NBmMCVumt1JtQI/DzzpG/Ux+iaV9OKm1MH4Y/cQGBdBoQagpYdtrcjQpbn2rV7U4ZxZj
 PpF3O6Rkupa7TXbxefVytavmPsfJxMBg/GQr6kjmOeHaGQkwgF9uZmF5vhKX6itGjZH+
 mvqR2QgMhMMyZHvM1f7JzXpvjYNWqdIZ2hRWjPNFWPQ9aHF20IAAIu03JSWtENh31w1e
 LkrLcg5KSdUT8VifirZlXmHTsHlHrR3jhakS78DnSA1wC6RX9lYkgByOcZz/K/HkRkld
 T+8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=bFlzq1UreVql7YJl0CDolh2xodXzrJnC7QK9wJxF3Iw=;
 b=Ou7hGBHokSwcna4/Viq0Du6Q8uZpEFf4DkYWzAd8/8ka3xzkLlrnagIDB7I3aoh4Is
 1rQAth8+MRe6KuunJ3oBIIR8tK909lz0XcxqnxtbsgnV5Jeu4R3Gl7jmTLBuTvruKfbh
 Vl+unr75uiiG55nXSt0bB2VlnUKFxEOh13nibyKBaDEECd1zJL3c3KtDBMnl6hrLgDBa
 d+NC3aJWYCqosSaWcaxBTrj3HqX4Z3YyE7DE1XbL290TrQaGVCcuOaaNO31WTStoTfDD
 nIxixWtQ/GoNp+1uFF9fWNzjFlUoQCc/wN/SLRWJmkRJP01zU036HmlV9gr1abo9Q3Rz
 MO5Q==
X-Gm-Message-State: AOAM532oR8m+DVK5YdHcOdWfx10hiFPz9Tz1UC6zCaMptY1rT1Ae1dyt
 +pfYJbre2ioWLIwreg4MaOBrw1zsZVDayuD7zAU=
X-Google-Smtp-Source: ABdhPJzG2N6G98yhWSBbJYovLs/HnEgHw8a8zIld9mTDhw4psiJ8AaDNwwl9yWkodBhx7J+PXh/SiUvoBEln4f3K9Z8=
X-Received: by 2002:ab0:60b5:: with SMTP id f21mr1233627uam.111.1630582794367; 
 Thu, 02 Sep 2021 04:39:54 -0700 (PDT)
MIME-Version: 1.0
References: <20210825133152.1165682-1-e.velu@criteo.com>
 <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
 <20210826132616.dhhiwdowapcolrdr@omega.lan>
 <CAL2JzuzjSN06CmJd_HhF7R5t-CTXo-2XJ0DYEprm=0HiB2hMkA@mail.gmail.com>
 <20210830114850.kemzuknbe4nwzkip@omega.lan>
 <20210901124057.qqmqkjh7k3dkgnsv@tomti.i.net-space.pl>
 <20210902085649.zucibvxhnez2meys@omega.lan>
 <20210902113358.hk4d52v3dowkgwt3@tomti.i.net-space.pl>
In-Reply-To: <20210902113358.hk4d52v3dowkgwt3@tomti.i.net-space.pl>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Thu, 2 Sep 2021 13:39:43 +0200
Message-ID: <CAL2Jzux24bc_sxWyQCmXbf7azEvMXXkq51Kghuim5bUs9Kvmqw@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Carlos Maiolino <cmaiolino@redhat.com>, grub-devel@gnu.org, 
 Erwan Velu <e.velu@criteo.com>, javierm@redhat.com
Content-Type: multipart/alternative; boundary="0000000000003c399105cb01a44b"
Received-SPF: pass client-ip=2607:f8b0:4864:20::92e;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-ua1-x92e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 02 Sep 2021 11:40:00 -0000

--0000000000003c399105cb01a44b
Content-Type: text/plain; charset="UTF-8"

>
> Cool! Thanks a lot!
>
> I have a question about this. Considering the impact of this issue, does
this trigger a point-release of GRUB ?

--0000000000003c399105cb01a44b
Content-Type: text/html; charset="UTF-8"

<div dir="ltr"><div class="gmail_quote"><blockquote class="gmail_quote" style="margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
Cool! Thanks a lot!<br>
<br></blockquote><div>I have a question about this. Considering the impact of this issue, does this trigger a point-release of GRUB ?</div><div> <br></div></div></div>

--0000000000003c399105cb01a44b--

