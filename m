Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oZNYJ-0003sl-Nd
	for mharc-grub-devel@gnu.org; Fri, 16 Sep 2022 22:27:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53948)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfieraru@gmail.com>)
 id 1oZNYI-0003sK-Fr
 for grub-devel@gnu.org; Fri, 16 Sep 2022 22:27:30 -0400
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032]:45999)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nfieraru@gmail.com>)
 id 1oZNYG-0007E0-OY
 for grub-devel@gnu.org; Fri, 16 Sep 2022 22:27:30 -0400
Received: by mail-pj1-x1032.google.com with SMTP id
 p1-20020a17090a2d8100b0020040a3f75eso1208303pjd.4
 for <grub-devel@gnu.org>; Fri, 16 Sep 2022 19:27:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date;
 bh=jF5lbx7ZMkkfUaRQGZex5ARsxapNkyc55uEuJ1fcbZ0=;
 b=mad69WzjA2bl/+KJ9WoHiB+aLbLQGVoQ5gOo5rbLdUNLEPQZtqsJLthMWeHhdsYLfB
 GzLjrNkyj1a3K2PrOI0tcoqlNxt+1pGMuuJPCNbfdR445qcsqEe/yGlMjJYzL7xwJmjF
 /lj0IoDyTKXquLZuj2N9Nx0MUHFTB/W/V5lOuJ8Di5voGdkivr90q0TImn8WDRdk6ZQA
 hUrCEpGhgzW7xK25ZX0I4A83mZop49rG8xF/3prg9LwgKbvvclPWa7cO5LSU5NcIsDya
 pHeTPqxFc56SOtsCNT6H8hE+SogIsD+97guzsI4p/ZgdDo/lXTX27sc7BBHbd+hwlzbH
 4SFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date;
 bh=jF5lbx7ZMkkfUaRQGZex5ARsxapNkyc55uEuJ1fcbZ0=;
 b=t2re/wndT9slBhYtTMccbIeWtmNgunHY5BuVejuNsP36EDIrsZi61KEhKYHNcr+beG
 SLi3pyz0mXAqqDx1ryJci/91aRnvlz8QqeFm3e3jhnWV48v6QhHmBIEfoBuH6pnnboFk
 At8RJbmJ+eizQw1Clas21mxP6Fu0ESp+5CJB8KI6Bafgb+aCVtKD13MGpjUu9NGfjEAe
 Ic/OyXGpn0rmSAhO7TEBZ5+8IfzxLlp/tNK7t1fHQO6PpvFxIMen5bAJoTTtDWXhUCc0
 s1zgNhr0QdRkfvw3S+WUE6OZ9CCFmx80HdiXHOnVJu/UQa9W2iw3In0pNJLXmulKUUsH
 +CAw==
X-Gm-Message-State: ACrzQf2Ivrc77cqMRguSirXqg/ZG+EFsubNt02FYt0mL2EdY04QGMH/t
 GOtGyk/FsQqJDFEYq7a96v8/xxB8X/5hZQo6aIGOyXrc
X-Google-Smtp-Source: AMsMyM6oI0SvUOLyjtoxQIa4DOJctovCrou9WkN9dMKfeZsbAhs+l/ERYearIEb7Bav1QjHyIOyflShdHweE8PkKJ0s=
X-Received: by 2002:a17:90b:4b90:b0:202:65da:d658 with SMTP id
 lr16-20020a17090b4b9000b0020265dad658mr8534246pjb.130.1663381646609; Fri, 16
 Sep 2022 19:27:26 -0700 (PDT)
MIME-Version: 1.0
References: <CAJC=hwfyOhjLu3m4zbVOjSrEOfxXJNeuB5RxRT_qTYpFj+wBTw@mail.gmail.com>
 <20220916160701.314e3174@crass-HP-ZBook-15-G2>
In-Reply-To: <20220916160701.314e3174@crass-HP-ZBook-15-G2>
From: Nick F <nfieraru@gmail.com>
Date: Sat, 17 Sep 2022 12:27:15 +1000
Message-ID: <CAJC=hwempBav1bDGKkrcuFhXCuqA37EDAfb=UYKdG0o=VYvm8A@mail.gmail.com>
Subject: Re: Suggestion for grub beep notification
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000002c128e05e8d6388a"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=nfieraru@gmail.com; helo=mail-pj1-x1032.google.com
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
X-List-Received-Date: Sat, 17 Sep 2022 02:27:30 -0000

--0000000000002c128e05e8d6388a
Content-Type: text/plain; charset="UTF-8"

Hi Glenn, thanks for your answer. I edited /etc/default/grub and appended
to the last line the command
play 60 440 4
When I do update-bootloader, it tells me
+ /usr/sbin/grub2-mkconfig -o /boot/grub2/grub.cfg
/etc/default/grub: line 50: play: command not found

I tried next to use the command: play "60 440 4" but I got the same error.
I also tried moving the command GRUB_INIT_TUNE="480 440 1" to the last line
of the grub script, but the beep comes up about 6 seconds before the menu
is displayed.

Nicolae

On Sat, Sep 17, 2022 at 7:07 AM Glenn Washburn <development@efficientek.com>
wrote:

> On Sat, 10 Sep 2022 16:41:21 +1000
> Nick F <nfieraru@gmail.com> wrote:
>
> > Hi guys,
> >
> > I am using grub to book a dual OS computer. When I start/restart the
> > computer, I want to be notified by a beep, so I can make the OS
> selection.
> > I enabled the beep by uncommenting the line GRUB_INIT_TUNE in
> > /etc/default/grub but the beep comes up a few seconds before the grub
> menu
> > is displayed. While this is not a big issue, is it possible to change
> some
> > configuration so that the beep happens after the start menu is displayed?
> > It doesn't make much sense to me to have a beep then look at the black
> > screen for five seconds or more before I can make a selection.
> >  I use OpenSuse Leap 15.4 in case it matters.
>
> I've not tried this, but what might get you what you want it to use the
> "play" command to create a tone. I think if you put it at the end of
> the grub.cfg it'll happen after the menu is displayed.
>
> Glenn
>

--0000000000002c128e05e8d6388a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Glenn, thanks for your answer. I edited /etc/default/gr=
ub and appended to the last line the command<div>play 60 440 4</div><div>Wh=
en I do update-bootloader, it tells me=C2=A0</div><div>+ /usr/sbin/grub2-mk=
config -o /boot/grub2/grub.cfg<br></div><div>/etc/default/grub: line 50: pl=
ay: command not found</div><div><br></div><div>I tried next to use the comm=
and: play &quot;60 440 4&quot; but I got the same error.=C2=A0<br></div><di=
v>I also tried moving the command GRUB_INIT_TUNE=3D&quot;480 440 1&quot; to=
 the last line of the grub script, but the beep comes up about 6 seconds be=
fore the menu is displayed.<br></div><div><br></div><div>Nicolae=C2=A0<br><=
/div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_a=
ttr">On Sat, Sep 17, 2022 at 7:07 AM Glenn Washburn &lt;<a href=3D"mailto:d=
evelopment@efficientek.com">development@efficientek.com</a>&gt; wrote:<br><=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left:1px solid rgb(204,204,204);padding-left:1ex">On Sat, 10 Sep 2022 =
16:41:21 +1000<br>
Nick F &lt;<a href=3D"mailto:nfieraru@gmail.com" target=3D"_blank">nfieraru=
@gmail.com</a>&gt; wrote:<br>
<br>
&gt; Hi guys,<br>
&gt; <br>
&gt; I am using grub to book a dual OS computer. When I start/restart the<b=
r>
&gt; computer, I want to be notified by a beep, so I can make the OS select=
ion.<br>
&gt; I enabled the beep by uncommenting the line GRUB_INIT_TUNE in<br>
&gt; /etc/default/grub but the beep comes up a few seconds before the grub=
=C2=A0 menu<br>
&gt; is displayed. While this is not a big issue, is it possible to change =
some<br>
&gt; configuration so that the beep happens after the start menu is display=
ed?<br>
&gt; It doesn&#39;t make much sense to me to have a beep then look at the b=
lack<br>
&gt; screen for five seconds or more before I can make a selection.<br>
&gt;=C2=A0 I use OpenSuse Leap 15.4 in case it matters.<br>
<br>
I&#39;ve not tried this, but what might get you what you want it to use the=
<br>
&quot;play&quot; command to create a tone. I think if you put it at the end=
 of<br>
the grub.cfg it&#39;ll happen after the menu is displayed.<br>
<br>
Glenn<br>
</blockquote></div>

--0000000000002c128e05e8d6388a--

