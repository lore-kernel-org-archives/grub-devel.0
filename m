Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4EBA8C71159
	for <grub-devel@archiver.kernel.org>; Mon, 16 Jun 2025 16:35:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRCnJ-0007hj-0H; Mon, 16 Jun 2025 12:34:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uRCnH-0007hJ-49
 for grub-devel@gnu.org; Mon, 16 Jun 2025 12:34:47 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uRCnB-0003A0-OD
 for grub-devel@gnu.org; Mon, 16 Jun 2025 12:34:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1750091677;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=w3BDpQKLnjR1KyQ7mcxxwZOa6Io+wWRpLerk+RJRcUQ=;
 b=GcbyD67ncPlBf0GCKwrPFBcmHIls5C+6DUnTnGGOgKuKKYJB6fPAkekaYeedW84AgwEfj2
 poMjakQIsy+IWlJ8OQLPDekalu5gDHlL1zeBxkOm93tVcuH2zW5JVo4u57daEz6IAIcBdl
 9kGVrjvAC1Ww+Po6+9vZj1WdRip8mQg=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-67-ZvuxQBu5NHW7MBo65uViWA-1; Mon, 16 Jun 2025 12:34:36 -0400
X-MC-Unique: ZvuxQBu5NHW7MBo65uViWA-1
X-Mimecast-MFC-AGG-ID: ZvuxQBu5NHW7MBo65uViWA_1750091676
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-6fac216872cso95625206d6.2
 for <grub-devel@gnu.org>; Mon, 16 Jun 2025 09:34:36 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750091676; x=1750696476;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=w3BDpQKLnjR1KyQ7mcxxwZOa6Io+wWRpLerk+RJRcUQ=;
 b=wcHWctMgHPp6Bx/e8x6C70O79ax7zR7vFMVu4Ju2Wib5rauLNvZ/dQ8exOvknY5VAl
 TECKlRiQPPzaEUCLNbztueDgbzQfRgyaYxGxwZxEzhJzqOZ2nBEW+R7+H2BwVOFMIbyJ
 jYUCsJx0k6Q9wOtKtfBlNMSjOFxcph4y9cEz/9PVPtM0yhdmpPAgcTyYuyDR2sAVyKJE
 bv36FkxEvj8ReMhFcmPJ1asWDGAgs+s5yDsAby+48pfVTpF0dN6BJ7PnvsW+/LshuUTK
 Fgm+X4EVr8Gq6XgOrixBJ8RMg3faXJi9vB20IPhfEtdNeHsnUs1cNmSMe6IctbT571di
 D5mA==
X-Gm-Message-State: AOJu0Yy9ARyez+e1P6RzI93woFupTg8DmnNMpL4p22ldy/FV9GgkO4Tz
 sSTNlR3M3kSCVlezxty3TYjE1pHiSMPgknizilN5/7K8l8dBM9zoiNpzCV8tUL92ZudRY+Oqb8w
 gtxufDGYyxeBjbunDoBW9hI/jsZVUJKgNJqQJLIRkuwAPoeH2M06jo3b5a99tpAXmKhWnY3YN9G
 SAg0M+iGWabq9eoDGfO7x46PRthfc4cEEufjI=
X-Gm-Gg: ASbGncsTF05T8Sb6y/yTf+08z59CH6791j0rkHsl0AiZitmS51TyfjCdReeKRQmm85d
 74g7sCU7E7aiF09FR8cpHt9sJDTSOSKu5sG5TwDZVEnzdarMkZUsqqZqx343ZLi6jFEqLGY+KQu
 Y0+WXaVG9F7F1iKXFSgxvJq4JxG8E7gsBj9BY=
X-Received: by 2002:a05:6214:2427:b0:6fb:51c:395 with SMTP id
 6a1803df08f44-6fb47802907mr131856626d6.41.1750091675472; 
 Mon, 16 Jun 2025 09:34:35 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEKYNfNvSpZcg56uFjGB1XwkA5Ht6wkLJV7BSzmpiQfKdWKkp6joVwMyWhE8NJXPnF+CVvm6WvpCeV5lGHhprc=
X-Received: by 2002:a05:6214:2427:b0:6fb:51c:395 with SMTP id
 6a1803df08f44-6fb47802907mr131856406d6.41.1750091675138; Mon, 16 Jun 2025
 09:34:35 -0700 (PDT)
MIME-Version: 1.0
References: <20250609192047.2323257-1-lsandova@redhat.com>
 <CAEaD8JNaUY88QfbQM2E8ozzn2fjpfBmDBY--tko5j6jTFia5HA@mail.gmail.com>
In-Reply-To: <CAEaD8JNaUY88QfbQM2E8ozzn2fjpfBmDBY--tko5j6jTFia5HA@mail.gmail.com>
Date: Mon, 16 Jun 2025 10:34:24 -0600
X-Gm-Features: AX0GCFuMmrCImVJNqWhhEMFrxafwwDAlQ9QtK1I10vJxuigqKfuiSO8yPc9mAkQ
Message-ID: <CACF7NTiOf=FSWsUykDeo=uaodVsw-GwXoS0e3zqo_HKCBMtmnw@mail.gmail.com>
Subject: Re: [PATCH] Create a Containerfile with required grub packages for
 development
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5bJWJwgFhCNruHxR6DmuNr8C5Nmx3eoGP6foI2vbno8_1750091676
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -39
X-Spam_score: -4.0
X-Spam_bar: ----
X-Spam_report: (-4.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.892,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5196086514529253365=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5196086514529253365==
Content-Type: multipart/alternative; boundary="0000000000009f14370637b2f84a"

--0000000000009f14370637b2f84a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jun 14, 2025 at 3:38=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> I'm unsure about favouring one distro over the other on this.
> Another thing: it misses arm and riscv efis in its package list
>

you mean creating a distroless container?

Although not explicitly indicated, this image is intended for x64 archs and
this is why I did not include non-x64 packages but I can include them for
completeness..

>
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Le lun. 9 juin 2025, 22:22, Leo Sandoval via Grub-devel <
> grub-devel@gnu.org> a =C3=A9crit :
>
>> Containers bring the ability to have ready-to-use environments and in
>> this case a complete Fedora container file is described containing
>> all required packages for building and testing grub2.
>>
>> Once users manually build it, they can run the container jump into a
>> setup ready for development. On the other hand, if users
>> prefer to use bare metal instead of a containerized environment, it is
>> still useful to have a file explicitly indicating the required packages.
>> ---
>>  container/Containerfile | 54 +++++++++++++++++++++++++++++++++++++++++
>>  container/README        | 14 +++++++++++
>>  2 files changed, 68 insertions(+)
>>  create mode 100644 container/Containerfile
>>  create mode 100644 container/README
>>
>> diff --git a/container/Containerfile b/container/Containerfile
>> new file mode 100644
>> index 0000000000..dd066a2ce1
>> --- /dev/null
>> +++ b/container/Containerfile
>> @@ -0,0 +1,54 @@
>> +FROM registry.fedoraproject.org/fedora
>> +
>> +# Install required packages
>> +RUN dnf update -y && \
>> +    dnf install -y \
>> +        attr \
>> +        autoconf \
>> +        automake \
>> +        autopoint \
>> +        bison \
>> +        btrfs-progs \
>> +        cpio \
>> +        cryptsetup \
>> +        dosfstools \
>> +        e2fsprogs \
>> +        edk2-ovmf \
>> +        edk2-ovmf-ia32 \
>> +        erofs-utils \
>> +        exfatprogs \
>> +        f2fs-tools \
>> +        flex \
>> +        gawk \
>> +        gettext \
>> +        genromfs \
>> +        git \
>> +        hfsplus-tools \
>> +        jfsutils \
>> +        libtool \
>> +        lzop \
>> +        make \
>> +        mtools \
>> +        nilfs-utils \
>> +        ntfsprogs \
>> +        parted \
>> +        patch \
>> +        pkg-config \
>> +        python3 \
>> +        qemu-system-x86 \
>> +        squashfs-tools \
>> +        swtpm-tools \
>> +        tpm2-tools \
>> +        udftools \
>> +        unifont \
>> +        unifont-fonts \
>> +        which \
>> +        words \
>> +        xfsprogs \
>> +        xorriso \
>> +        zfs-fuse
>> +
>> +# clone tip of grub repository
>> +RUN git clone --depth 1 https://https.git.savannah.gnu.org/git/grub.git
>> /grub
>> +
>> +WORKDIR /grub
>> \ No newline at end of file
>> diff --git a/container/README b/container/README
>> new file mode 100644
>> index 0000000000..788992abb9
>> --- /dev/null
>> +++ b/container/README
>> @@ -0,0 +1,14 @@
>> +install `podman` on your favorite distro then build it with
>> +
>> +$ podman build --tag grub .
>> +
>> +once built, you can run/launch it
>> +
>> +$ podman run -it grub
>> +
>> +and execute the standard build/test commands inside it
>> +
>> +# ./bootstrap
>> +# ./configure
>> +# ./make
>> +# ./make check
>> \ No newline at end of file
>> --
>> 2.48.1
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--0000000000009f14370637b2f84a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Jun 14,=
 2025 at 3:38=E2=80=AFAM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=
=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div><div>=
I&#39;m unsure about favouring one distro over the other on this.=C2=A0</di=
v><div dir=3D"auto">Another thing: it misses arm and riscv efis in its pack=
age list</div></div></div></blockquote><div><br></div><div>you mean creatin=
g a distroless container?=C2=A0</div><div><br></div><div>Although not expli=
citly indicated, this image is intended for x64 archs and this=C2=A0is why =
I did not include non-x64 packages but I can include them for completeness.=
.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"=
auto"><div><div><br></div><div>Regards<br>Vladimir &#39;phcoder&#39; Serbin=
enko<br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmai=
l_attr">Le lun. 9 juin 2025, 22:22, Leo Sandoval via Grub-devel &lt;<a href=
=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt;=
 a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">Containers bring the ability to have ready-to-use environments and in<=
br>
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

--0000000000009f14370637b2f84a--



--===============5196086514529253365==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5196086514529253365==--


