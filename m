Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99B3BE82CA5
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 15:23:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlWNX-0007cu-Al; Wed, 27 Sep 2023 11:23:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlWNL-0007c3-T7
 for grub-devel@gnu.org; Wed, 27 Sep 2023 11:22:57 -0400
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlWNK-00021T-0I
 for grub-devel@gnu.org; Wed, 27 Sep 2023 11:22:55 -0400
Received: by mail-vk1-xa30.google.com with SMTP id
 71dfb90a1353d-493a661d7b6so8073556e0c.1
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 08:22:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1695828172; x=1696432972; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=XYui0fc4vQKJkZ17G0d3/NBAuOp2b2dKuJ7acEoZ9Rw=;
 b=EtqKdI8H4FzhEMF2gYIycfTBv113o2peDxYNaJne93Gv9+5lfD1p5L4hr8kNL3hNZ1
 pILDKTFNlRUBU+acPztVrx8DEjtHbh0j1GtGGF6OE7qlRJ8YxwxgLiDCq5HtH+X8hVXP
 yfkZA0V9TEQFU8LnQQC3T2VpdsEyW8mwFQ6lH3LOB+IldccNf3yoQ/aZfrJgCGMCsqWQ
 yedcMbYBTbL1kXZhvnmP9iV+DE3Ycspa2bMGI6pLuwzKG3xmIHIvKLzS3TS+GjG2kNp6
 F1um3gvYMU1oXwgDoF6JbUv05C+So9BWeHkh3DWTz5BTbDS6IoMBpZEp9lgCfcUZlaxs
 SnZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695828172; x=1696432972;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=XYui0fc4vQKJkZ17G0d3/NBAuOp2b2dKuJ7acEoZ9Rw=;
 b=AXf+OhKsqUWb8LMLE+KCDt4vk6YoRcymOnDCRAOIGAdTk5r6x955qLIrEX02mdJNbC
 E2zI5blHoqhhXvdEKfVSIS/SzvD9RqxHj42gRmxholHLSUilrKx6rMIfoZuti0dhmY7T
 hztfOP+7hLcyB7tdwh/Yp6Zp4LPhKPezp9O96qGvdL+0oFiW/TALcTYYsb1am2D1fBVB
 QT1SFB9Ze4CrkGZMnHxU2x5CHd10q/PrD6AQD6apsRQmxBrZ08qBePOqf6Fe6ktUx/Bz
 95TruiAXhmyJBisP+FmPvT65xefgOEvC7+COAoZxn2x9wru1Bk7hhujM3t4rXjNo7yq8
 kAVQ==
X-Gm-Message-State: AOJu0YxHqyuxc6fqyRz1ak99jA/ZsFEQUNohAoDTCEK1FbAXrTYVur1L
 WC9AdBA+nui2O0PMLo4g6S7KDQ14gpFiPqtBcXrDRlPpJSwNMg==
X-Google-Smtp-Source: AGHT+IEBZhZf4+njWwoKl7Qj1a54b9dGxo/ZKRg5Zu2s+KK28DRqAii0leir88o7+eVXwti/NvgSfPKhTf4+i2suzos=
X-Received: by 2002:a05:6122:1798:b0:49a:a6c8:c815 with SMTP id
 o24-20020a056122179800b0049aa6c8c815mr949143vkf.6.1695828172316; Wed, 27 Sep
 2023 08:22:52 -0700 (PDT)
MIME-Version: 1.0
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
 <daa84538-80ef-e215-015d-e59bbcb963d2@posteo.de>
 <19c6c708-8330-2d8e-7c92-8c9426d1bab5@posteo.de>
In-Reply-To: <19c6c708-8330-2d8e-7c92-8c9426d1bab5@posteo.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 27 Sep 2023 17:22:41 +0200
Message-ID: <CAEaD8JPr-qStDjjtxVxy9OSY4YPGWYW3Oki3cAQnen1NJcatEA@mail.gmail.com>
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a30;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa30.google.com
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
Content-Type: multipart/mixed; boundary="===============6024764380406624258=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6024764380406624258==
Content-Type: multipart/alternative; boundary="000000000000cfa680060658c3b4"

--000000000000cfa680060658c3b4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 27 sept. 2023, 08:52, darkpenguin <darkpenguin@posteo.de> a =C3=A9c=
rit :

> Here is an updated patch that uses GRUB_ENABLE_LINUX_LABEL=3Dtrue instead=
.
>
> Supporting whitespace or other symbols in the label doesn't make sense
> until we can figure out how to properly specify them in grub.cfg - so
> far, nothing I've tried works (escaping, quoting, %20, \x20).
>
Escaping and quoting both work as long as escaping/quoting is propagated to
actual generated grub.cfg

>
>
> ---
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index 32c480dae..fb5000d3f 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -244,6 +244,7 @@ export GRUB_DEFAULT \
>    GRUB_DISABLE_UUID \
>    GRUB_DISABLE_LINUX_UUID \
>    GRUB_DISABLE_LINUX_PARTUUID \
> +  GRUB_ENABLE_LINUX_LABEL \
>    GRUB_DISABLE_RECOVERY \
>    GRUB_VIDEO_BACKEND \
>    GRUB_GFXMODE \
> diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> index 08953287c..dd726c4b3 100644
> --- a/util/grub-mkconfig_lib.in
> +++ b/util/grub-mkconfig_lib.in
> @@ -158,14 +158,22 @@ prepare_grub_to_access_device ()
>    fi
>    if [ "x${GRUB_DISABLE_UUID}" !=3D "xtrue" ] &&
> fs_uuid=3D"`"${grub_probe}" --device $@ --target=3Dfs_uuid 2> /dev/null`"=
 ;
> then
>      hints=3D"`"${grub_probe}" --device $@ --target=3Dhints_string 2>
> /dev/null`" || hints=3D
> +
> +    if [ "x${GRUB_ENABLE_LINUX_LABEL}" =3D "xtrue" ] \
> +        && [ -b "/dev/disk/by-label/$(blkid -l -t UUID=3D${fs_uuid} -s
> LABEL -o value)" ]; then
> +      device=3D"--label $(blkid -l -t UUID=3D${fs_uuid} -s LABEL -o valu=
e)"
> +    else
> +      device=3D"--fs-uuid ${fs_uuid}"
> +    fi
> +
>      if [ "x$hints" !=3D x ]; then
>        echo "if [ x\$feature_platform_search_hint =3D xy ]; then"
> -      echo "  search --no-floppy --fs-uuid --set=3Droot ${hints} ${fs_uu=
id}"
> +      echo "  search --no-floppy --set=3Droot ${hints} ${device}"
>        echo "else"
> -      echo "  search --no-floppy --fs-uuid --set=3Droot ${fs_uuid}"
> +      echo "  search --no-floppy --set=3Droot ${device}"
>        echo "fi"
>      else
> -      echo "search --no-floppy --fs-uuid --set=3Droot ${fs_uuid}"
> +      echo "search --no-floppy --set=3Droot ${device}"
>      fi
>    fi
>    IFS=3D"$old_ifs"
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index cc393be7e..04b973fe7 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -61,6 +61,9 @@ if ( [ "x${GRUB_DEVICE_UUID}" =3D "x" ] && [
> "x${GRUB_DEVICE_PARTUUID}" =3D "x" ] )
>  elif [ "x${GRUB_DEVICE_UUID}" =3D "x" ] \
>      || [ "x${GRUB_DISABLE_LINUX_UUID}" =3D "xtrue" ]; then
>    LINUX_ROOT_DEVICE=3DPARTUUID=3D${GRUB_DEVICE_PARTUUID}
> +elif [ "x${GRUB_ENABLE_LINUX_LABEL}" =3D "xtrue" ] \
> +    && [ -b "/dev/disk/by-label/$(blkid -l -t UUID=3D${GRUB_DEVICE_UUID}
> -s LABEL -o value)" ]; then
> +  LINUX_ROOT_DEVICE=3DLABEL=3D"$(blkid -l -t UUID=3D${GRUB_DEVICE_UUID} =
-s
> LABEL -o value)"
>  else
>    LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}
>  fi
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000cfa680060658c3b4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 27 sept. 2023, 08:52, darkpenguin &lt;<a href=
=3D"mailto:darkpenguin@posteo.de">darkpenguin@posteo.de</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">Here is an updated patch t=
hat uses GRUB_ENABLE_LINUX_LABEL=3Dtrue instead.<br>
<br>
Supporting whitespace or other symbols in the label doesn&#39;t make sense<=
br>
until we can figure out how to properly specify them in grub.cfg - so<br>
far, nothing I&#39;ve tried works (escaping, quoting, %20, \x20).<br></bloc=
kquote></div></div><div dir=3D"auto">Escaping and quoting both work as long=
 as escaping/quoting is propagated to actual generated grub.cfg</div><div d=
ir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
<br>
---<br>
diff --git a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">grub-mkconfig.in</a> b/util/<a href=3D"http://gr=
ub-mkconfig.in" rel=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconf=
ig.in</a><br>
index 32c480dae..fb5000d3f 100644<br>
--- a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-mkconfig.in</a><br>
+++ b/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-mkconfig.in</a><br>
@@ -244,6 +244,7 @@ export GRUB_DEFAULT \<br>
=C2=A0 =C2=A0GRUB_DISABLE_UUID \<br>
=C2=A0 =C2=A0GRUB_DISABLE_LINUX_UUID \<br>
=C2=A0 =C2=A0GRUB_DISABLE_LINUX_PARTUUID \<br>
+=C2=A0 GRUB_ENABLE_LINUX_LABEL \<br>
=C2=A0 =C2=A0GRUB_DISABLE_RECOVERY \<br>
=C2=A0 =C2=A0GRUB_VIDEO_BACKEND \<br>
=C2=A0 =C2=A0GRUB_GFXMODE \<br>
diff --git a/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">grub-mkconfig_lib.in</a> b/util/<a href=3D"h=
ttp://grub-mkconfig_lib.in" rel=3D"noreferrer noreferrer" target=3D"_blank"=
>grub-mkconfig_lib.in</a><br>
index 08953287c..dd726c4b3 100644<br>
--- a/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">grub-mkconfig_lib.in</a><br>
+++ b/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">grub-mkconfig_lib.in</a><br>
@@ -158,14 +158,22 @@ prepare_grub_to_access_device ()<br>
=C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0if [ &quot;x${GRUB_DISABLE_UUID}&quot; !=3D &quot;xtrue&quot; =
] &amp;&amp;<br>
fs_uuid=3D&quot;`&quot;${grub_probe}&quot; --device $@ --target=3Dfs_uuid 2=
&gt; /dev/null`&quot; ; then<br>
=C2=A0 =C2=A0 =C2=A0hints=3D&quot;`&quot;${grub_probe}&quot; --device $@ --=
target=3Dhints_string 2&gt;<br>
/dev/null`&quot; || hints=3D<br>
+<br>
+=C2=A0 =C2=A0 if [ &quot;x${GRUB_ENABLE_LINUX_LABEL}&quot; =3D &quot;xtrue=
&quot; ] \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; [ -b &quot;/dev/disk/by-label/$(blk=
id -l -t UUID=3D${fs_uuid} -s<br>
LABEL -o value)&quot; ]; then<br>
+=C2=A0 =C2=A0 =C2=A0 device=3D&quot;--label $(blkid -l -t UUID=3D${fs_uuid=
} -s LABEL -o value)&quot;<br>
+=C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 device=3D&quot;--fs-uuid ${fs_uuid}&quot;<br>
+=C2=A0 =C2=A0 fi<br>
+<br>
=C2=A0 =C2=A0 =C2=A0if [ &quot;x$hints&quot; !=3D x ]; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;if [ x\$feature_platform_search_hint =
=3D xy ]; then&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 search --no-floppy --fs-uuid --set=
=3Droot ${hints} ${fs_uuid}&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 search --no-floppy --set=3Droot ${h=
ints} ${device}&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;else&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 search --no-floppy --fs-uuid --set=
=3Droot ${fs_uuid}&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 search --no-floppy --set=3Droot ${d=
evice}&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;fi&quot;<br>
=C2=A0 =C2=A0 =C2=A0else<br>
-=C2=A0 =C2=A0 =C2=A0 echo &quot;search --no-floppy --fs-uuid --set=3Droot =
${fs_uuid}&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 echo &quot;search --no-floppy --set=3Droot ${device}&=
quot;<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0IFS=3D&quot;$old_ifs&quot;<br>
diff --git a/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">10_linux.in</a> b/util/grub.d/<a href=3D"http:=
//10_linux.in" rel=3D"noreferrer noreferrer" target=3D"_blank">10_linux.in<=
/a><br>
index cc393be7e..04b973fe7 100644<br>
--- a/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a><br>
+++ b/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a><br>
@@ -61,6 +61,9 @@ if ( [ &quot;x${GRUB_DEVICE_UUID}&quot; =3D &quot;x&quot;=
 ] &amp;&amp; [<br>
&quot;x${GRUB_DEVICE_PARTUUID}&quot; =3D &quot;x&quot; ] )<br>
=C2=A0elif [ &quot;x${GRUB_DEVICE_UUID}&quot; =3D &quot;x&quot; ] \<br>
=C2=A0 =C2=A0 =C2=A0|| [ &quot;x${GRUB_DISABLE_LINUX_UUID}&quot; =3D &quot;=
xtrue&quot; ]; then<br>
=C2=A0 =C2=A0LINUX_ROOT_DEVICE=3DPARTUUID=3D${GRUB_DEVICE_PARTUUID}<br>
+elif [ &quot;x${GRUB_ENABLE_LINUX_LABEL}&quot; =3D &quot;xtrue&quot; ] \<b=
r>
+=C2=A0 =C2=A0 &amp;&amp; [ -b &quot;/dev/disk/by-label/$(blkid -l -t UUID=
=3D${GRUB_DEVICE_UUID}<br>
-s LABEL -o value)&quot; ]; then<br>
+=C2=A0 LINUX_ROOT_DEVICE=3DLABEL=3D&quot;$(blkid -l -t UUID=3D${GRUB_DEVIC=
E_UUID} -s<br>
LABEL -o value)&quot;<br>
=C2=A0else<br>
=C2=A0 =C2=A0LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}<br>
=C2=A0fi<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000cfa680060658c3b4--


--===============6024764380406624258==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6024764380406624258==--

