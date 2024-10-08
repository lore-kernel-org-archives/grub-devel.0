Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4AE13CED26B
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 05:25:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy2iu-00005S-MF; Tue, 08 Oct 2024 01:25:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2ir-000059-Rg
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:25:25 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2iq-0006Ow-60
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:25:25 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2fad100dd9fso71156991fa.3
 for <grub-devel@gnu.org>; Mon, 07 Oct 2024 22:25:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728365121; x=1728969921; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=jw+Xs/mhTnHFAc65wLvH242bI9P6XtRk3XheVES802U=;
 b=e5RawBhKAdGz7IaIdoP+Srz0WA03/2zgahEvis4LaB/0Xnyk0FV2rmUG3CXKSc0hd4
 +qqMm7MoXbFDoYTKeTfxcaiQTglEPC3coc8cFVOvSfHg7bP/0P4Xh6/Bpj0b1MZLgiWV
 UQr0dMPvxo8DOhlAMJnR9L7qU3NzEELQlwXwvu3B0YYA10CUan9U6z86fU+XAuQUeprw
 qaWtGETEdyEFuNhQ0mYUkYtBcpj/Ph5MGav6ht+3lJZ+Dm90YM0EhKGqD7Fv5EE0CLAL
 st1slRLbZBpIyvvpb2kQIb5fGYpFOXMIbmq1b9ICZaPPvOaatPZHY8u/srXTknwFiXCa
 sYPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728365121; x=1728969921;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=jw+Xs/mhTnHFAc65wLvH242bI9P6XtRk3XheVES802U=;
 b=O3JtkTjj3N3goG2LbPBCnXBUIP42IiY54cXuUJqCl1Ka49W4Sl7ydPlQFlyNeImDLq
 3L6LzMtm/0sWLjrb3exekKzyLLyUe3Gucx7d7nAu7MTbJz95vMGME8PDijpxGtrVm4pm
 8aEo4lI0E0mx8aVjezM54zLR+/CxYDMvBGdKZURK3Gw9KiGjHS3T2Iy6zEIt66M3JSyj
 SqnUlBM35uiBLqjrUhfzlejxLZojV2J09oSdd+6SUwUwmqYAXKsdidzagewzkGYooIkm
 V6hpuC22zO9GNZQ0kwpM80glMYkVW6h2gX3vwObMyGd9KK8YBA1SMbpEqZRS1WBgMvjT
 HNSQ==
X-Gm-Message-State: AOJu0Yyz0Vb9Hugtyj7MSCL+ZiwX9Mz6PyWrrjVByVC44jyJH9dmLfgL
 ji4AObPgKeC2kUeMgOphHjVV6JrHZWEDlGfrymi0Z5wYKJYcFj+Dci+yAMpun1G2/er08XnFZ3K
 31twqGaPNwgYlSv4IJxoedy8EXzlBav4g
X-Google-Smtp-Source: AGHT+IFQVCeeKCTRPbVA3uCBu6qLe7lZL4DO964hZvFy/YoJvlZRwY6xRp8kTQxQad4g3pou/LP/DFMox2R2TsBI2wY=
X-Received: by 2002:a2e:b8c5:0:b0:2f3:f1ee:2256 with SMTP id
 38308e7fff4ca-2faf3d79e6emr80779191fa.44.1728365120478; Mon, 07 Oct 2024
 22:25:20 -0700 (PDT)
MIME-Version: 1.0
References: <20241007181808.1407978-1-lsandova@redhat.com>
 <20241007181808.1407978-12-lsandova@redhat.com>
In-Reply-To: <20241007181808.1407978-12-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 8 Oct 2024 08:25:11 +0300
Message-ID: <CAEaD8JOq2GQ5aGBVZAGLm-Ss5j3qDf9dRvsGjsbdperWrvzrkw@mail.gmail.com>
Subject: Re: [PATCH v2 11/17] 00_header.in: Enable pager by default. (#985860)
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Content-Type: multipart/mixed; boundary="===============7325354813225021473=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7325354813225021473==
Content-Type: multipart/alternative; boundary="0000000000000c6bc00623f05d15"

--0000000000000c6bc00623f05d15
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This has a danger of rendering headless systems unbootable while waiting
for user input

Le lun. 7 oct. 2024, 21:19, Leo Sandoval <lsandova@redhat.com> a =C3=A9crit=
 :

> From: Peter Jones <pjones@redhat.com>
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> ---
>  util/grub.d/00_header.in | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
> index 6a316a5ba..c2d8b0937 100644
> --- a/util/grub.d/00_header.in
> +++ b/util/grub.d/00_header.in
> @@ -43,6 +43,8 @@ if [ "x${GRUB_DEFAULT_BUTTON}" =3D "xsaved" ] ; then
> GRUB_DEFAULT_BUTTON=3D'${saved_
>  if [ "x${GRUB_TIMEOUT_BUTTON}" =3D "x" ] ; then
> GRUB_TIMEOUT_BUTTON=3D"$GRUB_TIMEOUT" ; fi
>
>  cat << EOF
> +set pager=3D1
> +
>  if [ -s \$prefix/grubenv ]; then
>    load_env
>  fi
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000c6bc00623f05d15
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">This has a danger of rendering headless systems unbootabl=
e while waiting for user input</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">Le lun. 7 oct. 2024, 21:19, Leo Sandoval &lt;=
<a href=3D"mailto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Peter Jones &lt;<=
a href=3D"mailto:pjones@redhat.com" target=3D"_blank" rel=3D"noreferrer">pj=
ones@redhat.com</a>&gt;<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0util/grub.d/<a href=3D"http://00_header.in" rel=3D"noreferrer norefer=
rer" target=3D"_blank">00_header.in</a> | 2 ++<br>
=C2=A01 file changed, 2 insertions(+)<br>
<br>
diff --git a/util/grub.d/<a href=3D"http://00_header.in" rel=3D"noreferrer =
noreferrer" target=3D"_blank">00_header.in</a> b/util/grub.d/<a href=3D"htt=
p://00_header.in" rel=3D"noreferrer noreferrer" target=3D"_blank">00_header=
.in</a><br>
index 6a316a5ba..c2d8b0937 100644<br>
--- a/util/grub.d/<a href=3D"http://00_header.in" rel=3D"noreferrer norefer=
rer" target=3D"_blank">00_header.in</a><br>
+++ b/util/grub.d/<a href=3D"http://00_header.in" rel=3D"noreferrer norefer=
rer" target=3D"_blank">00_header.in</a><br>
@@ -43,6 +43,8 @@ if [ &quot;x${GRUB_DEFAULT_BUTTON}&quot; =3D &quot;xsaved=
&quot; ] ; then GRUB_DEFAULT_BUTTON=3D&#39;${saved_<br>
=C2=A0if [ &quot;x${GRUB_TIMEOUT_BUTTON}&quot; =3D &quot;x&quot; ] ; then G=
RUB_TIMEOUT_BUTTON=3D&quot;$GRUB_TIMEOUT&quot; ; fi<br>
<br>
=C2=A0cat &lt;&lt; EOF<br>
+set pager=3D1<br>
+<br>
=C2=A0if [ -s \$prefix/grubenv ]; then<br>
=C2=A0 =C2=A0load_env<br>
=C2=A0fi<br>
-- <br>
2.46.2<br>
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

--0000000000000c6bc00623f05d15--


--===============7325354813225021473==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7325354813225021473==--

