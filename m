Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27E4BE82CA8
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 15:51:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlWoi-0004wP-Ox; Wed, 27 Sep 2023 11:51:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlWog-0004vm-SP
 for grub-devel@gnu.org; Wed, 27 Sep 2023 11:51:10 -0400
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlWof-00028e-15
 for grub-devel@gnu.org; Wed, 27 Sep 2023 11:51:10 -0400
Received: by mail-vk1-xa32.google.com with SMTP id
 71dfb90a1353d-496a2ff7780so4176515e0c.2
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 08:51:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1695829868; x=1696434668; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=muGDDuSmeaWfIuMLB7G86V7NGnKnMZ4V1O6OkVdFEY0=;
 b=TKRRT40gMu4K7XRdjaVeL4oL14Ffe2AElBW78/KnM3Wp98CwfvGqRKvEjDxu54OkPo
 smQbRSRnBQvHXm2K0fraqXQ9iUaj9YxIXTeEsxGN0GS9Hcbp9Apwpgk1zpyu2dPLmvNp
 ZEMlkGxN137CZokAOV3356TVnsK0hStoU6pste/pSIEciRHAOfRAbxzUMHi0iWrOaifl
 IwPyit93AKuvyon2uXh2IC5ZbpAKPahQ5tiIAwMiGNigT9Vb67jlgzH5OPpJ49oeLWSm
 ttCdXSSCeRq8gmsF2nDmzN7yYgoLw6oEvP9jfzEnxt5vT+UIuDQv5eDH6zxQEVCgzoSE
 cUnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695829868; x=1696434668;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=muGDDuSmeaWfIuMLB7G86V7NGnKnMZ4V1O6OkVdFEY0=;
 b=gYKGqOcBw8nS/g9DoK870YA5JxYu3ecN5460/SQsoiNpkUm9WIOrPhCNaETSgfQXDv
 5Vzt48DpvaYyrc7k6pDqFg+IcHwrUCKD3Ya5QDxBhOdNDPS2Zgl0wtaU0IAjK8UQi4CR
 sD7b+mP1Ir4XqdBI/REQ/3RU3DgKhQVC/sv+remUOA/mjCMq39L901bJJinz6Il4z0x0
 Hmr/+ijy3hWCj4FfxeBTnMwlocvjchH82C86r3fjH8TxIQ7qv7YEBEpFfq/q8YkHh5nl
 FMkLLmSpfyrpuAs8uKuEBi7RJLUGyY1Iv2cokqUAxIP+10Fbus7Cok6LsQmNRW9QNfzB
 axag==
X-Gm-Message-State: AOJu0YwMTMtMZ8QwhuMM1C7elmp2xwfyFj0+zuXWFZ/gy2qTXJtFWyfm
 wj71LyKnNFiMW75ZVNn+AtC72cZbKaiHFZDiRGc=
X-Google-Smtp-Source: AGHT+IGF4CRN6foxrN8rFMSH3tHR76V0EfUCmzFepgnmUHzL74eomKPmutedxjyisWmSOynL7UqKxKwXnprXgOVNhWo=
X-Received: by 2002:a1f:4a41:0:b0:496:248e:43fc with SMTP id
 x62-20020a1f4a41000000b00496248e43fcmr2239420vka.8.1695829867572; Wed, 27 Sep
 2023 08:51:07 -0700 (PDT)
MIME-Version: 1.0
References: <20230927111335.650395-1-darkpenguin@posteo.de>
 <20230927111335.650395-2-darkpenguin@posteo.de>
In-Reply-To: <20230927111335.650395-2-darkpenguin@posteo.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 27 Sep 2023 17:50:57 +0200
Message-ID: <CAEaD8JOAw06K_6q=My0QQ6a3pCpv9YiO3G_-CV_kT5ueoxgbEg@mail.gmail.com>
Subject: Re: [PATCH 1/2] Allow specifying the boot device by its label instead
 of UUID
To: darkpenguin <darkpenguin@posteo.de>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, xxc3ncoredxx@gmail.com,
 nvinson234@gmail.com, Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a32;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa32.google.com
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
Content-Type: multipart/mixed; boundary="===============6301567084892278180=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6301567084892278180==
Content-Type: multipart/alternative; boundary="000000000000db31a706065928f5"

--000000000000db31a706065928f5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please don't segment patches like this showing 2 solutions. Just have the
patch for the agreed solution

Le mer. 27 sept. 2023, 13:14, darkpenguin <darkpenguin@posteo.de> a =C3=A9c=
rit :

> ---
>  util/grub-mkconfig_lib.in | 14 +++++++++++---
>  util/grub.d/10_linux.in   |  3 +++
>  2 files changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> index 08953287c..bd43bc01d 100644
> --- a/util/grub-mkconfig_lib.in
> +++ b/util/grub-mkconfig_lib.in
> @@ -158,14 +158,22 @@ prepare_grub_to_access_device ()
>    fi
>    if [ "x${GRUB_DISABLE_UUID}" !=3D "xtrue" ] && fs_uuid=3D"`"${grub_pro=
be}"
> --device $@ --target=3Dfs_uuid 2> /dev/null`" ; then
>      hints=3D"`"${grub_probe}" --device $@ --target=3Dhints_string 2>
> /dev/null`" || hints=3D
> +
> +    if [ "x${GRUB_DISABLE_LINUX_UUID}" =3D "xLABEL" ] \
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
> index cc393be7e..d29a004e3 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -61,6 +61,9 @@ if ( [ "x${GRUB_DEVICE_UUID}" =3D "x" ] && [
> "x${GRUB_DEVICE_PARTUUID}" =3D "x" ] )
>  elif [ "x${GRUB_DEVICE_UUID}" =3D "x" ] \
>      || [ "x${GRUB_DISABLE_LINUX_UUID}" =3D "xtrue" ]; then
>    LINUX_ROOT_DEVICE=3DPARTUUID=3D${GRUB_DEVICE_PARTUUID}
> +elif [ "x${GRUB_DISABLE_LINUX_UUID}" =3D "xLABEL" ] \
> +    && [ -b "/dev/disk/by-label/$(blkid -l -t UUID=3D${GRUB_DEVICE_UUID}=
 -s
> LABEL -o value)" ]; then
> +  LINUX_ROOT_DEVICE=3DLABEL=3D"$(blkid -l -t UUID=3D${GRUB_DEVICE_UUID} =
-s
> LABEL -o value)"
>  else
>    LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}
>  fi
> --
> 2.30.2
>
>

--000000000000db31a706065928f5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Please don&#39;t segment patches like this showing 2 solu=
tions. Just have the patch for the agreed solution=C2=A0</div><br><div clas=
s=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 27 sept. 20=
23, 13:14, darkpenguin &lt;<a href=3D"mailto:darkpenguin@posteo.de">darkpen=
guin@posteo.de</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">---<br>
=C2=A0util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">grub-mkconfig_lib.in</a> | 14 +++++++++++---<br>
=C2=A0util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a>=C2=A0 =C2=A0|=C2=A0 3 +++<br>
=C2=A02 files changed, 14 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">grub-mkconfig_lib.in</a> b/util/<a href=3D"h=
ttp://grub-mkconfig_lib.in" rel=3D"noreferrer noreferrer" target=3D"_blank"=
>grub-mkconfig_lib.in</a><br>
index 08953287c..bd43bc01d 100644<br>
--- a/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">grub-mkconfig_lib.in</a><br>
+++ b/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">grub-mkconfig_lib.in</a><br>
@@ -158,14 +158,22 @@ prepare_grub_to_access_device ()<br>
=C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0if [ &quot;x${GRUB_DISABLE_UUID}&quot; !=3D &quot;xtrue&quot; =
] &amp;&amp; fs_uuid=3D&quot;`&quot;${grub_probe}&quot; --device $@ --targe=
t=3Dfs_uuid 2&gt; /dev/null`&quot; ; then<br>
=C2=A0 =C2=A0 =C2=A0hints=3D&quot;`&quot;${grub_probe}&quot; --device $@ --=
target=3Dhints_string 2&gt; /dev/null`&quot; || hints=3D<br>
+<br>
+=C2=A0 =C2=A0 if [ &quot;x${GRUB_DISABLE_LINUX_UUID}&quot; =3D &quot;xLABE=
L&quot; ] \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; [ -b &quot;/dev/disk/by-label/$(blk=
id -l -t UUID=3D${fs_uuid} -s LABEL -o value)&quot; ]; then<br>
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
index cc393be7e..d29a004e3 100644<br>
--- a/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a><br>
+++ b/util/grub.d/<a href=3D"http://10_linux.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">10_linux.in</a><br>
@@ -61,6 +61,9 @@ if ( [ &quot;x${GRUB_DEVICE_UUID}&quot; =3D &quot;x&quot;=
 ] &amp;&amp; [ &quot;x${GRUB_DEVICE_PARTUUID}&quot; =3D &quot;x&quot; ] )<=
br>
=C2=A0elif [ &quot;x${GRUB_DEVICE_UUID}&quot; =3D &quot;x&quot; ] \<br>
=C2=A0 =C2=A0 =C2=A0|| [ &quot;x${GRUB_DISABLE_LINUX_UUID}&quot; =3D &quot;=
xtrue&quot; ]; then<br>
=C2=A0 =C2=A0LINUX_ROOT_DEVICE=3DPARTUUID=3D${GRUB_DEVICE_PARTUUID}<br>
+elif [ &quot;x${GRUB_DISABLE_LINUX_UUID}&quot; =3D &quot;xLABEL&quot; ] \<=
br>
+=C2=A0 =C2=A0 &amp;&amp; [ -b &quot;/dev/disk/by-label/$(blkid -l -t UUID=
=3D${GRUB_DEVICE_UUID} -s LABEL -o value)&quot; ]; then<br>
+=C2=A0 LINUX_ROOT_DEVICE=3DLABEL=3D&quot;$(blkid -l -t UUID=3D${GRUB_DEVIC=
E_UUID} -s LABEL -o value)&quot;<br>
=C2=A0else<br>
=C2=A0 =C2=A0LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}<br>
=C2=A0fi<br>
-- <br>
2.30.2<br>
<br>
</blockquote></div>

--000000000000db31a706065928f5--


--===============6301567084892278180==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6301567084892278180==--

