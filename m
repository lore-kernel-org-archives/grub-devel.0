Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmw3r-0004dG-O4
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2020 04:47:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33708)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kmw3q-0004d7-6c
 for grub-devel@gnu.org; Wed, 09 Dec 2020 04:47:02 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a]:41583)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kmw3o-0006gQ-E2
 for grub-devel@gnu.org; Wed, 09 Dec 2020 04:47:01 -0500
Received: by mail-ed1-x52a.google.com with SMTP id i24so829533edj.8
 for <grub-devel@gnu.org>; Wed, 09 Dec 2020 01:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=cIu+zUw4Op+6scEFPIkTmksZF+CdvIUSZxex8sVFqes=;
 b=iF3yN5+MpPiOTYq5y309lUkfzeN4t5iyq+LKQAZ3Rd28IcAMZFxiKFQiDSDghvARj7
 16nCCadDmZndHUtIzPELnERYQSI2MzShU1irw3gYBb7tuqTaO98IDJDgqP08SjpgbspL
 LlncDpdmr3u2Inuim0cg9by5n/k1JaEreqhWwYeyqUYajAKtVdp6fLEZmRnrTPVEEbQ4
 hfnxzgeZk6eIYYyqbYKkhl2kHPcTFg20tbcE0LpZGVCXrA9ZUyf9OVP1dbStdhOEJhT8
 1rIbX++eFiHyxuR6rqkw+Oh2Hs56uPStH7DHcKtvEFJXCgitlpFmONtFjUYN9kDEQkGU
 /qXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=cIu+zUw4Op+6scEFPIkTmksZF+CdvIUSZxex8sVFqes=;
 b=tHHuSFIfNodrlC3SnUmmCClLZoyIa8GOtnG0KQ2LKEwNQDv4eDiXLvqVf8n2+8TQGB
 xc7k05X1v2GouVQOCHnkgn8CXrLdFrzFGxbi3DHnY+vJHvcxGD/8g9C4qI/A7i+6gV25
 GchG8rhlItsF/ON//vCq0/F/wUtuMWxM9+NNLHHkYZUye/H0ZJDSVJ8tVvkIWkPSdix8
 1+uLnL4p4nbKWxT1P4LCDlhnWKPUvdRK9F73IgWX1i/rVtLTo2encNb1LxO3ffmI8FVc
 ukOzz92wpVyl/qYNIXwtmcz2o//7Oyt+snCuufaAjoNoXGVLADsYP6LMG6BU+m58HbjG
 4Rrg==
X-Gm-Message-State: AOAM531y8kuwMblGdk7lSibGLyiIBt/AkrT6tpW9/NHfdD0HdDzYr8ab
 jPyLCTs7HSQbLk/0pMknviPC08BM7olsCoKt3sUDi84V0ZZiXw==
X-Google-Smtp-Source: ABdhPJwTaRI4QchwBz2v9OKgOvQ9ytNJtjYZQBLJ1j6VcS5ygG3FmC+k4c2ag9gGxER+3MNBlSFMvMfTTHArsFURgu4=
X-Received: by 2002:a50:f9cc:: with SMTP id a12mr1158614edq.335.1607507218009; 
 Wed, 09 Dec 2020 01:46:58 -0800 (PST)
MIME-Version: 1.0
References: <20201205063355.3e8b9ce5@crass-HP-ZBook-15-G2>
In-Reply-To: <20201205063355.3e8b9ce5@crass-HP-ZBook-15-G2>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 9 Dec 2020 10:46:45 +0100
Message-ID: <CAEaD8JOgcYOSJ07eATG+xHyHvCQyvm0WCxphepe-0AhccB3eyA@mail.gmail.com>
Subject: Re: Mips-arc tests ever work?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000b4136c05b604f089"
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 09 Dec 2020 09:47:02 -0000

--000000000000b4136c05b604f089
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I have added -M indy in my own branch but never released it

=D1=81=D0=B1, 5 =D0=B4=D0=B5=D0=BA. 2020 =D0=B3., 13:34 Glenn Washburn <dev=
elopment@efficientek.com>:

> Hi,
>
> I'm looking into getting grub qemu testing working for the "mis-arc"
> target. Is anyone running these tests successfully?  In grub-shell that
> target passed the -M indy arguments to qemu.  qemu-system-mips64 is
> saying that that is an invalid machine type.  The available machine
> types are magnum, malta, mips, mipssim, none, and pica61.  The indy
> machine type appears to not be available since at least qemu 2.5,
> perhaps it was dropped some time ago?  According to wikipedia the SGI
> Indy originally used R4k processors.  So would machine type mips be the
> one to use since its description says "mips r4k platform"?  But then
> why wouldn't it already use that machine type like the target
> "mips-qemu_mips"?
>
> So can anyone familiar with this tell me an appropriate machine type of
> the above listed to use instead of indy?  Perhaps Vladimir who
> committed that code can chime in?
>
> Thanks,
> Glenn
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b4136c05b604f089
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I have added -M indy in my own branch but never released =
it</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr=
">=D1=81=D0=B1, 5 =D0=B4=D0=B5=D0=BA. 2020 =D0=B3., 13:34 Glenn Washburn &l=
t;<a href=3D"mailto:development@efficientek.com">development@efficientek.co=
m</a>&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
I&#39;m looking into getting grub qemu testing working for the &quot;mis-ar=
c&quot;<br>
target. Is anyone running these tests successfully?=C2=A0 In grub-shell tha=
t<br>
target passed the -M indy arguments to qemu.=C2=A0 qemu-system-mips64 is<br=
>
saying that that is an invalid machine type.=C2=A0 The available machine<br=
>
types are magnum, malta, mips, mipssim, none, and pica61.=C2=A0 The indy<br=
>
machine type appears to not be available since at least qemu 2.5,<br>
perhaps it was dropped some time ago?=C2=A0 According to wikipedia the SGI<=
br>
Indy originally used R4k processors.=C2=A0 So would machine type mips be th=
e<br>
one to use since its description says &quot;mips r4k platform&quot;?=C2=A0 =
But then<br>
why wouldn&#39;t it already use that machine type like the target<br>
&quot;mips-qemu_mips&quot;?<br>
<br>
So can anyone familiar with this tell me an appropriate machine type of<br>
the above listed to use instead of indy?=C2=A0 Perhaps Vladimir who<br>
committed that code can chime in?<br>
<br>
Thanks,<br>
Glenn<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000b4136c05b604f089--

