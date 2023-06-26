Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qDgye-0001Rs-II
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2023 03:49:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qDgyd-0001R9-6a
 for grub-devel@gnu.org; Mon, 26 Jun 2023 03:49:35 -0400
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qDgyb-0002ux-A2
 for grub-devel@gnu.org; Mon, 26 Jun 2023 03:49:34 -0400
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-676cc97ca74so230972b3a.1
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 00:49:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687765771; x=1690357771;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=g5TPg6+eCVxVh/5O+igUcTn6+7V/HUKPS5bmB5tFwGM=;
 b=ZNm52hfojxpOry4vSQeTVbd4LvPJIJyRmX84A+5APitO2Wty5gA4s2Z51JCIZMMV+e
 1jW5yY5nsz/eAnvHC1I3LqFMSk6/OoM5sfXk8e/YtSgpDvyR7yNnOCg2+5Opg3+estS8
 nRE3jiSa9FBuiVAcgS7SIf8Nta8DLDn3gD/9U2fFVNIEVexPac6fzJXthHnN6r4JWunK
 7FrcqOqLhh27mvYrnedpc6b6FcC5kLeWS0/WHz+VyF/ktmjo2xwZjqXoW1Vu85R5Smhv
 ZOew9kQEHk6paNKMCh6rUhKdldXL7idYegeL3f5Zg7rsC5Qs5oJIUEuLAd2NdJdP1QDq
 5zUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687765771; x=1690357771;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=g5TPg6+eCVxVh/5O+igUcTn6+7V/HUKPS5bmB5tFwGM=;
 b=e/0jOBB7+l/Fk6ArdoQXJJ9eWoUoow8D6ZNHEQOHOKPdmhomNep57oeeXO7m9RJUJe
 D+c7r6xG7D67P5nd8C0jtOnnG7o5QhsqOU7SQV1JgmL/aU3HE9LaNt4LRSSkBh41Lar2
 fozeBBVAdT3YzrMn7tNUGvT+R36CjvCIaU573HoRF56j/5WnyBmg0+5+a21yFsQvwkUl
 4xS1GS+KKQywy0v5hwn2bclApj342etouYkvuh7G+/i1/l/Tym926zvb5mUO1FYP2tnh
 ++uBxfvMH5zsURoTmaavigHxQJe9CMHSluO3ZSWJ0PzZf6GiYhWuF5Q5Aw3hWCO4jzls
 KUWA==
X-Gm-Message-State: AC+VfDz4JJu3BFTFTdmcDLT459w0rGmRTczICaaxBR1AdXAwUazWYFt1
 oD8b/Lr0REAeftgUAAX6pFjXoLx7hmoqCBTZ4gcYx10WKUw=
X-Google-Smtp-Source: ACHHUZ48Nzb53PGAWHOV5SMLfa/PI37pLsrfW4nBo7uBsJTlLFj4zCr+50sa/6Gqcx0QwZXbzSdmJCgJyITH8QR2LFg=
X-Received: by 2002:a17:90b:3805:b0:250:d8e2:3627 with SMTP id
 mq5-20020a17090b380500b00250d8e23627mr34175678pjb.0.1687765771104; Mon, 26
 Jun 2023 00:49:31 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAChj19NW+TsbNC0ZfDQ4czpqeAzKimVU-xiE2xWa3EnN1OW5Xg@mail.gmail.com>
In-Reply-To: <CAChj19NW+TsbNC0ZfDQ4czpqeAzKimVU-xiE2xWa3EnN1OW5Xg@mail.gmail.com>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Mon, 26 Jun 2023 09:49:19 +0200
Message-ID: <CAHfPjO_O1RvU_oKQDrhfLMZUkd2_dMSxi2tPGr2KEFF-srs=Eg@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000004033d905ff0397d3"
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-pf1-x435.google.com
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
X-List-Received-Date: Mon, 26 Jun 2023 07:49:35 -0000

--0000000000004033d905ff0397d3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
removing it removes the error, but boot does not happen then. It errors now
with: cannot load image.
greetings
tpowa

Am Mo., 26. Juni 2023 um 09:06 Uhr schrieb Thomas Frauendorfer <
thomas.frauendorfer@gmail.com>:

> On Thu, Jun 22, 2023 at 3:00=E2=80=AFPM Tobias Powalowski via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> > Hi,
> > just curious since the patchset from 25.05.2023, I cannot use Secure
> Boot on my project anymore. The kernel hash cannot be validated anymore a=
nd
> shim bails out with bad shim signature.
> > Any help would be appreciated.
> > greetings
> > tpowa
>
> According to shim documentation the shim lock protocol should use SysV
> abi instead of MS abi.
> So could you try if it solves your issue if you remove
> "__grub_efi_api" from the verify function of
> grub_efi_shim_lock_protocol in include/grub/efi/api.h in around line
> 1780
>


--=20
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

--0000000000004033d905ff0397d3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div>removing it removes the error, but boot does not h=
appen then. It errors now with: cannot load image.</div><div>greetings</div=
><div>tpowa</div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" clas=
s=3D"gmail_attr">Am Mo., 26. Juni 2023 um 09:06=C2=A0Uhr schrieb Thomas Fra=
uendorfer &lt;<a href=3D"mailto:thomas.frauendorfer@gmail.com">thomas.fraue=
ndorfer@gmail.com</a>&gt;:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">On Thu, Jun 22, 2023 at 3:00=E2=80=AFPM Tobias Powalowski via Gr=
ub-devel<br>
&lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.=
org</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi,<br>
&gt; just curious since the patchset from 25.05.2023, I cannot use Secure B=
oot on my project anymore. The kernel hash cannot be validated anymore and =
shim bails out with bad shim signature.<br>
&gt; Any help would be appreciated.<br>
&gt; greetings<br>
&gt; tpowa<br>
<br>
According to shim documentation the shim lock protocol should use SysV<br>
abi instead of MS abi.<br>
So could you try if it solves your issue if you remove<br>
&quot;__grub_efi_api&quot; from the verify function of<br>
grub_efi_shim_lock_protocol in include/grub/efi/api.h in around line<br>
1780<br>
</blockquote></div><br clear=3D"all"><div><br></div><span class=3D"gmail_si=
gnature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature"><d=
iv dir=3D"ltr">Tobias Powalowski<div>Arch Linux Developer &amp; Package Mai=
ntainer (tpowa)</div><div><a href=3D"http://www.archlinux.org" target=3D"_b=
lank">https://www.archlinux.org</a></div><div><a href=3D"mailto:tpowa@archl=
inux.org" target=3D"_blank">tpowa@archlinux.org</a></div><div>Archboot Deve=
loper</div><div><a href=3D"https://archboot.com" target=3D"_blank">https://=
archboot.com</a></div><div><br></div><div>St. Martin-Apotheke</div><div>Her=
zog-Georg-Str. 25</div><div>89415 Lauingen</div><div><a href=3D"https://www=
.st-martin-apo.de" target=3D"_blank">https://www.st-martin-apo.de</a></div>=
<div><a href=3D"mailto:info@st-martin-apo.de" target=3D"_blank">info@st-mar=
tin-apo.de</a></div></div></div>

--0000000000004033d905ff0397d3--

