Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0954C30653
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jul 2024 14:31:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sOI3c-0007Je-E2; Mon, 01 Jul 2024 10:31:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sOI3S-0007IP-Sn
 for grub-devel@gnu.org; Mon, 01 Jul 2024 10:30:57 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sOI3M-0003v1-VI
 for grub-devel@gnu.org; Mon, 01 Jul 2024 10:30:51 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2ec6635aa43so30563361fa.1
 for <grub-devel@gnu.org>; Mon, 01 Jul 2024 07:30:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1719844247; x=1720449047; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/z+/lEMpB1BR6KJ91eFs+X8uC2maKJZNFkpyKolbrUg=;
 b=GWTaL/pUZRzmcRdghlgYrc2jdFeJWtl+kw4JY+Nu0bKgowkmGCdydK1BHxikP0egj1
 WM5u9xeGnFItWJVOBD6Cr3l2RX4f1Tmbhl4ujh4vsohvwJHLpwWLrMAzFsOz/LQ7CC0O
 7+PMJsGJV6tcHIhZsXa8iQa74iahGPcSXo9s1X9j57ImysqaGeQ2IFrjGHKaFvHOnuth
 E9i0XvrEFukmn9CDdQ0PDEWjqS92tYb2RGZuqTZE9mVZSM+83wttjzIjTpCAWy600qBu
 4lk0r9hMT6OCiiKO6EQ76EBKqvV20f1Pq4IdwWTQdOLU55MszKKzewDEzlZH0WxrTxHv
 eA9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719844247; x=1720449047;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=/z+/lEMpB1BR6KJ91eFs+X8uC2maKJZNFkpyKolbrUg=;
 b=dBV7LbG5WD5a406MvLFE+YMaEc13O5b2VU8HQ2zBiLXKGFMjlqcJ+Db4ldOjRiFgkp
 EmS3c+Zy+vAhqT+K5DRua/hv8Hysyk1Z1gTC1t0Y+5iqs2HCxKvvTNJkEChToq7HEFFp
 9YbvW1i1h228YtlTFXQxBSGAhiAN/Q8Ra2I7HN7d+yVHfauo7yRyAER1G89cUTDc8X+v
 louctCGlPboUviLsxAiPYJoRbleFvXkrCpAqNWJnYaDef4xsYrV3iMOGzreVejtueLdr
 1n7U34+8r45BTThVS6jexvqKWIMKbWYMH6NmiO0fLwtbWlW0kS7TTnlntL+8xaipFiN4
 96dw==
X-Gm-Message-State: AOJu0YxRTk/xptIA0wZQYIS09xMkD3H+NsUfRSdx3pvVW5MmcLx+lXDp
 GD9ZM3Mk/tn9YbEKbClMOqUFBOOoG92Cmu0lRaa3sG7epBkIb1BtE179uk/V5g9JM1qYTMqaqIE
 HqAPJ4BRYTJMxNFpc7kxcIwPY5g4zmhHuarpTmQ==
X-Google-Smtp-Source: AGHT+IH94Ak8rh0N5dfuZI1X7YHBqiZV8J9sRiqUuqeSMEeBdTucCzFToppL9B170xRq/a9A06rebJD45WhpPf99Pys=
X-Received: by 2002:a2e:a488:0:b0:2ec:674b:be02 with SMTP id
 38308e7fff4ca-2ee5e6f7903mr32014801fa.47.1719844246637; Mon, 01 Jul 2024
 07:30:46 -0700 (PDT)
MIME-Version: 1.0
References: <6473304583545531659@scdbackup.webframe.org>
In-Reply-To: <6473304583545531659@scdbackup.webframe.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 1 Jul 2024 17:30:37 +0300
Message-ID: <CAEaD8JOfVEtXB4nzp9yC7e=wqqFgYjY9kDjGCieXy2vvjAUmUg@mail.gmail.com>
Subject: Re: How to test grub_iso9660_uuid from userland ?
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============2898978177322466960=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2898978177322466960==
Content-Type: multipart/alternative; boundary="00000000000063d7af061c307106"

--00000000000063d7af061c307106
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 1 juil. 2024, 17:12, Thomas Schmitt via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Hi,
>
> i found a wrong word in an error message of grub-core/fs/iso9660.c
> function grub_iso9660_uuid():
>
>          grub_error (GRUB_ERR_BAD_NUMBER, "no creation date in filesystem
> to generate UUID");
>
> The missing entity would be the modification date
>   data->voldesc.modified
> rather than the creation date
>   data->voldesc.created
>
> The fix is obviously simple. But i have no idea how to get the code
> execution to this function for testing.
> An ISO with 0 date would be easy to fake. A use case known to me is in
> GRUB configuration with command "search" and option "--fs-uuid".
> In grub-fstest.c i see no opportunity to perform "search".
>
> Any idea how to test grub_iso9660_uuid() from userland of a running
> GNU/Linux ?
>
grub-fstest IMAGE ls -- -l

>
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000063d7af061c307106
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 1 juil. 2024, 17:12, Thomas Schmitt via Grub-d=
evel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a=
 =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
i found a wrong word in an error message of grub-core/fs/iso9660.c<br>
function grub_iso9660_uuid():<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_NUMBER, &quot;no=
 creation date in filesystem to generate UUID&quot;);<br>
<br>
The missing entity would be the modification date<br>
=C2=A0 data-&gt;voldesc.modified<br>
rather than the creation date<br>
=C2=A0 data-&gt;voldesc.created<br>
<br>
The fix is obviously simple. But i have no idea how to get the code<br>
execution to this function for testing.<br>
An ISO with 0 date would be easy to fake. A use case known to me is in<br>
GRUB configuration with command &quot;search&quot; and option &quot;--fs-uu=
id&quot;.<br>
In grub-fstest.c i see no opportunity to perform &quot;search&quot;.<br>
<br>
Any idea how to test grub_iso9660_uuid() from userland of a running<br>
GNU/Linux ?<br></blockquote></div></div><div dir=3D"auto">grub-fstest IMAGE=
 ls -- -l</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000063d7af061c307106--


--===============2898978177322466960==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2898978177322466960==--

