Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89142EE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 21:44:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZAe-0003EA-48; Tue, 22 Aug 2023 17:44:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZAc-0003Dt-UV
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:44:14 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZAa-0002Bh-7H
 for grub-devel@gnu.org; Tue, 22 Aug 2023 17:44:14 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-3fef2f05356so21913805e9.0
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 14:44:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692740650; x=1693345450;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=88qAduBJEtn1/jT8dZsoca52rxdoDNo30NLJmrQTkog=;
 b=JCFoxaAxcE6REWbpXtE/tih6lza2P0sPZ3TC+7d5a7BIQx2DZ9NyzK6QDOer2F1vUo
 ZbwWdzpQSgJ6fb8rdLc1y6I0T7Ia2STkxb1gTRmBC8qlSauIkVig1tXOEq+5f+DhaAVb
 uu+8RxxAEp14OfKD4/uLzrbmwI5leK0Dp1H4Phok4icq42MrX5xJ3T3csenqKqZxV/J/
 PNCm/ZCMkdGS7iEUMmylvKY7g5Si/mdzXYsQfr0gTub/AH1wBXgVLiv8BDFcY6O+a0w0
 DnUsfosp9EZGiy7SU8IxA+QDoWwmOMk6wFOQhZU1aV1eLR5WtBGiR+wC3Zr5akCPJpIL
 hHoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692740650; x=1693345450;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=88qAduBJEtn1/jT8dZsoca52rxdoDNo30NLJmrQTkog=;
 b=bfytMxupmOJNkUYu23CCMzFOZdutqma6fARTeDKJIs/68KJ2/pyzaY2NP7Uy7Ezmdl
 gTZv5GzpKu2WbS3eSOKt6EqSiNoLQb6PrGn3AGFcmXkqt00wx1gDriT9JW5NuB+vxgos
 VxGo5mPogwa6JxE4g3+mLAQY3PGFXDQax/vI/JfMtQC+mzV7+XNX8At2uQzMM4lAboj3
 WDn2p9teGl9/Is/GyxyqxoslVmx1ruxR9k9HwDInOHHSU/7Od6iOxGw7aDR9mzkSJkGb
 naCQZPqIIhPuExDd7RW8bh+jD5S0Vf6iFyJlctyAtQA02dMOioZjb0CFCpeokDbuePun
 5BLQ==
X-Gm-Message-State: AOJu0YySMvYSQUXuw0YrYvyqWd3o83YB8pbNXHGzrvQzf2s/iLMKygPz
 x3n8WoAfRk16WcBqZlA76vFg3jWU5ZqVhfCA2KA9uvly570Opg==
X-Google-Smtp-Source: AGHT+IGhOJ431+VRREV8deoCPgn9lGj6AqzCyUgUCgzz5Aqh5nKYQ6xblDvGEOGQIrYjBq6OcgawzqzFTzzCjDgqrGE=
X-Received: by 2002:a7b:ce91:0:b0:3fe:2624:484e with SMTP id
 q17-20020a7bce91000000b003fe2624484emr8479374wmj.38.1692740649411; Tue, 22
 Aug 2023 14:44:09 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-3-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-3-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 22 Aug 2023 23:43:57 +0200
Message-ID: <CAEaD8JNkFnuzS9YdbcwCjd=H50qbvOXMqf7PB_2hJgD0swvLeQ@mail.gmail.com>
Subject: Re: [PATCH v5 02/16] partmap/msdos: Add grub_mbr_partition_get_uuid()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x334.google.com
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
Content-Type: multipart/mixed; boundary="===============5275660013794982988=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5275660013794982988==
Content-Type: multipart/alternative; boundary="0000000000001ae914060389e53e"

--0000000000001ae914060389e53e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Part_msdos size is critical as it's in critical supported configuration
part_msdos+biosdisk+any FS. Please put it in a non-critical module

Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> This patch adds a function to provide partition PARTUUID on MBR
> formatted disks by extracting 32-bit disk signature code from MBR
> at offset 0x01B8 and adding partition number to it, similarly to
> 'blkid' output.
>
> Signed-off-by: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
> ---
>  grub-core/partmap/msdos.c      | 32 ++++++++++++++++++++++++++++++++
>  include/grub/msdos_partition.h |  3 +++
>  2 files changed, 35 insertions(+)
>
> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> index c85bb74be..4ad9ea74f 100644
> --- a/grub-core/partmap/msdos.c
> +++ b/grub-core/partmap/msdos.c
> @@ -24,12 +24,44 @@
>  #include <grub/misc.h>
>  #include <grub/dl.h>
>  #include <grub/i18n.h>
> +#include <grub/i386/pc/boot.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
>  static struct grub_partition_map grub_msdos_partition_map;
>
>
> +char *
> +grub_mbr_partition_get_uuid (grub_device_t dev)
> +{
> +  grub_disk_t disk;
> +  grub_partition_t pt;
> +  grub_uint32_t disk_uuid;
> +  char *part_uuid =3D NULL;
> +
> +  if (dev && dev->disk && dev->disk->partition &&
> dev->disk->partition->partmap)
> +    {
> +      pt =3D dev->disk->partition;
> +      if (grub_strcmp (pt->partmap->name, "msdos") =3D=3D 0)
> +       {
> +         disk =3D grub_disk_open (dev->disk->name);
> +         if (disk && grub_disk_read (disk, 0,
> +                                     GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
> +                                     sizeof (disk_uuid), &disk_uuid) =3D=
=3D 0)
> +           part_uuid =3D grub_xasprintf ("%08x-%02x",
> +                                       grub_le_to_cpu32 (disk_uuid),
> +                                       pt->number + 1);
> +         if (!part_uuid)
> +           grub_error_push ();
> +         grub_disk_close (disk);
> +         if (!part_uuid)
> +           grub_error_pop ();
> +       }
> +    }
> +
> +  return part_uuid;
> +}
> +
>  #ifdef GRUB_UTIL
>  #include <grub/emu/misc.h>
>
> diff --git a/include/grub/msdos_partition.h
> b/include/grub/msdos_partition.h
> index fdc2904d3..ff7600915 100644
> --- a/include/grub/msdos_partition.h
> +++ b/include/grub/msdos_partition.h
> @@ -124,4 +124,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>                               grub_partition_iterate_hook_t hook,
>                               void *hook_data);
>
> +char *
> +grub_mbr_partition_get_uuid (grub_device_t dev);
> +
>  #endif /* ! GRUB_PC_PARTITION_HEADER */
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001ae914060389e53e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Part_msdos size is critical as it&#39;s in critical suppo=
rted configuration part_msdos+biosdisk+any FS. Please put it in a non-criti=
cal module</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gm=
ail_attr">Le mar. 22 ao=C3=BBt 2023, 23:41, Vitaly Kuzmichev &lt;<a href=3D=
"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This patch adds a=
 function to provide partition PARTUUID on MBR<br>
formatted disks by extracting 32-bit disk signature code from MBR<br>
at offset 0x01B8 and adding partition number to it, similarly to<br>
&#39;blkid&#39; output.<br>
<br>
Signed-off-by: Vitaly Kuzmichev &lt;<a href=3D"mailto:vitaly.kuzmichev@rtso=
ft.de" target=3D"_blank" rel=3D"noreferrer">vitaly.kuzmichev@rtsoft.de</a>&=
gt;<br>
---<br>
=C2=A0grub-core/partmap/msdos.c=C2=A0 =C2=A0 =C2=A0 | 32 ++++++++++++++++++=
++++++++++++++<br>
=C2=A0include/grub/msdos_partition.h |=C2=A0 3 +++<br>
=C2=A02 files changed, 35 insertions(+)<br>
<br>
diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c<br>
index c85bb74be..4ad9ea74f 100644<br>
--- a/grub-core/partmap/msdos.c<br>
+++ b/grub-core/partmap/msdos.c<br>
@@ -24,12 +24,44 @@<br>
=C2=A0#include &lt;grub/misc.h&gt;<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/i386/pc/boot.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
=C2=A0static struct grub_partition_map grub_msdos_partition_map;<br>
<br>
<br>
+char *<br>
+grub_mbr_partition_get_uuid (grub_device_t dev)<br>
+{<br>
+=C2=A0 grub_disk_t disk;<br>
+=C2=A0 grub_partition_t pt;<br>
+=C2=A0 grub_uint32_t disk_uuid;<br>
+=C2=A0 char *part_uuid =3D NULL;<br>
+<br>
+=C2=A0 if (dev &amp;&amp; dev-&gt;disk &amp;&amp; dev-&gt;disk-&gt;partiti=
on &amp;&amp; dev-&gt;disk-&gt;partition-&gt;partmap)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 pt =3D dev-&gt;disk-&gt;partition;<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_strcmp (pt-&gt;partmap-&gt;name, &quot;msdos=
&quot;) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0disk =3D grub_disk_open (dev-&gt;disk-&g=
t;name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (disk &amp;&amp; grub_disk_read (disk=
, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_BOOT_MACHIN=
E_WINDOWS_NT_MAGIC,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof (disk_uui=
d), &amp;disk_uuid) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0part_uuid =3D grub_xasprintf (&qu=
ot;%08x-%02x&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_le_t=
o_cpu32 (disk_uuid),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pt-&gt;nu=
mber + 1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!part_uuid)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error_push ();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_close (disk);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!part_uuid)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error_pop ();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return part_uuid;<br>
+}<br>
+<br>
=C2=A0#ifdef GRUB_UTIL<br>
=C2=A0#include &lt;grub/emu/misc.h&gt;<br>
<br>
diff --git a/include/grub/msdos_partition.h b/include/grub/msdos_partition.=
h<br>
index fdc2904d3..ff7600915 100644<br>
--- a/include/grub/msdos_partition.h<br>
+++ b/include/grub/msdos_partition.h<br>
@@ -124,4 +124,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_partition_iterate_hook_t hook,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 void *hook_data);<br>
<br>
+char *<br>
+grub_mbr_partition_get_uuid (grub_device_t dev);<br>
+<br>
=C2=A0#endif /* ! GRUB_PC_PARTITION_HEADER */<br>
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
</blockquote></div>

--0000000000001ae914060389e53e--


--===============5275660013794982988==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5275660013794982988==--

