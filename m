Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kt213-0005rJ-HG
	for mharc-grub-devel@gnu.org; Sat, 26 Dec 2020 00:21:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44288)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rescuezilla@gmail.com>)
 id 1kt20z-0005qS-V2
 for grub-devel@gnu.org; Sat, 26 Dec 2020 00:21:19 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c]:53583)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <rescuezilla@gmail.com>)
 id 1kt20r-0007Bf-Hp
 for grub-devel@gnu.org; Sat, 26 Dec 2020 00:21:17 -0500
Received: by mail-pj1-x102c.google.com with SMTP id iq13so3267342pjb.3
 for <grub-devel@gnu.org>; Fri, 25 Dec 2020 21:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=934pKX2rAtviOlxsWjVU0UFUB1UUIUBN4ws0NZ4Ralw=;
 b=DmCuaZsdOpLunZNskRgLkYht5CAyMbKHpSYEVLKHZlCzPDNCGZMObfxj8WMIEXZCOt
 lrnXCjxQd5k6TqkESdwOdS9DBMyFbZorMh6AYqiFMxAHI+/RMGhxLyg7poGNSV8VZbcl
 sfV9OshvvHpIlPLVPfkZ+h6bW895TPbgUeilPwvyY8qtBYgHI6MA3ZMr0hRQr4U75C5E
 KJOnmTiwQn021MdNK+UakreKoa10sqhvBR5KIScahh1jQL1HAR6moCNs/l1wBkR55Oky
 WuyglIDNw52rMwWki9KUsujnywXeE8/VAI+HNZm5mHUNxgXMNSd5r/h3CpY1DFZjJSLe
 j55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=934pKX2rAtviOlxsWjVU0UFUB1UUIUBN4ws0NZ4Ralw=;
 b=tX1NgGv3EBRwAwMtmw6tDQEGoUXMeFHtEKlj8Z99Ld1ZQBkHg9lWf+soa0D3DNpZXY
 2AiPzbIvljv4paxda6itqJdSlEYND2u/X+m7V9dUGH9OWRt5722M7By3plwI9iZdksNQ
 n64ZEuuGnrQvQvcJRNNYpzlrwT2V0v/KiHISlEn4rnM9QmnxSbB9s+4ruhpmA1xJnklE
 3zs4v+xVGcaCNJ41WXM6mLWqrFAf4FltwJKFL+3WZ3s2xV4wjJftGatX9bs4UxTp04wG
 i13daDpq79zO1MM/UdoYuYBGOmYF3hvkvLnLfTgnbczaIEP8/t/9+N6ttG7bXNf9c+Fy
 ooDQ==
X-Gm-Message-State: AOAM532HEKwo0fHz1rZL3JHcT3jcXK39dYNDRbez3cfAKTpIVyLpp5ZI
 Pqosmi8YKcCGeq8HjKcReheJOxZIQG+9TV1DSqBn5NDq/gQ=
X-Google-Smtp-Source: ABdhPJyMKaTIOKl21ot155EnyRDCed8Vnw1ga/MQwkyotMGbXmluv4Lzbnljzpyfg5oC8puf83xmVGWEwlseQOQDefg=
X-Received: by 2002:a17:902:6b84:b029:dc:3419:b558 with SMTP id
 p4-20020a1709026b84b02900dc3419b558mr31241994plk.19.1608960067020; Fri, 25
 Dec 2020 21:21:07 -0800 (PST)
MIME-Version: 1.0
From: Rescue Zilla <rescuezilla@gmail.com>
Date: Sat, 26 Dec 2020 15:50:56 +1030
Message-ID: <CADkxagNbM-kvcYcpNv01-_tLNwK9XEE9gqFO+oRBppVuz5_Rpg@mail.gmail.com>
Subject: Adding ability to display description text for menuentry items
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="00000000000040abf405b757353b"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=rescuezilla@gmail.com; helo=mail-pj1-x102c.google.com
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
X-List-Received-Date: Sat, 26 Dec 2020 05:21:19 -0000

--00000000000040abf405b757353b
Content-Type: text/plain; charset="UTF-8"

Hi,

The GRUB2 currently does not provide any mechanism to display a description
paragraph for the *menuentry* item the user has highlighted.

The SYSLINUX project already has this very useful feature, but I switched
from ISOLINUX as GRUB2 is otherwise more powerful, far better maintained
and crucially has better support for Secure Boot. *Please view the
following 5 second animated GIF that I created as a demonstration of the
feature I'm proposing*:
https://user-images.githubusercontent.com/1414379/83353723-b925be80-a393-11ea-8f52-24e3a066788b.gif
.

Currently with GRUB2 any explanatory text associated with a *menuentry*
needs to be either placed within the *menuitem* title or in a separate
manual.

Being able to display descriptions is very important for custom
distributions, especially those aimed at newbie users.

I can produce a patchset for further discussion. One solution is to ensure:


   - GRUB menuentry items allows specifying the description text
   - GRUB theme file allows position/size/font to display help text

An alternative solution is to ensure:

   - GRUB allows registering callback function (this may be difficult)
   - GRUB allows referencing theme objects using the 'id' field, to
   enable/disable visibility

What do you all think?

If you guys are happy with the first solution, I will implement it.

Regards,

Shasheen Ediriweera

Developer of Rescuezilla

--00000000000040abf405b757353b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>The GRUB2 currently does not provid=
e any mechanism to display a description paragraph for the <i>menuentry</i>=
 item the user has highlighted.</div><div><br></div><div><div>The SYSLINUX =
project already has this very useful feature, but I switched from ISOLINUX =
as=C2=A0GRUB2 is otherwise=C2=A0more powerful, far better maintained and cr=
ucially has better support for Secure Boot. <b>Please view the following 5 =
second animated GIF that I created as a demonstration of the feature I&#39;=
m proposing</b>:=C2=A0<a href=3D"https://user-images.githubusercontent.com/=
1414379/83353723-b925be80-a393-11ea-8f52-24e3a066788b.gif">https://user-ima=
ges.githubusercontent.com/1414379/83353723-b925be80-a393-11ea-8f52-24e3a066=
788b.gif</a>.</div><div></div></div><div><br></div><div>Currently with GRUB=
2 any explanatory text associated with a=C2=A0<i>menuentry</i> needs to be =
either placed within the=C2=A0<i>menuitem</i>=C2=A0title or in a separate m=
anual.</div><div><br></div><div>Being able to display descriptions is very =
important for custom distributions, especially those aimed at newbie=C2=A0u=
sers.</div><div><br></div><div>I=C2=A0can produce a patchset for further di=
scussion. <span style=3D"background-color:rgb(13,17,23);color:rgb(201,209,2=
17);font-family:-apple-system,BlinkMacSystemFont,&quot;Segoe UI&quot;,Helve=
tica,Arial,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&qu=
ot;;font-size:14px">One solution is to ensure:</span></div><div><span style=
=3D"background-color:rgb(13,17,23);color:rgb(201,209,217);font-family:-appl=
e-system,BlinkMacSystemFont,&quot;Segoe UI&quot;,Helvetica,Arial,sans-serif=
,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;;font-size:14px"><=
br></span></div><div><ul style=3D"box-sizing:border-box;padding-left:2em;ma=
rgin-top:0px;margin-bottom:16px;color:rgb(201,209,217);font-family:-apple-s=
ystem,BlinkMacSystemFont,&quot;Segoe UI&quot;,Helvetica,Arial,sans-serif,&q=
uot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;;font-size:14px;backg=
round-color:rgb(13,17,23)"><li style=3D"box-sizing:border-box;margin-left:0=
px">GRUB menuentry items allows specifying the description text</li><li sty=
le=3D"box-sizing:border-box;margin-top:0.25em;margin-left:0px">GRUB theme f=
ile allows position/size/font to display help text</li></ul><p style=3D"box=
-sizing:border-box;margin-top:0px;margin-bottom:16px;color:rgb(201,209,217)=
;font-family:-apple-system,BlinkMacSystemFont,&quot;Segoe UI&quot;,Helvetic=
a,Arial,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;=
;font-size:14px;background-color:rgb(13,17,23)">An alternative solution is =
to ensure:</p><ul style=3D"box-sizing:border-box;padding-left:2em;margin-to=
p:0px;margin-bottom:16px;color:rgb(201,209,217);font-family:-apple-system,B=
linkMacSystemFont,&quot;Segoe UI&quot;,Helvetica,Arial,sans-serif,&quot;App=
le Color Emoji&quot;,&quot;Segoe UI Emoji&quot;;font-size:14px;background-c=
olor:rgb(13,17,23)"><li style=3D"box-sizing:border-box;margin-left:0px">GRU=
B allows registering callback function (this may be difficult)</li><li styl=
e=3D"box-sizing:border-box;margin-top:0.25em;margin-left:0px">GRUB allows r=
eferencing theme objects using the &#39;id&#39; field, to enable/disable vi=
sibility</li></ul></div><div>What do you all think?</div><div><br></div><di=
v>If you guys are happy with the first solution, I will implement it.</div>=
<div><br></div><div>Regards,</div><div><br></div><div>Shasheen Ediriweera</=
div><div><br></div><div>Developer of Rescuezilla</div></div>

--00000000000040abf405b757353b--

