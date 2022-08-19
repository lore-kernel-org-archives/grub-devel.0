Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP6FP-0001vn-HH
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 13:57:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47720)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oP6FK-0001t6-0o
 for grub-devel@gnu.org; Fri, 19 Aug 2022 13:57:26 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531]:38442)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oP6FH-0001xz-Vg
 for grub-devel@gnu.org; Fri, 19 Aug 2022 13:57:25 -0400
Received: by mail-ed1-x531.google.com with SMTP id a22so6536697edj.5
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 10:57:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc; bh=1UiL2+nOQTW8iJsRLEcV+a5RMag1nFmHME35OJX3We4=;
 b=bw4TTfPrsI6Gu27ZkaNT1dXrif5sjDJliglA8d2bOzhwKMe0NbhXcgGLppX+JNUboJ
 gzT4EbEpaCRHXGE939NSBGaRCf0PXdIB2Oaegsv+cN0cEselXpn+8FhwDVyOXfDnr9H+
 UEXXtRtizs659itehuQgKa6FxfvopFAn5UY99JsVy71R8y+fb4nPXPo6Od8mi9/10J/5
 bcoM/fz6bhG27j8Z/wc5ORwKHLm2FgblD+VWblthRZW/ugyX7wDvW25OxkcjSObAJ7me
 GSzBt7o45m3nsU1Rs4eFWxocTlte1eZfoFalq/7mLjgLXvlZtic6ydSVb8g61KPKjH1v
 xSLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc;
 bh=1UiL2+nOQTW8iJsRLEcV+a5RMag1nFmHME35OJX3We4=;
 b=gOdSw91QdfB2l0h6Y5Tckaz5Pj9+sWZPxl/HVcGUhdVM5J5IGLprl96Sz18O0gq/Vl
 gWTa46yfmaKEzi0o5kHqDR+NOQdvSHQtHaJ0+IG1eWr5Y1Fy19UiRtHzMBYDSbfuti5/
 fvYTH7kjXf0C6ZFImn0ArmrFvUK7VtjhUK5Y2AtaqVBy0meHRXx11NZye8fm6S20Lp/O
 tmEwRwEXSwaFb1s6qUkOrmECP596TcvmRFwsVn4IfX0cH7G1gnm8MkJ/tGWRXnSxBJos
 ofo3Czileb5lU8pNqGuBvFdf97swW9UX3If1eo9GaswhSZC5VDNoi+y2OX3zP7JHswLj
 lw3g==
X-Gm-Message-State: ACgBeo0hND+3mOkVyu3eXL4+yRJnfQIhmatambEs7a7dslSIZD/GGlw8
 HjbOzt7fY9dl+VTMYiSzuG+249DeU9Bkj3GsN+Gwemh+NKp7zw==
X-Google-Smtp-Source: AA6agR59cPjD0I553fdcYq+9poUc2hRvCaOkUlu0e7C2YNz4Sar8ZJpoGzRKj8uMAkqtuQYlaNwHQSbyN1cGTSxqrdE=
X-Received: by 2002:a05:6402:1f01:b0:445:fbe8:4b2e with SMTP id
 b1-20020a0564021f0100b00445fbe84b2emr6965997edb.192.1660931841602; Fri, 19
 Aug 2022 10:57:21 -0700 (PDT)
MIME-Version: 1.0
References: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
 <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
In-Reply-To: <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 19 Aug 2022 19:57:12 +0200
Message-ID: <CAEaD8JMDfjkm=WDoBN-nGjhkw8edKv91sS9_w370MSZr-bCDpg@mail.gmail.com>
Subject: Re: [PATCH] Remove HFS support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000006a396905e69bd441"
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x531.google.com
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
X-List-Received-Date: Fri, 19 Aug 2022 17:57:26 -0000

--0000000000006a396905e69bd441
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

No go from me either. Older macs may not be able to read HFS+ /boot. Also
HFS+ presents couple of problems the biggest one is that in case of sudden
reboot HFS+ often needs to be mounted by OSX or cleaning dirty flag
manually before it becomes writeable.

Le ven. 19 ao=C3=BBt 2022, 16:05, John Paul Adrian Glaubitz <
glaubitz@physik.fu-berlin.de> a =C3=A9crit :

>
>
> > On Aug 19, 2022, at 3:59 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > =EF=BB=BFOn Fri, Aug 19, 2022 at 11:38:26PM +1000, Daniel Axtens wrote:
> >> HFS is so so very old now. According to Wikipedia, HFS was
> >> introduced in 1985 and the successor HFS+ came out in January
> >> 1998. Mac OS dropped support for writing HFS in 2009 and dropped
> >> support for reading HFS in 2019 with macOS 10.15.
> >>
> >> Grub's support for it doesn't survive contact with a fuzzer, and
> >> the issues involve some horrible mess of mutual recursion that
> >> would be time-consuming to sort out.
> >>
> >> HFS has been disabled under lockdown since commit 1c15848838d9
> >> ("fs/hfs: Disable under lockdown") which was part of an earlier
> >> spin of security fixes.
> >>
> >> I think it's time to consign HFS to the dustbin of history. It's
> >> firmly in the category of retrocomputing at this stage.
> >>
> >> This should not affect HFS+.
> >>
> >> There's a little bit of mess remaining: the macbless runtime
> >> command and HFS+ need the HFS headers for embedded volume support.
> >> I don't think that's really deployed any more, as it would have
> >> been part of the HFS->HFS+ transition, but I'm not really game to
> >> mess with either, in particular as macbless writes(!) to disk live.
> >> (I'm fairly sure the grub-macbless tool invokes code from the
> >> macbless module as well.)
> >>
> >> Signed-off-by: Daniel Axtens <dja@axtens.net>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > Daniel, thank you for preparing this patch!
> >
> > If I do not hear any major objections in the following weeks I will
> > merge this patch or a variant of it in the second half of September.
>
> We=E2=80=99re still formatting our /boot partitions for Debian PowerPC fo=
r
> PowerMacs using HFS, so this change would be a breaking change for us.
>
> So, that would be a no from Debian=E2=80=99s side.
>
> Adrian
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006a396905e69bd441
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">No go from me either. Older macs may not be able to read =
HFS+ /boot. Also HFS+ presents couple of problems the biggest one is that i=
n case of sudden reboot HFS+ often needs to be mounted by OSX or cleaning d=
irty flag manually before it becomes writeable.</div><br><div class=3D"gmai=
l_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 19 ao=C3=BBt 2022, 1=
6:05, John Paul Adrian Glaubitz &lt;<a href=3D"mailto:glaubitz@physik.fu-be=
rlin.de">glaubitz@physik.fu-berlin.de</a>&gt; a =C3=A9crit=C2=A0:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><br>
<br>
&gt; On Aug 19, 2022, at 3:59 PM, Daniel Kiper &lt;<a href=3D"mailto:dkiper=
@net-space.pl" target=3D"_blank" rel=3D"noreferrer">dkiper@net-space.pl</a>=
&gt; wrote:<br>
&gt; <br>
&gt; =EF=BB=BFOn Fri, Aug 19, 2022 at 11:38:26PM +1000, Daniel Axtens wrote=
:<br>
&gt;&gt; HFS is so so very old now. According to Wikipedia, HFS was<br>
&gt;&gt; introduced in 1985 and the successor HFS+ came out in January<br>
&gt;&gt; 1998. Mac OS dropped support for writing HFS in 2009 and dropped<b=
r>
&gt;&gt; support for reading HFS in 2019 with macOS 10.15.<br>
&gt;&gt; <br>
&gt;&gt; Grub&#39;s support for it doesn&#39;t survive contact with a fuzze=
r, and<br>
&gt;&gt; the issues involve some horrible mess of mutual recursion that<br>
&gt;&gt; would be time-consuming to sort out.<br>
&gt;&gt; <br>
&gt;&gt; HFS has been disabled under lockdown since commit 1c15848838d9<br>
&gt;&gt; (&quot;fs/hfs: Disable under lockdown&quot;) which was part of an =
earlier<br>
&gt;&gt; spin of security fixes.<br>
&gt;&gt; <br>
&gt;&gt; I think it&#39;s time to consign HFS to the dustbin of history. It=
&#39;s<br>
&gt;&gt; firmly in the category of retrocomputing at this stage.<br>
&gt;&gt; <br>
&gt;&gt; This should not affect HFS+.<br>
&gt;&gt; <br>
&gt;&gt; There&#39;s a little bit of mess remaining: the macbless runtime<b=
r>
&gt;&gt; command and HFS+ need the HFS headers for embedded volume support.=
<br>
&gt;&gt; I don&#39;t think that&#39;s really deployed any more, as it would=
 have<br>
&gt;&gt; been part of the HFS-&gt;HFS+ transition, but I&#39;m not really g=
ame to<br>
&gt;&gt; mess with either, in particular as macbless writes(!) to disk live=
.<br>
&gt;&gt; (I&#39;m fairly sure the grub-macbless tool invokes code from the<=
br>
&gt;&gt; macbless module as well.)<br>
&gt;&gt; <br>
&gt;&gt; Signed-off-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net"=
 target=3D"_blank" rel=3D"noreferrer">dja@axtens.net</a>&gt;<br>
&gt; <br>
&gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.co=
m" target=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
&gt; <br>
&gt; Daniel, thank you for preparing this patch!<br>
&gt; <br>
&gt; If I do not hear any major objections in the following weeks I will<br=
>
&gt; merge this patch or a variant of it in the second half of September.<b=
r>
<br>
We=E2=80=99re still formatting our /boot partitions for Debian PowerPC for =
PowerMacs using HFS, so this change would be a breaking change for us.<br>
<br>
So, that would be a no from Debian=E2=80=99s side.<br>
<br>
Adrian<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000006a396905e69bd441--

