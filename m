Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B4B5C7115A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 14:02:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRtMh-0008BI-Rl; Wed, 18 Jun 2025 10:02:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uRtMf-0008Ay-Kn
 for grub-devel@gnu.org; Wed, 18 Jun 2025 10:02:09 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uRtMc-0003Lz-Vy
 for grub-devel@gnu.org; Wed, 18 Jun 2025 10:02:09 -0400
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-adb2e9fd208so1407057266b.3
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 07:02:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1750255324; x=1750860124; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=4jhKICaMxfm5PmFyf/sO3qsG7V5En752MxmW3vYBang=;
 b=Lo1jolln++JJbrpJXCOhCmSrMJufGTtQGxDRPi9s0RAkGhKbm0GWR4HWqXvM0vjgzt
 hoocvJxMlr8OD5eHc0S3D+QolN2kLGWG6vMsH9OhAc9+J/+SHe0IqIAx+5EIv+R8qUfs
 ubCDkphkrKKc6G3XBAI35wtE+kM9oC6ONTL85Hv5p+FN/lli/wx8t4anOWBHWrjxMl1o
 tCEH5r/Mh9O/SDN/WDrk4eDBB1LK07+VzvHkush0V5BdQlvKasVtcqXQt6XWoYOz4xpA
 1mweOil5QijChZAe2HqFqJZWhT36gVNAHHGv2QFRvNKqBYDKGiYFK0Q9GmQmvXGQkWkV
 9RAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750255324; x=1750860124;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=4jhKICaMxfm5PmFyf/sO3qsG7V5En752MxmW3vYBang=;
 b=QfV/Q0Incl+t+j16aF/xFrYaNj+jC4li8TB1ed6n6kLYfmOIsv+nL+Nwa0kqeNpbT7
 bUTcVBRiwhntyPLpBLAjS6G4gG8ohkQpuF0fIPsEAOUb5vpq+ZClP2UXyaCDh0uehOxi
 ksPUqpgv4bgjTvt0P/Gmkkul2FtgwnalNmVnkWoOkAWQlehyq4xX7C66jUttee/BmaVN
 xqc4ispgu0PP6UsCUz+rRw39djXDgIGqXu8MLr++tNv2bE0YhIg1WcQem1MHnLiQCJHH
 lFIKaxpkeTJdK4Wk3ZCdD3hbfx+38bI+KDwFSvVBIhZjv4AVii7+leINo3foimnS05ZW
 3LkQ==
X-Gm-Message-State: AOJu0YzlP3ayf+9vKjXKaVxifnbyK11ICgebRdlhgTAP/+5soZRcvtSP
 fmTJ5yDwXpd3G81Bfhl3txyfInkslVM9H9h1HvMIcUQinomQ14L9Coiq+pRx6mxeHCS74KEDvYB
 THBYxYH2IRGf3mjHEuvq73urNryele6md/EeC
X-Gm-Gg: ASbGnct1YwhSJF6Gp/JfLViYHaAANIgh1q06Sfy7+Tm+m4SOXTkdYX5y4WKUbhgwRbQ
 EzfHYnCrUMnhYRCzoyJ+QI8lpqzUKtNsVThTqnbWgM8PiRZjK7VPb8PXFO+AJ8+nb9/E/5GQ3Rp
 t3QEmepAqUxFfQc0kcUVwU8+v8Ku0LMUd6IfDhM5Sro0HeFQ==
X-Google-Smtp-Source: AGHT+IGFJWSmAnHL6FFRd/ypTmRbiFojnsowLIhxoqLbEwrPmHVslu7PNNR/zdACc8QLVtQHwntkjKWOnXzxwLJt9Ss=
X-Received: by 2002:a17:907:940f:b0:add:f39e:dc91 with SMTP id
 a640c23a62f3a-adfad5e05c8mr1674051766b.59.1750255322899; Wed, 18 Jun 2025
 07:02:02 -0700 (PDT)
MIME-Version: 1.0
References: <20250609192047.2323257-1-lsandova@redhat.com>
 <CAEaD8JNaUY88QfbQM2E8ozzn2fjpfBmDBY--tko5j6jTFia5HA@mail.gmail.com>
 <CACF7NTiOf=FSWsUykDeo=uaodVsw-GwXoS0e3zqo_HKCBMtmnw@mail.gmail.com>
In-Reply-To: <CACF7NTiOf=FSWsUykDeo=uaodVsw-GwXoS0e3zqo_HKCBMtmnw@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 18 Jun 2025 09:01:51 -0500
X-Gm-Features: Ac12FXxBbeAnYtP_JSKR2qfWFlDmgygp6qnycXx6EFgbjdD1zzjFrTkVrphV5zM
Message-ID: <CA+04=Dbumj3UNh4Ww7FKowWegcSoKQP6TspYL-nHmGsi26gsYg@mail.gmail.com>
Subject: Re: [PATCH] Create a Containerfile with required grub packages for
 development
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62e.google.com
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
Content-Type: multipart/mixed; boundary="===============3111872569994468506=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3111872569994468506==
Content-Type: multipart/alternative; boundary="000000000000c9b18a0637d91288"

--000000000000c9b18a0637d91288
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

If it=E2=80=99d help I can take a crack at making a second container file f=
or a
different distribution to cover more users- maybe Debian?

Thanks,
Andrew

On Mon, Jun 16, 2025 at 11:35=E2=80=AFAM Leo Sandoval via Grub-devel <
grub-devel@gnu.org> wrote:

>
>
> On Sat, Jun 14, 2025 at 3:38=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>> I'm unsure about favouring one distro over the other on this.
>> Another thing: it misses arm and riscv efis in its package list
>>
>
> you mean creating a distroless container?
>
> Although not explicitly indicated, this image is intended for x64 archs
> and this is why I did not include non-x64 packages but I can include them
> for completeness..
>
>>
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> Le lun. 9 juin 2025, 22:22, Leo Sandoval via Grub-devel <
>> grub-devel@gnu.org> a =C3=A9crit :
>>
>>> Containers bring the ability to have ready-to-use environments and in
>>> this case a complete Fedora container file is described containing
>>> all required packages for building and testing grub2.
>>>
>>> Once users manually build it, they can run the container jump into a
>>> setup ready for development. On the other hand, if users
>>> prefer to use bare metal instead of a containerized environment, it is
>>> still useful to have a file explicitly indicating the required packages=
.
>>> ---
>>>  container/Containerfile | 54 +++++++++++++++++++++++++++++++++++++++++
>>>  container/README        | 14 +++++++++++
>>>  2 files changed, 68 insertions(+)
>>>  create mode 100644 container/Containerfile
>>>  create mode 100644 container/README
>>>
>>> diff --git a/container/Containerfile b/container/Containerfile
>>> new file mode 100644
>>> index 0000000000..dd066a2ce1
>>> --- /dev/null
>>> +++ b/container/Containerfile
>>> @@ -0,0 +1,54 @@
>>> +FROM registry.fedoraproject.org/fedora
>>> +
>>> +# Install required packages
>>> +RUN dnf update -y && \
>>> +    dnf install -y \
>>> +        attr \
>>> +        autoconf \
>>> +        automake \
>>> +        autopoint \
>>> +        bison \
>>> +        btrfs-progs \
>>> +        cpio \
>>> +        cryptsetup \
>>> +        dosfstools \
>>> +        e2fsprogs \
>>> +        edk2-ovmf \
>>> +        edk2-ovmf-ia32 \
>>> +        erofs-utils \
>>> +        exfatprogs \
>>> +        f2fs-tools \
>>> +        flex \
>>> +        gawk \
>>> +        gettext \
>>> +        genromfs \
>>> +        git \
>>> +        hfsplus-tools \
>>> +        jfsutils \
>>> +        libtool \
>>> +        lzop \
>>> +        make \
>>> +        mtools \
>>> +        nilfs-utils \
>>> +        ntfsprogs \
>>> +        parted \
>>> +        patch \
>>> +        pkg-config \
>>> +        python3 \
>>> +        qemu-system-x86 \
>>> +        squashfs-tools \
>>> +        swtpm-tools \
>>> +        tpm2-tools \
>>> +        udftools \
>>> +        unifont \
>>> +        unifont-fonts \
>>> +        which \
>>> +        words \
>>> +        xfsprogs \
>>> +        xorriso \
>>> +        zfs-fuse
>>> +
>>> +# clone tip of grub repository
>>> +RUN git clone --depth 1 https://https.git.savannah.gnu.org/git/grub.gi=
t
>>> /grub
>>> +
>>> +WORKDIR /grub
>>> \ No newline at end of file
>>> diff --git a/container/README b/container/README
>>> new file mode 100644
>>> index 0000000000..788992abb9
>>> --- /dev/null
>>> +++ b/container/README
>>> @@ -0,0 +1,14 @@
>>> +install `podman` on your favorite distro then build it with
>>> +
>>> +$ podman build --tag grub .
>>> +
>>> +once built, you can run/launch it
>>> +
>>> +$ podman run -it grub
>>> +
>>> +and execute the standard build/test commands inside it
>>> +
>>> +# ./bootstrap
>>> +# ./configure
>>> +# ./make
>>> +# ./make check
>>> \ No newline at end of file
>>> --
>>> 2.48.1
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c9b18a0637d91288
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">If it=E2=80=99d help I can take a crack at making a secon=
d container file for a different distribution to cover more users- maybe De=
bian?</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><div =
dir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Jun 16, 2025 at 11:35=
=E2=80=AFAM Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gn=
u.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_q=
uote"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Jun 14, 2025 at 3:38=E2=
=80=AFAM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcode=
r@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div><div=
>I&#39;m unsure about favouring one distro over the other on this.=C2=A0</d=
iv><div dir=3D"auto">Another thing: it misses arm and riscv efis in its pac=
kage list</div></div></div></blockquote><div><br></div><div>you mean creati=
ng a distroless container?=C2=A0</div><div><br></div><div>Although not expl=
icitly indicated, this image is intended for x64 archs and this=C2=A0is why=
 I did not include non-x64 packages but I can include them for completeness=
..=C2=A0</div></div></div><div dir=3D"ltr"><div class=3D"gmail_quote"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div><div><b=
r></div><div>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div><br>=
<div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 9 =
juin 2025, 22:22, Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-de=
vel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Containers =
bring the ability to have ready-to-use environments and in<br>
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
r noreferrer" target=3D"_blank">registry.fedoraproject.org/fedora</a><br>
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
grub.git" rel=3D"noreferrer noreferrer" target=3D"_blank">https://https.git=
.savannah.gnu.org/git/grub.git</a> /grub<br>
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
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>
</blockquote></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--000000000000c9b18a0637d91288--


--===============3111872569994468506==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3111872569994468506==--

