Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 79B9FC3ABBE
	for <grub-devel@archiver.kernel.org>; Tue,  6 May 2025 20:56:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uCPKH-00026J-7I; Tue, 06 May 2025 16:55:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uCPKF-000261-Uf
 for grub-devel@gnu.org; Tue, 06 May 2025 16:55:40 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uCPKD-0001AI-TA
 for grub-devel@gnu.org; Tue, 06 May 2025 16:55:39 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-30c44a87b9cso49737401fa.3
 for <grub-devel@gnu.org>; Tue, 06 May 2025 13:55:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746564934; x=1747169734; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=YWPBgDxr/lS+US8/treGbqAi/aKNzUfwV8sCmT5YMQ4=;
 b=afHv+22LRmwILiUaDhV8zibglS/+eXkECVGk/uV/lfE7i3zDkqcI3hBXSYLWytmQ6W
 gE/PctEO/xR+JyivIMqfl75TwKek5wAYHZMxMokgmyRcbXn5swFMX9t240otIG87fAky
 pmwf3qsnOMaebsKW10A37cMvZxmQGoRT0QVJIxNnp88i2bvlMOM71jPch8rRiktbidPp
 fs//hsRgb42pSJWN8QUapmxSfbVAYFLhs+A5PulyLrkEwANhArfMMbHOWG3LlAPqLJ0Z
 llzm/elgfV90tmc3RMXsBfC8s1IflChIqO3xMapbTgroY8f5xdCP9EXpbhhmDOfiJNyd
 qNvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746564934; x=1747169734;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=YWPBgDxr/lS+US8/treGbqAi/aKNzUfwV8sCmT5YMQ4=;
 b=XDunDY4rBcQX9ie2NgnzFF8OtT4feg5Ft5z3BykmFR0EwdpJclPID1zQ3B1NPdc2Dl
 jYbHRIdJRwWLAxF5d+rlzb0vtsQ7bEAcDMpB9Gj51w2m4bjsciI/jDspFY38RiZgVNtV
 7dNN+7fDr7XtkMLGyt1jEsPAfwYe4340kY25C+PFbFOGiNTAt5Y2B5vzyNcxDLGo/HnE
 hTmuVffDczGmvzhYGjPuB4WgKoQNf+PNQ9oxtbUOC/Uu3nQbdslBVvo+x9sY2oYCElP2
 0ZMwZ2zHFp6Y3K2kqMXX799mOYpE4OlgyWxmS/V1ZVJeYLqBAFklmq8yBZ7KPBxl8Hys
 8IKw==
X-Gm-Message-State: AOJu0YxJ4TdGyzXb40pmjFjwrThlMWuA1SF/XH2AM/rgu24ahK8bGYWy
 iXm0tgRIq9Wf6K2v6aDb/FBoQPA/R0PeKtNLOlqsGAD2R7MTsfa4DL3TEITpim2ImSialzZgtam
 XnpIdWGqNZboN1BbPAU9mnhBdwJloSA==
X-Gm-Gg: ASbGnctPRzOKwRxsojITiFcSxc9kW6EJqQO8To55it0TEcYgVA2rGiVOtl+Kgc/5G5H
 62uwuCfhEXE981CK9Rs927TVUzK7inizSsYBJjGqYZlHB1wZOSo3bWJhQDgGloVb4S4EmsGH+JJ
 ldH3BdxRlmW0AuGOoO5SRs0HZoC2TtmNs/8w==
X-Google-Smtp-Source: AGHT+IHQCbyzKMRcPkq10twJacykIB2qiH3DcOHwhPUUmtMvNrXJ4kMlfH7TqBSHWcPIXoda9iM7+wQHJ8AviYqGCbg=
X-Received: by 2002:a2e:be88:0:b0:30c:2ff9:913f with SMTP id
 38308e7fff4ca-326ad15326amr1852051fa.2.1746564934096; Tue, 06 May 2025
 13:55:34 -0700 (PDT)
MIME-Version: 1.0
References: <CAAHNG4aqXF4G6i7KiXeg9K+3dHe77wHX6oLJWk1y2htWGJio8g@mail.gmail.com>
 <CAEaD8JMoZn3osttQOvaN=ix8dG9ZYP9BFWgyuAa1mvOQyEcWEA@mail.gmail.com>
 <CAAHNG4YVvEKCCAGHTJJm16d2jk0z4gS9vFwCHJbpfnhZrUXwgg@mail.gmail.com>
 <CAEaD8JOz2HZGrGzMbbP5Gnn-BRNVnNNX=sFYeg-bWmBBzvrU5g@mail.gmail.com>
 <CAAHNG4ZYet3OqLsmaL9G_uqsMrU+MyHn1OZvZJvfX2==Uy11Uw@mail.gmail.com>
In-Reply-To: <CAAHNG4ZYet3OqLsmaL9G_uqsMrU+MyHn1OZvZJvfX2==Uy11Uw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 6 May 2025 23:55:22 +0300
X-Gm-Features: ATxdqUEi8LvpMA5Hnbe0xTno8bCLitOXhebAX8_2wumkHySb7gK2q81FzE7DynA
Message-ID: <CAEaD8JOCV-n=LALC1JVG_NC9W-5JO3XCZHj=59WRFdAQQnMU9Q@mail.gmail.com>
Subject: Re: Testing for specific PCI devices
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5027399936549347746=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5027399936549347746==
Content-Type: multipart/alternative; boundary="000000000000795a8706347dd609"

--000000000000795a8706347dd609
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Patches should be in logical chunks. In your case squashing is the way to g=
o

Regards
Vladimir 'phcoder' Serbinenko

Le mar. 6 mai 2025, 17:36, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9crit :

>
> I've made the changes, but I'm inexperienced with git send or the policy
> here. Should I send the patches as is (several commits for the fixes
> above), or should I squash it, or commit per file, etc.
>
> Thanks,
>
> On Sat, 3 May 2025 at 17:01, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>> Generally looks ok but there are few comments like using err_t as a
>> boolean with inverted semantics is unintuitive. Check for grub_malloc
>> return value is completely missing. Goto is discouraged.
>> Can you send using git send to the ML so it can be reviewed properly?
>>
>> Le jeu. 24 avr. 2025, 15:44, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9cr=
it :
>>
>>> Hi,
>>>
>>> Sure, I've uploaded my changes to github:
>>> https://github.com/irush-cs/grub/tree/irush/testpci
>>>
>>> Generally, this is a 'testpci' command that accepts one or more PCI
>>> device IDs in the form "xxxx:yyyy" as arguments, or reads lines from a =
file
>>> given by the --file parameter, and returns true if one or more of those=
 PCI
>>> devices is present, and false otherwise.
>>>
>>> Thanks,
>>>     Yair.
>>>
>>>
>>>
>>> On Wed, 23 Apr 2025 at 18:13, Vladimir 'phcoder' Serbinenko <
>>> phcoder@gmail.com> wrote:
>>>
>>>> Hello. Such a functionality would be beneficial for GRUB. For more
>>>> details I'd have to see at least the proposed interface if not the act=
ual
>>>> patches
>>>>
>>>> Regards
>>>> Vladimir 'phcoder' Serbinenko
>>>>
>>>> Le mer. 23 avr. 2025, 11:56, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9=
crit :
>>>>
>>>>> Hi,
>>>>>
>>>>> We have a netboot environment, and for some machines we need to add
>>>>> different kernel parameters (or different initrd) according to specif=
ic
>>>>> devices - usually network devices, iommu, etc. things that cannot be =
tuned
>>>>> after the kernel is up.
>>>>>
>>>>> For this we developed a 'testpci' grub command that can be used as an
>>>>> 'if' condition test. Is this of any interest to the community? I'm no=
t sure
>>>>> what's the proper method for sending such ideas/patches.
>>>>>
>>>>> Regards,
>>>>>     Yair.
>>>>>
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000795a8706347dd609
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Patches should be in logical chunks. In your case sq=
uashing is the way to go</div><div><br></div><div data-smartmail=3D"gmail_s=
ignature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div><=
br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=
=3D"gmail_attr">Le mar. 6 mai 2025, 17:36, Yair Yarom &lt;<a href=3D"mailto=
:irush@cs.huji.ac.il">irush@cs.huji.ac.il</a>&gt; a =C3=A9crit=C2=A0:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><div d=
ir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div><br></div><div>I&#39;ve m=
ade the changes, but I&#39;m inexperienced with git send  or the policy her=
e. Should I send the patches as is (several commits for the fixes above), o=
r should I squash it, or commit per file, etc.<br></div></div></div><div><b=
r></div><div>Thanks,</div><div><br></div><div dir=3D"ltr"><div class=3D"gma=
il_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, 3 May 2025 at 17:01=
, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"aut=
o"><div>Generally looks ok but there are few comments like using err_t as a=
 boolean with inverted semantics is unintuitive. Check for grub_malloc retu=
rn value is completely missing. Goto is discouraged.</div><div dir=3D"auto"=
>Can you send using git send to the ML so it can be reviewed properly?</div=
></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr"=
>Le jeu. 24 avr. 2025, 15:44, Yair Yarom &lt;<a href=3D"mailto:irush@cs.huj=
i.ac.il" target=3D"_blank" rel=3D"noreferrer">irush@cs.huji.ac.il</a>&gt; a=
 =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x"><div dir=3D"ltr"><div dir=3D"ltr"><div>Hi,</div><div><br></div><div>Sure=
, I&#39;ve uploaded my changes to github:<br></div><div><a href=3D"https://=
github.com/irush-cs/grub/tree/irush/testpci" rel=3D"noreferrer noreferrer" =
target=3D"_blank">https://github.com/irush-cs/grub/tree/irush/testpci</a></=
div><div><br></div><div>Generally, this is a &#39;testpci&#39; command that=
 accepts one or more PCI device IDs in the form &quot;xxxx:yyyy&quot; as ar=
guments, or reads lines from a file given by the --file parameter, and retu=
rns true if one or more of those PCI devices is present, and false otherwis=
e.</div><div><br></div><div>Thanks,</div><div>=C2=A0=C2=A0=C2=A0 Yair.</div=
><div><br></div><br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" c=
lass=3D"gmail_attr">On Wed, 23 Apr 2025 at 18:13, Vladimir &#39;phcoder&#39=
; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div>Hello. S=
uch a functionality would be beneficial for GRUB. For more details I&#39;d =
have to see at least the proposed interface if not the actual patches</div>=
<div><br></div><div>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></d=
iv></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_att=
r">Le mer. 23 avr. 2025, 11:56, Yair Yarom &lt;<a href=3D"mailto:irush@cs.h=
uji.ac.il" rel=3D"noreferrer noreferrer" target=3D"_blank">irush@cs.huji.ac=
.il</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex"><div dir=3D"ltr"><div>Hi,</div><div><br></div><div>We have =
a netboot environment, and for some machines we need to add different kerne=
l parameters (or different initrd) according to specific devices - usually =
network devices, iommu, etc. things that cannot be tuned after the kernel i=
s up.<br></div><div><br></div><div>For this we developed a &#39;testpci&#39=
; grub command that can be used as an &#39;if&#39; condition test. Is this =
of any interest to the community? I&#39;m not sure what&#39;s the proper me=
thod for sending such ideas/patches.</div><div><br></div><div>Regards,</div=
><div>=C2=A0=C2=A0=C2=A0 Yair.</div><div><br></div><br></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer noreferr=
er" target=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.=
org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div><div><br clear=3D"all"></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div>
</div>
</div>
</div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000795a8706347dd609--


--===============5027399936549347746==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5027399936549347746==--

