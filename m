Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94138FC5913
	for <grub-devel@archiver.kernel.org>; Thu, 26 Feb 2026 09:26:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvXdJ-0000m2-0g; Thu, 26 Feb 2026 04:26:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <miklelappo@gmail.com>)
 id 1vvXdH-0000ll-DJ
 for grub-devel@gnu.org; Thu, 26 Feb 2026 04:26:07 -0500
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <miklelappo@gmail.com>)
 id 1vvXdF-0003DE-2g
 for grub-devel@gnu.org; Thu, 26 Feb 2026 04:26:07 -0500
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1277d379936so725192c88.1
 for <grub-devel@gnu.org>; Thu, 26 Feb 2026 01:26:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1772097963; cv=none;
 d=google.com; s=arc-20240605;
 b=bokF+7gfcJTvvGk4TjXsyniVbRhlznHQbSAxA1u2D+nCK+h2YmRu7CrNubMqHhcVQJ
 Mu2ptWjxPWgGIhBv0ZE+Z+3mPP8VBWjpUuE7waODQBb0w7GagnnKxDt/oiD9nao37Qcu
 lYowbfDyz8EwmuXBsEyaSPKUM8WUV6G7SW1mmf10jLD04k3HEt5kvNv7tPQU7Zq2rDBQ
 0qoRwAg0Iyi0p2dTqb/FeE2oWerQPtcTy6khURVSd4yirS3EtoDqY98oE/UUYGkV6nkg
 my0aoj3VqUE6uBWc1UV5dEapTGM2k6SkBeel9yAQdEzWn3sHFdbVhdIhWUozN9M1c0s1
 7Clw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=JNmk5ueL/PiQYmoVS1IjpYwtf+YBW9t9ylSEb1qQKuk=;
 fh=VnTuyyi/cq1oRYijgFjZlR3/ZMxpji8NBKx9M1Kvfig=;
 b=VQvUbtzBG95udjvP46sJdXMdHMJAmO1l9G59VFUFc5eVgzN2fpERcqyBPdkcDjGFhA
 QfpW3tXdCDeW+afzv8hvOtJupprB02H9TF1OZyNVDAeD+DbcVcKI8cZXEHHXzF4V5LUD
 c5dorp7DnZTSDK1B9tssr5GRW5Xyj5RIoWsYdbMqCHPl2yx3xP1JCWbiobJOpc5/IA+d
 n8bDqpigbygDo0OiSR1ZAA3RtuKnE+KXVBFTc0DLw5aA3dBdRUQ29wmF5dH45ZOmUsyB
 cQxDqFyFvzfwRDm1pfymkXJrnaTLPfitnR1ydlYkaWONkrIb5ZMdpurh/MTIcPG08q1K
 i0Eg==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772097963; x=1772702763; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=JNmk5ueL/PiQYmoVS1IjpYwtf+YBW9t9ylSEb1qQKuk=;
 b=j/17BgMY91ua4zxlId4iVQ3mllrWQ1FcRWGhojctLCv8pu+CxO+o67dcCzR4gyl0au
 IQcPZKhjHlsJljt4KlL1K+jIK4Mut/3iA9KmjIY7QwrSx2r/iwLAEs/lc65FTL1sF1RX
 36HitMiuZKgTW0gJLJNBCQsnZZDJcpUu5iCVU13GXqRGf4uKym0jNtxy1ertc6DUbmZq
 CBu2guP7dzjTN6VW7atmJGsNqkSnsYNDr5u/oDJ9qnhpZ/6NwRvbgM/MTQCkwT/lO6l3
 uvjG2ZCw287aKQ+Pm6Uj19YcSZyFLkXCtDr7SMs4eVdbJXwr3OgYOIgZrfIig/rlZtkn
 Yk7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772097963; x=1772702763;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JNmk5ueL/PiQYmoVS1IjpYwtf+YBW9t9ylSEb1qQKuk=;
 b=EUb5vIIv8039/emIlIWLU8FZEgc3HJSBQBTYPSFSS7Qgt2IaQKm0LDPm8tv8iR9grv
 T8dKoZtcO9mh99kSzfdB43s4doBrZ1mpLEeRCl4wyb3y9A4/VO5o+/43W4ulCa7jgzif
 zmByHAfFpKb/CeVUGHdg6niS+dSg++mb2c7p79AwEaLsnEXysRC+klPTz8PZKrY7VK2V
 FRqzfph8Y7xrwpBkjEdNQ7Vwv2wMk69biDVUF1Ty6bbrwJ4Iv58Gz2P6epxmtrCmZ/g8
 NvR4Yf85M/U2HJcvEskrC3EqdXfyWa7RAjLuA3DZInRlUZ8CD8TU2tFeNHqs+znQpK62
 n/DQ==
X-Gm-Message-State: AOJu0Yxye+5pPyTXzmkze/gsaACJ+qP3jcMwj+9xKSzvKh4+9W1UMWfW
 mNz73kliENUL+qls9b8E/Huy4QQfKOyFVVNpnLCZcrfioXntLHud9ARfN6SOV/eN2YlH3oNR76o
 41gZ1dq6YXXDkSMg9ahOJZtaV/VytpF4=
X-Gm-Gg: ATEYQzyWX2GSSALGrQjeJrBR8TZHthTH+Wu9DTyEsw95nQqCmUHbDWxp4D+aebj5Ov1
 R1ggAdLxzHAneOVR3g99Lfx46VW10+NEEh80B7I5sj5q+RGxt2X6RSPc/jcAXQWkAnHC9RFETj2
 LQr2AobDcVE+hrSHlQkZ98YJuktTQxafExO5v00M4PJYeHP6YjBl2D4i2v3ArPPGLA4Oru9K1V2
 4yyMHZa4IIEf3v0355XKP3+gWta2NKnBdmB7cBdpltrsx6MelpC0FT5fSEkfUlDvpB6fTUgu4gA
 J8wL
X-Received: by 2002:a05:7022:398:b0:119:e569:f609 with SMTP id
 a92af1059eb24-1278693dd30mr1337360c88.2.1772097962724; Thu, 26 Feb 2026
 01:26:02 -0800 (PST)
MIME-Version: 1.0
References: <20260225130657.397722-1-miklelappo@gmail.com>
 <CAEnBdDqaBMen8voCOcEKBiUtEV1KsKHVCiLUQ_rG6cUbaEtqcg@mail.gmail.com>
 <50417496-9e2a-431d-a9a9-f1b65b4e97d8@canonical.com>
In-Reply-To: <50417496-9e2a-431d-a9a9-f1b65b4e97d8@canonical.com>
From: Mikle Lappo <miklelappo@gmail.com>
Date: Thu, 26 Feb 2026 10:25:25 +0100
X-Gm-Features: AaiRm52OUcpeNkLdtg6h9Shf4UeqUxPhQ6tMFWDB7Kb9FmXBw_qlLXDaaCx-Lbc
Message-ID: <CAEnBdDr-vzMfwhZtfw2C8Y8q=7Ne5X39JkEev2ZEbW16cPLvGQ@mail.gmail.com>
Subject: Re: [PATCH] loader/efi/fdt: Ensure FDT blob is 8-byte aligned
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::122a;
 envelope-from=miklelappo@gmail.com; helo=mail-dl1-x122a.google.com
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
Content-Type: multipart/mixed; boundary="===============0015359737784534889=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0015359737784534889==
Content-Type: multipart/alternative; boundary="000000000000935292064bb6b5b3"

--000000000000935292064bb6b5b3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Good morning Heinrich,

thanks for pointing this out, I overlooked it.
I enabled GRUB2 logs and I also see that DTB is loaded aligned.

devicetree <target_name>.dtb
kern/disk.c:196:disk: Opening `tftp,128.0.0.1'...
disk/efi/efidisk.c:482:efidisk: opening tftp
kern/disk.c:281:disk: Opening `tftp,128.0.0.1' failed.
kern/disk.c:299:disk: Closing `tftp'.
tpm/grub_tpm.c:95:tpm: extending pcr#15 from file type 44
??mmands/efi/tpm.c:281:tpm: log_event, pcr =3D 15, size =3D 0x43b3, ?
kern/verifiers.c:88:verify: file: <target_name>.dtb type: 44
commands/efi/tpm.c:281:tpm: log_event, pcr =3D 9, size =3D 0x43b3,
<target_name>.dtb
loader/efi/linux.c:689:linux: filename <target_name>.dtb, size 17331
loader/efi/linux.c:649:loader: load_dtbloader/efi/linux.c:654:loader:
Loading
device tree to 0x6fbbd600

Still I get FDT_ERR_ALIGNMENT in fdt_check_header when booting...
Unfortunately my Grub2 comes as binary from BSP and I can't recompile nor
really debug it.

I'll update my CR if I find anything or close it if not.

Best regards,
Mikhail

On Thu, Feb 26, 2026 at 9:31=E2=80=AFAM Heinrich Schuchardt <
heinrich.schuchardt@canonical.com> wrote:

> On 2/26/26 09:14, Mikle Lappo wrote:
> > Add maintainers into CC
> >
> > On Wed, Feb 25, 2026 at 2:07=E2=80=AFPM <miklelappo@gmail.com
> > <mailto:miklelappo@gmail.com>> wrote:
> >
> >     From: Mikhail Lappo <miklelappo@gmail.com <mailto:
> miklelappo@gmail.com>>
> >
> >     libfdt requires the FDT blob to be 8-byte aligned. The alignment is
> >     validated in fdt_check_header(), and misaligned blobs may be reject=
ed
> >     or cause failures on architectures that enforce strict alignment.
> >
> >     Currently the blob is allocated with grub_malloc(), which does not
> >     guarantee 8-byte alignment. Replace it with grub_memalign(8, size)
> >     to ensure the required alignment.
> >
> >     Signed-off-by: Mikhail Lappo <miklelappo@gmail.com
> >     <mailto:miklelappo@gmail.com>>
> >     ---
> >       grub-core/loader/efi/fdt.c | 3 ++-
> >       1 file changed, 2 insertions(+), 1 deletion(-)
> >
> >     diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.=
c
> >     index e510b3491..f25d362d3 100644
> >     --- a/grub-core/loader/efi/fdt.c
> >     +++ b/grub-core/loader/efi/fdt.c
> >     @@ -38,6 +38,7 @@ static void *fdt;
> >       #define FDT_ADDR_SIZE_EXTRA ((2 * grub_fdt_prop_entry_size
> >     (sizeof(grub_uint32_t))) + \
> >                                    sizeof (FDT_ADDR_CELLS_STRING) + \
> >                                    sizeof (FDT_SIZE_CELLS_STRING))
> >     +#define FDT_BLOB_ALIGNMENT 8
> >
> >       static const struct grub_arg_option options_fdtdump[] =3D {
> >         {"prop",     'p', 0, N_("Get property."), N_("prop"),
> >     ARG_TYPE_STRING},
> >     @@ -145,7 +146,7 @@ grub_cmd_devicetree (grub_command_t cmd
> >     __attribute__ ((unused)),
> >           goto out;
> >
> >         size =3D grub_file_size (dtb);
> >     -  blob =3D grub_malloc (size);
> >     +  blob =3D grub_memalign (FDT_BLOB_ALIGNMENT, size);
> >         if (!blob)
> >           goto out;
> >
> >     --
> >     2.44.0
> >
>
> Isn't #define GRUB_MM_ALIGN_LOG2 setting a minimum alignment of 16 bytes
> on 32-bit and 32 bytes on 64-bit systems?
>
> Please, have a look at the code starting here:
>
> grub-core/kern/mm.c:478:  align =3D (align >> GRUB_MM_ALIGN_LOG2);
>
> Best regards
>
> Heinrich
>

--000000000000935292064bb6b5b3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Good morning Heinrich,<div><br></div><div>thanks for point=
ing this out, I overlooked it.</div><div>I enabled GRUB2 logs and I also se=
e that DTB is loaded aligned.</div><div><br></div><div>devicetree &lt;targe=
t_name&gt;.dtb<br>kern/disk.c:196:disk: Opening `tftp,128.0.0.1&#39;...<br>=
disk/efi/efidisk.c:482:efidisk: opening tftp<br>kern/disk.c:281:disk: Openi=
ng `tftp,128.0.0.1&#39; failed.<br>kern/disk.c:299:disk: Closing `tftp&#39;=
.<br>tpm/grub_tpm.c:95:tpm: extending pcr#15 from file type 44<br>??mmands/=
efi/tpm.c:281:tpm: log_event, pcr =3D 15, size =3D 0x43b3, ?<br>kern/verifi=
ers.c:88:verify: file: &lt;target_name&gt;.dtb type: 44<br>commands/efi/tpm=
.c:281:tpm: log_event, pcr =3D 9, size =3D 0x43b3, &lt;target_name&gt;.dtb<=
br>loader/efi/linux.c:689:linux: filename &lt;target_name&gt;.dtb, size 173=
31<br>loader/efi/linux.c:649:loader: load_dtbloader/efi/linux.c:654:loader:=
 Loading<br>device tree to 0x6fbbd600<br></div><div><br></div><div>Still I =
get FDT_ERR_ALIGNMENT in fdt_check_header when booting...</div><div>Unfortu=
nately my Grub2 comes as binary from BSP and I can&#39;t recompile nor real=
ly debug it.</div><div><br></div><div>I&#39;ll update my CR if I find anyth=
ing or close it if not.</div><div><br></div><div>Best regards,</div><div>Mi=
khail</div></div><br><div class=3D"gmail_quote gmail_quote_container"><div =
dir=3D"ltr" class=3D"gmail_attr">On Thu, Feb 26, 2026 at 9:31=E2=80=AFAM He=
inrich Schuchardt &lt;<a href=3D"mailto:heinrich.schuchardt@canonical.com">=
heinrich.schuchardt@canonical.com</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;bo=
rder-left-style:solid;border-left-color:rgb(204,204,204);padding-left:1ex">=
On 2/26/26 09:14, Mikle Lappo wrote:<br>
&gt; Add maintainers into CC<br>
&gt; <br>
&gt; On Wed, Feb 25, 2026 at 2:07=E2=80=AFPM &lt;<a href=3D"mailto:miklelap=
po@gmail.com" target=3D"_blank">miklelappo@gmail.com</a> <br>
&gt; &lt;mailto:<a href=3D"mailto:miklelappo@gmail.com" target=3D"_blank">m=
iklelappo@gmail.com</a>&gt;&gt; wrote:<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0From: Mikhail Lappo &lt;<a href=3D"mailto:miklelapp=
o@gmail.com" target=3D"_blank">miklelappo@gmail.com</a> &lt;mailto:<a href=
=3D"mailto:miklelappo@gmail.com" target=3D"_blank">miklelappo@gmail.com</a>=
&gt;&gt;<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0libfdt requires the FDT blob to be 8-byte aligned. =
The alignment is<br>
&gt;=C2=A0 =C2=A0 =C2=A0validated in fdt_check_header(), and misaligned blo=
bs may be rejected<br>
&gt;=C2=A0 =C2=A0 =C2=A0or cause failures on architectures that enforce str=
ict alignment.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Currently the blob is allocated with grub_malloc(),=
 which does not<br>
&gt;=C2=A0 =C2=A0 =C2=A0guarantee 8-byte alignment. Replace it with grub_me=
malign(8, size)<br>
&gt;=C2=A0 =C2=A0 =C2=A0to ensure the required alignment.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Signed-off-by: Mikhail Lappo &lt;<a href=3D"mailto:=
miklelappo@gmail.com" target=3D"_blank">miklelappo@gmail.com</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailto:miklelappo@gmail.com" =
target=3D"_blank">miklelappo@gmail.com</a>&gt;&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub-core/loader/efi/fdt.c | 3 ++-<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A01 file changed, 2 insertions(+), 1 deletion(=
-)<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0diff --git a/grub-core/loader/efi/fdt.c b/grub-core=
/loader/efi/fdt.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0index e510b3491..f25d362d3 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0--- a/grub-core/loader/efi/fdt.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0+++ b/grub-core/loader/efi/fdt.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -38,6 +38,7 @@ static void *fdt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0#define FDT_ADDR_SIZE_EXTRA ((2 * grub_fdt_p=
rop_entry_size<br>
&gt;=C2=A0 =C2=A0 =C2=A0(sizeof(grub_uint32_t))) + \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (FDT_ADDR_CE=
LLS_STRING) + \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (FDT_SIZE_CE=
LLS_STRING))<br>
&gt;=C2=A0 =C2=A0 =C2=A0+#define FDT_BLOB_ALIGNMENT 8<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0static const struct grub_arg_option options_=
fdtdump[] =3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{&quot;prop&quot;,=C2=A0 =C2=A0 =C2=
=A0&#39;p&#39;, 0, N_(&quot;Get property.&quot;), N_(&quot;prop&quot;),<br>
&gt;=C2=A0 =C2=A0 =C2=A0ARG_TYPE_STRING},<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -145,7 +146,7 @@ grub_cmd_devicetree (grub_comma=
nd_t cmd<br>
&gt;=C2=A0 =C2=A0 =C2=A0__attribute__ ((unused)),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto out;<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0size =3D grub_file_size (dtb);<br>
&gt;=C2=A0 =C2=A0 =C2=A0-=C2=A0 blob =3D grub_malloc (size);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 blob =3D grub_memalign (FDT_BLOB_ALIGNMENT,=
 size);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!blob)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto out;<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0-- <br>
&gt;=C2=A0 =C2=A0 =C2=A02.44.0<br>
&gt; <br>
<br>
Isn&#39;t #define GRUB_MM_ALIGN_LOG2 setting a minimum alignment of 16 byte=
s <br>
on 32-bit and 32 bytes on 64-bit systems?<br>
<br>
Please, have a look at the code starting here:<br>
<br>
grub-core/kern/mm.c:478:=C2=A0 align =3D (align &gt;&gt; GRUB_MM_ALIGN_LOG2=
);<br>
<br>
Best regards<br>
<br>
Heinrich<br>
</blockquote></div>

--000000000000935292064bb6b5b3--


--===============0015359737784534889==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0015359737784534889==--

