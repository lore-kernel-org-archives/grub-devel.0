Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C91B8EEAA4E
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 15:37:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgoPF-0001wY-Jc; Thu, 14 Sep 2023 11:37:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qgoPD-0001uI-VD
 for grub-devel@gnu.org; Thu, 14 Sep 2023 11:37:23 -0400
Received: from mail-ua1-x934.google.com ([2607:f8b0:4864:20::934])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qgoPC-0004WU-2M
 for grub-devel@gnu.org; Thu, 14 Sep 2023 11:37:23 -0400
Received: by mail-ua1-x934.google.com with SMTP id
 a1e0cc1a2514c-7a85540d220so401097241.1
 for <grub-devel@gnu.org>; Thu, 14 Sep 2023 08:37:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1694705840; x=1695310640; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=AyZHwmHxujAXqmG95ruqUNyAmkDI4tpz7bbjbBS5M7s=;
 b=cQYzpMAmjWfR3u9JIN7Gsa5FOI5OGp//yU1tVB1OeuwMD+bREx13jXJxkVR7nVZ8OB
 VqxB7sSCpIpoTicCT6tQ6sg/G9AMiavD6/3tEj+TvPq5t2baSKXIsu+bPakHpug9BjzU
 INvDfwksMvEGbOlcktvyQOfZtsqFxKeFzlr3ilByyYPNKlcEtr0MaaBK6B1eU9UNLoCd
 NEJiwNKN4w1wrZ2A5OB6RSGvo2eHOy9Qv+VKuWVuL1LoXClRE9SWll+aFCjHmGuPZ2i0
 tVIZWqLGV97BfXLIjF4GQlIEY2aZTXlyrAwTmw+c7uemI+YgYyvU3HzMoF9xUWeI4eIu
 a8vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694705840; x=1695310640;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=AyZHwmHxujAXqmG95ruqUNyAmkDI4tpz7bbjbBS5M7s=;
 b=P7D0vMJ9PVE7kltzqglBUxLuRE2Auz5/o/tjKWvFoDWo8MtyheCzhlUPaEOEOiTFto
 4s7OCQcSyaY89RDFq0hU2S7HDEKwHDtav3HSEZSYEG0rFICTU9owXKTV62H/NgVulydi
 DWqRvK4F9FE3+8xcrhL3La+xuRCLA+soUlOZBpnn0ljrlyJjIUvQTO7L2y1H+YqWnZWP
 DlO3qFboSARK0dACYcIdMZWz7305zw6UMGQtqYg96H6FMPdx7+4bZA6hxLHtCFnT5CyS
 /BjCXLbdEx+g78uL/mYyHPxjc41SCHJlyzB9qcGr1Eef1VXZGrlnmBbQoX7FH6N7HRlm
 kU/g==
X-Gm-Message-State: AOJu0YxCvxtvJlkN8VBq79VEf01qgu58d09cuqNwoReTuhk6OLHr4sy8
 bCNpO6HtfqFp4TduoyN0iV5MIIhB1KCGu5CZ+zQd06HnLI/r2A==
X-Google-Smtp-Source: AGHT+IGMfbaxJlBuxqdtY+aGzw9UnJOpKwhNCqzfCAcL3tpmOK2hkmMyeV0sM0wd1ZYrDllB/voQbmque44u1g/Hu0k=
X-Received: by 2002:a1f:c683:0:b0:495:bf04:89ff with SMTP id
 w125-20020a1fc683000000b00495bf0489ffmr5295554vkf.8.1694705840172; Thu, 14
 Sep 2023 08:37:20 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1692039025.git.development@efficientek.com>
In-Reply-To: <cover.1692039025.git.development@efficientek.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 14 Sep 2023 17:37:10 +0200
Message-ID: <CAEaD8JN-PTdtjYpFWQGvgcpykDEzSQTP2rO==xChq2gXzJQ8fQ@mail.gmail.com>
Subject: Re: [PATCH 0/4] More ls improvements
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::934;
 envelope-from=phcoder@gmail.com; helo=mail-ua1-x934.google.com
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
Content-Type: multipart/mixed; boundary="===============8334090015106447747=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8334090015106447747==
Content-Type: multipart/alternative; boundary="0000000000009a318f0605537310"

--0000000000009a318f0605537310
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 ao=C3=BBt 2023, 20:58, Glenn Washburn <development@efficientek.c=
om> a
=C3=A9crit :

> Currently when given a path to a file, ls will open the file to determine
> if its is valid and then run the appropriate print function, in contrast =
to
> directory arguments that use the directory iterator and callback on each
> file. One issue with this is that opening a file does not allow access to
> its modification time information, whereas the info object from the
> callback
> called by the directory iterator does and the longlist print function wil=
l
> print the modification time if present. The result is that when longlisti=
ng
> ls arguments, directory arguments show moditication times but file
> arguments
> do not. Patch 2 rectifies this an in the process simplifies the code path
> by using the directory iterator for file arguments as well.
>
> The implementation of patch 2 exposed a bug in grub_disk_read() which is
> fixed in patch 1.
>
> Patches 3 and 4 aim to make the output of GRUB's ls look more like GNU's
> ls output. And patch 4 also fixes an issue where there are blank lines
> between consecutive file arguments.
>
> Glenn
>
> Glenn Washburn (4):
>   disk: Reset grub_errno upon entering grub_disk_read()
>
Where does the error come from? We generally prefer to have
grub_print_error() (better) or resetting grib_errno after the error is
produced rather than blanketly reset grub_errno at the beginning

>   commands/ls: Allow printing mtime for file arguments
>   commands/ls: Add directory header for dir args and print full paths
>     for file args
>   commands/ls: Proper line breaks between arguments
>
>  grub-core/commands/ls.c | 117 +++++++++++++++++++++++-----------------
>  grub-core/kern/disk.c   |   2 +
>  2 files changed, 71 insertions(+), 48 deletions(-)
>
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000009a318f0605537310
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 14 ao=C3=BBt 2023, 20:58, Glenn Washburn &lt;<=
a href=3D"mailto:development@efficientek.com">development@efficientek.com</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Currentl=
y when given a path to a file, ls will open the file to determine<br>
if its is valid and then run the appropriate print function, in contrast to=
<br>
directory arguments that use the directory iterator and callback on each<br=
>
file. One issue with this is that opening a file does not allow access to<b=
r>
its modification time information, whereas the info object from the callbac=
k<br>
called by the directory iterator does and the longlist print function will<=
br>
print the modification time if present. The result is that when longlisting=
<br>
ls arguments, directory arguments show moditication times but file argument=
s<br>
do not. Patch 2 rectifies this an in the process simplifies the code path<b=
r>
by using the directory iterator for file arguments as well.<br>
<br>
The implementation of patch 2 exposed a bug in grub_disk_read() which is<br=
>
fixed in patch 1.<br>
<br>
Patches 3 and 4 aim to make the output of GRUB&#39;s ls look more like GNU&=
#39;s<br>
ls output. And patch 4 also fixes an issue where there are blank lines<br>
between consecutive file arguments.<br>
<br>
Glenn<br>
<br>
Glenn Washburn (4):<br>
=C2=A0 disk: Reset grub_errno upon entering grub_disk_read()<br></blockquot=
e></div></div><div dir=3D"auto">Where does the error come from? We generall=
y prefer to have grub_print_error() (better) or resetting grib_errno after =
the error is produced rather than blanketly reset grub_errno at the beginni=
ng=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
=C2=A0 commands/ls: Allow printing mtime for file arguments<br>
=C2=A0 commands/ls: Add directory header for dir args and print full paths<=
br>
=C2=A0 =C2=A0 for file args<br>
=C2=A0 commands/ls: Proper line breaks between arguments<br>
<br>
=C2=A0grub-core/commands/ls.c | 117 +++++++++++++++++++++++----------------=
-<br>
=C2=A0grub-core/kern/disk.c=C2=A0 =C2=A0|=C2=A0 =C2=A02 +<br>
=C2=A02 files changed, 71 insertions(+), 48 deletions(-)<br>
<br>
-- <br>
2.34.1<br>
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

--0000000000009a318f0605537310--


--===============8334090015106447747==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8334090015106447747==--

