Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB11EC677C4
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 21:42:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWkkT-0000AB-2n; Thu, 17 Aug 2023 17:41:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qWkkR-00009z-21
 for grub-devel@gnu.org; Thu, 17 Aug 2023 17:41:43 -0400
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qWkkO-00084P-Vk
 for grub-devel@gnu.org; Thu, 17 Aug 2023 17:41:42 -0400
Received: by mail-vk1-xa30.google.com with SMTP id
 71dfb90a1353d-4882197e0ebso71500e0c.2
 for <grub-devel@gnu.org>; Thu, 17 Aug 2023 14:41:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692308498; x=1692913298;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ogUoye2Epgbx22mG3LEiYX6cqYv19NcicHbZgnyVM4I=;
 b=PYBx+MD8VfV6yZJW3+vBMT0FHjZqOt0gL87oJeRUmT0KsZ/ktVEGCBzpUwZY5BYFrz
 5iLFfSoBbYRuHN9fVjOSfIcaaLIHugkYhIvLiUPt82eeogRhS96dQrIex9gfxARTlefy
 Vs45/1LcocS/CykkUrrxB2jKN5fhFk8Hz3B8fjyrT3iPDABLyo2aFJ+xgzdQniG6xVy/
 W8+lSF78bRv6PB6DKb7Q+xKo81MwHZcoMxDUK3rQPps3yPzj2ooNyyswjL3hvywiM+Ue
 pB1clGbQkXlTnqCKM+oEnzRp8hu28A1QNN72GsdFdYXI/04ETPYRGgXpl2S6BePWs82c
 HbXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692308498; x=1692913298;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ogUoye2Epgbx22mG3LEiYX6cqYv19NcicHbZgnyVM4I=;
 b=kNBRBuKKtiX+jxifSswaOoyUWnTIUqhAqWgmAYPK1M8P4Y6KcAv95MpptrNfodTu6v
 Jm1gsjm/56MLcWwR5GAPaSJKcBq1WczR9iGTBMEVoCMCdnbDjctPK2rWri0Qcs5FyiSJ
 hfWhM4+D7Icwl4QGBnJ2VnaCYqXSay48+/uw5wAaWpSdkDKUNJ9XrhUAk85DMicCtN45
 HGMmN5ggF8UQvHP58hVLMhXAP3N0P9bkdfzHlDPwTQqUKWLTBQz1/EjYX2mTeI0DyO1l
 gJ4owp27mMsRXnTZk0fK7frYQ2WnN+Q/zVFo4NpNZBiLXPf6ekIAHDyrFpiWW1W9BNck
 7TrA==
X-Gm-Message-State: AOJu0YxF1gHcS37My7faZxblYTeLNoC9VA5YoI4NXvHtp2HMBeGUE8SE
 zbdRX4ZbFpU04eFKvg2mBfwedIAmT+F90kaLpyXfgzZEYsE=
X-Google-Smtp-Source: AGHT+IEdHL8/gr2yRS7EvjCda5l0T0P8XLzTXFjPQ5i+FQjN7LXyAPqGdMTu5mjKbyeuAkEm2tGBftWT0ZunuGHxpXs=
X-Received: by 2002:a1f:4388:0:b0:481:4b85:4298 with SMTP id
 q130-20020a1f4388000000b004814b854298mr964013vka.1.1692308498510; Thu, 17 Aug
 2023 14:41:38 -0700 (PDT)
MIME-Version: 1.0
References: <20230817105037.13760a4a.olaf@aepfle.de>
In-Reply-To: <20230817105037.13760a4a.olaf@aepfle.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 17 Aug 2023 23:41:27 +0200
Message-ID: <CAEaD8JNjOHpid3dSQazXA5_n5fo-_W+byUuRC+qo+hpJMrXFdA@mail.gmail.com>
Subject: Re: regression in cryptomount -u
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
Content-Type: multipart/mixed; boundary="===============0974116243650048194=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0974116243650048194==
Content-Type: multipart/alternative; boundary="000000000000e7777b060325462a"

--000000000000e7777b060325462a
Content-Type: text/plain; charset="UTF-8"

>
>
>      {
> -      ret = (cargs->search_uuid != NULL && grub_strcasecmp
> (cargs->search_uuid, dev->uuid) == 0);
> +      ret = cargs->search_uuid && !grub_uuidcasecmp(cargs->search_uuid,
> dev->uuid, sizeof(dev->uuid));
>

Please keep comparison with == 0 explicit. Also comparison with NULL
improved readability

--000000000000e7777b060325462a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex"><br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 ret =3D (cargs-&gt;search_uuid !=3D NULL &amp;&amp; g=
rub_strcasecmp (cargs-&gt;search_uuid, dev-&gt;uuid) =3D=3D 0);<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D cargs-&gt;search_uuid &amp;&amp; !grub_uuidca=
secmp(cargs-&gt;search_uuid, dev-&gt;uuid, sizeof(dev-&gt;uuid));<br></bloc=
kquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">Please kee=
p comparison with =3D=3D 0 explicit. Also comparison with NULL improved rea=
dability=C2=A0</div></div>

--000000000000e7777b060325462a--


--===============0974116243650048194==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0974116243650048194==--

