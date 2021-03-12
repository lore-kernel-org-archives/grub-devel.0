Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKm7b-0003aY-N2
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2021 13:02:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40852)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1lKm7Y-0003Yo-NZ
 for grub-devel@gnu.org; Fri, 12 Mar 2021 13:02:45 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d]:46248)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1lKm7W-0000LP-Hj
 for grub-devel@gnu.org; Fri, 12 Mar 2021 13:02:44 -0500
Received: by mail-ej1-x62d.google.com with SMTP id r17so54985571ejy.13
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 10:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=4a4WqjnExSTBvy9/PH25KM/sdwRhtCyTzzDaTq+BFp4=;
 b=jL1Q1HdSoHoLU0sl1aTDatmyjzJstlOpuuyLCsj096en0p5jHPArZfIMo5A+DcZn33
 4pPYd4O993ls3rLsVxecocmx3fj1+c6gW6+D5+T3cLp7pmBt4vcFKPP+YXcsUFC3yz5B
 SQrGPeQZNSLDfLOF/hsV4rTMaXtrbOF5jbzFsL6pdQJFZmcVGBVklkJuGPlADW58urWt
 qXjDcNc4I7A1q+6igtL+B8zaCxoU0o1ezJEvJKCShD/kaXgUkBIw1gP510GuoBFJUT6h
 Gbr903w1mc4BOP+r80wrgnqc+/NGP4N1xLz3+IrNXulUuE3elpLbiDEencgy82BZ7//F
 4IMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=4a4WqjnExSTBvy9/PH25KM/sdwRhtCyTzzDaTq+BFp4=;
 b=KGujB9hdpwyO7/KHsFmMotjzZnp5PjzCierL2hwhTDTSGHB8NRv8W081Sus+7rxxOu
 9YV5xgelJ09PKoSbRF/1zmFc1iTGt23WZss2SK5BIFgmp2J4xsVKimrHPAKufZEi/94T
 AT+1TIlU9MbyZ1JCnXLDWmdu3E5areLLuhi2LWcB/Czx//V7evMtdT4uRsvT9c+UpT/n
 CQw/rKDcCfvbCWFOHzX+FggB5VEziSQOxE9QbJ5gSe973o26yFeFAPnfA4uRtaXt2rKJ
 SahgIRrHimF0ApcDKwe0Cs814waCsiJMqryKQFvBdUEpydktVXuvPWl3EcRi4ghJWWju
 o18w==
X-Gm-Message-State: AOAM532RLs2FOP4mvbU3iYCIDOU0DDdHSVKV+SfDue7LbY+wLprgGhYb
 kt+sj5JjHH1pplQIowScgPP8AXJaluBzb4/iyFdWmdEYdqY=
X-Google-Smtp-Source: ABdhPJxacFc1w5qdQO/vV57Otut0Css8YSMVSy1tOdhUUIs/8g4z4FMjZKjC2qtxgEZ1jGE99gEJY+HE4L8arg3EZoA=
X-Received: by 2002:a17:906:b6cc:: with SMTP id
 ec12mr9862568ejb.520.1615572160328; 
 Fri, 12 Mar 2021 10:02:40 -0800 (PST)
MIME-Version: 1.0
References: <32eb0b0f-ebc8-4948-20b9-b357eda048fb@canonical.com>
 <CAHD1Q_wKNFKZTr2QNF5ddtK=N_Nt6ANw6iT0O=rrzZa-4h8kkg@mail.gmail.com>
 <CAEaD8JP7cAyH3NA_eX4njjbL1JNMBgRtxLHbjKYpE8kOb4VG-A@mail.gmail.com>
In-Reply-To: <CAEaD8JP7cAyH3NA_eX4njjbL1JNMBgRtxLHbjKYpE8kOb4VG-A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 Mar 2021 19:02:27 +0100
Message-ID: <CAEaD8JO41yAWbP-U9qP+LpUwqJfhnOVi4huu9_WdL_B2N3KU_A@mail.gmail.com>
Subject: Re: i386/biosdisk - int 13h/service 48h response buffer issue?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000b9b5c005bd5ab488"
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62d.google.com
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
X-List-Received-Date: Fri, 12 Mar 2021 18:02:45 -0000

--000000000000b9b5c005bd5ab488
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please try to print/save arguments and results as close to the calling site
as reasonable. Maybe Linux passes some other argument differently

Le ven. 12 mars 2021 =C3=A0 19:00, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :

> Most likely the issue is the BIOS giving wrong values. It's interesting
> that you get different values from Linux BIOS info but my guess is that
> Linux corrects wrong BIOS data by comparing with data reported by native
> driver. This being said If like to be proven wrong. I would modify Linux =
to
> save and/or print raw data or gets from BIOS to check this hypothesis
>
> Le ven. 12 mars 2021 =C3=A0 17:18, Guilherme Piccoli <gpiccoli@canonical.=
com>
> a =C3=A9crit :
>
>> Hi GRUB community, do we have any news about this one?
>> Appreciate any advice.
>>
>> Cheers,
>>
>>
>> Guilherme
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--000000000000b9b5c005bd5ab488
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Please try to print/save arguments and results as close t=
o the calling site as reasonable. Maybe Linux passes some other argument di=
fferently</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gma=
il_attr">Le ven. 12 mars 2021 =C3=A0 19:00, Vladimir &#39;phcoder&#39; Serb=
inenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; a=
 =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto=
"><div>Most likely the issue is the BIOS giving wrong values. It&#39;s inte=
resting that you get different values from Linux BIOS info but my guess is =
that Linux corrects wrong BIOS data by comparing with data reported by nati=
ve driver. This being said If like to be proven wrong. I would modify Linux=
 to save and/or print raw data or gets from BIOS to check this hypothesis<b=
r><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le v=
en. 12 mars 2021 =C3=A0 17:18, Guilherme Piccoli &lt;<a href=3D"mailto:gpic=
coli@canonical.com" target=3D"_blank" rel=3D"noreferrer">gpiccoli@canonical=
.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi=
 GRUB community, do we have any news about this one?<br>
Appreciate any advice.<br>
<br>
Cheers,<br>
<br>
<br>
Guilherme<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div></div>
</blockquote></div>

--000000000000b9b5c005bd5ab488--

