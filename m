Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCJuU-00077x-7Y
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 08:59:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCGoL-0006iw-I2
 for grub-devel@gnu.org; Thu, 22 Jun 2023 05:41:05 -0400
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCGoH-0005Cc-S2
 for grub-devel@gnu.org; Thu, 22 Jun 2023 05:41:05 -0400
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-25e934f1e6cso1056682a91.0
 for <grub-devel@gnu.org>; Thu, 22 Jun 2023 02:41:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687426859; x=1690018859;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=s64gWh98OYt8jB885HTQDwqBBqoQqIPonkX7rXjUyTY=;
 b=gpFfnkPG491UcIjt15FUe7VVWb5srwq0F/x8g4t4btSdDSdpKBWqt+1w7pWcyW6HEO
 fMIJmobxSayIoj/krLYWqfjQW65WnwCllwbKkhQKZjo+/wjVoLqexUNZi6qlYOkKppdn
 XdagvT1+RMbQyiQSfw/G64IJjg0fuSFp1VKGdxSnl8e3bbed6XInswD+Dz04YnDBnz6C
 InDNOg5YqhSB/dEvYWkpQ6lj9WB2N72ISEhTD4SD+0CpSR8pXg3vrR064UxG+Nl7TLUo
 4WnLQqht5twSYbeP28HnhLm5JKLPo+1AeMb0WT9S2lzaSkGm2JkL2RoU1DVkxEiZNUKZ
 nGnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687426859; x=1690018859;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=s64gWh98OYt8jB885HTQDwqBBqoQqIPonkX7rXjUyTY=;
 b=FWuvhIYBiRuA0dCh1Sc+Y6R7FD4UY9yHL7PUJNhGWBgmGta5D+Eqab7KGTpI5ez5i0
 QmSGCiGyrrPMPOczhKat2Z6gwFusErEzpVPt6TF0ad6DQhYm/Ks24S22phoQDT4b4Yko
 lm7qXSG1lInWZXgLa7QB5FuYoshsZUUjas1yduN8agzSKd88Z6cnkT2x9oTmeViigbiX
 pC7KvdQ9TDQJZ2sHusWhuGgcsFDV0Yhlj3tGjHbISZY2Qe/AP/vxBNRAIenkMxkcZeZV
 +PPI1aoJNOJPcAGI9fIIzeYl0p4X3ndnHZF2CsutL3tFejk2qdWs5aclgVnYOTLgzGla
 ihRA==
X-Gm-Message-State: AC+VfDzrWrPYEenUNoiz58s5U1xUc2FtKrY/tRA8OMySJaSTu8K25OUy
 0bN0xmIt+SArtaGh2pDspkjZN2gxHiv9hNGuTmTAsidI1wEm5Q==
X-Google-Smtp-Source: ACHHUZ7U52Es2yXmRIy4pITrrRxPyyN/4SfpNSGrGhRomTYrdP9BeVEQKds+Q0a4qE43GJ3O5DGb3CVTapGAmre7Dcs=
X-Received: by 2002:a17:90b:3b88:b0:258:8c84:7db3 with SMTP id
 pc8-20020a17090b3b8800b002588c847db3mr20974957pjb.3.1687426859218; Thu, 22
 Jun 2023 02:40:59 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
In-Reply-To: <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Thu, 22 Jun 2023 11:40:47 +0200
Message-ID: <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: grub-devel@gnu.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary="000000000000873ea805feb4ae1c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 22 Jun 2023 08:59:34 -0400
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
X-List-Received-Date: Thu, 22 Jun 2023 09:41:05 -0000

--000000000000873ea805feb4ae1c
Content-Type: text/plain; charset="UTF-8"

Hi tackled it down to this commit:
https://git.savannah.gnu.org/cgit/grub.git/commit/?id=6a080b9cde0be5d08b71daf17a806067e32fc13f
starting with this commit shim verification fails for kernel hash with bad
shim verification and makes Secure Boot impossible.
Hope you find a quick solution for fixing this serious breakage.

greetings
tpowa

Am Do., 22. Juni 2023 um 11:01 Uhr schrieb Tobias Powalowski <
tobias.powalowski@googlemail.com>:

>
> Hi,
> further debugged it, it appears to be the patchset from Ard to cause this
> bad shim verification breakage.
> greetings
> tpowa
>
> --
> Tobias Powalowski
> Arch Linux Developer & Package Maintainer (tpowa)
> https://www.archlinux.org <http://www.archlinux.org>
> tpowa@archlinux.org
> Archboot Developer
> https://archboot.com
>
>
>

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

--000000000000873ea805feb4ae1c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi tackled it down to this commit:</div><a href=3D"ht=
tps://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D6a080b9cde0be5d08b71d=
af17a806067e32fc13f">https://git.savannah.gnu.org/cgit/grub.git/commit/?id=
=3D6a080b9cde0be5d08b71daf17a806067e32fc13f</a><br><div>starting with this =
commit shim verification fails for kernel hash with bad shim verification a=
nd makes Secure Boot impossible.</div><div>Hope you find a quick solution f=
or fixing this serious breakage.</div><div><br></div><div>greetings</div><d=
iv>tpowa</div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Am Do., 22. Juni 2023 um 11:01=C2=A0Uhr schrieb Tobias Powa=
lowski &lt;<a href=3D"mailto:tobias.powalowski@googlemail.com">tobias.powal=
owski@googlemail.com</a>&gt;:<br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div>Hi,<div>further d=
ebugged it, it appears to be the patchset from Ard to cause this bad shim v=
erification breakage.</div><div>greetings</div><div>tpowa<br><div class=3D"=
gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr"><br></div></div><span cl=
ass=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmai=
l_signature"><div dir=3D"ltr">Tobias Powalowski<div>Arch Linux Developer &a=
mp; Package Maintainer (tpowa)</div><div><a href=3D"http://www.archlinux.or=
g" target=3D"_blank">https://www.archlinux.org</a></div><div><a href=3D"mai=
lto:tpowa@archlinux.org" target=3D"_blank">tpowa@archlinux.org</a></div><di=
v>Archboot Developer</div><div><a href=3D"https://archboot.com" target=3D"_=
blank">https://archboot.com</a></div><div><br></div><div><br></div></div></=
div></div></div>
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

--000000000000873ea805feb4ae1c--

