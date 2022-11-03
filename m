Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oqarV-00056H-1u
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2022 10:06:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1oqarT-00054r-Pf
 for grub-devel@gnu.org; Thu, 03 Nov 2022 10:06:28 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1oqarR-0005g1-JY
 for grub-devel@gnu.org; Thu, 03 Nov 2022 10:06:27 -0400
Received: by mail-lj1-x22d.google.com with SMTP id u2so2351225ljl.3
 for <grub-devel@gnu.org>; Thu, 03 Nov 2022 07:06:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=8kZszhgmcYjQ6gUchKXfRhUSuMDHOGOl94z78pVYQkE=;
 b=POMs8wFLyJz0dziT6qgEPF39FXYJUJCVt8YZ9/nGKAsSeslnW616JP4Ld2+SjZmC+A
 p7q/vLeMQ3/jYPJiKtNJ3sRQVsX9X9xXGlT3EDRVK1WN7s7gcvtAONtTVemhjEED6vkd
 6y9GwmwOnrT2KjZ5q8RTQxIzbcr/i5JyKbdn5WUda1RMhrZSfGGfnZNMC23DSxRWFSgZ
 oHln9e653voUp8ihoKGOvBu4iZAaZMGCedz8Gywmn8yplhy4MxMHm7G4Z80CO+lcfoUX
 //RSBWS5uhQFDpVKD5gH1CP8BTH7YZbmjNQRim2DD6YFe2Pv8O4N3RqRuw2bG1VBab32
 BI9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=8kZszhgmcYjQ6gUchKXfRhUSuMDHOGOl94z78pVYQkE=;
 b=v7hxC5TgMvmsiMYlKP0NAnpIU/pUgXoR/H+euM4dh4khpnW4XUk3EppeQ95nFzE8MV
 uh8wpY/K38vhiGaoIKjypdDrsZI2Mise76zIAboeGmeF6aUX8+IQOwI9emgsVBgf9Y9V
 s3l5mIt8YexviRchzHJ4xVxZJl92icZVEBaXPjzDix7kigYWfMd8a0xWaUfBxkSWJUHb
 paynlpbtmLC/23tnxL2ymH2i6o+JVcbdrkYFMLFpE/C+wP37GBcBZvQQ5R/6n7UGC+An
 P4Q0zaoPWY6K8hrpfYSrSoQVpC2IcIDLnlTJ4YPdalgDaB56I5iofZ7egNDg3IWGON0L
 ZVmg==
X-Gm-Message-State: ACrzQf33bXmegbmMetdNlGFx5b/w6OvSq1uDm31/kK0eBEE5OXBH/G5q
 NcEHxR+VobscsYKD2nnXD+WNFdxaqfmTet9sYjhiTw==
X-Google-Smtp-Source: AMsMyM7OAik7N3PE0qgk1/h1ZAM5wY+Bwe1rdE7Rq3jvsK2DmGDzJEL+dHPZMAhLuYF4fvqMn3brobUhzYr9tVW6Z00=
X-Received: by 2002:a05:651c:1a0b:b0:26f:e07e:4eaa with SMTP id
 by11-20020a05651c1a0b00b0026fe07e4eaamr11206390ljb.29.1667484382692; Thu, 03
 Nov 2022 07:06:22 -0700 (PDT)
MIME-Version: 1.0
References: <20221007085030.341045-1-atishp@rivosinc.com>
 <20221010145324.zxuoasdiojx3qx6m@tomti.i.net-space.pl>
 <CAHBxVyGWQU=QzGjsaQhbRG4hyxrGTkUK4MXVkH-O-0sz67C6Mw@mail.gmail.com>
 <20221027191825.xy7q4mdffw5ybbql@tomti.i.net-space.pl>
 <9f22ffb0254b2164d029d55732c1724ca96cf6b0.camel@loongson.cn>
In-Reply-To: <9f22ffb0254b2164d029d55732c1724ca96cf6b0.camel@loongson.cn>
From: Atish Kumar Patra <atishp@rivosinc.com>
Date: Thu, 3 Nov 2022 07:06:11 -0700
Message-ID: <CAHBxVyE+jqs=Rxn_Hf38aXGJwN8ro7U2SxTcTvOvrF7wUoZ7bg@mail.gmail.com>
Subject: Re: [v5 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Ard Biesheuvel <ardb@kernel.org>, 
 Fu Wei <tekkamanninja@gmail.com>, Leif Lindholm <quic_llindhol@quicinc.com>, 
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 Julian Andres Klode <julian.klode@canonical.com>,
 Andreas Schwab <schwab@linux-m68k.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: multipart/alternative; boundary="0000000000004ca34205ec917603"
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=atishp@rivosinc.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 03 Nov 2022 14:06:28 -0000

--0000000000004ca34205ec917603
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 3, 2022 at 4:06 AM Xiaotian Wu <wuxiaotian@loongson.cn> wrote:

> Is there any new message?
>
> =E5=9C=A8 2022-10-27=E6=98=9F=E6=9C=9F=E5=9B=9B=E7=9A=84 21:18 +0200=EF=
=BC=8CDaniel Kiper=E5=86=99=E9=81=93=EF=BC=9A
> > On Mon, Oct 10, 2022 at 11:12:16AM -0700, Atish Kumar Patra wrote:
> > > On Mon, Oct 10, 2022 at 7:54 AM Daniel Kiper <dkiper@net-space.pl>
> > > wrote:
> > >      On Fri, Oct 07, 2022 at 01:50:27AM -0700, Atish Patra wrote:
> > >      > This series unifies the linux loader for ARM64 & RISC-V. The
> > > linux
> > >      loader
> > >      > for ARM64 is pretty much arch independent. Thus, this series
> > > just
> > >      moves
> > >      > it to the common directory and update the make files.
> > >      >
> > >      > This series is rebased on top of Ard's LoadFile2 series[1].
> > >      >
> > >      > The unification effort was a little mess and I was to blame
> > > :(.
> > >      > I started the effort but couldn't follow up after. Nikita
> > > picked it
> > >      up
> > >      > and rebased all the patches along with LoadFile2.
> > >      >
> > >      > However, Nikita did not follow up after v3 as well. Ard
> > > revised his
> > >      > LoadFile2 series few weeks back. As the ocotober deadline
> > > for next
> > >      grub
> > >      > release is closing, I decided to rebase the patches so that
> > > RISC-
> > >      V support
> > >      > can be officially part of the release. Sorry for the mess/
> > >      confusion.
> > >
> > >      No worries, I know how it works. Thank you for rebase.
> > >
> > >      Ard, Atish, your patch series seem to conflict. I think I
> > > would
> > >      review
> > >      and take Atish first. Then Ard would need to rebase. Any
> > > objections?
> > >
> > > I have rebased this series on top of Ard's series already. So I
> > > think it would
> > > be easier if Ard's series
> > > is merged first. As this series has minimal changes, it won't take
> > > much time to
> > > rebase once again
> > > if required.
> >
> > Aitsh, right now Ard's LoadFile2 series is in. Please rebase and
> > repost
> > your patch set.
> >


Arrgh. I completely missed this message. Sorry.
I will send the patches today.


>
> > Daniel
>
>

--0000000000004ca34205ec917603
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Thu, Nov 3, 2022 at 4:06 AM Xiaoti=
an Wu &lt;<a href=3D"mailto:wuxiaotian@loongson.cn">wuxiaotian@loongson.cn<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">I=
s there any new message?<br>
<br>
=E5=9C=A8 2022-10-27=E6=98=9F=E6=9C=9F=E5=9B=9B=E7=9A=84 21:18 +0200=EF=BC=
=8CDaniel Kiper=E5=86=99=E9=81=93=EF=BC=9A<br>
&gt; On Mon, Oct 10, 2022 at 11:12:16AM -0700, Atish Kumar Patra wrote:<br>
&gt; &gt; On Mon, Oct 10, 2022 at 7:54 AM Daniel Kiper &lt;<a href=3D"mailt=
o:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt;<br>
&gt; &gt; wrote:<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 On Fri, Oct 07, 2022 at 01:50:27AM -0700=
, Atish Patra wrote:<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; This series unifies the linux loade=
r for ARM64 &amp; RISC-V. The<br>
&gt; &gt; linux<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 loader<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; for ARM64 is pretty much arch indep=
endent. Thus, this series<br>
&gt; &gt; just<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 moves<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; it to the common directory and upda=
te the make files.<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; This series is rebased on top of Ar=
d&#39;s LoadFile2 series[1].<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; The unification effort was a little=
 mess and I was to blame<br>
&gt; &gt; :(.<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; I started the effort but couldn&#39=
;t follow up after. Nikita<br>
&gt; &gt; picked it<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 up<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; and rebased all the patches along w=
ith LoadFile2.<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt;<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; However, Nikita did not follow up a=
fter v3 as well. Ard<br>
&gt; &gt; revised his<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; LoadFile2 series few weeks back. As=
 the ocotober deadline<br>
&gt; &gt; for next<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 grub<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; release is closing, I decided to re=
base the patches so that<br>
&gt; &gt; RISC-<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 V support<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 &gt; can be officially part of the relea=
se. Sorry for the mess/<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 confusion.<br>
&gt; &gt; <br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 No worries, I know how it works. Thank y=
ou for rebase.<br>
&gt; &gt; <br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 Ard, Atish, your patch series seem to co=
nflict. I think I<br>
&gt; &gt; would<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 review<br>
&gt; &gt; =C2=A0=C2=A0=C2=A0=C2=A0 and take Atish first. Then Ard would nee=
d to rebase. Any<br>
&gt; &gt; objections?<br>
&gt; &gt; <br>
&gt; &gt; I have rebased this series on top of Ard&#39;s series already. So=
 I<br>
&gt; &gt; think it would<br>
&gt; &gt; be easier if Ard&#39;s series=C2=A0<br>
&gt; &gt; is merged first. As this series has minimal changes, it won&#39;t=
 take<br>
&gt; &gt; much time to<br>
&gt; &gt; rebase once again<br>
&gt; &gt; if required.<br>
&gt; <br>
&gt; Aitsh, right now Ard&#39;s LoadFile2 series is in. Please rebase and<b=
r>
&gt; repost<br>
&gt; your patch set.<br>
&gt;</blockquote><div><br></div><div>Arrgh. I completely missed this messag=
e. Sorry.=C2=A0<br>I will send the patches today.=C2=A0</div><div>=C2=A0</d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bord=
er-left:1px solid rgb(204,204,204);padding-left:1ex"> <br>
&gt; Daniel<br>
<br>
</blockquote></div></div>

--0000000000004ca34205ec917603--

