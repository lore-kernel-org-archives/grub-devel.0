Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ohm3Q-0002lh-Es
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2022 02:14:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34732)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ohm3N-0002jg-Tm
 for grub-devel@gnu.org; Mon, 10 Oct 2022 02:14:17 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b]:45726)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ohm3I-0005uS-Si
 for grub-devel@gnu.org; Mon, 10 Oct 2022 02:14:17 -0400
Received: by mail-ed1-x52b.google.com with SMTP id a67so5132928edf.12
 for <grub-devel@gnu.org>; Sun, 09 Oct 2022 23:14:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Sq+pC5WgshsfX8AXWySY7GCJ5XciVu1euHkvA+sCpIc=;
 b=Q0XVyOV7DaW75icgp376Ypa/frqxIIDJl4kpgmQIR+HCsWRXYUHqTHe6Uc23ZsLy6M
 MiCTUPmtOaQ8xYL4mw0OWHMRPlwQizmBOt4MwNCq9xwBjBG6TxD036KSfYT/9cQgdEd5
 JTJSlaHoDeuHN0frqNhpb7ZU8EZgsRyf7fG+DyEnc7SNTY/m/w/RhkupFyNOYq0Zs5Sh
 jCV23WB+z3qUYtCkFNxYHZ1Ei2bTih0gkqXsVU2lT+8wi32dLqB+4/VpbDk3WWySmVuY
 tGIZLUdW7mCx9qLEmAlpWbk9GLbno1X3iRKIRi0A4HQ44BGxxYKjCYxy3x8Kb0eSZKK5
 23lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Sq+pC5WgshsfX8AXWySY7GCJ5XciVu1euHkvA+sCpIc=;
 b=GQkXGDQooFzXX367hrAStnL4xKggw31e00e6IovHQY4ad2O71YH++LXQK0S3E18kgI
 0Is34Jgh69qlgjp19asQ3Dn8pemFJ+nS2W0zW69LngJnlh9s0VgEqJ3OKQKYaJjUR0YI
 RX6ub2XfPFGybd4ak0pr0BpA8TlyhHazO1LiQZaXPpcjUe28lXoiIw8uxrFk6LaH0LCW
 icqa31PWHvbwweoTt3z0dJaAjGoOaDXY1Xswzd9RVQvFlkylOaphKEvAZMB5XUxZxeRh
 gbV9oUWHWQLxVxE2UbIaz5aVr/EMN7bsxXUfOm034GDdnfFg6ZolZqrL+3/M4CLr6txl
 +ypQ==
X-Gm-Message-State: ACrzQf1DSGMgHcdru8X0pGVsb0/WF+WLtmlozo8Pen69hU8IJhR/b/qW
 bUhbDUwxn5fQU1724m+kgovzXV2zLmKJrUDsYhI28AZuomz6hw==
X-Google-Smtp-Source: AMsMyM6n9PpCmiJZg8lJCp+AJVkPQ1oEZDaaJeP8QYnxv7xjTQwNT738dMQ85Kw50MpQ/SAKqrA7zL/WT7DmkKHYqcc=
X-Received: by 2002:a05:6402:42cf:b0:457:ae6f:e443 with SMTP id
 i15-20020a05640242cf00b00457ae6fe443mr16564852edc.299.1665382449591; Sun, 09
 Oct 2022 23:14:09 -0700 (PDT)
MIME-Version: 1.0
References: <4784685.GXAFRqVoOG@daniel-desktop2>
In-Reply-To: <4784685.GXAFRqVoOG@daniel-desktop2>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 10 Oct 2022 08:13:57 +0200
Message-ID: <CAEaD8JO_HtD0f_zjtkhcBbb7OKa+cUiZg8JHOfK4hhCkrWevfw@mail.gmail.com>
Subject: Re: [PATCH] term: keymapforce command for lack of at_keyboard
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000052b72e05eaa81123"
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 10 Oct 2022 06:14:19 -0000

--00000000000052b72e05eaa81123
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 10 oct. 2022, 07:36, Daniel Tang <danielzgtg.opensource@gmail.com>
a =C3=A9crit :

> From ba4dfde5037743561bafab617f48163e72989d5c Mon Sep 17 00:00:00 2001
> From: Daniel Tang <danielzgtg.opensource@gmail.com>
> Date: Fri, 23 Sep 2022 23:15:16 -0400
> Subject: [PATCH] term: keymapforce command for lack of at_keyboard
>
> This adds a command named `keymapforce`. Current behaviour is unchanged
> until it is run. The use case is people with non-QWERTY keyboards on
> computers without support for anything else than `terminal_input
> console`. For example, as a Dvorak user on a Microsoft Surface Pro 7,
> I would like to enter my encryption key at boot in my preferred layout
> using the UEFI touchscreen keyboard in order to log in when encryption
> is set up.
>
This should not be integrated in term code. Never. A much better place is
EFI and BIOS console code that has at least partial access to scan codes.

--00000000000052b72e05eaa81123
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 10 oct. 2022, 07:36, Daniel Tang &lt;<a href=
=3D"mailto:danielzgtg.opensource@gmail.com">danielzgtg.opensource@gmail.com=
</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From b=
a4dfde5037743561bafab617f48163e72989d5c Mon Sep 17 00:00:00 2001<br>
From: Daniel Tang &lt;<a href=3D"mailto:danielzgtg.opensource@gmail.com" ta=
rget=3D"_blank" rel=3D"noreferrer">danielzgtg.opensource@gmail.com</a>&gt;<=
br>
Date: Fri, 23 Sep 2022 23:15:16 -0400<br>
Subject: [PATCH] term: keymapforce command for lack of at_keyboard<br>
<br>
This adds a command named `keymapforce`. Current behaviour is unchanged<br>
until it is run. The use case is people with non-QWERTY keyboards on<br>
computers without support for anything else than `terminal_input<br>
console`. For example, as a Dvorak user on a Microsoft Surface Pro 7,<br>
I would like to enter my encryption key at boot in my preferred layout<br>
using the UEFI touchscreen keyboard in order to log in when encryption<br>
is set up.<br></blockquote></div></div><div dir=3D"auto">This should not be=
 integrated in term code. Never. A much better place is EFI and BIOS consol=
e code that has at least partial access to scan codes.</div></div>

--00000000000052b72e05eaa81123--

