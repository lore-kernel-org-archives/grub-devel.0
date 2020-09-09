Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kG0Xf-0007fM-If
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2020 09:53:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40358)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kG0Xd-0007eb-ES
 for grub-devel@gnu.org; Wed, 09 Sep 2020 09:53:41 -0400
Received: from mail-pf1-x443.google.com ([2607:f8b0:4864:20::443]:40414)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kG0Xc-0008Mv-04
 for grub-devel@gnu.org; Wed, 09 Sep 2020 09:53:41 -0400
Received: by mail-pf1-x443.google.com with SMTP id x123so2219722pfc.7
 for <grub-devel@gnu.org>; Wed, 09 Sep 2020 06:53:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=eixnUJs+PVMp1Z9C4fTneDmOJsH6HdwlqVkaRCEgf8A=;
 b=FO7oKKjm7slmI6+Zor7pG6vn6E7Ep7S/HPA78kgNbDzN5dUl5FHPGpO7rqgg8WsnHP
 ku5Apelb9QF2tKvfKCGH2CORs2KAtWsbkDGy4sm7mtTnCV3nZJec/EebmfEXu3LTz4Nr
 1JpO8W+oThAjXVbI4hBHFJXzLvGtzn0LGtJDR9Dm2zCh0K1mNzRK5RrQ8uA8TnzanA0v
 XQxFo9LgSQl6Xhsw+NoYpo4sjvuxonakZbZWvm/iZVkszbfmGDEOw546Fo1+pd8MKdIW
 VAJHmI67SR7uM7obMV5Y1rURACPipxsWUaRcv9rf3/SmJ49wIQyajGYv/mZZ8V8LeaH4
 zu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=eixnUJs+PVMp1Z9C4fTneDmOJsH6HdwlqVkaRCEgf8A=;
 b=g/sXLriR7s4SnrBdIJcrCMBdoUc2j2IaDZ8RsOgfIh6hRK3JrCI/iO4rSVmWxRySVj
 s3SMszF961fapwg/l7qrmfRNR90Z/Kut82+Te60d5w0U+QxzusGFo2y70lmhmYPhaSNO
 1aBd5FyRC39ojzb4EkKDUTpYHpNxExI8FW8w2xVuHPoHdbdalY6FpKoF+P1RdKIe5B7w
 /p3ACczp4g9+PVZjKcblEq8OKiaRuYM/1c+XijeX1t/vjr1jgyAJjaQOIkBDhyDadILQ
 BvflRBKMzD329HuHKInh5b06xJlJruvykyZgpEuOqMkPPTDKrJyu9E1eyBsUncNwrfsF
 I+fg==
X-Gm-Message-State: AOAM533R4YINqJBsHFAMKwKgWB3inbzCO9gCzSCVg8oHPO0OZwnkAoj5
 xOkRdGHr8LuSJtOdmlbC3f8OiXdNh2y6lK934LmnpjOKWTs=
X-Google-Smtp-Source: ABdhPJxQ84zUEAW/Jtp5/CtLfjT3M3xoSzrLlOAhmzB71gyksCeNrLiuqRx95E2m3e+t5jdKqTPoHM1SazVpy3cwec0=
X-Received: by 2002:a63:c64d:: with SMTP id x13mr714790pgg.380.1599659617958; 
 Wed, 09 Sep 2020 06:53:37 -0700 (PDT)
MIME-Version: 1.0
References: <20200901051122.3588360-1-Florian.LaRoche@gmail.com>
 <20200901051159.3588746-1-Florian.LaRoche@gmail.com>
 <20200909115123.kg6ejz7nncn4culo@tomti.i.net-space.pl>
In-Reply-To: <20200909115123.kg6ejz7nncn4culo@tomti.i.net-space.pl>
From: Florian La Roche <florian.laroche@googlemail.com>
Date: Wed, 9 Sep 2020 15:53:26 +0200
Message-ID: <CANZrA2bPK==qFC_QG+in8J+fPDdBURQJLFM1ggaC_V3PyvbVAg@mail.gmail.com>
Subject: Re: [PATCH] remove unneccessary trailing semicolon
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Florian La Roche via Grub-devel <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000004a3e2005aee1c7db"
Received-SPF: pass client-ip=2607:f8b0:4864:20::443;
 envelope-from=florian.laroche@googlemail.com; helo=mail-pf1-x443.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Wed, 09 Sep 2020 13:53:41 -0000

--0000000000004a3e2005aee1c7db
Content-Type: text/plain; charset="UTF-8"

Hello Daniel Kiper,



Daniel Kiper <dkiper@net-space.pl> schrieb am Mi., 9. Sep. 2020, 14:37:

> Hi Florian,
>
> Your patch is missing
>   Signed-off-by: Florian La Roche <Florian.LaRoche@gmail.com>
>
> If you are OK with me adding it for you I will take this patch.
>

OK.


Best regards,

Florian La Roche

--0000000000004a3e2005aee1c7db
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Hello Daniel Kiper,</div><div dir=3D"auto"><br></div=
><div dir=3D"auto"><br><br><div class=3D"gmail_quote" dir=3D"auto"><div dir=
=3D"ltr" class=3D"gmail_attr">Daniel Kiper &lt;<a href=3D"mailto:dkiper@net=
-space.pl">dkiper@net-space.pl</a>&gt; schrieb am Mi., 9. Sep. 2020, 14:37:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">Hi Florian,<br>
<br>
Your patch is missing<br>
=C2=A0 Signed-off-by: Florian La Roche &lt;<a href=3D"mailto:Florian.LaRoch=
e@gmail.com" target=3D"_blank" rel=3D"noreferrer">Florian.LaRoche@gmail.com=
</a>&gt;<br>
<br>
If you are OK with me adding it for you I will take this patch.=C2=A0<br></=
blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">OK.=C2=
=A0</div><div dir=3D"auto"><br></div><div dir=3D"auto"><br></div><div dir=
=3D"auto">Best regards,=C2=A0</div><div dir=3D"auto"><br></div><div dir=3D"=
auto">Florian La Roche</div><div dir=3D"auto"><br></div></div>

--0000000000004a3e2005aee1c7db--

