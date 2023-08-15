Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E73B9EB64DD
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 03:43:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVkxP-0000Ov-EC; Mon, 14 Aug 2023 23:42:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qVkxN-0000Oh-F5
 for grub-devel@gnu.org; Mon, 14 Aug 2023 23:42:57 -0400
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qVkxL-0003oQ-PO
 for grub-devel@gnu.org; Mon, 14 Aug 2023 23:42:57 -0400
Received: by mail-vk1-xa32.google.com with SMTP id
 71dfb90a1353d-4871396a94fso1912946e0c.1
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 20:42:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692070974; x=1692675774;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=y3UAJwxZRDPlbyO77/0leGOCtrm7fwkVLWTvp84VCF0=;
 b=oXZKEzpEyp3gM064IqyCwcQwgai+A/6nwWDZ+dh4BTbGGjB5HimpvbxMYpKgca14bR
 hsm8biS37lAkeVZG3jikfMUznNH0Vh4Ea2hAJQai7iZue7eU1VSGZg08ArYOb94+jFpV
 +gRfXNF/C6Iu4218JwN9dX/tw5LOFmS2G5JxZyjU2iUMBDsPRjpPDD9OIJNkOxMa2yjc
 vqWB+Zdglbslzawcq9m/dIx4QFk3LtiHzHVQSmjec0ePcGL5fiOSQD9C4v82ytCbJihW
 TJrOg9lCpNAp7lwkRBnQZg3ssJ4eLfA7AGNTWs9Hkt3MPvHakowNJ34bW+mArjgTIy0W
 5pIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692070974; x=1692675774;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=y3UAJwxZRDPlbyO77/0leGOCtrm7fwkVLWTvp84VCF0=;
 b=TLcGQoCNI/eZM7Ra3qr/S5WwO1SPwF9i1NP3YN96B6V7ZqX1m5t0ghjlWZcEYCXVav
 aQeQftMvQkqk1IauuV2QBjQvFP3AklwmuR2n/gptF68GOFT6Dk4ShvWsIjK1Li1y+7YE
 kL2wYO31BjigC06/ZZprVi0xUtrq3QzTNrKygPV6fno8jpF9LeloK9iaANo4v7BspqEw
 E0saYWEmCqNsLnLLspuL3hQNz2LGVZzyIJpb5Q7Pu0EKOLuJjatzqJ65td89aNswnOxd
 72op9doBJ0Hj+v6EF3YreqJtzFATgqHTv+Y27Xco4b2kCQAr3+BJCgrV2Q0GLM6G3Ba4
 dZwQ==
X-Gm-Message-State: AOJu0YylAUUMrqA9ZkK2oLeOpYXpZhqlP7JUuYuRcsvi7IFHwX+Sg+JO
 MsKQ7LGTJiYDCRFJ9n2hV6aav9LaRd0hBRfjg4g=
X-Google-Smtp-Source: AGHT+IFaOmhuB1ujWw0SWwDrm9FsexVUGFg2fvPzGeF191qoNWVCnOknzKBoJCCFbV2VSIIxmjqtbggydgcDCnRHRO8=
X-Received: by 2002:a1f:5c89:0:b0:47e:9bbb:103b with SMTP id
 q131-20020a1f5c89000000b0047e9bbb103bmr14489850vkb.6.1692070974377; Mon, 14
 Aug 2023 20:42:54 -0700 (PDT)
MIME-Version: 1.0
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
In-Reply-To: <696c8040-44d8-725f-3f02-7d0293054478@web.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 15 Aug 2023 05:42:43 +0200
Message-ID: <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Frank Scheiner <frank.scheiner@web.de>
Cc: Oliver Steffen <osteffen@redhat.com>, Ard Biesheuvel <ardb@kernel.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Laszlo Ersek <lersek@redhat.com>, 
 Pedro Miguel Justo <pmsjt@texair.net>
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
Content-Type: multipart/mixed; boundary="===============6970291080137192663=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6970291080137192663==
Content-Type: multipart/alternative; boundary="0000000000005cd4af0602edf9be"

--0000000000005cd4af0602edf9be
Content-Type: text/plain; charset="UTF-8"

>
> .
>
> Ard thinks that a 64 bit alignment for EFI GUIDs is a mistake - see [1]
> and [2]. Hence Linux uses `__aligned(__alignof__(u32))` for "efi_guid_t"
> since 2019.
>

My patch presents a reliability paradigm: accept all inputs, produce
outputs that are always aligned to 8-byte. It can make sense even though I
agree that requiring 8-byte alignment for UUID is weird. Yet it's difficult
to know if some obscure firmware does rely on it in some one in a thousand
edge case

>
> [1]:
> https://github.com/torvalds/linux/blob/master/include/linux/efi.h#L60-L78
>
> [2]:
>
> https://github.com/torvalds/linux/commit/494c704f9af0a0cddf593b381ea44320888733e6
>
> I know I mentioned [1] earlier, but it sounds like it might have slipped
> through and it might be a good idea to have both GRUB and Linux in sync
> in this regard.
>
> Cheers,
> Frank
>

--0000000000005cd4af0602edf9be
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">.<br>
<br>
Ard thinks that a 64 bit alignment for EFI GUIDs is a mistake - see [1]<br>
and [2]. Hence Linux uses `__aligned(__alignof__(u32))` for &quot;efi_guid_=
t&quot;<br>
since 2019.<br></blockquote></div></div><div dir=3D"auto"><br></div><div di=
r=3D"auto">My patch presents a reliability paradigm: accept all inputs, pro=
duce outputs that are always aligned to 8-byte. It can make sense even thou=
gh I agree that requiring 8-byte alignment for UUID is weird. Yet it&#39;s =
difficult to know if some obscure firmware does rely on it in some one in a=
 thousand edge case</div><div dir=3D"auto"><div class=3D"gmail_quote"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">
<br>
[1]:<br>
<a href=3D"https://github.com/torvalds/linux/blob/master/include/linux/efi.=
h#L60-L78" rel=3D"noreferrer noreferrer" target=3D"_blank">https://github.c=
om/torvalds/linux/blob/master/include/linux/efi.h#L60-L78</a><br>
<br>
[2]:<br>
<a href=3D"https://github.com/torvalds/linux/commit/494c704f9af0a0cddf593b3=
81ea44320888733e6" rel=3D"noreferrer noreferrer" target=3D"_blank">https://=
github.com/torvalds/linux/commit/494c704f9af0a0cddf593b381ea44320888733e6</=
a><br>
<br>
I know I mentioned [1] earlier, but it sounds like it might have slipped<br=
>
through and it might be a good idea to have both GRUB and Linux in sync<br>
in this regard.<br>
<br>
Cheers,<br>
Frank<br>
</blockquote></div></div></div>

--0000000000005cd4af0602edf9be--


--===============6970291080137192663==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6970291080137192663==--

