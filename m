Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6722DC369CA
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 09:57:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5Lzt-0001Dc-BI; Thu, 17 Apr 2025 05:57:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5Lzp-0001Bu-SH
 for grub-devel@gnu.org; Thu, 17 Apr 2025 05:57:26 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5Lzo-00024o-1L
 for grub-devel@gnu.org; Thu, 17 Apr 2025 05:57:25 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5499d2134e8so690240e87.0
 for <grub-devel@gnu.org>; Thu, 17 Apr 2025 02:57:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744883842; x=1745488642; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=HrbNsKiQhsaSJE1lbnS/2fNxcENowVDOJ/NPNc2RgnM=;
 b=PvBMISn5EXFGUO8cc4E/PkCTBM8NLTyznTdn4uO4YrLINwSEuxdx8wkZLEaekF1wzb
 TMa4pWSypFfp3Lv9RXv2SuSwnZyzoC8YxfuyZK2ZWZkRXUj5V77MPHSfPWV9KCsudfWK
 w9ZVIjtkIGSJ2ETmv2Sl7fFXRNIGwQGrRwvR8zv+d3apWhmp+XDyRlIUseo9Oe94Xvls
 EggQRisLaIij6uqtcevFBXSIypHzlVkFd/ZwPMEnO+/2hRa8PFXcy8mfzhmumeF1EnuN
 DUWgR0aslbF2lfy1hdfxS7Xem5hvO6IJWY8U0w+M9qH0Vsw2a5bHK8dj6Eyu3NwIX+bg
 HnUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744883842; x=1745488642;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=HrbNsKiQhsaSJE1lbnS/2fNxcENowVDOJ/NPNc2RgnM=;
 b=YWtpjeSMYSrVsiYn72gwlYStKIasS15FoYrlkAFYwM24VKLh8CCyQMcbFTB4YJHdKJ
 K7UGZHLw6LtlgO3yKra2zCgJy/RST7/JMTWAilb0Z7IQEvzUTdL48gtFUhOG+1f2rDTA
 wnh1N7gRXBW83sBrChfLfKlDluORA9ejFdO/YhOe7S+1RQJaXB4260E2qpov6ZhX8L+k
 b6VjHoG26Sx9aDP8eTU4jjxWW5Ppu+SKDpdTMswGMyPMM3jqdQ6LLNxp34yyhu5EHR0k
 +VkDhmLLW4WiZuVBWsQn5VI6hIAWLWXvMW3tFgGXTgpaTGvFKDrNKlI+6OwaeHADIDeZ
 uYWA==
X-Gm-Message-State: AOJu0YxYTNRhu3G41luivVo7zJOe4T1yednRpBHHjwZXU91wQL3uCqUl
 8TFiyPt6E/CKB+4LOaAE7mdNkFLVxID5/IuOJPli7YNZ/8ifl+WIsXAhpYphm34VUi8Vvx84PLn
 3Uzu1JWLHGL5lDnw/Zmnogg3Oa6lQMA/J
X-Gm-Gg: ASbGncsM85JiJkVcqWcAHBPfDdz1F0peeC67X3N3b2LPXemOcZfTzc+ByF/vIieNNne
 gAzmYoxexbR54xpFVVEftNI39hTfFl0oqu85CtfX6QFvJd4Zt4XWmTQ0N8Z/dLdQTqhUpgGmvjU
 kzffthOz6pacSPtpriJVrJHBE=
X-Google-Smtp-Source: AGHT+IEjX4vf4P/c4m2fyCgd/bG9FWyUrd+tti7QJ4GrNxKI+ZfMZj3JLUarsC4VZ81ONyRMbfU5O1YxyJPUcFG/rjI=
X-Received: by 2002:a05:6512:2308:b0:549:8ebe:b3c8 with SMTP id
 2adb3069b0e04-54d64a9290emr1828694e87.11.1744883841501; Thu, 17 Apr 2025
 02:57:21 -0700 (PDT)
MIME-Version: 1.0
References: <20250416195914.3936384-1-paymon@encs.concordia.ca>
 <CAEaD8JOdCPmcND+uLENgKdRETddkchgUn5rQfPtsWuwYV_xEWQ@mail.gmail.com>
 <7k6z7ibdia6hcb5xckg4hkfxxqfqdeokkxg7vekhcs3ilmbghy@erx5dseo7ift>
 <CAEaD8JPy5v2ARL8QQtiswF98PcO8SvgoPkHs5LdzQLzgbUaHiw@mail.gmail.com>
In-Reply-To: <CAEaD8JPy5v2ARL8QQtiswF98PcO8SvgoPkHs5LdzQLzgbUaHiw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 17 Apr 2025 12:57:11 +0300
X-Gm-Features: ATxdqUFluSphPH-_GIYmPrAqMb2xGwMIrKkk2MhSk4fkaYJy1YxsTpdDxy5aN3I
Message-ID: <CAEaD8JNr2YX_yW34G-vjEN-G-1_VcefY34N9FAJU=XJtj7z0mw@mail.gmail.com>
Subject: Re: [PATCH] efi/mm: relax memory type request we're asking for from
 allocate_pages()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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
Content-Type: multipart/mixed; boundary="===============0965550058356713118=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0965550058356713118==
Content-Type: multipart/alternative; boundary="0000000000008c15780632f66d1c"

--0000000000008c15780632f66d1c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 avr. 2025, 00:09, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :

>
>> > If so I see a solution in having a code that would check paging table
>> and
>> > then decide on maximum usable memory
>>
>> any other arch doing this that i can imitate?
>>
> None currently. It could look like something along the lines:
> * Allocate pages
> * Check that they are mapped properly
> * If not, add missing pagetable entries.
>
I made a draft of a new workaround:
https://github.com/phcoder/GRUB/commit/2205039c48883c1a214c2a2e2f74f3f3e090=
7505

Testing it is a problem as original report dates back to 2011 and it's
impossible to know if any newer system is affected. I guess I'll have to
modify tianocore to have this bug.



>
>> --
>>
>>                Paymon
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--0000000000008c15780632f66d1c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 17 avr. 2025, 00:09, Vla=
dimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com"=
>phcoder@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><div dir=3D"auto"><div><div class=3D"gmail_quote"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex"><br>
&gt; If so I see a solution in having a code that would check paging table =
and<br>
&gt; then decide on maximum usable memory<br>
<br>
any other arch doing this that i can imitate?<br></blockquote></div></div><=
div dir=3D"auto">None currently. It could look like something along the lin=
es:</div><div dir=3D"auto">* Allocate pages</div><div dir=3D"auto">* Check =
that they are mapped properly</div><div dir=3D"auto">* If not, add missing =
pagetable entries.</div></div></blockquote></div></div><div dir=3D"auto">I =
made a draft of a new workaround:=C2=A0</div><div dir=3D"auto"><a href=3D"h=
ttps://github.com/phcoder/GRUB/commit/2205039c48883c1a214c2a2e2f74f3f3e0907=
505">https://github.com/phcoder/GRUB/commit/2205039c48883c1a214c2a2e2f74f3f=
3e0907505</a></div><div dir=3D"auto"><br></div><div dir=3D"auto">Testing it=
 is a problem as original report dates back to 2011 and it&#39;s impossible=
 to know if any newer system is affected. I guess I&#39;ll have to modify t=
ianocore to have this bug.</div><div dir=3D"auto"><br></div><div dir=3D"aut=
o"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_contai=
ner"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex"><div dir=3D"auto"><div dir=3D"auto"><br=
></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">
<br>
-- <br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Paymon<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div></div>
</blockquote></div></div></div>

--0000000000008c15780632f66d1c--


--===============0965550058356713118==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0965550058356713118==--

