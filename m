Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B128E94114
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 20:54:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qorqA-0005hS-FU; Fri, 06 Oct 2023 16:54:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qorq2-0005gi-1U
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:54:22 -0400
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qorpz-0005Od-WF
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:54:21 -0400
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-1bdf4752c3cso19009705ad.2
 for <grub-devel@gnu.org>; Fri, 06 Oct 2023 13:54:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696625658; x=1697230458; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=xsH0O2LNFAEIG5Zvb100337RMJKg9yo7dcVk9tdlpiU=;
 b=axNDs5Gz++RMB3GGDVrDQO4MJHGYwQW+oNf6l5ADBpQPmaq14uJNeU79LIhdv9hQz1
 S3DvFj1YqsOX4dLPOi8o/Ywo7Fvs73PJ0eGjbJvwDkqdDaRkmJpZblCluNXzGbyaqbgN
 odKNA3gZ3VP0ywwJCV/IF+5HBXUtldX6ukf9xYVS3dgPHTIV8/6iujxKpExCBHvjkZAQ
 lOI0I+ABydkAfYNG4hcfSiHA/sYVvzW5LM9qAmaO9FgS7Jyi8TRKcYYznS3IwK2jEUhR
 umoFJbeYlySQWrjF9ONrSiZH2I2OO55r5/n9n35cFmG9aNJYPC3/GGWSG3kn75oC/kWg
 fOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696625658; x=1697230458;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xsH0O2LNFAEIG5Zvb100337RMJKg9yo7dcVk9tdlpiU=;
 b=LImwW5bPVKO2SsVViTdQ8LkZtAsV1auK00tiiFhxZVJ04ENzV4bS6qFBMAzYv5V3oH
 KIN9Ofs6qEVd338AREJ6SX6/S5fP2V4i4wnYNcWo1PNR4v0Hu0HXn+swZPFpBI/2e5uj
 iO1Vj3QpdITK7rivst6/CjP4lH1h5aOIcs0Fa9uBp0YJixZKtrW5JTsW0m8uzvLAqRi8
 EZm2KGjOj+OotrBPsgzOEveFtRXRp6iDXU4/Sr440WVeksouXSJz0YfGFjInD5/3Q+/C
 R4rj/hlkc7xezGsmiwQTrTn5H370AvNZjrzx/dYjP43CASG0KrsFcNKc1VP8ZTL3jT8i
 PsRw==
X-Gm-Message-State: AOJu0YxwTonqURf89w8aZlo2oZgiAmVLdp72Y0hwL0KOnbB7m+yyNy7b
 VVIYkzT1Cy6VJrZhoh8qIMWDll1fDE+McOTrLO22A+PqmggHag==
X-Google-Smtp-Source: AGHT+IG4YFzkNEhrGAlMAeh+b32F3H6ZXewNcUFKoNeBY0JjMMsPV1pUra55eNv/9/vwLUG7oAoAg19JBSlqnwA9Pbg=
X-Received: by 2002:a17:90b:1b50:b0:274:8041:94c with SMTP id
 nv16-20020a17090b1b5000b002748041094cmr8897713pjb.13.1696625657585; Fri, 06
 Oct 2023 13:54:17 -0700 (PDT)
MIME-Version: 1.0
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231006171142.14846-3-iam@valdikss.org.ru>
In-Reply-To: <20231006171142.14846-3-iam@valdikss.org.ru>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 6 Oct 2023 22:54:06 +0200
Message-ID: <CAEaD8JNos1qJYkz5K_bDO+OPbfeLpfj==0e=fe3Xo4d8G=+AUw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] disk: increase sector size up to 127 for LBA reads
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=phcoder@gmail.com; helo=mail-pl1-x62b.google.com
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
Content-Type: multipart/mixed; boundary="===============7172292210933475145=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7172292210933475145==
Content-Type: multipart/alternative; boundary="000000000000a32631060712715f"

--000000000000a32631060712715f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 6 oct. 2023, 19:13, ValdikSS via Grub-devel <grub-devel@gnu.org> a
=C3=A9crit :

> Increase the value from 63 to speed up reading process.
>
> This commit increases two limits: the low-level int 13h reading code
> and a high-level reading code with disk cache.
>

These are 2 independent changes and need to be discussed separately.
E.g. it has an unintentional effect of doubling the cache size. I wonder if
this alone might explain your speed-up. Yet this might be bad for low RAM
scenarios including the cases like sparc64 where only few MiBs of RAM are
available to us independently of total RAM size

> The disk cache imposes an overall limitation of a higher-layer reading
> code. The original comment regarding 16K is incorrect, it was
> 512<<6 =3D 32768, and now it is 512<<7 =3D 65536.
>
> According to Wikipedia and OSDev, the upper safe value for LBA
> read using IBM/MS INT13 Extensions is 127 sectors due to the
> limitations of some BIOSes.
> GRUB already enforced the limit, but it was no-op due to other
> constraints. This value is also used in syslinux.
>
> As we're now reading up to 127 sectors of 512 bytes, we need to be able
> to store in the cache up to 65024 bytes. Without this change, GRUB
> wouldn't try to read more than 64 sectors at once
> (even if the lower reading layer allows it).
>
> See:
> https://en.wikipedia.org/wiki/INT_13H#INT_13h_AH=3D42h:_Extended_Read_Sec=
tors_From_Drive
> See:
> https://wiki.osdev.org/Disk_access_using_the_BIOS_(INT_13h)#LBA_in_Extend=
ed_Mode
> See:
> https://github.com/rhboot/grub2/blob/10f8ffc133553209ec1ddaadc6f4a8a25d3d=
ea4e/grub-core/disk/i386/pc/biosdisk.c#L434
> See:
> https://github.com/geneC/syslinux/blob/5e426532210bb830d2d7426eb8d8c154d9=
dfcba6/core/fs/diskio_bios.c#L349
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

--000000000000a32631060712715f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 6 oct. 2023, 19:13, ValdikSS via Grub-devel &l=
t;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Increase the value from=
 63 to speed up reading process.<br>
<br>
This commit increases two limits: the low-level int 13h reading code<br>
and a high-level reading code with disk cache.<br></blockquote></div></div>=
<div dir=3D"auto"><br></div><div dir=3D"auto">These are 2 independent chang=
es and need to be discussed separately.</div><div dir=3D"auto">E.g. it has =
an unintentional effect of doubling the cache size. I wonder if this alone =
might explain your speed-up. Yet this might be bad for low RAM scenarios in=
cluding the cases like sparc64 where only few MiBs of RAM are available to =
us independently of total RAM size</div><div dir=3D"auto"><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">
The disk cache imposes an overall limitation of a higher-layer reading<br>
code. The original comment regarding 16K is incorrect, it was<br>
512&lt;&lt;6 =3D 32768, and now it is 512&lt;&lt;7 =3D 65536.<br>
<br>
According to Wikipedia and OSDev, the upper safe value for LBA<br>
read using IBM/MS INT13 Extensions is 127 sectors due to the<br>
limitations of some BIOSes.<br>
GRUB already enforced the limit, but it was no-op due to other<br>
constraints. This value is also used in syslinux.<br>
<br>
As we&#39;re now reading up to 127 sectors of 512 bytes, we need to be able=
<br>
to store in the cache up to 65024 bytes. Without this change, GRUB<br>
wouldn&#39;t try to read more than 64 sectors at once<br>
(even if the lower reading layer allows it).<br>
<br>
See: <a href=3D"https://en.wikipedia.org/wiki/INT_13H#INT_13h_AH=3D42h:_Ext=
ended_Read_Sectors_From_Drive" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">https://en.wikipedia.org/wiki/INT_13H#INT_13h_AH=3D42h:_Extended_Read_S=
ectors_From_Drive</a><br>
See: <a href=3D"https://wiki.osdev.org/Disk_access_using_the_BIOS_(INT_13h)=
#LBA_in_Extended_Mode" rel=3D"noreferrer noreferrer" target=3D"_blank">http=
s://wiki.osdev.org/Disk_access_using_the_BIOS_(INT_13h)#LBA_in_Extended_Mod=
e</a><br>
See: <a href=3D"https://github.com/rhboot/grub2/blob/10f8ffc133553209ec1dda=
adc6f4a8a25d3dea4e/grub-core/disk/i386/pc/biosdisk.c#L434" rel=3D"noreferre=
r noreferrer" target=3D"_blank">https://github.com/rhboot/grub2/blob/10f8ff=
c133553209ec1ddaadc6f4a8a25d3dea4e/grub-core/disk/i386/pc/biosdisk.c#L434</=
a><br>
See: <a href=3D"https://github.com/geneC/syslinux/blob/5e426532210bb830d2d7=
426eb8d8c154d9dfcba6/core/fs/diskio_bios.c#L349" rel=3D"noreferrer noreferr=
er" target=3D"_blank">https://github.com/geneC/syslinux/blob/5e426532210bb8=
30d2d7426eb8d8c154d9dfcba6/core/fs/diskio_bios.c#L349</a><br>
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
</blockquote></div></div></div>

--000000000000a32631060712715f--


--===============7172292210933475145==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7172292210933475145==--

