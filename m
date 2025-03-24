Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D360C36002
	for <grub-devel@archiver.kernel.org>; Mon, 24 Mar 2025 14:30:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1twioF-0003Q3-NY; Mon, 24 Mar 2025 10:29:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1twio8-0003PP-DY
 for grub-devel@gnu.org; Mon, 24 Mar 2025 10:29:40 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1twio5-0000M0-Jq
 for grub-devel@gnu.org; Mon, 24 Mar 2025 10:29:39 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-307325f2436so45265031fa.0
 for <grub-devel@gnu.org>; Mon, 24 Mar 2025 07:29:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742826574; x=1743431374; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=E2UtyvsAOPeNwsLaObWRpNOZLP6XrJyv8nxdhrAdxxQ=;
 b=bp9iHy/ch472eUa7swsvBkC5yE7d7AxwELEniuYCxNuT7Loum92npn5+ZP3gc7XD7o
 Xz3TRy+75d+90LE3a+rjNHneRXeX/49QrSZ4kmIN50jC02GKeGXKpNdoChdO9lKAJdVn
 s7p54nNnBTZDwP4iZUU/bfQsoSBaiz/Lly8oWmhdhiO5a9v0cUFocueO9DN1PQTEbo0g
 GWEY8lwKGHdjoeRfS2IFGSqsCWdAfoxVErE3C/8xLQFG0F38JvVV6u7vlxCWFo7uPsW2
 dtdg99IjB68rMU5rpTVVetFkH16LhvI82TI/Fc8slTq9gSwS65avN31m0A+wvlSO/bQO
 gIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742826574; x=1743431374;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=E2UtyvsAOPeNwsLaObWRpNOZLP6XrJyv8nxdhrAdxxQ=;
 b=o4u3/KMySetIuGLFOFl0mSoR4fb+wxZIMHnG3UcB2IywytR7aRQpt2BZ2VH9rYWw7W
 L+Sw/VhpVjxmhjB9mNjJlBs7Ct5wyXVWOTKODSa9HIO0icJjdzqtLBDRSxHATEmgk2yU
 RyZIRlAKU+DbSsyevkrYNosMMsghYU+ihMJN2NImgbLgsFE2AmWgceQGWqbOHM0+3SN/
 U6nkIrZzBOLYX11UcS4pVA+0eIcH5TnrMURPFqgmXfTUtLnQZUyb9P8RonW+mvhWFmHd
 IhRXPbI9olkOXFj/wra/VIvSyOw23GmEaX2PfWxgxvC+nof6I62ZFFTzPh8lS6iQIKDA
 uPwQ==
X-Gm-Message-State: AOJu0YzhHO5hEB55ddcJ4bzidyTMVd2UWmNVn4qc1NNKMAB8vl8qm0ra
 0FI8nCUQ9IWmuINmHnLhXz/s+lwWnZn5v2ecUHBxjqBGULKl7nxAzJB/sAGB31QkFkwS3gPMw9E
 l8EOG/0Bp0lNu+TpyeGd6xyRqedc+xg==
X-Gm-Gg: ASbGncvd9pSzx/iG1Mh2DaVonfSF8n5TdcmaMEwZB76Tv7VKZPpEHlSuCvk9k0E3ZOb
 bbonsFXGDLxXEDnLd3DrD7bJZzLTO9KXiHo4EOZTtve7QQxy5AjKpb4aoCWFO2X09FFPv33vrku
 53gYLz6qkEpOsHy4tGcgfudOAfrEA=
X-Google-Smtp-Source: AGHT+IG+NKTLwoWv0rmx2UwDGd8qRJQbhXk5NzB1LHWq7umN2kBoDAocaS7GodW23XEdycQjd1ogQMMR+mRZzVpg1oI=
X-Received: by 2002:a2e:be04:0:b0:30b:badf:75ee with SMTP id
 38308e7fff4ca-30d7e202ed6mr49355991fa.7.1742826574092; Mon, 24 Mar 2025
 07:29:34 -0700 (PDT)
MIME-Version: 1.0
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-10-glin@suse.com>
In-Reply-To: <20250321075908.10523-10-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 24 Mar 2025 17:29:24 +0300
X-Gm-Features: AQ5f1JpL8hdBbCRajbZihSZEF6eCo2jiaWSLB81fyN48eZkbBSskA_0S1u73g80
Message-ID: <CAEaD8JN6U_Zk2XoLWw4ppFnwyoKU+jrXm7oekzvpByTddGbE0w@mail.gmail.com>
Subject: Re: [PATCH v4 09/12] tests/tpm2_key_protector_test: Reset 'ret' on
 fail
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>, 
 Michael Chang <mchang@suse.com>, patrick.colp@oracle.com, 
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com, 
 Glenn Washburn <development@efficientek.com>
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
Content-Type: multipart/mixed; boundary="===============2587306744818060064=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2587306744818060064==
Content-Type: multipart/alternative; boundary="000000000000daa2050631176e98"

--000000000000daa2050631176e98
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Is there a risk here of missing the failures? It's common that no one looks
at the output unless it causes a failed build on some CI/CD

Le ven. 21 mars 2025, 11:01, Gary Lin via Grub-devel <grub-devel@gnu.org> a
=C3=A9crit :

> Reset 'ret' to 0 when a test case fails so that the other test cases
> could continue.
>
> Signed-off-by: Gary Lin <glin@suse.com>
> ---
>  tests/tpm2_key_protector_test.in | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/tests/tpm2_key_protector_test.in b/tests/
> tpm2_key_protector_test.in
> index 07477ba2a..0d1115e02 100644
> --- a/tests/tpm2_key_protector_test.in
> +++ b/tests/tpm2_key_protector_test.in
> @@ -291,6 +291,7 @@ for i in "${!srktests[@]}"; do
>          echo "TPM2 [${srktests[$i]}]: PASS"
>      elif [ "${ret}" -eq 1 ]; then
>          echo "TPM2 [${srktests[$i]}]: FAIL"
> +       ret=3D0
>      else
>         echo "Unexpected failure [${srktests[$i]}]" >&2
>         exit ${ret}
> @@ -303,6 +304,7 @@ if [ "${ret}" -eq 0 ]; then
>      echo "TPM2 [NV Index]: PASS"
>  elif [ "${ret}" -eq 1 ]; then
>      echo "TPM2 [NV Index]: FAIL"
> +    ret=3D0
>  else
>      echo "Unexpected failure [NV index]" >&2
>      exit ${ret}
> --
> 2.43.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000daa2050631176e98
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Is there a risk here of missing the failures? It&#39;s co=
mmon that no one looks at the output unless it causes a failed build on som=
e CI/CD</div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">Le ven. 21 mars 2025, 11:01, Gary Lin via Gru=
b-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt=
; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Reset &#39;re=
t&#39; to 0 when a test case fails so that the other test cases<br>
could continue.<br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
---<br>
=C2=A0tests/<a href=3D"http://tpm2_key_protector_test.in" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">tpm2_key_protector_test.in</a> | 2 ++<br>
=C2=A01 file changed, 2 insertions(+)<br>
<br>
diff --git a/tests/<a href=3D"http://tpm2_key_protector_test.in" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">tpm2_key_protector_test.in</a> b/test=
s/<a href=3D"http://tpm2_key_protector_test.in" rel=3D"noreferrer noreferre=
r" target=3D"_blank">tpm2_key_protector_test.in</a><br>
index 07477ba2a..0d1115e02 100644<br>
--- a/tests/<a href=3D"http://tpm2_key_protector_test.in" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">tpm2_key_protector_test.in</a><br>
+++ b/tests/<a href=3D"http://tpm2_key_protector_test.in" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">tpm2_key_protector_test.in</a><br>
@@ -291,6 +291,7 @@ for i in &quot;${!srktests[@]}&quot;; do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;TPM2 [${srktests[$i]}]: PASS&q=
uot;<br>
=C2=A0 =C2=A0 =C2=A0elif [ &quot;${ret}&quot; -eq 1 ]; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;TPM2 [${srktests[$i]}]: FAIL&q=
uot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret=3D0<br>
=C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;Unexpected failure [${srktests[$i]}]=
&quot; &gt;&amp;2<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit ${ret}<br>
@@ -303,6 +304,7 @@ if [ &quot;${ret}&quot; -eq 0 ]; then<br>
=C2=A0 =C2=A0 =C2=A0echo &quot;TPM2 [NV Index]: PASS&quot;<br>
=C2=A0elif [ &quot;${ret}&quot; -eq 1 ]; then<br>
=C2=A0 =C2=A0 =C2=A0echo &quot;TPM2 [NV Index]: FAIL&quot;<br>
+=C2=A0 =C2=A0 ret=3D0<br>
=C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0echo &quot;Unexpected failure [NV index]&quot; &gt;&amp=
;2<br>
=C2=A0 =C2=A0 =C2=A0exit ${ret}<br>
-- <br>
2.43.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000daa2050631176e98--


--===============2587306744818060064==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2587306744818060064==--

