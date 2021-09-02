Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLltx-0000It-KY
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 08:33:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33716)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mLltv-0000I0-Ru
 for grub-devel@gnu.org; Thu, 02 Sep 2021 08:33:03 -0400
Received: from mail-vs1-xe34.google.com ([2607:f8b0:4864:20::e34]:39818)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mLltt-0004uE-3W
 for grub-devel@gnu.org; Thu, 02 Sep 2021 08:33:03 -0400
Received: by mail-vs1-xe34.google.com with SMTP id m190so1292379vsm.6
 for <grub-devel@gnu.org>; Thu, 02 Sep 2021 05:33:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=nMuBEGTbj1iGLy8TjaP6zKUp0zoQ5cSuV+73Y6TV5oY=;
 b=AUOeRuHTwqAU2I1ZfB+yi5k6wVd10NbkiTh5IibmUHQhu2tWL3Fp7ygQxdWbkUVvET
 p4nWrxOQYy40UZudl4BNnUEI7oTs2/mgTR8i4dZ4cXT508ukh8dsHsRNVsZnW9ixiYpR
 KimUrBnZJctNL67LeaXfT7iMUFVN9WP5DM76X1S7YJqvp9PtZ5IlIoDnbQJYiqQPv3Pk
 r1ivvpDEL9LvxK6OIu6yRrPkg1cSUdd77JHlZnIjMGmBlRLgTv+ftv9Ags04N9pa9IRb
 dRLyvjFSWUouEKduUjtD+tw1j4fEc/A7rm68srkVCTaU9hrNlRCD2NP9q+N1fg7TvdH1
 X3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=nMuBEGTbj1iGLy8TjaP6zKUp0zoQ5cSuV+73Y6TV5oY=;
 b=JUg/2MFul62cZRUzUzIz0oe39HghbxdBlFOGGbuNzoYP+CreG9bw89gERA5gI9UkuG
 +nsTyRO3Waw5HiNff4hJlJLAhgKymSC0OMJclypy6bRX4uEaEFongTevo6UDhpD4Jv68
 fW4l5vlWmiCkInvgNGfjsX9z3Yhcu+AdbHyL2nnyaxHjIbBX1JT5wFUPrp7YFz10GAy1
 FqLmbTacZtQsmVAdrC1xGRVbmoH0uSyhu6wauWo6mgcnHJXeH3CRC1271+1Ryg1SS1Ex
 lBWscGJmJjph/vbRZf456kbtPorvLV2ePZVKJXt1y3RK16AUEa0JlGerPEmhOkzDLoL4
 NHLg==
X-Gm-Message-State: AOAM5304PKVz/noxvu5oYHJvlMjoe5MyV3QW8TY4h3P/RbBpGy/VNPFD
 IpGT24WKQ0DCnBaAY5ClxPV98EUeAcu0nBU9ye0=
X-Google-Smtp-Source: ABdhPJyD9H5LOKBWf9Wm2s7dsX4gmrS9uNbDL94oJoevvaJWi/AdzCODEhQ3IJplV5KE5/h4zB3XTmT2YHxcG8mdFOc=
X-Received: by 2002:a67:2dd7:: with SMTP id t206mr1558326vst.29.1630585980152; 
 Thu, 02 Sep 2021 05:33:00 -0700 (PDT)
MIME-Version: 1.0
References: <20210830140807.1328406-1-e.velu@criteo.com>
 <20210901162437.m3olfo74edbwxi5g@tomti.i.net-space.pl>
 <2199b508-68e8-f935-0f07-8d9dc14c869c@criteo.com>
 <20210902114222.otqopynjwbnixtwp@tomti.i.net-space.pl>
In-Reply-To: <20210902114222.otqopynjwbnixtwp@tomti.i.net-space.pl>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Thu, 2 Sep 2021 14:32:48 +0200
Message-ID: <CAL2JzuwcNvtr6mn9ZAbdESDNoW_zN8B9PMAPq_CRMK-tDRqbfw@mail.gmail.com>
Subject: Re: [PATCH] kern/efi: Adding efi-watchdog command
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Erwan Velu <e.velu@criteo.com>, grub-devel@gnu.org,
 alexander.burmashev@oracle.com, phcoder@gmail.com
Content-Type: multipart/alternative; boundary="0000000000001f6fd505cb0262e9"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e34;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vs1-xe34.google.com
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
X-List-Received-Date: Thu, 02 Sep 2021 12:33:04 -0000

--0000000000001f6fd505cb0262e9
Content-Type: text/plain; charset="UTF-8"

[...]
The ext_cmd change is cool except the linker isn't happy as it cannot find
the associated symbols.
I asked a question on the IRC channel on this point.
I'm not familiar with the dependencies definition in this project, where
should I work to get ext_cmd being linked with kern/efi ?
I tried inside grub-core/Makefile.core.def without much luck for now. I
even wonder if we can linked modules with kern.
If you can point me in the right direction for this. I checked some other
commits around ext_cmd but none changes the makefiles.

I also forgot to mention, your review was high quality for a newcomer. You
point to the sample commits and that's very useful to see the expectations.
Thanks for that.


>
> > [...]
> > > Here you should add Signed-off-by of original author.
> >
> > Yeah, I was wondering that but the only email I have was from his
> previous
> > company.
> >
> > I have no idea what email I should use so its useful.
>
> I thought you know where he works. So, maybe you will be able to find
> his current email address too. If you find it please ask him which
> address should be used in this patch. If you are not able to get his
> current email address please use one from original patch.
>
> I just have his linked profile but locked as I'm not premium.
I'll use the one I found.

--0000000000001f6fd505cb0262e9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>[...]</div><div>The ext_cmd change is cool except the=
 linker isn&#39;t happy as it cannot find the associated symbols.</div><div=
>I asked a question on the IRC channel on this point.</div><div>I&#39;m not=
 familiar with the dependencies definition in this project, where should I =
work to get ext_cmd being linked with kern/efi ?</div><div>I tried inside g=
rub-core/Makefile.core.def without much luck for now. I even wonder if we c=
an linked modules with kern.</div><div>If you can point me in the right dir=
ection for this. I checked some other commits around ext_cmd but none chang=
es the makefiles.</div><div><br></div><div>I also forgot to mention, your r=
eview was high quality for a newcomer. You point to the sample commits and =
that&#39;s very useful to see the expectations.</div><div>Thanks for that.<=
br></div>=C2=A0<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex">
<br>
&gt; [...]<br>
&gt; &gt; Here you should add Signed-off-by of original author.<br>
&gt;<br>
&gt; Yeah, I was wondering that but the only email I have was from his prev=
ious<br>
&gt; company.<br>
&gt;<br>
&gt; I have no idea what email I should use so its useful.<br>
<br>
I thought you know where he works. So, maybe you will be able to find<br>
his current email address too. If you find it please ask him which<br>
address should be used in this patch. If you are not able to get his<br>
current email address please use one from original patch.<br>
<br></blockquote><div>I just have his linked profile but locked as I&#39;m =
not premium.</div><div>I&#39;ll use the one I found.<br></div></div></div>

--0000000000001f6fd505cb0262e9--

