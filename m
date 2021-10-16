Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mbjub-0008MQ-EH
	for mharc-grub-devel@gnu.org; Sat, 16 Oct 2021 09:39:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58902)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1mbjuZ-0008MI-Dy
 for grub-devel@gnu.org; Sat, 16 Oct 2021 09:39:43 -0400
Received: from air.basealt.ru ([194.107.17.39]:48438)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1mbjuW-0002qa-1w
 for grub-devel@gnu.org; Sat, 16 Oct 2021 09:39:43 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id B854C5895B6; Sat, 16 Oct 2021 13:39:35 +0000 (UTC)
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com
 [209.85.167.43])
 by air.basealt.ru (Postfix) with ESMTPSA id 65A54589886
 for <grub-devel@gnu.org>; Sat, 16 Oct 2021 13:39:32 +0000 (UTC)
Received: by mail-lf1-f43.google.com with SMTP id y15so54667244lfk.7
 for <grub-devel@gnu.org>; Sat, 16 Oct 2021 06:39:32 -0700 (PDT)
X-Gm-Message-State: AOAM533+Jk2uz7+ZoHaAz8n0ASJXoQF8ZhTpKlO7UdEnQec5qsvghALe
 dZXExDKDIbCdxPhJvW5OGcmaNGK7JWX8bhKGa+0=
X-Google-Smtp-Source: ABdhPJzsDszHdnSbxK3ykl+x1wwUZFuVQltZNgGbeiQf5MFYtbCFX7E/voSRV6PAtfFvuPH9ROxBteS4JozxJplC+g4=
X-Received: by 2002:a05:6512:2252:: with SMTP id
 i18mr17616563lfu.345.1634391572017; 
 Sat, 16 Oct 2021 06:39:32 -0700 (PDT)
MIME-Version: 1.0
References: <20210602211235.377366-1-arei@altlinux.org>
 <5805a009-4476-a76c-6a52-d3367c879ac4@canonical.com>
 <20211014184956.ng2ciztwh3mkexn2@tomti.i.net-space.pl>
In-Reply-To: <20211014184956.ng2ciztwh3mkexn2@tomti.i.net-space.pl>
From: Nikita Ermakov <arei@altlinux.org>
Date: Sat, 16 Oct 2021 16:39:21 +0300
X-Gmail-Original-Message-ID: <CANA1cB+SSUybYaECcDoAcLUBy4671nRwRf_2ZgwoxoVATUr+Fg@mail.gmail.com>
Message-ID: <CANA1cB+SSUybYaECcDoAcLUBy4671nRwRf_2ZgwoxoVATUr+Fg@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Nikita Ermakov <arei@altlinux.org>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, 
 Atish Patra <Atish.Patra@wdc.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Leif Lindholm <leif.lindholm@linaro.org>,
 The development of GNU GRUB <grub-devel@gnu.org>, 
 Andreas Schwab <schwab@linux-m68k.org>
Content-Type: multipart/alternative; boundary="00000000000012f5c605ce787127"
Received-SPF: pass client-ip=194.107.17.39; envelope-from=arei@altlinux.org;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 16 Oct 2021 13:39:43 -0000

--00000000000012f5c605ce787127
Content-Type: text/plain; charset="UTF-8"

Hi Daniel, all,


On Thu, 14 Oct 2021, 21:50 Daniel Kiper, <daniel.kiper@oracle.com> wrote:

> On Fri, Oct 08, 2021 at 07:46:17PM +0200, Heinrich Schuchardt wrote:
> > On 6/2/21 23:12, Nikita Ermakov wrote:
> > > Hello,
> > >
> > > This is the second version of the patch series. The patch series is
> almost the
> > > same as the previous one except that the Heinrich's suggestions were
> > > implemented.
> > >
> > > This series contains patches to add support for LoadFile2 protocol to
> load
> > > initrd on EFI systems. Also it contains patches to load Linux kernel
> with EFI
> > > stub on riscv platforms and unites arm and riscv codes together into
> common
> > > loader code for EFI systems.
> >
> > Dear Daniel,
> >
> > as all open questions regarding this series have been resolved, please,
> > consider the series for inclusion into GRUB.
> >
> > The RISC-V platform specification requires support for booting via UEFI.
> > Redhat/Fedora, SUSE, Debian, Ubuntu are all working on RISC-V and are
> > therefore in need of this change.
>
> Nikita, may I ask you to rebase this patch series on latest master?
>
Sure, I'll do it in a couple of days.
I'm sorry, currently I'm a bit busy, I started to work on the Heinrich's
suggestion to use EFI to update devicetree but didn't finish it yet.
Probably we can add this part later in the other patch(set). What do you
think?

When it is

ready I will take a look at it in a week or two. Sorry,
> I should do this earlier but I am plowing through backlog and trying to
> not get more stalled patches.
>
> Daniel
>

--
Thanks,
Nikita
B8 4C 00 CD 21

>

--00000000000012f5c605ce787127
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><br>Hi Daniel, all,<br><div data-smartmail=3D"gmail_signa=
ture" dir=3D"auto"><br></div><br><div class=3D"gmail_quote" dir=3D"auto"><d=
iv dir=3D"ltr" class=3D"gmail_attr">On Thu, 14 Oct 2021, 21:50 Daniel Kiper=
, &lt;<a href=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.com</a=
>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Fri, Oct 08, 2021 a=
t 07:46:17PM +0200, Heinrich Schuchardt wrote:<br>
&gt; On 6/2/21 23:12, Nikita Ermakov wrote:<br>
&gt; &gt; Hello,<br>
&gt; &gt;<br>
&gt; &gt; This is the second version of the patch series. The patch series =
is almost the<br>
&gt; &gt; same as the previous one except that the Heinrich&#39;s suggestio=
ns were<br>
&gt; &gt; implemented.<br>
&gt; &gt;<br>
&gt; &gt; This series contains patches to add support for LoadFile2 protoco=
l to load<br>
&gt; &gt; initrd on EFI systems. Also it contains patches to load Linux ker=
nel with EFI<br>
&gt; &gt; stub on riscv platforms and unites arm and riscv codes together i=
nto common<br>
&gt; &gt; loader code for EFI systems.<br>
&gt;<br>
&gt; Dear Daniel,<br>
&gt;<br>
&gt; as all open questions regarding this series have been resolved, please=
,<br>
&gt; consider the series for inclusion into GRUB.<br>
&gt;<br>
&gt; The RISC-V platform specification requires support for booting via UEF=
I.<br>
&gt; Redhat/Fedora, SUSE, Debian, Ubuntu are all working on RISC-V and are<=
br>
&gt; therefore in need of this change.<br>
<br>
Nikita, may I ask you to rebase this patch series on latest master?<br></bl=
ockquote></div><div dir=3D"auto">Sure, I&#39;ll do it in a couple of days.<=
/div><div dir=3D"auto">I&#39;m sorry, currently I&#39;m a bit busy, I start=
ed to work on the Heinrich&#39;s suggestion to use EFI to update devicetree=
 but didn&#39;t finish it yet. Probably we can add this part later in the o=
ther patch(set). What do you think?</div><div dir=3D"auto"><br></div><div c=
lass=3D"gmail_quote" dir=3D"auto"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
When it is</blockquote></div><div class=3D"gmail_quote" dir=3D"auto"><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">ready I will take a look at it in a week or two. S=
orry,<br>
I should do this earlier but I am plowing through backlog and trying to<br>
not get more stalled patches.<br>
<br>
Daniel<br></blockquote></div><div dir=3D"auto"><br></div><div dir=3D"auto">=
<span style=3D"font-family:sans-serif">--</span><br style=3D"font-family:sa=
ns-serif"><span style=3D"font-family:sans-serif">Thanks,</span><br style=3D=
"font-family:sans-serif"><span style=3D"font-family:sans-serif">Nikita</spa=
n><br style=3D"font-family:sans-serif"><span style=3D"font-family:sans-seri=
f">B8 4C 00 CD 21</span><br></div><div class=3D"gmail_quote" dir=3D"auto"><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
</blockquote></div></div>

--00000000000012f5c605ce787127--

