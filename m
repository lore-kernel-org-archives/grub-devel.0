Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNZ9K-00026k-8D
	for mharc-grub-devel@gnu.org; Tue, 07 Sep 2021 07:20:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56494)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mNZ9H-00022T-KN
 for grub-devel@gnu.org; Tue, 07 Sep 2021 07:20:20 -0400
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36]:44736)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mNZ9F-0007Ym-Lp
 for grub-devel@gnu.org; Tue, 07 Sep 2021 07:20:19 -0400
Received: by mail-vk1-xa36.google.com with SMTP id g34so3152606vkd.11
 for <grub-devel@gnu.org>; Tue, 07 Sep 2021 04:20:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=7AeTmkgNLS+aPTXqIa2qSCHysRWV+cQzdptqy+VQtcc=;
 b=mbOJnIPk4oVbi4snnwayqMzjIysJrp6dx+XO2knS5prrcrLuHGjKBUjdfwq/atiJt3
 LOw6iA3jsNlYxLhUFu6ury4kjLK+98RTcvnnh4d44kFz4m/0S3cvP+QwlptbTXHJ9uPY
 pwbCpq7GDsTOQo6ALwcsroMbJYonJwnSv/Hv84xf+X0hpnsy/0q0IGQIA4ujAqzyHyLv
 jCwJVszytiJ3wS6LaE095Ux0Yel8S03pQ7ioava/3o71/u4AAMbFhe4aL2HySuNM18uL
 RINz4eDO4uSt2FOFWuD2YXHQ8oPAcoT01dh+QPrEwwTttFsb542Toj7RD+jJCrynTDR+
 iGfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=7AeTmkgNLS+aPTXqIa2qSCHysRWV+cQzdptqy+VQtcc=;
 b=bjbFeVUcp6V7mSje01PbnFx9Ge4jn6MvHhTLjv46Z9jGXy5yABTdaM57Od0hYxmQJ6
 fJ08BKJ7GZaDaK+GkKshq3MG++KB2LMITI6UGOkTX21jxMpzAffNSpRIaR82BFcVVp80
 66Vxu5JwDG8sY4bVd8Csv+XCGhAtaC82TsfK4Q08Z3NTyNk+NihZNe2meLkpg0utxxpg
 u6ftGlcXx6zpsSnx1apf6FOMa0avcK6sjhcxNp6d98NBpVJ9fojxuNTzgOvu/SViLFLE
 kJeh6wmtm2LxSXpexATulGMAIb8wI/nwvdVapYWj899zDUztD0k7INs9MGZgK0Epn/Ye
 E37g==
X-Gm-Message-State: AOAM531YNauJQTnoGbPkOH8rK5P3Yt0ap8wulUf1V/PXxnU1uojhQdr/
 tqX1ooPnsQo2Azzc/v3FF1+Q+VYJ0Q9hpLH+LYDrVwqX
X-Google-Smtp-Source: ABdhPJxqIIS2olsUS1iL8lX8cLMKMH6Tv13JxjrjV93XahYMHpIrBgDLKyn82RDUmyCUpbSJwi8qMt3rvavQD2YjdZM=
X-Received: by 2002:a1f:a883:: with SMTP id r125mr7527264vke.23.1631013616044; 
 Tue, 07 Sep 2021 04:20:16 -0700 (PDT)
MIME-Version: 1.0
References: <20210902165035.1986540-1-e.velu@criteo.com>
 <20210903020920.GA10996@mazu>
 <430b82c2-cda3-07ad-4050-f6f5456027ef@criteo.com>
In-Reply-To: <430b82c2-cda3-07ad-4050-f6f5456027ef@criteo.com>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Tue, 7 Sep 2021 13:20:05 +0200
Message-ID: <CAL2JzuzbSSW6dkrRx1EF0-ZofCpBdrV9XZiRth-_8b3u2xff7Q@mail.gmail.com>
Subject: Re: [PATCH v2] kern/efi: Adding efi-watchdog command
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, dkiper@net-space.pl,
 daniel.kiper@oracle.com, 
 alexander.burmashev@oracle.com, phcoder@gmail.com, 
 Arthur Mesh <amesh@juniper.net>
Content-Type: multipart/alternative; boundary="00000000000035509e05cb65f356"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vk1-xa36.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 07 Sep 2021 11:20:20 -0000

--00000000000035509e05cb65f356
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Daniel, anything more about this V2 before I prepare the V3 ?

Le ven. 3 sept. 2021 =C3=A0 08:34, Erwan Velu <e.velu@criteo.com> a =C3=A9c=
rit :

> Le 03/09/2021 =C3=A0 04:09, Michael Chang a =C3=A9crit :
> [...]
> > I'd suggest to move this efi-watchdog command registration to
> > grub_register_core_commands() in grub-core/kern/corecmd.c as that helps
> > us tracing or knowing available commands in grub's rescue mode.
> >
> > Also it would be great to see the explaination why this command needs t=
o
> > be in the core. To my understandng it could be that users may want to
> > disarm the watchdog to not interrupt their work in rescue mode during a
> > troubleshooting or debug session, but I am not fully clear about the
> > purpose.
>
> Hey Michael,
>
> I'm waiting for other reviews and will add your points into a V3.
>
>
> You are perfectly right on the aim.
>
> To be efficient, the watchdog must be enabled at soon as possible and so
>
> cannot be set into the configuration file as we are far too late and issu=
es
>
> could have already hit GRUB (aka unable to read the filesystem).
>
> So, once the option is set, every-time GRUB will boots the watchdog is
> enabled.
>
>
> And yes, if you need to perform a debug session, you need being in a
> position to disable it.
>
> That's why we need this commands in the low-level command sets of grub.
>
> I'm not very familiar with GRUB internals, so if the corecmd is a better
> place and other agree on that,
>
> I'll make the move in V3.
>
>
> Erwan,
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000035509e05cb65f356
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Daniel, anything more about this V2 before I prepare the V=
3 ? <br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmai=
l_attr">Le=C2=A0ven. 3 sept. 2021 =C3=A0=C2=A008:34, Erwan Velu &lt;<a href=
=3D"mailto:e.velu@criteo.com">e.velu@criteo.com</a>&gt; a =C3=A9crit=C2=A0:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Le 03/09/2021 =
=C3=A0 04:09, Michael Chang a =C3=A9crit=C2=A0:<br>
[...]<br>
&gt; I&#39;d suggest to move this efi-watchdog command registration to<br>
&gt; grub_register_core_commands() in grub-core/kern/corecmd.c as that help=
s<br>
&gt; us tracing or knowing available commands in grub&#39;s rescue mode.<br=
>
&gt;<br>
&gt; Also it would be great to see the explaination why this command needs =
to<br>
&gt; be in the core. To my understandng it could be that users may want to<=
br>
&gt; disarm the watchdog to not interrupt their work in rescue mode during =
a<br>
&gt; troubleshooting or debug session, but I am not fully clear about the<b=
r>
&gt; purpose.<br>
<br>
Hey Michael,<br>
<br>
I&#39;m waiting for other reviews and will add your points into a V3.<br>
<br>
<br>
You are perfectly right on the aim.<br>
<br>
To be efficient, the watchdog must be enabled at soon as possible and so<br=
>
<br>
cannot be set into the configuration file as we are far too late and issues=
<br>
<br>
could have already hit GRUB (aka unable to read the filesystem).<br>
<br>
So, once the option is set, every-time GRUB will boots the watchdog is <br>
enabled.<br>
<br>
<br>
And yes, if you need to perform a debug session, you need being in a <br>
position to disable it.<br>
<br>
That&#39;s why we need this commands in the low-level command sets of grub.=
<br>
<br>
I&#39;m not very familiar with GRUB internals, so if the corecmd is a bette=
r <br>
place and other agree on that,<br>
<br>
I&#39;ll make the move in V3.<br>
<br>
<br>
Erwan,<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000035509e05cb65f356--

