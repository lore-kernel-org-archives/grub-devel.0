Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12AA7C71153
	for <grub-devel@archiver.kernel.org>; Sun, 10 Sep 2023 21:21:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qfRre-0002vM-Ne; Sun, 10 Sep 2023 17:21:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qfRrd-0002v8-Cv
 for grub-devel@gnu.org; Sun, 10 Sep 2023 17:21:05 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qfRra-0002RS-K6
 for grub-devel@gnu.org; Sun, 10 Sep 2023 17:21:05 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-401d80f4ef8so40713745e9.1
 for <grub-devel@gnu.org>; Sun, 10 Sep 2023 14:21:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1694380860; x=1694985660; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=jtJt8/tCD2eRY6CQiZxmMZT9gU1pQBQ5Ux6kVH9dIlY=;
 b=KSmmcGAMsLMHfC+UP264Ra4BigVjhMP8AJA3hulIClI3RsVwNLnYih//Rq09hFZ+sS
 xPpdrhEuR72oe/e/pjDru6T2OEAuHP0PndR29rvMiaR1EAV6drhjxZnuU3hwiNTXUiFn
 yzJL30ymWw7NRib8U7rY/2WXw0pQysBNiW+ciIuC75jul9r6MW2XY9qeLZDG3mi3tHDk
 yat/EupJkpHrXYQ3LXwG+fBybxgqtNsDlR57wBcXDgeCcN9an6iqbQRcSYZEPU9+kV4d
 fj550kTCz7hYOXAroTDlgns3jA0RuX/dFLIUEgtWpTQLbe8848jMaqKxlJmZmdkOSW0x
 VfFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694380860; x=1694985660;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=jtJt8/tCD2eRY6CQiZxmMZT9gU1pQBQ5Ux6kVH9dIlY=;
 b=XJDRMpLqHC0XwR8epYfqatDgSRtUYNhsAzpwsgjC7Ti2fCjZzrFvYCSr6ON96Q5e3g
 gxfwU1ylfN9WWpdPr/I6nlcA03dMl2PEQmV88aNlgxqL+AaQG4HHG6IZ32P/rF3MwpQe
 lLwSqTlCGn4Q7k43saECIqFKhc/m/7eqyhOIGMh7bMoPYPUGldscFQg0UvuCw/LKnStQ
 HaRhnRk1sp8nfz8/RJpdxlp9ME7VHirXOkf6QI0pqpwK5HBwn5qoc+JwHKD3ubdR5S5F
 uZl3SLU1RNwhlD+Ka7IEZem2FejzxVbAUUIPl+S98PF1ttlexOhNhEWf6leBwdb48+Gs
 XIMQ==
X-Gm-Message-State: AOJu0YzeFfj69LwvanRYzNQCikGy+6j9tWQku+4BAFHHw5Ib+dlqYdbO
 A01OhnSIP/QfUsZiNtQgb9WAj+x0Qu2ItKh7Vux0RkfJXgvBzA==
X-Google-Smtp-Source: AGHT+IG+obXbgwEaI9lCChmiEQUfN9Fzp1f/UbL6Fm01JdMPZWTGj/wDnaGYiGbzWt3nS2iLneawLTzQUiT267Pmsdw=
X-Received: by 2002:a7b:cd09:0:b0:402:ec55:ca14 with SMTP id
 f9-20020a7bcd09000000b00402ec55ca14mr7091899wmj.37.1694380859414; Sun, 10 Sep
 2023 14:20:59 -0700 (PDT)
MIME-Version: 1.0
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
In-Reply-To: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 10 Sep 2023 23:20:48 +0200
Message-ID: <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x335.google.com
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
Content-Type: multipart/mixed; boundary="===============5831809029963163900=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5831809029963163900==
Content-Type: multipart/alternative; boundary="0000000000003d5ff7060507c991"

--0000000000003d5ff7060507c991
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Unlike UUID, label may contain spaces. AFAICT your code fails with spaces

Le dim. 10 sept. 2023, 11:31, darkpenguin <darkpenguin@posteo.de> a =C3=A9c=
rit :

> Specifying the boot device by its label rather than its UUID can be
> pretty useful in various situations (e.g. multiple test VMs).
>
> This might have to be adapted a little to meet the coding standards I'm
> not familiar with. Please feel free to improve it in any way you want.
>
> This patch works for me on an older version of grub2 (=3D2.06-13 in Debia=
n
> Bookworm), but it's rather trivial, and only touches two parts that are
> otherwise untouched for ages.
>
> - Specify "GRUB_DISABLE_LINUX_UUID=3DLABEL" in /etc/default/grub
> - It will attempt to use a label instead of UUID
> - If a device with the necessary label is not found in
> /dev/disk/by-label/ , it falls back to using UUID
> - If you just assigned new labels, run 'partprobe' to populate
> /dev/disk/by-label/ properly
>
> The decision to reuse GRUB_DISABLE_LINUX_UUID was because:
> 1) This is more of an addition on top of UUID rather than "disabling"
> it, it still uses UUID internally, and it falls back to UUID
> 2) I could not come up with a better way to do it
> 3) I could not figure out how to source other variables from
> /etc/defaults/grub and why not all of them are there. :)
>
>
> ---
> diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> index 0895328..bd43bc0 100644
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
> index cc393be..d29a004 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -61,6 +61,9 @@ if ( [ "x${GRUB_DEVICE_UUID}" =3D "x" ] && [
> "x${GRUB_DEVICE_PARTUUID}" =3D "x" ] )
>  elif [ "x${GRUB_DEVICE_UUID}" =3D "x" ] \
>      || [ "x${GRUB_DISABLE_LINUX_UUID}" =3D "xtrue" ]; then
>    LINUX_ROOT_DEVICE=3DPARTUUID=3D${GRUB_DEVICE_PARTUUID}
> +elif [ "x${GRUB_DISABLE_LINUX_UUID}" =3D "xLABEL" ] \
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

--0000000000003d5ff7060507c991
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Unlike UUID, label may contain spaces. AFAICT your code f=
ails with spaces</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le dim. 10 sept. 2023, 11:31, darkpenguin &lt;<a href=3D"ma=
ilto:darkpenguin@posteo.de">darkpenguin@posteo.de</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">Specifying the boot device by =
its label rather than its UUID can be<br>
pretty useful in various situations (e.g. multiple test VMs).<br>
<br>
This might have to be adapted a little to meet the coding standards I&#39;m=
<br>
not familiar with. Please feel free to improve it in any way you want.<br>
<br>
This patch works for me on an older version of grub2 (=3D2.06-13 in Debian<=
br>
Bookworm), but it&#39;s rather trivial, and only touches two parts that are=
<br>
otherwise untouched for ages.<br>
<br>
- Specify &quot;GRUB_DISABLE_LINUX_UUID=3DLABEL&quot; in /etc/default/grub<=
br>
- It will attempt to use a label instead of UUID<br>
- If a device with the necessary label is not found in<br>
/dev/disk/by-label/ , it falls back to using UUID<br>
- If you just assigned new labels, run &#39;partprobe&#39; to populate<br>
/dev/disk/by-label/ properly<br>
<br>
The decision to reuse GRUB_DISABLE_LINUX_UUID was because:<br>
1) This is more of an addition on top of UUID rather than &quot;disabling&q=
uot;<br>
it, it still uses UUID internally, and it falls back to UUID<br>
2) I could not come up with a better way to do it<br>
3) I could not figure out how to source other variables from<br>
/etc/defaults/grub and why not all of them are there. :)<br>
<br>
<br>
---<br>
diff --git a/util/<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">grub-mkconfig_lib.in</a> b/util/<a href=3D"h=
ttp://grub-mkconfig_lib.in" rel=3D"noreferrer noreferrer" target=3D"_blank"=
>grub-mkconfig_lib.in</a><br>
index 0895328..bd43bc0 100644<br>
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
+=C2=A0 =C2=A0 if [ &quot;x${GRUB_DISABLE_LINUX_UUID}&quot; =3D &quot;xLABE=
L&quot; ] \<br>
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
index cc393be..d29a004 100644<br>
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
+elif [ &quot;x${GRUB_DISABLE_LINUX_UUID}&quot; =3D &quot;xLABEL&quot; ] \<=
br>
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
</blockquote></div>

--0000000000003d5ff7060507c991--


--===============5831809029963163900==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5831809029963163900==--

