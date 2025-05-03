Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86A51C369C2
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 14:00:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uBDPQ-0008Jv-NK; Sat, 03 May 2025 10:00:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uBDOx-00082O-Gx
 for grub-devel@gnu.org; Sat, 03 May 2025 09:59:39 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uBDOv-0006Om-84
 for grub-devel@gnu.org; Sat, 03 May 2025 09:59:35 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-30dd5a93b49so26220621fa.0
 for <grub-devel@gnu.org>; Sat, 03 May 2025 06:59:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746280769; x=1746885569; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=5hZNJPyTquv4gq7AOrS0R+XVih115yUom9hPjDkLKBQ=;
 b=RTWpMIuuNfXNT5UQvfSvQaHty2CufFeGbLkGBDOhKDzljAP3AwyaYbhD8xJxhKf0H7
 KQ2fQ0jYBfbWJ/oI1ESHnklK4sW7etd88029sNTdEAzl3uXNgnRzw3zZ+AfMVCNCIWT+
 SfLRAwKFmi5/njlWfmTdQJAb/Wi4Df6PIC/K5mfXZGQZnqJSLkuj+RlFedhiJWQNE4c2
 ZaOUDgEsPfavTXv+o/+jMjPgyYAC0KPzcoKssxqEwYRr6ZWrIReYq1eyVnsFo8Xf2cAP
 P0sljrCzhutpdTd/BYBbuocYXYebd2BwSwTHGVhWwP9pbv+ZdWWEE0nFHwkBvtf402iL
 X7pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746280769; x=1746885569;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=5hZNJPyTquv4gq7AOrS0R+XVih115yUom9hPjDkLKBQ=;
 b=uAI2ihqwpSF4lq1oIIgMgtxDdNcCm2Q4SnWOkRWerCfutlcWJruXNFBoDAL30pUAxR
 y/0qryxipoARoVR3rj4uGMYfwtLigh5xAJq4wIKHnV9wyD33NMZ7k+ZlqUc8dsQk/xzr
 WZeJluSMGJm3Vo1L0GK6mPtlpWu253NZO2zSB8DtfVmmekRvI+B88ou5WIPgjWVsrr6f
 Z3bcjVz3lfkvNpCDswQGwWXhaGIF9IdS7s+l6hzsrHKDEHXYQPYQMuSK9NM8+DFhM1ZA
 34SmUvF11sL+ACtLQqBzSnNsiYeGsRUd6slWXGaxX6RmYtOm2IZdYUrroWT57bV+ds2l
 0ddw==
X-Gm-Message-State: AOJu0YzKHbD+wHIjKhaT93UGnTDNqWm8yH/cbOfnnrGm4o7CPNcpdXtV
 lohuchpwC6he+MD9UskUJzv4GtihglY/8z8PSaw48GUE2cR9k9G1jbD6QqJ2CI7+Ws76xZGK4tQ
 ZSF7ROQZnTi9xU4vpTHLuL8+3ihxVaw==
X-Gm-Gg: ASbGncuLngXiOnxOuhbEIk+0I49t3Uxvf7qAJ4zkj36y99DI9QncNNKr8EbS+IfOWqc
 xVu8L/FpYpwVVGY3dB5Tzvd3L5yov+w7Uusvv21295ariNa//XElWV566zCwErliU4elTmsM/o8
 lhaQzGNmQdKD290sqXnVYiK/U=
X-Google-Smtp-Source: AGHT+IHZGZUFVYjS+P2yMWCaBUTfT/SrbZHgfd6e6zWYmkgRjlQ/yWVkkp2CWAYyHQ0+W2mXCx4vCIp+nDV8P7Ux/dw=
X-Received: by 2002:a05:651c:249:b0:308:f4cc:9519 with SMTP id
 38308e7fff4ca-32348655953mr3526791fa.5.1746280768870; Sat, 03 May 2025
 06:59:28 -0700 (PDT)
MIME-Version: 1.0
References: <CAAHNG4aqXF4G6i7KiXeg9K+3dHe77wHX6oLJWk1y2htWGJio8g@mail.gmail.com>
 <CAEaD8JMoZn3osttQOvaN=ix8dG9ZYP9BFWgyuAa1mvOQyEcWEA@mail.gmail.com>
 <CAAHNG4YVvEKCCAGHTJJm16d2jk0z4gS9vFwCHJbpfnhZrUXwgg@mail.gmail.com>
In-Reply-To: <CAAHNG4YVvEKCCAGHTJJm16d2jk0z4gS9vFwCHJbpfnhZrUXwgg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 3 May 2025 16:59:19 +0300
X-Gm-Features: ATxdqUHilMEZJCLOQenTcQ93gpk-eHCackS43qoCYQp4apzfRDv_qHxLKta2vqI
Message-ID: <CAEaD8JOz2HZGrGzMbbP5Gnn-BRNVnNNX=sFYeg-bWmBBzvrU5g@mail.gmail.com>
Subject: Re: Testing for specific PCI devices
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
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
Content-Type: multipart/mixed; boundary="===============7385710837881368730=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7385710837881368730==
Content-Type: multipart/alternative; boundary="000000000000e81e2f06343bace9"

--000000000000e81e2f06343bace9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Generally looks ok but there are few comments like using err_t as a boolean
with inverted semantics is unintuitive. Check for grub_malloc return value
is completely missing. Goto is discouraged.
Can you send using git send to the ML so it can be reviewed properly?

Le jeu. 24 avr. 2025, 15:44, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9crit =
:

> Hi,
>
> Sure, I've uploaded my changes to github:
> https://github.com/irush-cs/grub/tree/irush/testpci
>
> Generally, this is a 'testpci' command that accepts one or more PCI devic=
e
> IDs in the form "xxxx:yyyy" as arguments, or reads lines from a file give=
n
> by the --file parameter, and returns true if one or more of those PCI
> devices is present, and false otherwise.
>
> Thanks,
>     Yair.
>
>
>
> On Wed, 23 Apr 2025 at 18:13, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>> Hello. Such a functionality would be beneficial for GRUB. For more
>> details I'd have to see at least the proposed interface if not the actua=
l
>> patches
>>
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> Le mer. 23 avr. 2025, 11:56, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9cr=
it :
>>
>>> Hi,
>>>
>>> We have a netboot environment, and for some machines we need to add
>>> different kernel parameters (or different initrd) according to specific
>>> devices - usually network devices, iommu, etc. things that cannot be tu=
ned
>>> after the kernel is up.
>>>
>>> For this we developed a 'testpci' grub command that can be used as an
>>> 'if' condition test. Is this of any interest to the community? I'm not =
sure
>>> what's the proper method for sending such ideas/patches.
>>>
>>> Regards,
>>>     Yair.
>>>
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
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000e81e2f06343bace9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Generally looks ok but there are few comments like u=
sing err_t as a boolean with inverted semantics is unintuitive. Check for g=
rub_malloc return value is completely missing. Goto is discouraged.</div><d=
iv dir=3D"auto">Can you send using git send to the ML so it can be reviewed=
 properly?</div></div><br><div class=3D"gmail_quote gmail_quote_container">=
<div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 24 avr. 2025, 15:44, Yair Yar=
om &lt;<a href=3D"mailto:irush@cs.huji.ac.il">irush@cs.huji.ac.il</a>&gt; a=
 =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"=
><div dir=3D"ltr"><div>Hi,</div><div><br></div><div>Sure, I&#39;ve uploaded=
 my changes to github:<br></div><div><a href=3D"https://github.com/irush-cs=
/grub/tree/irush/testpci" target=3D"_blank" rel=3D"noreferrer">https://gith=
ub.com/irush-cs/grub/tree/irush/testpci</a></div><div><br></div><div>Genera=
lly, this is a &#39;testpci&#39; command that accepts one or more PCI devic=
e IDs in the form &quot;xxxx:yyyy&quot; as arguments, or reads lines from a=
 file given by the --file parameter, and returns true if one or more of tho=
se PCI devices is present, and false otherwise.</div><div><br></div><div>Th=
anks,</div><div>=C2=A0=C2=A0=C2=A0 Yair.</div><div><br></div><br></div><br>=
<div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, 23=
 Apr 2025 at 18:13, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"ma=
ilto:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.=
com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x"><div dir=3D"auto"><div>Hello. Such a functionality would be beneficial f=
or GRUB. For more details I&#39;d have to see at least the proposed interfa=
ce if not the actual patches</div><div><br></div><div>Regards<br>Vladimir &=
#39;phcoder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote"><=
div dir=3D"ltr" class=3D"gmail_attr">Le mer. 23 avr. 2025, 11:56, Yair Yaro=
m &lt;<a href=3D"mailto:irush@cs.huji.ac.il" target=3D"_blank" rel=3D"noref=
errer">irush@cs.huji.ac.il</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div>Hi,</div><div>=
<br></div><div>We have a netboot environment, and for some machines we need=
 to add different kernel parameters (or different initrd) according to spec=
ific devices - usually network devices, iommu, etc. things that cannot be t=
uned after the kernel is up.<br></div><div><br></div><div>For this we devel=
oped a &#39;testpci&#39; grub command that can be used as an &#39;if&#39; c=
ondition test. Is this of any interest to the community? I&#39;m not sure w=
hat&#39;s the proper method for sending such ideas/patches.</div><div><br><=
/div><div>Regards,</div><div>=C2=A0=C2=A0=C2=A0 Yair.</div><div><br></div><=
br></div>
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
</blockquote></div><div><br clear=3D"all"></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000e81e2f06343bace9--


--===============7385710837881368730==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7385710837881368730==--

