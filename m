Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A2D19106ACD2
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 17:23:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0jkR-0003Ne-Rd; Thu, 12 Mar 2026 13:22:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w0jkM-0003NI-8Z
 for grub-devel@gnu.org; Thu, 12 Mar 2026 13:22:54 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w0jkI-0004Ao-Ss
 for grub-devel@gnu.org; Thu, 12 Mar 2026 13:22:53 -0400
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-661d929219bso1457017a12.0
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 10:22:50 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773336169; cv=none;
 d=google.com; s=arc-20240605;
 b=P+kT1+YSp5pKLmGJDQJCUCTwGPxNP6i8YZ61JKzHqrQpJNBuBPgUtC4y+TA7T1aOXG
 3wBDrJLBbMHdsiLrKc0FMYjNx1Yu5ng5g7y+HS0WCJzQuJ5knZNDnQmWOm3X9FKXXEG2
 aU4biGFnnbM7fLMKaatlUTAU2tKFYH3b+qUj364SV7HCwq2+Nsi7M1stiwcsZ4ZJooWT
 A22SerG/tG5JgfKuBeq6l9gw9DfV2uAmtsvoRFi0hic3+xifXKnzZ61pvshucuAmLqnf
 g2Sr14WyMMwMdFm8utjuJBOKavk3VDoaIGlmXXO/C4Cy6YG/+qi05xOTFZnDQv660wbN
 n6Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=S2qQqY/LH9S/eb0RfHQwusa76BZbr/JqlehgqOn4gSY=;
 fh=m5jCd5M6XKI1NXz/oOQr2flQneyuOwwHDX8JRqvh6QU=;
 b=GQr2Q0XJ4u6pkVJcGGpLNAH+1i/usQ6NANzxefgO0kYl6DbId6hLj97Q7EZhxV13xY
 d0NbWXolKDBCfhdZXIwYw7CfJsQwwlJx+1wBvSZHQXTVrCS8c+fSLBPNc4TAoGznIFnV
 qUL8mwBpDV3g/ar5nz38FDUaFzsEa1Z3zi+47shN5f1OmQdmaGzVLAdFyFCERqw7vRmU
 R9MhgqeSzFVarXunn36xW99NZwqInuG+UMFGtwn05GPDr+qQD0hwy7pFzMQATSGcmC4M
 UElGtQ6zSSG2qOAiBA1oiM3K1mutca1dUT+0wSG24dsz7McgsfOYTC5A+ofsN/2b6j8V
 OLDQ==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1773336169; x=1773940969; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=S2qQqY/LH9S/eb0RfHQwusa76BZbr/JqlehgqOn4gSY=;
 b=b52cNFC/2tilLYAaPQdcHcZkmoMe+FBkWix3RksEd2VZVZULJskkxFWsYt9boJMKsx
 eK7M6apuhNzlRtmtzm5hbrUBnQ8TRQXk156K4jht5qH4awt/otD20LHsHzFbSDV1tUWT
 tiMfyHyt2BPqK5xrmbeSypTT9ADn7cPB0Y0Xo9NPJMkPFZBEq01+dr+8Tp/6AHTwMdvD
 ffMP0af7TpNxbLs8YA6hmHcZaPr/PVW7xx9g4HgSZL9RIakH/7/5VZNnTu9KobAvFCHi
 ca1ecJ4/iingBlhBR0l2Yli+dZThW8dxaFHKF6z+Rtd2Q9WgcldTodh9ekjIHDXcEJRX
 vavA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1773336169; x=1773940969;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=S2qQqY/LH9S/eb0RfHQwusa76BZbr/JqlehgqOn4gSY=;
 b=wUKnioEs6TM5uZ/AnixhZgKLS7ZKd8vDUWzBts/ppBoAFdx/6o/V/t8G6UztCPgTnj
 MkKOUGv9odg0RMz7wVqFdylmmLiyvcskc2hMlY0HnSSoI+phuQ9FVSKB6rT4CdvOY338
 D7RaUnufrsGCof9R8O2MHH0p1F5M0AIc3hBkpRmdjxgTyW+AKgV7ZtSSEVLqxjBzLtQu
 M2f93cj85n8tLsLqH2IGYXoxWmQm3R7Y5x5miflp++BW//4faEaYlHVfxFLmvXI2Msps
 ZAQZX/Oc486P+RLXm9USTu4g6TPv9bmSXxxB3Os+8fvM/Dk9or3oYOPmYRWBBNWubkMf
 uK1w==
X-Gm-Message-State: AOJu0Yy/TsfHiJycoUIJN5MKUFb+/Q7V6aQLCmYaZtayURbnooCp8E3A
 SHNPOU1jDxeibCEowNzxRMuBjateaoAMomIbABeK1iGAqMDHgvyxN5B8J9/VACuxe9bNW/x3Bvk
 0RR4VZerYr72da82AWmnQN45M87+ObSF7kQ==
X-Gm-Gg: ATEYQzyvBiu4pDXsDFqPmwTid5RiRCC7KBofwDsahY8dvDvE9n6DFJK3yP4OH5vM8S0
 MqcPOAaHHHwECDYnQt8KWSNhcr6sj0mBDVSVc5rZs7STqr0ZMgKlJTBMPv7HvZHXlsOBafocl/1
 fIFHT0JDQzMuDvD9QJryI6+tJJCSwtmaKA/YvKgC8MEVFPEzu9LunwJrjfstX5u/QDjmQGRNrdT
 1M5FsmN//SGAZ92p1mtzEqO3LqYGgu9O6syVsbAGbLhEXisJl3TLn+c135oV9ZAwlmRQL2JYNkT
 Cr83xZPpesN5+IEnkwciYWYRQ0M3h8xf0GSzmI9c4A==
X-Received: by 2002:a17:907:25cc:b0:b86:ef1f:6d19 with SMTP id
 a640c23a62f3a-b9765319834mr11957366b.59.1773336168428; Thu, 12 Mar 2026
 10:22:48 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
In-Reply-To: <20260312163042.2189685-1-lsandova@redhat.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 12 Mar 2026 13:22:37 -0400
X-Gm-Features: AaiRm51LL67sSfqZaKb3GIgvPjdMV4neXhMskLml_eWRz-HDi5bQG3UyAJiXsKk
Message-ID: <CA+04=DZkPMAgpnHJNeZof-LzeAbLs4bqxmPVS3kqs+DLjsmeWg@mail.gmail.com>
Subject: Re: [PATCH 1/2] MAINTAINERS: update maintainers list
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x52a.google.com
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
Content-Type: multipart/mixed; boundary="===============0931150246443163771=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0931150246443163771==
Content-Type: multipart/alternative; boundary="00000000000062f639064cd7007e"

--00000000000062f639064cd7007e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Andrew Hamilton <adhamilt@gmail.com>

On Thu, Mar 12, 2026 at 12:31=E2=80=AFPM Leo Sandoval via Grub-devel <
grub-devel@gnu.org> wrote:

> Based on the recent announcement [1] by Daniel Kiper to step down,
> two new maintainers are joining the project to balance the work that Dani=
el
> had (during 10 years!).
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2026-02/msg00021.html
>
> Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  MAINTAINERS | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 45e870c787..eeef70f42f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2,7 +2,8 @@ List of current GRUB maintainers and some basic
> information about the project
>
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
>
>  Here is the list of current GRUB maintainers:
> -  - Daniel Kiper <daniel.kiper@oracle.com> and <dkiper@net-space.pl>,
> +  - Leo Sandoval <lsandova@redhat.com>,
> +  - Marta Lewandowska <mlewando@redhat.com>,
>    - Alex Burmashev <alexander.burmashev@oracle.com>,
>    - Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>.
>
> @@ -25,6 +26,7 @@ Here is the list, sorted alphabetically, of past GRUB
> maintainers and people who
>  strongly contributed to the project:
>    - Andrei Borzenkov,
>    - Bryan Ford,
> +  - Daniel Kiper,
>    - Erich Stefan Boleyn,
>    - Gordon Matzigkeit,
>    - Yoshinori K. Okuji.
> --
> 2.52.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000062f639064cd7007e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-by: Andrew Hamilton &lt;<a href=3D"mailto:adhami=
lt@gmail.com">adhamilt@gmail.com</a>&gt;</div><div><br><div class=3D"gmail_=
quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, =
Mar 12, 2026 at 12:31=E2=80=AFPM Leo Sandoval via Grub-devel &lt;<a href=3D=
"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">Based on the recent announcement [1] by Daniel K=
iper to step down,<br>
two new maintainers are joining the project to balance the work that Daniel=
<br>
had (during 10 years!).<br>
<br>
[1] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2026-02/msg000=
21.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archive=
/html/grub-devel/2026-02/msg00021.html</a><br>
<br>
Signed-off-by: Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat.com"=
 target=3D"_blank">mlewando@redhat.com</a>&gt;<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" targ=
et=3D"_blank">lsandova@redhat.com</a>&gt;<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" =
target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0MAINTAINERS | 4 +++-<br>
=C2=A01 file changed, 3 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/MAINTAINERS b/MAINTAINERS<br>
index 45e870c787..eeef70f42f 100644<br>
--- a/MAINTAINERS<br>
+++ b/MAINTAINERS<br>
@@ -2,7 +2,8 @@ List of current GRUB maintainers and some basic information=
 about the project<br>
=C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D<br>
<br>
=C2=A0Here is the list of current GRUB maintainers:<br>
-=C2=A0 - Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" targe=
t=3D"_blank">daniel.kiper@oracle.com</a>&gt; and &lt;<a href=3D"mailto:dkip=
er@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt;,<br>
+=C2=A0 - Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" target=3D=
"_blank">lsandova@redhat.com</a>&gt;,<br>
+=C2=A0 - Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat.com" targ=
et=3D"_blank">mlewando@redhat.com</a>&gt;,<br>
=C2=A0 =C2=A0- Alex Burmashev &lt;<a href=3D"mailto:alexander.burmashev@ora=
cle.com" target=3D"_blank">alexander.burmashev@oracle.com</a>&gt;,<br>
=C2=A0 =C2=A0- Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:=
phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;.<br>
<br>
@@ -25,6 +26,7 @@ Here is the list, sorted alphabetically, of past GRUB mai=
ntainers and people who<br>
=C2=A0strongly contributed to the project:<br>
=C2=A0 =C2=A0- Andrei Borzenkov,<br>
=C2=A0 =C2=A0- Bryan Ford,<br>
+=C2=A0 - Daniel Kiper,<br>
=C2=A0 =C2=A0- Erich Stefan Boleyn,<br>
=C2=A0 =C2=A0- Gordon Matzigkeit,<br>
=C2=A0 =C2=A0- Yoshinori K. Okuji.<br>
-- <br>
2.52.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--00000000000062f639064cd7007e--


--===============0931150246443163771==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0931150246443163771==--

