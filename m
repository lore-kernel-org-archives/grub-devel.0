Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 700B0FF6E7C
	for <grub-devel@archiver.kernel.org>; Tue, 17 Mar 2026 21:00:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w2bW5-0003mw-J4; Tue, 17 Mar 2026 16:59:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w2bW3-0003mM-QY
 for grub-devel@gnu.org; Tue, 17 Mar 2026 16:59:51 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w2bW1-0008LP-QR
 for grub-devel@gnu.org; Tue, 17 Mar 2026 16:59:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773781187;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xrSxzZbMFkhleZCwKdNcxYyDHwc+g7EatNWXPXNqPzQ=;
 b=MSQfpYEOBZZdzj14kmNMG8pZ7XQele6PsC2tvLCJKkdJsdrvS0egdxn5rqqfcZEHjlY4Hc
 hHdPRNqzG5BOrr2ND/ltvsP+XwT7ZRYmDd0otNeZWksZqU7ZZZYHxyEtLh6OkvvUVAo46w
 /xh7oqprekcjAAVtt8ZQkccwPz3hV40=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-325-LqIc1AwjMxivLbkLDtR3HA-1; Tue, 17 Mar 2026 16:59:45 -0400
X-MC-Unique: LqIc1AwjMxivLbkLDtR3HA-1
X-Mimecast-MFC-AGG-ID: LqIc1AwjMxivLbkLDtR3HA_1773781185
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5092033798eso225805721cf.1
 for <grub-devel@gnu.org>; Tue, 17 Mar 2026 13:59:45 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773781184; x=1774385984;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xrSxzZbMFkhleZCwKdNcxYyDHwc+g7EatNWXPXNqPzQ=;
 b=GzrpjGfKNsMO2n//c6yIMtwGcNSqfCzG7U2IDZygEMRJ169SSA7Pas08haZbBYhIPJ
 kGgkfnyyBZQqbE6DCYZcx09VoYwJDy7DLLtJG+NJsEXWhAPp1C3NjJsOYkb2Ir9un1LE
 hbmEZGBNBgSy5iAb8NcuDLoBMuau6oS1sAZsy1RLT/VZf4qI5GGsivn0bZn/c+gnGHhb
 y+iDCExfXkdACDq7NbJmoPIPdhpRPSRDhUWKe6ileNnZz5sRnEXWcmwrm/yBr48hi/gR
 yLBcdNoFgx4rAGxY+K+ihUXdIKISdPEfgyDnuaKyVrt0qWhsgJB9kMrzefu2gjtHWGh+
 gsfA==
X-Gm-Message-State: AOJu0YwKefSXDi4iJI391kdcbeWr8EC27CS0Bex81dc7QjnEpBFoIUY/
 7b39ZRxlQcUSKcz5jxNAXJ1+w6ZQH/3+W6Yw49JDnWaSfEEpdaPXiWJSP1tGtCdIiJ8mPbWwGfP
 zXW4uh77bXZPD8QxSTS5bNTdzLXG+Ks/T5IBilb2CGppvB7YxKYyqLxPaQZg8S80UXRbfnAw2Tc
 lrhcl9miHWyUXPrEIEJGIQLGeeXCE7krb1zdSJNA==
X-Gm-Gg: ATEYQzxBtJDbNX7HvUcMxYRRMjJBUDthvhdHaP6qKwdHCJS1DecjEkBVFKdrG+mRxXj
 m/xu7lxdlT2bWVoXHjS5OeFdlWlr+rG0cDdOL8A3juE9mMi5kqWa+e5IGyyz8uWO+NiBnSY9yv7
 3HwUIgl/9Sn63BOK9D6Ko/DiPqFpaPRpjeLngMwdjXvInxLz090DmwItoLiSh05VmNKSJPIJ8qZ
 TZS+w==
X-Received: by 2002:a05:622a:11:b0:509:32e9:7eb8 with SMTP id
 d75a77b69052e-50b148c26b4mr10710481cf.65.1773781184693; 
 Tue, 17 Mar 2026 13:59:44 -0700 (PDT)
X-Received: by 2002:a05:622a:11:b0:509:32e9:7eb8 with SMTP id
 d75a77b69052e-50b148c26b4mr10710191cf.65.1773781184262; Tue, 17 Mar 2026
 13:59:44 -0700 (PDT)
MIME-Version: 1.0
References: <jda_8V2BshJiBaxRlfYbPA5IzB3fCZfwF2UOIaxCBXP6PEzudVEzzOsjeGm9C5rivhiKcndEQJlWm0pBFOpDHI3wmin-K5XQz77381ClNlw=@azban.net>
In-Reply-To: <jda_8V2BshJiBaxRlfYbPA5IzB3fCZfwF2UOIaxCBXP6PEzudVEzzOsjeGm9C5rivhiKcndEQJlWm0pBFOpDHI3wmin-K5XQz77381ClNlw=@azban.net>
Date: Tue, 17 Mar 2026 14:59:33 -0600
X-Gm-Features: AaiRm53OxOM9dNsHqiBHi7w60hjCxWWpt-20nnpiY1HQjEc-lUJkz9BkOPdR_QU
Message-ID: <CACF7NTiW3yCp+1pDvU22OT1L98e_Nq32E4SqEX7=-mQqEQMb4w@mail.gmail.com>
Subject: Re: [PATCH] Fix bootstrap check for po directory
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oTDuOI7XwFISZbhgE0JLb3en4nDWbIga4LXjJOrzGQI_1773781185
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: multipart/mixed; boundary="===============5211303453080826149=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5211303453080826149==
Content-Type: multipart/alternative; boundary="00000000000065c9af064d3e9df1"

--00000000000065c9af064d3e9df1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Azban,

Can you create a PR on freedesktop? I am working on a CONTRIBUTING file but
for the moment please refer to the email sent recently

https://lists.gnu.org/archive/html/grub-devel/2026-03/msg00036.html



On Mon, Mar 16, 2026 at 6:35=E2=80=AFAM azban <me@azban.net> wrote:

> The syntax for the check here was incorrect. If the directory didn't
> exist, it would create it, but if it did exist, it would not return and i=
t
> would redownload.
>
> diff --git a/bootstrap b/bootstrap
> index dc9fb4383..1d9c6a70f 100755
> --- a/bootstrap
> +++ b/bootstrap
> @@ -931,7 +931,7 @@ update_po_files() {
>    # Usually contains *.s1 checksum files.
>    ref_po_dir=3D"$po_dir/.reference"
>
> -  test -d $ref_po_dir || mkdir $ref_po_dir || return
> +  test -d $ref_po_dir && return || mkdir $ref_po_dir
>    download_po_files $ref_po_dir $domain \
>      && ls "$ref_po_dir"/*.po 2>/dev/null |
>        sed 's|.*/||; s|\.po$||' > "$po_dir/LINGUAS" || return
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000065c9af064d3e9df1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Azban,=C2=A0<div><br><div>Can you create a PR on freedeskt=
op? I am working on a CONTRIBUTING file but for the moment please refer to =
the email sent recently</div><div><br></div><div><a href=3D"https://lists.g=
nu.org/archive/html/grub-devel/2026-03/msg00036.html">https://lists.gnu.org=
/archive/html/grub-devel/2026-03/msg00036.html</a><br><div><br></div><div><=
br></div></div></div></div><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Mar 16, 2026 at 6:35=E2=
=80=AFAM azban &lt;<a href=3D"mailto:me@azban.net">me@azban.net</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">The syntax f=
or the check here was incorrect. If the directory didn&#39;t exist, it woul=
d create it, but if it did exist, it would not return and it would redownlo=
ad.<br>
<br>
diff --git a/bootstrap b/bootstrap<br>
index dc9fb4383..1d9c6a70f 100755<br>
--- a/bootstrap<br>
+++ b/bootstrap<br>
@@ -931,7 +931,7 @@ update_po_files() {<br>
=C2=A0 =C2=A0# Usually contains *.s1 checksum files.<br>
=C2=A0 =C2=A0ref_po_dir=3D&quot;$po_dir/.reference&quot;<br>
<br>
-=C2=A0 test -d $ref_po_dir || mkdir $ref_po_dir || return<br>
+=C2=A0 test -d $ref_po_dir &amp;&amp; return || mkdir $ref_po_dir<br>
=C2=A0 =C2=A0download_po_files $ref_po_dir $domain \<br>
=C2=A0 =C2=A0 =C2=A0&amp;&amp; ls &quot;$ref_po_dir&quot;/*.po 2&gt;/dev/nu=
ll |<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0sed &#39;s|.*/||; s|\.po$||&#39; &gt; &quot;$po_=
dir/LINGUAS&quot; || return<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000065c9af064d3e9df1--



--===============5211303453080826149==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5211303453080826149==--


