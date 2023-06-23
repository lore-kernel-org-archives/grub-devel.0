Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qChc7-0007Xf-K4
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 10:18:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qChc4-0007WV-EO
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:18:12 -0400
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qChc2-0004VR-Kq
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:18:12 -0400
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-25edb2433b8so135144a91.1
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 07:18:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687529889; x=1690121889;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=JyoXrRBguA52tQg0e1MY4lKDnL5h4uKoY7FGmSU0m44=;
 b=ka1iainKFli9wu6m7pXJOJAUNQ6Vr2Zc19t935Trx+Qb7be2HvY0rEm1gATvX4uRML
 hZMBVDvR7MwIu0HVXabwkb2EBmZBV8VpdOCbFpdA+elgc2oOkUE5COMez3PvvPIOp+2j
 ZtQZNhkp0zWrADzgpfTCTWapyAUUg3xbeq5/0fnjFqcfigiU3MY5yqgAErfweKu/3uLx
 BMPJCNo/sRgbmN4VA/204XQEF4S1B/GMx28nmldBnPVT8k/HwyhhklqYhXKRy619f17h
 0/S55Nb95QhCJKQNdQxOl6mwahMuCWQV1U3zYEm8IjDFLvOPI2SD53RQE0fNSwV4cfwJ
 ojNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687529889; x=1690121889;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=JyoXrRBguA52tQg0e1MY4lKDnL5h4uKoY7FGmSU0m44=;
 b=VVIUBl+8TH1nCYU76veDM5BFxl/zB1HwK4z2qhnOqLPSxSR6I9hT0xf5rH+8wdOAmu
 ylscHl68Zxs6alBQMZ9gzLWJ6iHkSJOoKlYnoUTnNIu4M8cELcoqSVlcBP0/YU8D3Ccj
 IzD++6QPOjk7jEibHueT5lAcJBZAK+/fz1XthYYWB8x2PBMPqMKBheAPzmy7iDoSINKd
 0vVUc22d479WCT3QidPPeIpDM8q5zwHqBmsRn3N41UoxQDxowvQQgtg58+xPikxDbSem
 n9qOJgjPD0WPaJuIWbivVc7Hcse1BvbQnHzyg2hcUt9JUs7iPK7dWIJxvU33j6cHc9YK
 +6JA==
X-Gm-Message-State: AC+VfDytt/ZTcA/d/H9e/tvz4Zua+ltPRXelGGWNix4mco/arbtjnWne
 XHFBL0U6ftUB1yflC1ejWMjUQ9sHAgMnvY3PvO0=
X-Google-Smtp-Source: ACHHUZ7lagev1Owlesz2iYiSRFRG/0q/f8PvV5rX4bB9n4qJF3ImZZfAOSbASymO+Tq+Rg3ro+qequ0u9c/tveRfmhI=
X-Received: by 2002:a17:90b:1bc2:b0:258:9621:913f with SMTP id
 oa2-20020a17090b1bc200b002589621913fmr25664110pjb.3.1687529888951; Fri, 23
 Jun 2023 07:18:08 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
 <20230623140230.vjk7b72qe32gsi5e@tomti.i.net-space.pl>
In-Reply-To: <20230623140230.vjk7b72qe32gsi5e@tomti.i.net-space.pl>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Fri, 23 Jun 2023 16:17:57 +0200
Message-ID: <CAHfPjO9dP4hO24M8qkhZO7w+HvB58RZYak268XZrenSx4jBpeQ@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary="00000000000094346c05feccabdc"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-pj1-x1030.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 23 Jun 2023 14:18:13 -0000

--00000000000094346c05feccabdc
Content-Type: text/plain; charset="UTF-8"

Am Fr., 23. Juni 2023 um 16:02 Uhr schrieb Daniel Kiper <dkiper@net-space.pl
>:

> On Thu, Jun 22, 2023 at 11:40:47AM +0200, Tobias Powalowski via Grub-devel
> wrote:
> > Hi tackled it down to this commit:
> > https://git.savannah.gnu.org/cgit/grub.git/commit/
> > ?id=6a080b9cde0be5d08b71daf17a806067e32fc13f
>
> I hope you run the GRUB with this [1] patch. If not please use the
> latest upstream master. It has the patch in.
>
> It would be nice if you could give us more information about your shim,
> GRUB and kernel versions too.
>
> Daniel
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2023-06/msg00092.html
>
Hi,
shim and mokmanager is from fedora's signed shim 15.4/15.6 (does not matter
both versions don't work) from here:
https://kojipkgs.fedoraproject.org/packages/shim/

Kernel is our latest Arch Linux linux 6.3.9-arch1-1
The kernel image is not signed. Enrolling the kernel hash through MOK
manager does not make it bootable anymore,
reverting back to grub version grub-2.06.r533.g78bc9a9b2 makes it bootable.

Current broken grub is in our core repository:
grub 2.06.r566.g857af0e17-1
All git compiled versions after my mentioned commit are not working, Daniel
your mentioned patch was always applied.
greetings
tpowa
-- 
Tobias Powalowski
Arch Linux Developer & Package Maintainer (tpowa)
https://www.archlinux.org <http://www.archlinux.org>
tpowa@archlinux.org
Archboot Developer
https://archboot.com

St. Martin-Apotheke
Herzog-Georg-Str. 25
89415 Lauingen
https://www.st-martin-apo.de
info@st-martin-apo.de

--00000000000094346c05feccabdc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Am Fr., 23. Juni 2023 um 16:02=C2=A0Uhr s=
chrieb Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-s=
pace.pl</a>&gt;:<br></div><div class=3D"gmail_quote"><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">On Thu, Jun 22, 2023 at 11:40:47AM +0200, Tobia=
s Powalowski via Grub-devel wrote:<br>
&gt; Hi tackled it down to this commit:<br>
&gt; <a href=3D"https://git.savannah.gnu.org/cgit/grub.git/commit/" rel=3D"=
noreferrer" target=3D"_blank">https://git.savannah.gnu.org/cgit/grub.git/co=
mmit/</a><br>
&gt; ?id=3D6a080b9cde0be5d08b71daf17a806067e32fc13f<br>
<br>
I hope you run the GRUB with this [1] patch. If not please use the<br>
latest upstream master. It has the patch in.<br>
<br>
It would be nice if you could give us more information about your shim,<br>
GRUB and kernel versions too.<br>
<br>
Daniel<br>
<br>
[1] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2023-06/msg000=
92.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archive=
/html/grub-devel/2023-06/msg00092.html</a><br>
</blockquote></div>Hi,<div><div>shim and mokmanager is from fedora&#39;s si=
gned shim 15.4/15.6 (does not matter both versions don&#39;t work) from her=
e:</div><div><a href=3D"https://kojipkgs.fedoraproject.org/packages/shim/">=
https://kojipkgs.fedoraproject.org/packages/shim/</a></div><div><br></div><=
div>Kernel is our latest Arch Linux linux 6.3.9-arch1-1</div><div>The kerne=
l image is not signed. Enrolling the kernel hash through MOK manager does n=
ot make it bootable anymore,=C2=A0<br></div><div>reverting back to grub ver=
sion grub-2.06.r533.g78bc9a9b2 makes it bootable.</div><div><br></div><div>=
Current broken grub is in our core repository:</div><div>grub 2.06.r566.g85=
7af0e17-1<br></div><div>All git compiled versions after my mentioned commit=
 are not working, Daniel your mentioned patch was always applied.</div><div=
>greetings</div><div>tpowa<br><span class=3D"gmail_signature_prefix">-- </s=
pan><br><div dir=3D"ltr" class=3D"gmail_signature"><div dir=3D"ltr">Tobias =
Powalowski<div>Arch Linux Developer &amp; Package Maintainer (tpowa)</div><=
div><a href=3D"http://www.archlinux.org" target=3D"_blank">https://www.arch=
linux.org</a></div><div><a href=3D"mailto:tpowa@archlinux.org" target=3D"_b=
lank">tpowa@archlinux.org</a></div><div>Archboot Developer</div><div><a hre=
f=3D"https://archboot.com" target=3D"_blank">https://archboot.com</a></div>=
<div><br></div><div>St. Martin-Apotheke</div><div>Herzog-Georg-Str. 25</div=
><div>89415 Lauingen</div><div><a href=3D"https://www.st-martin-apo.de" tar=
get=3D"_blank">https://www.st-martin-apo.de</a></div><div><a href=3D"mailto=
:info@st-martin-apo.de" target=3D"_blank">info@st-martin-apo.de</a></div></=
div></div></div></div></div>

--00000000000094346c05feccabdc--

