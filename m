Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oiAPY-0002m2-7L
	for mharc-grub-devel@gnu.org; Tue, 11 Oct 2022 04:14:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52874)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oiAPW-0002iA-G8
 for grub-devel@gnu.org; Tue, 11 Oct 2022 04:14:46 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f]:45904)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oiAPU-0002os-EL
 for grub-devel@gnu.org; Tue, 11 Oct 2022 04:14:45 -0400
Received: by mail-ej1-x62f.google.com with SMTP id sc25so23556653ejc.12
 for <grub-devel@gnu.org>; Tue, 11 Oct 2022 01:14:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=6/XJ8F7CZOPcXfPbC1A+sL/lkZGseRDG1SyF+LKX3VU=;
 b=QFXt03ibBDTODkoFTZnoe4CFIHReRdpzHn8TeGRilSwcty492eX5ALGAAK++NNrpsP
 oIx8qq9X/znQCPlrADF/PmqDtS+RrNtESDhGLgM5AyK/835RsFYANqviUuPh8oVeuRhU
 qKrQ7UKXh7FgY8IZUbWhdBDg+nKUZJAz5U7mnv2CH5AsXRxniUVQ7Tc9KKWUXkxgX1+7
 ceNRE8uA3A9Brga3HSQNmXm1cc1Sbm38VK+U5e/788nSfONYvnv6VhOJF2iiOcVq95Bo
 WKg3Dy+tgtiWGlaktp2E2kx2HLz3nQA/TlY8uoiX0G3WH+mZxzAfCLHF4NCuumkIJ47K
 1bCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=6/XJ8F7CZOPcXfPbC1A+sL/lkZGseRDG1SyF+LKX3VU=;
 b=7l0sjhJrQKCuMPXfMsuW9JotrFFWzPPU8qjuQ9+oIfzBlompAqUmvcA2+hIReeS4OY
 vYcCyZBcY7gMWbg5hUBCNDihbSL4uCgbDQRa0gtU4OY53GHbo6zRI5xIrthp81i1kFzd
 HuXt6EAeph6I82ekMX5qmL23K4mKcu6ZZBiWKoB+Vb4mlX3p7OGG47KvZEvPzXXgNGSg
 d8TeWKLoX90a5QJWYWrUBCPvIcdWIILRVqvzTANt6L6DvTH1rXFkSZ+6Ztw5exFknsVJ
 k2ImjLTn0dyt9AQqa1AEqDDAJCUoCWFFnIusUXhTC03REI+5Q2ewBRShyHpnCJ9QMFme
 FJzw==
X-Gm-Message-State: ACrzQf0SEJ3lJXiTelDDuxhxEOFv/S0gl8vNbW69Vl3vIhpPRBbeRrXe
 N0guCgDyD/B+Kf6nrByS5ZAw4vVuUT5MkgT6T/jQ/exQuhETAw==
X-Google-Smtp-Source: AMsMyM7hnV+m71Fyfo7Pjmae1fgXl6kof3PNCIdIzPsHvBYcJBgYT+IvjHDhzBbKBsqQaHCwXF3m0NFxClP+yvovHDA=
X-Received: by 2002:a17:907:9715:b0:787:751a:90a4 with SMTP id
 jg21-20020a170907971500b00787751a90a4mr17747050ejc.279.1665476081299; Tue, 11
 Oct 2022 01:14:41 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.61.1665417634.29314.grub-devel@gnu.org>
 <4775265.31r3eYUQgx@daniel-desktop2>
In-Reply-To: <4775265.31r3eYUQgx@daniel-desktop2>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 11 Oct 2022 10:14:30 +0200
Message-ID: <CAEaD8JMmu3hw3HAL+nad8Lch+M=oERVaEejPKSWRzw2_V6M9ug@mail.gmail.com>
Subject: Re: Re: [PATCH] term: keymapforce command for lack of at_keyboard
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000035330305eabdde3a"
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 11 Oct 2022 08:14:46 -0000

--00000000000035330305eabdde3a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 11 oct. 2022, 02:20, Daniel Tang <danielzgtg.opensource@gmail.com>
a =C3=A9crit :

> I tried putting this in EFI and BIOS console code but was met with a bunc=
h
> of header of linker errors. It involved trying to get the console to name
> keymap functions or data. I will try coding this again next week or later=
.
> This time I'm considering passing the function pointer to `term->getkey`.
>
We solve this problem by having a function pointer as a global variable. In
this case in console.c that keylaouts will change on load

>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000035330305eabdde3a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mar. 11 oct. 2022, 02:20, Daniel Tang &lt;<a href=
=3D"mailto:danielzgtg.opensource@gmail.com">danielzgtg.opensource@gmail.com=
</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">I trie=
d putting this in EFI and BIOS console code but was met with a bunch of hea=
der of linker errors. It involved trying to get the console to name keymap =
functions or data. I will try coding this again next week or later. This ti=
me I&#39;m considering passing the function pointer to `term-&gt;getkey`.<b=
r></blockquote></div></div><div dir=3D"auto">We solve this problem by havin=
g a function pointer as a global variable. In this case in console.c that k=
eylaouts will change on load</div><div dir=3D"auto"><div class=3D"gmail_quo=
te"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000035330305eabdde3a--

