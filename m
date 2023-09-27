Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C0517E82CD1
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 20:34:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlbEI-000716-Vv; Wed, 27 Sep 2023 16:33:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlbEF-0006zn-6d
 for grub-devel@gnu.org; Wed, 27 Sep 2023 16:33:51 -0400
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qlbED-00014s-0W
 for grub-devel@gnu.org; Wed, 27 Sep 2023 16:33:50 -0400
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-4963adb481dso4574905e0c.1
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 13:33:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1695846828; x=1696451628; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=m/ArXK9uuSF30VtNfCsmd1uHxX26gKt9Y7tEJSjp3pg=;
 b=OIegbyItQ69MZgAeNajF/Ri2IW9Wia5XyBD9maNUAvDXwUhmVrf01XVD4BSfU0pwG2
 H24nKCvCLkHBg8u+i9K4sLX9DFS5wosOGJ55zKVx/TOx6avSb9f/lNvIkQvnp1OouhDw
 d5FAH9qW/Zzad3saqLV90sKEKLeoK5NomQlqn32Rric2oVbgt/ywk04sVh1hj+kcDg8M
 YnOST30yfHZzVZ0CHp2HHr6td91bg+XA2ykHjM97ZHcLHcYpMsTWiY2XqemZDoQmSfmt
 Ji5Hesvx4Kv0wQFxgrkZbAb8UITXVk0AAMqza0dxOGaAYH0PwoFqXmP32DIQ5UpvzAal
 N9Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695846828; x=1696451628;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=m/ArXK9uuSF30VtNfCsmd1uHxX26gKt9Y7tEJSjp3pg=;
 b=XJ67aHtQ0NHWAMQtOQaDsEPBVZievxwfwMe4VJl3qa0A4APkcxtnY9DD2tuXgz4MM4
 GNgj/R5YKHBt6HRUOhtgI2d99dKNIDWDHTj/qlh1TsvzxF1/huHhpeNxM4UexvmR/JDf
 ++cRZ8uP/+mxZ6USlmFQ+sxGGBbpIVD8w8mHxbwqfiu0VAk2RM5i15FIZP0Id/CaD/it
 Gq+dWhTUn3u0e6sywPV0xmCq0tNIfxPiJV6dIyvFAYiC/6g1tf9/0sspZkr2OTSij7K3
 M7f3U0PNDuAzHH3F3gq4/gYv/vNQ5HFeF/Jrn0oNzzXBOPnIKd3h4E7Cm1XqyezzaQ7b
 cjAg==
X-Gm-Message-State: AOJu0Yy2MJGE7HP+I1Ahcra6UCqq4tcLra77z1O3N0oUFRJd57ZLqmyC
 tbc8FihfaOfxJfC41wAgq1ia/fkXZvUochpT8XstY7PdalZwww==
X-Google-Smtp-Source: AGHT+IG8EV4ale+bPwZK2Hb+H+IBlxi+GEEr60qOSv5x6l95nj/YNW1yFAGKnem7v4x5BUmtX4wdIB4x83YmM0hw/OY=
X-Received: by 2002:a1f:9ec5:0:b0:49a:b7bf:5a22 with SMTP id
 h188-20020a1f9ec5000000b0049ab7bf5a22mr276258vke.14.1695846827514; Wed, 27
 Sep 2023 13:33:47 -0700 (PDT)
MIME-Version: 1.0
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
 <daa84538-80ef-e215-015d-e59bbcb963d2@posteo.de>
 <19c6c708-8330-2d8e-7c92-8c9426d1bab5@posteo.de>
 <CAEaD8JPr-qStDjjtxVxy9OSY4YPGWYW3Oki3cAQnen1NJcatEA@mail.gmail.com>
 <9505382c-2ba9-8e73-6d24-5dbf78bb5d93@posteo.de>
In-Reply-To: <9505382c-2ba9-8e73-6d24-5dbf78bb5d93@posteo.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 27 Sep 2023 22:33:37 +0200
Message-ID: <CAEaD8JPHttq+8cCYVL_OKPFwQmx0wLX3fe6sw7biK0ffr7nERw@mail.gmail.com>
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2e;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa2e.google.com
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
Content-Type: multipart/mixed; boundary="===============8463338067793018540=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8463338067793018540==
Content-Type: multipart/alternative; boundary="000000000000bf613206065d1bdb"

--000000000000bf613206065d1bdb
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 27 sept. 2023, 17:43, darkpenguin <darkpenguin@posteo.de> a =C3=A9c=
rit :

> I've tried manually specifying a boot device, by editing the menu items
> while in the grub menu - to confirm that it works before tackling
> propagation. And I just confirmed it again - no, none of them work.
>
> I manually change "search --no-floppy --set=3Droot --fs-uuid ..." to
> "<...> --label my\ label", and "linux <...> root=3DUUID=3D..." to "linux
> <...> root=3DLABEL=3Dmy\ label". The boot process stops at "No root devic=
e
> specified. Boot arguments must include a root=3D parameter".
>

root=3D is not handled by GRUB but by kernel. You need to consult separatel=
y
with kernel and initramfs scripts on how to handle it and it's separate
from handling search line.

>
> But even if whitespace works, there is still an issue with all the other
> possible symbols. Which are also escaped differently in
> /dev/disk/by-label/ . So to keep the scope of the change to a minimum, I
> suggest a "label is only supported with no weird stuff in it" approach.
>

That is the road to creating unbootable system. It's better not to push
such a risk to the distros.

>
>
> On 27/09/23 19:22, Vladimir 'phcoder' Serbinenko wrote:
> >
> >
> > Le mer. 27 sept. 2023, 08:52, darkpenguin <darkpenguin@posteo.de
> > <mailto:darkpenguin@posteo.de>> a =C3=A9crit :
> >
> >     Here is an updated patch that uses GRUB_ENABLE_LINUX_LABEL=3Dtrue
> instead.
> >
> >     Supporting whitespace or other symbols in the label doesn't make
> sense
> >     until we can figure out how to properly specify them in grub.cfg - =
so
> >     far, nothing I've tried works (escaping, quoting, %20, \x20).
> >
> > Escaping and quoting both work as long as escaping/quoting is propagate=
d
> > to actual generated grub.cfg
> >
> >
> >
> >     ---
> >     diff --git a/util/grub-mkconfig.in <http://grub-mkconfig.in>
> >     b/util/grub-mkconfig.in <http://grub-mkconfig.in>
> >     index 32c480dae..fb5000d3f 100644
> >     --- a/util/grub-mkconfig.in <http://grub-mkconfig.in>
> >     +++ b/util/grub-mkconfig.in <http://grub-mkconfig.in>
> >     @@ -244,6 +244,7 @@ export GRUB_DEFAULT \
> >        GRUB_DISABLE_UUID \
> >        GRUB_DISABLE_LINUX_UUID \
> >        GRUB_DISABLE_LINUX_PARTUUID \
> >     +  GRUB_ENABLE_LINUX_LABEL \
> >        GRUB_DISABLE_RECOVERY \
> >        GRUB_VIDEO_BACKEND \
> >        GRUB_GFXMODE \
> >     diff --git a/util/grub-mkconfig_lib.in <http://grub-mkconfig_lib.in=
>
> >     b/util/grub-mkconfig_lib.in <http://grub-mkconfig_lib.in>
> >     index 08953287c..dd726c4b3 100644
> >     --- a/util/grub-mkconfig_lib.in <http://grub-mkconfig_lib.in>
> >     +++ b/util/grub-mkconfig_lib.in <http://grub-mkconfig_lib.in>
> >     @@ -158,14 +158,22 @@ prepare_grub_to_access_device ()
> >        fi
> >        if [ "x${GRUB_DISABLE_UUID}" !=3D "xtrue" ] &&
> >     fs_uuid=3D"`"${grub_probe}" --device $@ --target=3Dfs_uuid 2>
> >     /dev/null`" ; then
> >          hints=3D"`"${grub_probe}" --device $@ --target=3Dhints_string =
2>
> >     /dev/null`" || hints=3D
> >     +
> >     +    if [ "x${GRUB_ENABLE_LINUX_LABEL}" =3D "xtrue" ] \
> >     +        && [ -b "/dev/disk/by-label/$(blkid -l -t UUID=3D${fs_uuid=
} -s
> >     LABEL -o value)" ]; then
> >     +      device=3D"--label $(blkid -l -t UUID=3D${fs_uuid} -s LABEL -=
o
> value)"
> >     +    else
> >     +      device=3D"--fs-uuid ${fs_uuid}"
> >     +    fi
> >     +
> >          if [ "x$hints" !=3D x ]; then
> >            echo "if [ x\$feature_platform_search_hint =3D xy ]; then"
> >     -      echo "  search --no-floppy --fs-uuid --set=3Droot ${hints}
> >     ${fs_uuid}"
> >     +      echo "  search --no-floppy --set=3Droot ${hints} ${device}"
> >            echo "else"
> >     -      echo "  search --no-floppy --fs-uuid --set=3Droot ${fs_uuid}=
"
> >     +      echo "  search --no-floppy --set=3Droot ${device}"
> >            echo "fi"
> >          else
> >     -      echo "search --no-floppy --fs-uuid --set=3Droot ${fs_uuid}"
> >     +      echo "search --no-floppy --set=3Droot ${device}"
> >          fi
> >        fi
> >        IFS=3D"$old_ifs"
> >     diff --git a/util/grub.d/10_linux.in <http://10_linux.in>
> >     b/util/grub.d/10_linux.in <http://10_linux.in>
> >     index cc393be7e..04b973fe7 100644
> >     --- a/util/grub.d/10_linux.in <http://10_linux.in>
> >     +++ b/util/grub.d/10_linux.in <http://10_linux.in>
> >     @@ -61,6 +61,9 @@ if ( [ "x${GRUB_DEVICE_UUID}" =3D "x" ] && [
> >     "x${GRUB_DEVICE_PARTUUID}" =3D "x" ] )
> >      elif [ "x${GRUB_DEVICE_UUID}" =3D "x" ] \
> >          || [ "x${GRUB_DISABLE_LINUX_UUID}" =3D "xtrue" ]; then
> >        LINUX_ROOT_DEVICE=3DPARTUUID=3D${GRUB_DEVICE_PARTUUID}
> >     +elif [ "x${GRUB_ENABLE_LINUX_LABEL}" =3D "xtrue" ] \
> >     +    && [ -b "/dev/disk/by-label/$(blkid -l -t
> UUID=3D${GRUB_DEVICE_UUID}
> >     -s LABEL -o value)" ]; then
> >     +  LINUX_ROOT_DEVICE=3DLABEL=3D"$(blkid -l -t UUID=3D${GRUB_DEVICE_=
UUID} -s
> >     LABEL -o value)"
> >      else
> >        LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}
> >      fi
> >
> >     _______________________________________________
> >     Grub-devel mailing list
> >     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000bf613206065d1bdb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 27 sept. 2023, 17:43, darkpenguin &lt;<a href=
=3D"mailto:darkpenguin@posteo.de">darkpenguin@posteo.de</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">I&#39;ve tried manually sp=
ecifying a boot device, by editing the menu items<br>
while in the grub menu - to confirm that it works before tackling<br>
propagation. And I just confirmed it again - no, none of them work.<br>
<br>
I manually change &quot;search --no-floppy --set=3Droot --fs-uuid ...&quot;=
 to<br>
&quot;&lt;...&gt; --label my\ label&quot;, and &quot;linux &lt;...&gt; root=
=3DUUID=3D...&quot; to &quot;linux<br>
&lt;...&gt; root=3DLABEL=3Dmy\ label&quot;. The boot process stops at &quot=
;No root device<br>
specified. Boot arguments must include a root=3D parameter&quot;.<br></bloc=
kquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">root=3D is=
 not handled by GRUB but by kernel. You need to consult separately with ker=
nel and initramfs scripts on how to handle it and it&#39;s separate from ha=
ndling search line.</div><div dir=3D"auto"><div class=3D"gmail_quote"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">
<br>
But even if whitespace works, there is still an issue with all the other<br=
>
possible symbols. Which are also escaped differently in<br>
/dev/disk/by-label/ . So to keep the scope of the change to a minimum, I<br=
>
suggest a &quot;label is only supported with no weird stuff in it&quot; app=
roach.<br></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"=
auto">That is the road to creating unbootable system. It&#39;s better not t=
o push such a risk to the distros.</div><div dir=3D"auto"><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">
<br>
<br>
On 27/09/23 19:22, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; <br>
&gt; <br>
&gt; Le mer. 27 sept. 2023, 08:52, darkpenguin &lt;<a href=3D"mailto:darkpe=
nguin@posteo.de" target=3D"_blank" rel=3D"noreferrer">darkpenguin@posteo.de=
</a><br>
&gt; &lt;mailto:<a href=3D"mailto:darkpenguin@posteo.de" target=3D"_blank" =
rel=3D"noreferrer">darkpenguin@posteo.de</a>&gt;&gt; a =C3=A9crit :<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Here is an updated patch that uses GRUB_ENABLE_LINU=
X_LABEL=3Dtrue instead.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Supporting whitespace or other symbols in the label=
 doesn&#39;t make sense<br>
&gt;=C2=A0 =C2=A0 =C2=A0until we can figure out how to properly specify the=
m in grub.cfg - so<br>
&gt;=C2=A0 =C2=A0 =C2=A0far, nothing I&#39;ve tried works (escaping, quotin=
g, %20, \x20).<br>
&gt; <br>
&gt; Escaping and quoting both work as long as escaping/quoting is propagat=
ed<br>
&gt; to actual generated grub.cfg<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt;=C2=A0 =C2=A0 =C2=A0diff --git a/util/<a href=3D"http://grub-mkconfig.i=
n" rel=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconfig.in</a> &lt=
;<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer" target=
=3D"_blank">http://grub-mkconfig.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0b/util/<a href=3D"http://grub-mkconfig.in" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">grub-mkconfig.in</a> &lt;<a href=3D=
"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer" target=3D"_blank">h=
ttp://grub-mkconfig.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0index 32c480dae..fb5000d3f 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0--- a/util/<a href=3D"http://grub-mkconfig.in" rel=
=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconfig.in</a> &lt;<a hr=
ef=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">http://grub-mkconfig.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+++ b/util/<a href=3D"http://grub-mkconfig.in" rel=
=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconfig.in</a> &lt;<a hr=
ef=3D"http://grub-mkconfig.in" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">http://grub-mkconfig.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -244,6 +244,7 @@ export GRUB_DEFAULT \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_DISABLE_UUID \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_DISABLE_LINUX_UUID \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_DISABLE_LINUX_PARTUUID \<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 GRUB_ENABLE_LINUX_LABEL \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_DISABLE_RECOVERY \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_VIDEO_BACKEND \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_GFXMODE \<br>
&gt;=C2=A0 =C2=A0 =C2=A0diff --git a/util/<a href=3D"http://grub-mkconfig_l=
ib.in" rel=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconfig_lib.in=
</a> &lt;<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer noreferr=
er" target=3D"_blank">http://grub-mkconfig_lib.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0b/util/<a href=3D"http://grub-mkconfig_lib.in" rel=
=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconfig_lib.in</a> &lt;<=
a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer noreferrer" target=
=3D"_blank">http://grub-mkconfig_lib.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0index 08953287c..dd726c4b3 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0--- a/util/<a href=3D"http://grub-mkconfig_lib.in" =
rel=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconfig_lib.in</a> &l=
t;<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer noreferrer" tar=
get=3D"_blank">http://grub-mkconfig_lib.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+++ b/util/<a href=3D"http://grub-mkconfig_lib.in" =
rel=3D"noreferrer noreferrer" target=3D"_blank">grub-mkconfig_lib.in</a> &l=
t;<a href=3D"http://grub-mkconfig_lib.in" rel=3D"noreferrer noreferrer" tar=
get=3D"_blank">http://grub-mkconfig_lib.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -158,14 +158,22 @@ prepare_grub_to_access_device=
 ()<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ &quot;x${GRUB_DISABLE_UUID}&quot; !=3D=
 &quot;xtrue&quot; ] &amp;&amp;<br>
&gt;=C2=A0 =C2=A0 =C2=A0fs_uuid=3D&quot;`&quot;${grub_probe}&quot; --device=
 $@ --target=3Dfs_uuid 2&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0/dev/null`&quot; ; then<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 hints=3D&quot;`&quot;${grub_probe}&q=
uot; --device $@ --target=3Dhints_string 2&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0/dev/null`&quot; || hints=3D<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 if [ &quot;x${GRUB_ENABLE_LINUX_LABE=
L}&quot; =3D &quot;xtrue&quot; ] \<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; [ -b &quot;=
/dev/disk/by-label/$(blkid -l -t UUID=3D${fs_uuid} -s<br>
&gt;=C2=A0 =C2=A0 =C2=A0LABEL -o value)&quot; ]; then<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 device=3D&quot;--label $(blki=
d -l -t UUID=3D${fs_uuid} -s LABEL -o value)&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 device=3D&quot;--fs-uuid ${fs=
_uuid}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 fi<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ &quot;x$hints&quot; !=3D x ]; t=
hen<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;if [ x\$feature_pl=
atform_search_hint =3D xy ]; then&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0-=C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 search --no=
-floppy --fs-uuid --set=3Droot ${hints}<br>
&gt;=C2=A0 =C2=A0 =C2=A0${fs_uuid}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 search --no=
-floppy --set=3Droot ${hints} ${device}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;else&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0-=C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 search --no=
-floppy --fs-uuid --set=3Droot ${fs_uuid}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 echo &quot;=C2=A0 search --no=
-floppy --set=3Droot ${device}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;fi&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0-=C2=A0 =C2=A0 =C2=A0 echo &quot;search --no-floppy=
 --fs-uuid --set=3Droot ${fs_uuid}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 echo &quot;search --no-floppy=
 --set=3Droot ${device}&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 IFS=3D&quot;$old_ifs&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0diff --git a/util/grub.d/<a href=3D"http://10_linux=
.in" rel=3D"noreferrer noreferrer" target=3D"_blank">10_linux.in</a> &lt;<a=
 href=3D"http://10_linux.in" rel=3D"noreferrer noreferrer" target=3D"_blank=
">http://10_linux.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0b/util/grub.d/<a href=3D"http://10_linux.in" rel=3D=
"noreferrer noreferrer" target=3D"_blank">10_linux.in</a> &lt;<a href=3D"ht=
tp://10_linux.in" rel=3D"noreferrer noreferrer" target=3D"_blank">http://10=
_linux.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0index cc393be7e..04b973fe7 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0--- a/util/grub.d/<a href=3D"http://10_linux.in" re=
l=3D"noreferrer noreferrer" target=3D"_blank">10_linux.in</a> &lt;<a href=
=3D"http://10_linux.in" rel=3D"noreferrer noreferrer" target=3D"_blank">htt=
p://10_linux.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+++ b/util/grub.d/<a href=3D"http://10_linux.in" re=
l=3D"noreferrer noreferrer" target=3D"_blank">10_linux.in</a> &lt;<a href=
=3D"http://10_linux.in" rel=3D"noreferrer noreferrer" target=3D"_blank">htt=
p://10_linux.in</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -61,6 +61,9 @@ if ( [ &quot;x${GRUB_DEVICE_UUID}=
&quot; =3D &quot;x&quot; ] &amp;&amp; [<br>
&gt;=C2=A0 =C2=A0 =C2=A0&quot;x${GRUB_DEVICE_PARTUUID}&quot; =3D &quot;x&qu=
ot; ] )<br>
&gt;=C2=A0 =C2=A0 =C2=A0 elif [ &quot;x${GRUB_DEVICE_UUID}&quot; =3D &quot;=
x&quot; ] \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || [ &quot;x${GRUB_DISABLE_LINUX_UUI=
D}&quot; =3D &quot;xtrue&quot; ]; then<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 LINUX_ROOT_DEVICE=3DPARTUUID=3D${GRUB_DEVIC=
E_PARTUUID}<br>
&gt;=C2=A0 =C2=A0 =C2=A0+elif [ &quot;x${GRUB_ENABLE_LINUX_LABEL}&quot; =3D=
 &quot;xtrue&quot; ] \<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 &amp;&amp; [ -b &quot;/dev/disk/by-l=
abel/$(blkid -l -t UUID=3D${GRUB_DEVICE_UUID}<br>
&gt;=C2=A0 =C2=A0 =C2=A0-s LABEL -o value)&quot; ]; then<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 LINUX_ROOT_DEVICE=3DLABEL=3D&quot;$(blkid -=
l -t UUID=3D${GRUB_DEVICE_UUID} -s<br>
&gt;=C2=A0 =C2=A0 =C2=A0LABEL -o value)&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UU=
ID}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 fi<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0_______________________________________________<br>
&gt;=C2=A0 =C2=A0 =C2=A0Grub-devel mailing list<br>
&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_bl=
ank" rel=3D"noreferrer">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto=
:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">Grub-devel@gnu.or=
g</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"https://lists.gnu.org/mailman/listinfo/g=
rub-devel" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gn=
u.org/mailman/listinfo/grub-devel</a><br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
&gt; <br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000bf613206065d1bdb--


--===============8463338067793018540==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8463338067793018540==--

