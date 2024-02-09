Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97428C48260
	for <grub-devel@archiver.kernel.org>; Fri,  9 Feb 2024 02:01:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rYGCc-0005Se-Ev; Thu, 08 Feb 2024 21:01:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rYGCb-0005SG-BV
 for grub-devel@gnu.org; Thu, 08 Feb 2024 21:01:17 -0500
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rYGCZ-0004Fd-4b
 for grub-devel@gnu.org; Thu, 08 Feb 2024 21:01:17 -0500
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2d0a4e8444dso4906941fa.2
 for <grub-devel@gnu.org>; Thu, 08 Feb 2024 18:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1707444072; x=1708048872; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wkBXO0qMTTzCGNi7GX95NllQQQmT19MCf2Tku+6dHDs=;
 b=TNzv97V98q8tfxkMOM99FR65qwKlPThgsjHk1KUbi9y5qVpP/2Awlvd6fF4QhpgWT7
 NL8e3+wUeqKT9J7DjowyTLcAMRWv0ststkNplhJiGBdCDgvXmsjLcY7NjJvcJWK/7S14
 s6tbF14hohi0Nwtain3kCCbv4+1jaNKH5bhonEqO1bnjN3qJfNP6Grr3dLF4Q4AjaujZ
 Pyey2jEyhVQ0ioKUnfiF8EGRjn/R02fsP3zksnWIHrt6ZQhStEFeGR33twxv1t567A+U
 idCBmy+w/Ie2EycSdg0EF2NJO3OP5zeD65dL8ywKSX46HvPgHgCgZgkiqcCr8JuV9sum
 2WrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707444072; x=1708048872;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=wkBXO0qMTTzCGNi7GX95NllQQQmT19MCf2Tku+6dHDs=;
 b=WG6mMAAMn7Yxmg3t7EtwRAuIBcUkqHHTXeayJ46QV/U4W9L5D9cr01kQJnthxXq2lI
 lhr7DLsdk+M/HrQY5fvY6WHtpphjfP3RLffa1aGP63gJpxeLhkN61IOsiJRwCkSBXsIh
 gVf+1IZtCykbEwCSjpGQZ84h4PJopBfcSXxHqb+C5v2wA+wAAfnDTeJLnVuacJEwPXzy
 +Hmyf/7Rap8VCfDs2gpGGpNyfrppVuBjyRpgkqfPMUcvkwWuhX0rCCRbeTxlLZl2Cpj6
 sd9G9agMP+3SNucmcdDayd8gMbECFet2+3hBBTJc9PEB8FrwOwLBPmum20izx8yEFg9H
 uxRA==
X-Gm-Message-State: AOJu0YyKgUEA2vfDDTDM6tXhwF93Ib9Vul03l2r81duJZ0hHKuWzLTxL
 1voqM+f2LCgqNuHKdyTT4rgefnksr9bogr2epvH2pLORz92Pg1N9q3u7VBEtlNKhlJJGZoYSwL1
 sB9CksRUeXjxFwXfnL/qE5mOuEpVLNHJJHMNaew==
X-Google-Smtp-Source: AGHT+IHSDdgMNU8QyqiS4txXlKaHOyS/B+VbX9fd3oBImUUjUP5cryYqeb2bcRvxPQDm+DxIkipuBYskVWXiE5FMuoM=
X-Received: by 2002:a05:651c:2019:b0:2d0:5f90:2b29 with SMTP id
 s25-20020a05651c201900b002d05f902b29mr165104ljo.12.1707444071852; Thu, 08 Feb
 2024 18:01:11 -0800 (PST)
MIME-Version: 1.0
References: <20231010182906.18846-1-iam@valdikss.org.ru>
 <20231010182906.18846-3-iam@valdikss.org.ru>
In-Reply-To: <20231010182906.18846-3-iam@valdikss.org.ru>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 9 Feb 2024 05:01:03 +0300
Message-ID: <CAEaD8JMf2AnUoNaU16r4MLoTYShkttnRFzJKyqj55EB48fHF-w@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============6233691646478066924=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6233691646478066924==
Content-Type: multipart/alternative; boundary="000000000000606f400610e94db7"

--000000000000606f400610e94db7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I have few concerns:
1. The name of your patch is misleading. You don't increase sector size
2. This increases memory pressure on systems that are already low on usable
memory. Sparc64 comes to mind. Due to the way how off handles memory map
there, even if you have a terabyte of RAM, only few MiB are usable at boot.
We may need to do it dynamically, otherwise we either leave a lot of gain
on systems that can read megabytes at once or we fail on low memory systems
3. Firmware bugs. Not even just BIOS. This changes all the systems. We need
to review all the drivers
4. You mentioned that other implementations that increase the size of
single read have a fallback. Do we have one?

Le mar. 10 oct. 2023, 21:30, ValdikSS via Grub-devel <grub-devel@gnu.org> a
=C3=A9crit :

> Increase the value from 63 to speed up reading process.
>
> This commit increases two limits: the low-level int 13h reading code
> and a high-level reading code with disk cache.
> The disk cache imposes an overall limitation of a higher-layer reading
> code. The original comment regarding 16K is incorrect, it was
> 512<<6 =3D 32768, and now it is 512<<7 =3D 65536.
>
> According to [Wikipedia][1] and [OSDev][2], the upper safe value for LBA
> read using IBM/MS INT13 Extensions is 127 sectors due to the
> limitations of some BIOSes.
> GRUB [already enforced][3] the limit, but it was no-op due to other
> constraints. This value is also used in [syslinux][4].
>
> As we're now reading up to 127 sectors of 512 bytes, we need to be able
> to store in the cache up to 65024 bytes. Without this change, GRUB
> wouldn't try to read more than 64 sectors at once
> (even if the lower reading layer allows it).
>
> [1]:
> https://en.wikipedia.org/wiki/INT_13H#INT_13h_AH=3D42h:_Extended_Read_Sec=
tors_From_Drive
> [2]:
> https://wiki.osdev.org/Disk_access_using_the_BIOS_(INT_13h)#LBA_in_Extend=
ed_Mode
> [3]:
> https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/disk/i386/pc/bi=
osdisk.c?h=3Dgrub-2.12-rc1#n430
> [4]:
> https://repo.or.cz/syslinux.git/blob/refs/tags/syslinux-6.03:/core/fs/dis=
kio_bios.c#l349
>
> Signed-off-by: ValdikSS <iam@valdikss.org.ru>
> ---
>  include/grub/disk.h | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/include/grub/disk.h b/include/grub/disk.h
> index be032a72c..608deb034 100644
> --- a/include/grub/disk.h
> +++ b/include/grub/disk.h
> @@ -184,14 +184,14 @@ typedef struct grub_disk_memberlist
> *grub_disk_memberlist_t;
>  #define GRUB_MDRAID_MAX_DISKS  4096
>
>  /* The size of a disk cache in 512B units. Must be at least as big as th=
e
> -   largest supported sector size, currently 16K.  */
> -#define GRUB_DISK_CACHE_BITS   6
> +   largest supported sector size, currently 64K.  */
> +#define GRUB_DISK_CACHE_BITS   7
>  #define GRUB_DISK_CACHE_SIZE   (1 << GRUB_DISK_CACHE_BITS)
>
>  #define GRUB_DISK_MAX_MAX_AGGLOMERATE ((1 << (30 - GRUB_DISK_CACHE_BITS =
-
> GRUB_DISK_SECTOR_BITS)) - 1)
>
>  /* Maximum number of sectors to read in LBA mode at once */
> -#define GRUB_DISK_MAX_LBA_SECTORS 63
> +#define GRUB_DISK_MAX_LBA_SECTORS 127
>
>  /* Return value of grub_disk_native_sectors() in case disk size is
> unknown. */
>  #define GRUB_DISK_SIZE_UNKNOWN  0xffffffffffffffffULL
> --
> 2.41.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000606f400610e94db7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I have few concerns:<div dir=3D"auto">1. The name of your=
 patch is misleading. You don&#39;t increase sector size</div><div dir=3D"a=
uto">2. This increases memory pressure on systems that are already low on u=
sable memory. Sparc64 comes to mind. Due to the way how off handles memory =
map there, even if you have a terabyte of RAM, only few MiB are usable at b=
oot. We may need to do it dynamically, otherwise we either leave a lot of g=
ain on systems that can read megabytes at once or we fail on low memory sys=
tems</div><div dir=3D"auto">3. Firmware bugs. Not even just BIOS. This chan=
ges all the systems. We need to review all the drivers</div><div dir=3D"aut=
o">4. You mentioned that other implementations that increase the size of si=
ngle read have a fallback. Do we have one?</div></div><br><div class=3D"gma=
il_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 10 oct. 2023, 21:30=
, ValdikSS via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-de=
vel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Increase the value from 63 to speed up reading process.<br>
<br>
This commit increases two limits: the low-level int 13h reading code<br>
and a high-level reading code with disk cache.<br>
The disk cache imposes an overall limitation of a higher-layer reading<br>
code. The original comment regarding 16K is incorrect, it was<br>
512&lt;&lt;6 =3D 32768, and now it is 512&lt;&lt;7 =3D 65536.<br>
<br>
According to [Wikipedia][1] and [OSDev][2], the upper safe value for LBA<br=
>
read using IBM/MS INT13 Extensions is 127 sectors due to the<br>
limitations of some BIOSes.<br>
GRUB [already enforced][3] the limit, but it was no-op due to other<br>
constraints. This value is also used in [syslinux][4].<br>
<br>
As we&#39;re now reading up to 127 sectors of 512 bytes, we need to be able=
<br>
to store in the cache up to 65024 bytes. Without this change, GRUB<br>
wouldn&#39;t try to read more than 64 sectors at once<br>
(even if the lower reading layer allows it).<br>
<br>
[1]: <a href=3D"https://en.wikipedia.org/wiki/INT_13H#INT_13h_AH=3D42h:_Ext=
ended_Read_Sectors_From_Drive" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">https://en.wikipedia.org/wiki/INT_13H#INT_13h_AH=3D42h:_Extended_Read_S=
ectors_From_Drive</a><br>
[2]: <a href=3D"https://wiki.osdev.org/Disk_access_using_the_BIOS_(INT_13h)=
#LBA_in_Extended_Mode" rel=3D"noreferrer noreferrer" target=3D"_blank">http=
s://wiki.osdev.org/Disk_access_using_the_BIOS_(INT_13h)#LBA_in_Extended_Mod=
e</a><br>
[3]: <a href=3D"https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/d=
isk/i386/pc/biosdisk.c?h=3Dgrub-2.12-rc1#n430" rel=3D"noreferrer noreferrer=
" target=3D"_blank">https://git.savannah.gnu.org/cgit/grub.git/tree/grub-co=
re/disk/i386/pc/biosdisk.c?h=3Dgrub-2.12-rc1#n430</a><br>
[4]: <a href=3D"https://repo.or.cz/syslinux.git/blob/refs/tags/syslinux-6.0=
3:/core/fs/diskio_bios.c#l349" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">https://repo.or.cz/syslinux.git/blob/refs/tags/syslinux-6.03:/core/fs/d=
iskio_bios.c#l349</a><br>
<br>
Signed-off-by: ValdikSS &lt;<a href=3D"mailto:iam@valdikss.org.ru" target=
=3D"_blank" rel=3D"noreferrer">iam@valdikss.org.ru</a>&gt;<br>
---<br>
=C2=A0include/grub/disk.h | 6 +++---<br>
=C2=A01 file changed, 3 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/include/grub/disk.h b/include/grub/disk.h<br>
index be032a72c..608deb034 100644<br>
--- a/include/grub/disk.h<br>
+++ b/include/grub/disk.h<br>
@@ -184,14 +184,14 @@ typedef struct grub_disk_memberlist *grub_disk_member=
list_t;<br>
=C2=A0#define GRUB_MDRAID_MAX_DISKS=C2=A0 4096<br>
<br>
=C2=A0/* The size of a disk cache in 512B units. Must be at least as big as=
 the<br>
-=C2=A0 =C2=A0largest supported sector size, currently 16K.=C2=A0 */<br>
-#define GRUB_DISK_CACHE_BITS=C2=A0 =C2=A06<br>
+=C2=A0 =C2=A0largest supported sector size, currently 64K.=C2=A0 */<br>
+#define GRUB_DISK_CACHE_BITS=C2=A0 =C2=A07<br>
=C2=A0#define GRUB_DISK_CACHE_SIZE=C2=A0 =C2=A0(1 &lt;&lt; GRUB_DISK_CACHE_=
BITS)<br>
<br>
=C2=A0#define GRUB_DISK_MAX_MAX_AGGLOMERATE ((1 &lt;&lt; (30 - GRUB_DISK_CA=
CHE_BITS - GRUB_DISK_SECTOR_BITS)) - 1)<br>
<br>
=C2=A0/* Maximum number of sectors to read in LBA mode at once */<br>
-#define GRUB_DISK_MAX_LBA_SECTORS 63<br>
+#define GRUB_DISK_MAX_LBA_SECTORS 127<br>
<br>
=C2=A0/* Return value of grub_disk_native_sectors() in case disk size is un=
known. */<br>
=C2=A0#define GRUB_DISK_SIZE_UNKNOWN=C2=A0 0xffffffffffffffffULL<br>
-- <br>
2.41.0<br>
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

--000000000000606f400610e94db7--


--===============6233691646478066924==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6233691646478066924==--

