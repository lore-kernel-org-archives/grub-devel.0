Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7016BCAC5B8
	for <grub-devel@archiver.kernel.org>; Fri, 26 Sep 2025 15:59:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v2Aq2-0007Zd-CN; Fri, 26 Sep 2025 11:58:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1v2Aps-0007Z9-Ix
 for grub-devel@gnu.org; Fri, 26 Sep 2025 11:58:16 -0400
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1v2Apg-0003ki-1B
 for grub-devel@gnu.org; Fri, 26 Sep 2025 11:58:16 -0400
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-57a604fecb4so2878622e87.1
 for <grub-devel@gnu.org>; Fri, 26 Sep 2025 08:57:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758902273; x=1759507073; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=xJVZ9Bt44jRywhOV6uCu1JbOnvmuWo/pKOYIhfqutkc=;
 b=NjMpjFUdRK1C6k/SJzEUhaB1/Gi4S/fWGPsp14msfGRBxkbfMcFEvf/GYYhKQIeF0e
 CF2V+VSHoPMoaOlqBciQ/mCJgAMmVv4mO0xtX2is0MaMR68DfGKLTpYniBmtZdaG81Gb
 70eTwd4bH345DP2IjrpHym/P+NOrspgglJRF+6ho7EFBudZku+xuKXAdxyFBSEVxjG+g
 JLjBVZBGQEJrWhfHod4b9AI838vy1hn2NkgG8wpbYXzZtqzglpyscr6F/EUKbYjR8Sn2
 1yPB3FUpOq8g/U6ja1G55Z3gVxrRa2DbeE97fVd6SMDYf2kEh6OSoe68RqajRMs5FlyY
 16Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758902273; x=1759507073;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xJVZ9Bt44jRywhOV6uCu1JbOnvmuWo/pKOYIhfqutkc=;
 b=mkwS8gA/mryN05vllID/Kb4g2ftAJyTLt0BferptZlvYzWSw6RpW0jD9CbM/Z6iH0M
 fo63M/g6pnfep6MRVbswM4HI73erukHpzVE5WrAu+cZAv8AqQ/TBa3Xv/M3/A3S66K2f
 q7Qgoq8T06o8zE45w8Syc/lYoijlrsYZPXHgPJbD3s0E4jgtD7oAQxvIBxsYS8N2cafg
 OCcd2U3Qglya77LnZFr5PhLEEBQIWazJrdrpYDKxURGcaDk+AnPumtmLhTndbfV8BHJx
 HK0exu7jWoGqIEJ6i58vgg1PAvLuo8wcHJv5vGTdX66TjfspirQwWaBqEubeRrNzkUnC
 B29g==
X-Gm-Message-State: AOJu0YxBPnuNr2w3KC+2G6b4dsilqO3pBcvpB1Q1ohq8Km96RV1Gx7cz
 TEMbHevVMa4npYtLSnpRUBoYnWn1lVUq3ElAh+h/2CUpLNdIxnRcFv0TfAPULjjQhCm0Avn8lva
 X4pa3Hrr+BKRVID6Kdfo/yCLaelmvgVg=
X-Gm-Gg: ASbGncvsHRYuKLWo4UDErhTil00soCZBLBFtg7gQOe//z0gaOn3kbKtrn3k1EOLMUXi
 MTY3K3dMC6RbgSyF6mqFakPSm7GEtFir4D25b06FghUN7csrwuhEIr7bMFGjC0denSUZ+KVPQxH
 QfFyrGzsUPLOiWEmlas087t0YfQggzBhxGrP/66wtR8+NjONIRllah+u7gzYLQCfCOtGRMOAiEO
 L/BQ1uuMAgzSLiGFltwQ+UtUD+c3w==
X-Google-Smtp-Source: AGHT+IHriqFw9vSrPx3pXSaJzCqGNdhQgfs/ahHXIdrwVWkjuCdKahzkYbvI8w5cynasFU9QL0RBPpR1FIlZvtnnXxw=
X-Received: by 2002:a05:6512:3dab:b0:55f:71d2:e5b2 with SMTP id
 2adb3069b0e04-582d3ba09cdmr2615777e87.55.1758902272946; Fri, 26 Sep 2025
 08:57:52 -0700 (PDT)
MIME-Version: 1.0
References: <20250923233332.2748851-1-lsandova@redhat.com>
 <CAEaD8JPUwQq_Cs9R0AmBe2Y-BUdx9wuWRHC87CqJv728HmLQ6Q@mail.gmail.com>
 <CACF7NThk12Hzv1BcE1LijzZhwzNYg52OBtoj54gAFTqkrpw+Wg@mail.gmail.com>
In-Reply-To: <CACF7NThk12Hzv1BcE1LijzZhwzNYg52OBtoj54gAFTqkrpw+Wg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Sep 2025 18:57:42 +0300
X-Gm-Features: AS18NWB1io0mxZAbZkjLFtFBiIhn0F92pIAZdsxlNy7qQuUyMR_ga7ofxa-F_js
Message-ID: <CAEaD8JPXHxJZvNVi0P4iMrzqM5y4oktKF+FPfgcxgwAhiQoeZg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] Make grub_error() more verbose
To: Leo Sandoval <lsandova@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x132.google.com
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
Content-Type: multipart/mixed; boundary="===============6179682486784464103=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6179682486784464103==
Content-Type: multipart/alternative; boundary="0000000000002c750b063fb65922"

--0000000000002c750b063fb65922
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 25 sept. 2025, 21:04, Leo Sandoval <lsandova@redhat.com> a =C3=A9cr=
it :

>
>
> On Wed, Sep 24, 2025 at 1:55=E2=80=AFPM Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>> What is the influence on core.img size on i386-pc? Are we still within
>> our promises for supporting 31K gaps with simple config?
>>
>
> running this in both grub versions
>
> $ grub2-mkimage -O i386-pc -p /tmp -o core.img biosdisk part_msdos ext2
>
> core.img file increases from  34538 to 35132 bytes, so the increase is
> about 0.6K.
>

0.6K out of 31K is a lot. Is there a way to decrease this overhead?


>>>  extern grub_err_t EXPORT_VAR(grub_errno);
>>>  extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];
>>>
>>> -grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...=
)
>>> -    __attribute__ ((format (GNU_PRINTF, 2, 3)));
>>> +grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file,
>>> const int line, const char *fmt, ...)
>>> +       __attribute__ ((format (GNU_PRINTF, 4, 5)));
>>> +
>>> +#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt=
,
>>> ##__VA_ARGS__)
>>> +
>>> +
>>>  void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__
>>> ((noreturn));
>>>  void EXPORT_FUNC(grub_error_push) (void);
>>>  int EXPORT_FUNC(grub_error_pop) (void);
>>> --
>>> 2.50.1
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>

--0000000000002c750b063fb65922
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div class=3D"gmail_qu=
ote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 25=
 sept. 2025, 21:04, Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com"=
>lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D=
"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Sep 24, 2025 at=
 1:55=E2=80=AFPM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailt=
o:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com=
</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">=
<div dir=3D"auto"><div>What is the influence on core.img size on i386-pc? A=
re we still within our promises for supporting 31K gaps with simple config?=
</div></div></blockquote><div>=C2=A0</div><div>running this in both grub ve=
rsions</div><div><br></div><div>$ grub2-mkimage -O i386-pc -p /tmp -o core.=
img biosdisk part_msdos ext2</div><div><br></div><div>core.img file increas=
es from=C2=A0 34538 to=C2=A035132 bytes, so the increase is about 0.6K.</di=
v></div></div></blockquote></div></div><div dir=3D"auto"><br></div><div dir=
=3D"auto">0.6K out of 31K is a lot. Is there a way to decrease this overhea=
d?</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_q=
uote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex"><br>
=C2=A0extern grub_err_t EXPORT_VAR(grub_errno);<br>
=C2=A0extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];<br>
<br>
-grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...)<br=
>
-=C2=A0 =C2=A0 __attribute__ ((format (GNU_PRINTF, 2, 3)));<br>
+grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file, const =
int line, const char *fmt, ...)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0__attribute__ ((format (GNU_PRINTF, 4, 5)));<br=
>
+<br>
+#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt, ##=
__VA_ARGS__)<br>
+<br>
+<br>
=C2=A0void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__ ((n=
oreturn));<br>
=C2=A0void EXPORT_FUNC(grub_error_push) (void);<br>
=C2=A0int EXPORT_FUNC(grub_error_pop) (void);<br>
-- <br>
2.50.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>
</blockquote></div></div>
</blockquote></div></div></div>

--0000000000002c750b063fb65922--


--===============6179682486784464103==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6179682486784464103==--

