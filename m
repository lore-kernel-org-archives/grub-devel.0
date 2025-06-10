Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2AE07C5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 02:44:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOoxX-0008Rb-FV; Mon, 09 Jun 2025 22:43:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uOoxV-0008RB-8k
 for grub-devel@gnu.org; Mon, 09 Jun 2025 22:43:29 -0400
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uOoxT-0000Ci-57
 for grub-devel@gnu.org; Mon, 09 Jun 2025 22:43:29 -0400
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-adb2bb25105so788868466b.0
 for <grub-devel@gnu.org>; Mon, 09 Jun 2025 19:43:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749523405; x=1750128205; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=u8/58Er8Hoy4gznvjbb8DQQIKA/DXvMc9fDxz94ZUm0=;
 b=dMXtd9QoaJ+DYGM8z3idGWiXJ8X4PJx4eMOYAlXjZPdEF4p1VL7YuQnXYNRFBtZCqh
 1DJV3o8KtfT7I8M9zXYq7uxdXFvylIFBpgBCyOgTcm38SBZ4pSvWhWluf/AlZP9njGNZ
 7Lq/ALcaWKvg1NY7XFAeP1yTevy/0URnqGGYGKlJChOZhM0APpqaass989ulLZSc02Tj
 LImtsiazhsqx2wTd2OoRTGDVwwPutiCMMocMuO8PcuHRYsclUO8H8vf1EkdAk6Tw3VlB
 V50Mybgz8HgYfMuwIxrir/WBFovHYD79bQOIZFwbna/mxY48FiUR9EZ7f8rOk49YQc6d
 sxGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749523405; x=1750128205;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=u8/58Er8Hoy4gznvjbb8DQQIKA/DXvMc9fDxz94ZUm0=;
 b=ejbdpqAZLzLaHSpthO6ebhQTMEfXi/nca3UxY8rtHJXa9/Cn6r8gOXU3AvIjQL7ayJ
 btlm7mR0qkCym6JR7eES55SbiOJ8zzmt7eJ55qGGdiH6SkCgidTNd6rqx2V6hU4uqQus
 zCP/zYF345sWO0boAAjbA9550/zp7jxwVqy8qabbuA8kbavW6Z4B7Q9X5wVaTdcWWU/a
 3rOzaAxikbcvyD0lSbMsAmiBiCektnDitD/aAi01fFheeQNMzfw1DCmWOrFiTbUUAclW
 k4Vt3FcEMikVBX7psJhSeLK09Ahqbx8zaMHQQQPKN2ySy1JFZbvNMQE0siVvsc/5KH73
 1vYg==
X-Gm-Message-State: AOJu0YxxPnNi2pHCD7buPY95mwMUZ4Zb8ilL0dVq/W7kF0TzrKT81P97
 yqovEkS01Ivz/fV6Es1RVVl54WIrTtH/WAOkpD5nF3yZIYsSDGyYxtjEyqZj58ZcwyGms/BZHhX
 wyoKxlpMmX/qu5d7rarmPkFfwIiERcJ6HKfTF
X-Gm-Gg: ASbGnctfn9kLdPnq7rhWR8CD4RtmRohhkBxnQ8+x2nLhcp7BkR3pxXWYJB5679OK3Mw
 xhlvv613JYtY49heKynhMMPi5w9NvxgmroeVRH82OmwgBCa/lUy1rx/IFzcypNbN3JiP9m5s91l
 nRDIVOc2DhfkDTM5QGWbI0mVP2txj7WVgvAr6ePcM39FGd/A==
X-Google-Smtp-Source: AGHT+IEteltqLT/s/5kRRJGZh1pK4Z+Hdfdge32/hqpzQNpShmYlNOFJe5pBpRWz2WizeVQhKNYUI34PiFAfbeH7ABE=
X-Received: by 2002:a17:907:7b96:b0:ad8:8efe:3205 with SMTP id
 a640c23a62f3a-ade1abc5a39mr1374043066b.55.1749523404435; Mon, 09 Jun 2025
 19:43:24 -0700 (PDT)
MIME-Version: 1.0
References: <20250609192047.2323257-1-lsandova@redhat.com>
In-Reply-To: <20250609192047.2323257-1-lsandova@redhat.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 9 Jun 2025 21:43:13 -0500
X-Gm-Features: AX0GCFt81IDBDrCfMIS7L1-8ubaxLZCVTCp2h04zQXLtW76Q_fbPk62PAk_g99w
Message-ID: <CA+04=Da8+r5jfWE8S3uu1s+zUnUzfYyjVLNpTouiUigjs5ijtg@mail.gmail.com>
Subject: Re: [PATCH] Create a Containerfile with required grub packages for
 development
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x630.google.com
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
Content-Type: multipart/mixed; boundary="===============0315696660387080051=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0315696660387080051==
Content-Type: multipart/alternative; boundary="0000000000000c36d006372ea909"

--0000000000000c36d006372ea909
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Containers bring the ability to have ready-to-use environments and in
> this case a complete Fedora container file is described containing
> all required packages for building and testing grub2.


> Once users manually build it, they can run the container jump into a
> setup ready for development. On the other hand, if users
> prefer to use bare metal instead of a containerized environment, it is
> still useful to have a file explicitly indicating the required packages.


This is a good idea, seems helpful to people who distribute / package GRUB
or want to help contribute.

I tested it out quickly and it worked for me.

Reviewed-by: Andrew Hamilton <adhamilt@gmail.com>

Thanks,
Andrew


On Mon, Jun 9, 2025 at 2:22=E2=80=AFPM Leo Sandoval via Grub-devel <
grub-devel@gnu.org> wrote:

> Containers bring the ability to have ready-to-use environments and in
> this case a complete Fedora container file is described containing
> all required packages for building and testing grub2.
>
> Once users manually build it, they can run the container jump into a
> setup ready for development. On the other hand, if users
> prefer to use bare metal instead of a containerized environment, it is
> still useful to have a file explicitly indicating the required packages.
> ---
>  container/Containerfile | 54 +++++++++++++++++++++++++++++++++++++++++
>  container/README        | 14 +++++++++++
>  2 files changed, 68 insertions(+)
>  create mode 100644 container/Containerfile
>  create mode 100644 container/README
>
> diff --git a/container/Containerfile b/container/Containerfile
> new file mode 100644
> index 0000000000..dd066a2ce1
> --- /dev/null
> +++ b/container/Containerfile
> @@ -0,0 +1,54 @@
> +FROM registry.fedoraproject.org/fedora
> +
> +# Install required packages
> +RUN dnf update -y && \
> +    dnf install -y \
> +        attr \
> +        autoconf \
> +        automake \
> +        autopoint \
> +        bison \
> +        btrfs-progs \
> +        cpio \
> +        cryptsetup \
> +        dosfstools \
> +        e2fsprogs \
> +        edk2-ovmf \
> +        edk2-ovmf-ia32 \
> +        erofs-utils \
> +        exfatprogs \
> +        f2fs-tools \
> +        flex \
> +        gawk \
> +        gettext \
> +        genromfs \
> +        git \
> +        hfsplus-tools \
> +        jfsutils \
> +        libtool \
> +        lzop \
> +        make \
> +        mtools \
> +        nilfs-utils \
> +        ntfsprogs \
> +        parted \
> +        patch \
> +        pkg-config \
> +        python3 \
> +        qemu-system-x86 \
> +        squashfs-tools \
> +        swtpm-tools \
> +        tpm2-tools \
> +        udftools \
> +        unifont \
> +        unifont-fonts \
> +        which \
> +        words \
> +        xfsprogs \
> +        xorriso \
> +        zfs-fuse
> +
> +# clone tip of grub repository
> +RUN git clone --depth 1 https://https.git.savannah.gnu.org/git/grub.git
> /grub
> +
> +WORKDIR /grub
> \ No newline at end of file
> diff --git a/container/README b/container/README
> new file mode 100644
> index 0000000000..788992abb9
> --- /dev/null
> +++ b/container/README
> @@ -0,0 +1,14 @@
> +install `podman` on your favorite distro then build it with
> +
> +$ podman build --tag grub .
> +
> +once built, you can run/launch it
> +
> +$ podman run -it grub
> +
> +and execute the standard build/test commands inside it
> +
> +# ./bootstrap
> +# ./configure
> +# ./make
> +# ./make check
> \ No newline at end of file
> --
> 2.48.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000c36d006372ea909
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Cont=
ainers bring the ability to have ready-to-use environments and in<br>this c=
ase a complete Fedora container file is described containing<br>all require=
d packages for building and testing grub2.</blockquote><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex"><br></blockquote><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,2=
04);padding-left:1ex">Once users manually build it, they can run the contai=
ner jump into a<br>setup ready for development. On the other hand, if users=
<br>prefer to use bare metal instead of a containerized environment, it is<=
br>still useful to have a file explicitly indicating the required packages.=
</blockquote><br>This is a good idea, seems helpful to people who distribut=
e / package GRUB or want to help contribute.<br><br>I tested it out quickly=
 and it worked for me.<br><br>Reviewed-by: Andrew Hamilton &lt;<a href=3D"m=
ailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt;<br><br>Thanks,<br>Andr=
ew</div><br><br><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Mon, Jun 9, 2025 at 2:22=E2=80=AFPM Leo Sa=
ndoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@=
gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">Containers bring the ability to have ready-to-use environments and i=
n<br>
this case a complete Fedora container file is described containing<br>
all required packages for building and testing grub2.<br>
<br>
Once users manually build it, they can run the container jump into a<br>
setup ready for development. On the other hand, if users<br>
prefer to use bare metal instead of a containerized environment, it is<br>
still useful to have a file explicitly indicating the required packages.<br=
>
---<br>
=C2=A0container/Containerfile | 54 ++++++++++++++++++++++++++++++++++++++++=
+<br>
=C2=A0container/README=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 14 +++++++++++<br>
=C2=A02 files changed, 68 insertions(+)<br>
=C2=A0create mode 100644 container/Containerfile<br>
=C2=A0create mode 100644 container/README<br>
<br>
diff --git a/container/Containerfile b/container/Containerfile<br>
new file mode 100644<br>
index 0000000000..dd066a2ce1<br>
--- /dev/null<br>
+++ b/container/Containerfile<br>
@@ -0,0 +1,54 @@<br>
+FROM <a href=3D"http://registry.fedoraproject.org/fedora" rel=3D"noreferre=
r" target=3D"_blank">registry.fedoraproject.org/fedora</a><br>
+<br>
+# Install required packages<br>
+RUN dnf update -y &amp;&amp; \<br>
+=C2=A0 =C2=A0 dnf install -y \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 attr \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 autoconf \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 automake \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 autopoint \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 bison \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 btrfs-progs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 cpio \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 cryptsetup \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 dosfstools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 e2fsprogs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 edk2-ovmf \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 edk2-ovmf-ia32 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 erofs-utils \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 exfatprogs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 f2fs-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 flex \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gawk \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gettext \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 genromfs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 git \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 hfsplus-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 jfsutils \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 libtool \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 lzop \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 make \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 mtools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 nilfs-utils \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ntfsprogs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 parted \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 patch \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkg-config \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-x86 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 squashfs-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 swtpm-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 tpm2-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 udftools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont-fonts \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 which \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 words \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 xfsprogs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 xorriso \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 zfs-fuse<br>
+<br>
+# clone tip of grub repository<br>
+RUN git clone --depth 1 <a href=3D"https://https.git.savannah.gnu.org/git/=
grub.git" rel=3D"noreferrer" target=3D"_blank">https://https.git.savannah.g=
nu.org/git/grub.git</a> /grub<br>
+<br>
+WORKDIR /grub<br>
\ No newline at end of file<br>
diff --git a/container/README b/container/README<br>
new file mode 100644<br>
index 0000000000..788992abb9<br>
--- /dev/null<br>
+++ b/container/README<br>
@@ -0,0 +1,14 @@<br>
+install `podman` on your favorite distro then build it with<br>
+<br>
+$ podman build --tag grub .<br>
+<br>
+once built, you can run/launch it<br>
+<br>
+$ podman run -it grub<br>
+<br>
+and execute the standard build/test commands inside it<br>
+<br>
+# ./bootstrap<br>
+# ./configure<br>
+# ./make<br>
+# ./make check<br>
\ No newline at end of file<br>
-- <br>
2.48.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--0000000000000c36d006372ea909--


--===============0315696660387080051==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0315696660387080051==--

