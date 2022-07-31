Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oI7ip-0008Dp-1h
	for mharc-grub-devel@gnu.org; Sun, 31 Jul 2022 08:07:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59698)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oI7io-0008Dh-Cw
 for grub-devel@gnu.org; Sun, 31 Jul 2022 08:07:02 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634]:41884)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oI7im-0004c1-LK
 for grub-devel@gnu.org; Sun, 31 Jul 2022 08:07:02 -0400
Received: by mail-ej1-x634.google.com with SMTP id gk3so3589831ejb.8
 for <grub-devel@gnu.org>; Sun, 31 Jul 2022 05:06:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=V6ZWu7Arn89hUoK6YdGY9qI71yEeQUaQ2Ij4ZEcck+Y=;
 b=SE2cC4VdF4kcFYMYiauR6yIwXXDiibnYroyQBqzkNF5WOu+Gh7UxgVUWg8AA+bHcXu
 SoiJ8gRHtgPDa1C1tOvljyrLmcjAAFerZbeRUDxg+2ji9ivi6yaz4cMTkjv1HPNUqxX2
 jrovIqT4ARu0qIxw/rgovP98M+eoz/JS7UKgLryFEfc8gEAIAGWJxvMrp2VkzkSVdTxJ
 37DkCMLKT+KwvXnbtntZmh89dyh3aJao3jdK1C7M8F8qP2juOSRb0cBe4WZBvxIHtMhP
 Jpe5fathjzrnNc7Bt1zqdYC01iJH7sMv+rZourEDWX2kNp13GI6TBuw+OypHD975WZzE
 3+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=V6ZWu7Arn89hUoK6YdGY9qI71yEeQUaQ2Ij4ZEcck+Y=;
 b=UsZR9ttna5QaiUkPXszgGxKcE5aQxCSotPdpgHFU7GAaoFVC+XdSUp5sQD+AgL66pQ
 Iutb9gwpQYrPSeztWDWfSo3gSY/3z/fI2bHW9nloRdhe1g/NuOpLabHN2szgv2nEfEUY
 4zk4mewCV/+B8WcoCpRa+IxJrw1d/pl9+tQu596dm89mNqlT+yUQtH3eOZZi9SPCsSGl
 jePuShTvcCFGl04a6S9LgHXcIwnT6Brtmso7JIbGnS2k8WEfUlh24VrftXhCDZjNTkY4
 Dnu794fqRSWOG3dYhO3UCCERZI9W/TK6d9oeIF2ulh0b4tJKfvL53zLtBkp1n/NgnVXF
 ucOw==
X-Gm-Message-State: AJIora/QYeax3iThNJ1ZVXuI0vbMPTkrtL4B/xWvGkXwkOEU+YfKf34h
 PZzGOa26AUHLvrJSCHBod5/007eIgGdZglSOa93GCF1UHgOllQ==
X-Google-Smtp-Source: AGRyM1uSRqgstyMifdPnByeG+JSh/PGiSqi7Wj4kumLZTV7EJ8FmvP4JmKDyGv/dY1skKa3rRA7qDmMlY6w+Z6T2WWU=
X-Received: by 2002:a17:906:4fc3:b0:72e:eab4:d9d7 with SMTP id
 i3-20020a1709064fc300b0072eeab4d9d7mr9003543ejw.599.1659269217300; Sun, 31
 Jul 2022 05:06:57 -0700 (PDT)
MIME-Version: 1.0
References: <CADgii4Oz=xDAvZ0RmTOy8XsLeOkBVDrnuVEenSDhAg+N3i_Y3Q@mail.gmail.com>
In-Reply-To: <CADgii4Oz=xDAvZ0RmTOy8XsLeOkBVDrnuVEenSDhAg+N3i_Y3Q@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 31 Jul 2022 14:06:46 +0200
Message-ID: <CAEaD8JOfuB8wbKfda1pJCkQcoyzdTujZ-eB9RQkG7yHR0GMZUQ@mail.gmail.com>
Subject: Re: Fix keyboard layouts other than us
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000048b4a105e518b84f"
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x634.google.com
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
X-List-Received-Date: Sun, 31 Jul 2022 12:07:02 -0000

--00000000000048b4a105e518b84f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le dim. 31 juil. 2022, 12:41, Fabio Pugliese Ornellas <
fabio.ornellas@gmail.com> a =C3=A9crit :

> Hi there,
>
> I've been trying to set up my grub for my Dvorak keyboard. It seems
> that everywhere I look points to something like:
>
> insmod keylayouts
> keymap /boot/grub/bepo.gkb
>
> In practice however, this does NOT work at all.
>
> After some debugging, here's what I've found:
>
> - grub-core/commands/keylayouts.c has grub_term_map_key() which does
> the actual mapping.
> - This function is only referred by
>   - grub-core/term/at_keyboard.c (via ps2.c)
>   - grub-core/term/usb_keyboard.c
>
> In my case, at GRUB command prompt, terminal_input tells:
>
> - Current terminal is console.
> - Neither at_keyboard nor usb_keyboard are available.
>
> So no wonder the keymap does not work...
>
> I drafted the attached patch to grub-core/term/efi/console.c and
> grub-core/i386/pc/console.c, which should make use of
> grub_term_map_key() and fix the problem. I unfortunately can't test it
> because of this Ubuntu build issue
> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1914953/comments/7
> ... separate issue though.
>
> Anyhow, any advice on whether this patch would / would not work?
>
> It seems reasonable to me that keyboard mapping should happen at
> grub-core/kern/term.c at grub_getkey_noblock() instead though, as
> fixing it there (immediately after term->getkey (term) call), in
> theory, would fix things for all cases.
>
> WDYT?
>
Mostly doesn't work. Firmware services and (even more) serial terminal lack
information like Right Alt press and 102nd key. Without them many layouts
are unusable

>
> Thanks.
>
> Fabio Pugliese Ornellas
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000048b4a105e518b84f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le dim. 31 juil. 2022, 12:41, Fabio Pugliese Ornellas =
&lt;<a href=3D"mailto:fabio.ornellas@gmail.com">fabio.ornellas@gmail.com</a=
>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi there=
,<br>
<br>
I&#39;ve been trying to set up my grub for my Dvorak keyboard. It seems<br>
that everywhere I look points to something like:<br>
<br>
insmod keylayouts<br>
keymap /boot/grub/bepo.gkb<br>
<br>
In practice however, this does NOT work at all.<br>
<br>
After some debugging, here&#39;s what I&#39;ve found:<br>
<br>
- grub-core/commands/keylayouts.c has grub_term_map_key() which does<br>
the actual mapping.<br>
- This function is only referred by<br>
=C2=A0 - grub-core/term/at_keyboard.c (via ps2.c)<br>
=C2=A0 - grub-core/term/usb_keyboard.c<br>
<br>
In my case, at GRUB command prompt, terminal_input tells:<br>
<br>
- Current terminal is console.<br>
- Neither at_keyboard nor usb_keyboard are available.<br>
<br>
So no wonder the keymap does not work...<br>
<br>
I drafted the attached patch to grub-core/term/efi/console.c and<br>
grub-core/i386/pc/console.c, which should make use of<br>
grub_term_map_key() and fix the problem. I unfortunately can&#39;t test it<=
br>
because of this Ubuntu build issue<br>
<a href=3D"https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1914953/com=
ments/7" rel=3D"noreferrer noreferrer" target=3D"_blank">https://bugs.launc=
hpad.net/ubuntu/+source/grub2/+bug/1914953/comments/7</a><br>
... separate issue though.<br>
<br>
Anyhow, any advice on whether this patch would / would not work?<br>
<br>
It seems reasonable to me that keyboard mapping should happen at<br>
grub-core/kern/term.c at grub_getkey_noblock() instead though, as<br>
fixing it there (immediately after term-&gt;getkey (term) call), in<br>
theory, would fix things for all cases.<br>
<br>
WDYT?<br></blockquote></div></div><div dir=3D"auto">Mostly doesn&#39;t work=
. Firmware services and (even more) serial terminal lack information like R=
ight Alt press and 102nd key. Without them many layouts are unusable</div><=
div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Thanks.<br>
<br>
Fabio Pugliese Ornellas<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000048b4a105e518b84f--

