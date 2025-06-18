Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF10EC7115A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 14:37:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRtuM-0004H7-AB; Wed, 18 Jun 2025 10:36:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uRtuI-0004Dc-Kd
 for grub-devel@gnu.org; Wed, 18 Jun 2025 10:36:54 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uRtuF-0007eQ-BH
 for grub-devel@gnu.org; Wed, 18 Jun 2025 10:36:54 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1750257407;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=rvu2pUoaIzFxq+BB8nIroUasEeQoOzc+Qjx0I7aKzgM=;
 b=ANdHeEwMW2qr+G6EKxGm9nEzYpv9axx6Wsj2ZhjE8Pk+451zHe5ahM0ZjA9h8gQeBy0oJZ
 OnrUrNrASw93GXqTrDKXe6+tDn4BYyF9dx0v3XxO316Wz4AHpLhalZA22dPYL/2DeWJ1I3
 kkg4HCnO/xQBWYCMg0IU+jBjHrCw1w0=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-319-Vj4gvao2OG65Rz5UiDdO4Q-1; Wed, 18 Jun 2025 10:36:45 -0400
X-MC-Unique: Vj4gvao2OG65Rz5UiDdO4Q-1
X-Mimecast-MFC-AGG-ID: Vj4gvao2OG65Rz5UiDdO4Q_1750257404
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-7d399065d55so936046085a.1
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 07:36:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750257404; x=1750862204;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=rvu2pUoaIzFxq+BB8nIroUasEeQoOzc+Qjx0I7aKzgM=;
 b=isLhyy8r3n6jeAJDCAxrGXEnfTx/GDs5i/+UWutI6k4PCo5lumHihWNcsC4pD4I5HR
 Pq9Z6aMe1ftWfMa/tve/dAgbNMxK7CfuYKsJRigWASbrC2xXIigVa4qrfTBFGPdzag0w
 Ta+ks50Cp/YHsBuLVRx65yzJ+IufnLvgbTypo8XSdvgaO/XXJEfUfeEDedbQObLC1289
 EUdUsinuGY7cyZAgLIf0J3tCXZ+v+unuQhcbydlNiTat/7PrC/bDkJQebVzRLSQSEfU4
 OvpJIJDmmqRuhKEKbWs5DFjn8tpXrXXP7AxoOPoaKuYYMqZz7yNCDOXxMix1D9qogw7c
 OAyg==
X-Gm-Message-State: AOJu0Yw9VSlqfWDLDL+yPF5SAT1dFztBfNkIYH6LandqCbL/IeB+KgxF
 gttRydu+MyEXeV8D3NNNAabAVkmlo2VmB1QESEqEIdB81xdD1ta/ITTy/e0VfhFt9rjyF2hKxuk
 7B7wz5PxNo022/ZbiW8ieuvnyZkUhZwx7Ea1aeY4N5f3OtJe3zKjhQy6jVNuiPePSGzG2SkARyJ
 tBETdXBJiz/vMgMn6J4oY8fHboEUo=
X-Gm-Gg: ASbGncughsYz3IJ3Up0HEi8i2BFdsdAbkjOavLiBIDw17UeOiKywVejUMZkwngPZ+8V
 B4funhdKSCUQtZQaweFik6kU6KUmD6b3VfQFfR+N+oEIxEgCtFwfuF/a8YPzRZsu1S+w7RJCYHS
 yiYUvzfFegee5G8FcBKZOIM2WdBKkHHo+trY0=
X-Received: by 2002:a05:620a:25d4:b0:7c5:49b7:237c with SMTP id
 af79cd13be357-7d3c6cdc704mr2576932485a.27.1750257404266; 
 Wed, 18 Jun 2025 07:36:44 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHWw/Mustek+OiyxGc8VD79Ff+j0OQh3Aivk5cE6epGL79MTy4wSmmXKLM1+ktGiMePVeQMP9Rlfsxw1nw+xnE=
X-Received: by 2002:a05:620a:25d4:b0:7c5:49b7:237c with SMTP id
 af79cd13be357-7d3c6cdc704mr2576929785a.27.1750257403901; Wed, 18 Jun 2025
 07:36:43 -0700 (PDT)
MIME-Version: 1.0
References: <20250609192047.2323257-1-lsandova@redhat.com>
 <CAEaD8JNaUY88QfbQM2E8ozzn2fjpfBmDBY--tko5j6jTFia5HA@mail.gmail.com>
 <CACF7NTiOf=FSWsUykDeo=uaodVsw-GwXoS0e3zqo_HKCBMtmnw@mail.gmail.com>
 <CA+04=Dbumj3UNh4Ww7FKowWegcSoKQP6TspYL-nHmGsi26gsYg@mail.gmail.com>
In-Reply-To: <CA+04=Dbumj3UNh4Ww7FKowWegcSoKQP6TspYL-nHmGsi26gsYg@mail.gmail.com>
Date: Wed, 18 Jun 2025 08:36:32 -0600
X-Gm-Features: Ac12FXyx5D_U4f-qUs3Merhy4rx-7HoX0a9XUH9I6Jgx41xZSbhcTnEwQlhwYR4
Message-ID: <CACF7NTjLyhkYMau1jSyKd1b3Xab39sDsAQ3sL30F66t6SZv0hw@mail.gmail.com>
Subject: Re: [PATCH] Create a Containerfile with required grub packages for
 development
To: Andrew Hamilton <adhamilt@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: iiehDz-QhxWL-dbDODp-2T6M80eem5HW0yaNGP_9VLQ_1750257404
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -39
X-Spam_score: -4.0
X-Spam_bar: ----
X-Spam_report: (-4.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.895,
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
 The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: multipart/mixed; boundary="===============0846916713010816074=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0846916713010816074==
Content-Type: multipart/alternative; boundary="000000000000d34f7f0637d98e72"

--000000000000d34f7f0637d98e72
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Jun 18, 2025 at 8:02=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.com=
> wrote:

> If it=E2=80=99d help I can take a crack at making a second container file=
 for a
> different distribution to cover more users- maybe Debian?
>

makes sense. I already had it for debian but untested so let me just double
check all is fine and send a v2 version together with Vlaadimir's suggested
changes.




>
> Thanks,
> Andrew
>
> On Mon, Jun 16, 2025 at 11:35=E2=80=AFAM Leo Sandoval via Grub-devel <
> grub-devel@gnu.org> wrote:
>
>>
>>
>> On Sat, Jun 14, 2025 at 3:38=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
>> phcoder@gmail.com> wrote:
>>
>>> I'm unsure about favouring one distro over the other on this.
>>> Another thing: it misses arm and riscv efis in its package list
>>>
>>
>> you mean creating a distroless container?
>>
>> Although not explicitly indicated, this image is intended for x64 archs
>> and this is why I did not include non-x64 packages but I can include the=
m
>> for completeness..
>>
>>>
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>>
>>> Le lun. 9 juin 2025, 22:22, Leo Sandoval via Grub-devel <
>>> grub-devel@gnu.org> a =C3=A9crit :
>>>
>>>> Containers bring the ability to have ready-to-use environments and in
>>>> this case a complete Fedora container file is described containing
>>>> all required packages for building and testing grub2.
>>>>
>>>> Once users manually build it, they can run the container jump into a
>>>> setup ready for development. On the other hand, if users
>>>> prefer to use bare metal instead of a containerized environment, it is
>>>> still useful to have a file explicitly indicating the required package=
s.
>>>> ---
>>>>  container/Containerfile | 54 ++++++++++++++++++++++++++++++++++++++++=
+
>>>>  container/README        | 14 +++++++++++
>>>>  2 files changed, 68 insertions(+)
>>>>  create mode 100644 container/Containerfile
>>>>  create mode 100644 container/README
>>>>
>>>> diff --git a/container/Containerfile b/container/Containerfile
>>>> new file mode 100644
>>>> index 0000000000..dd066a2ce1
>>>> --- /dev/null
>>>> +++ b/container/Containerfile
>>>> @@ -0,0 +1,54 @@
>>>> +FROM registry.fedoraproject.org/fedora
>>>> +
>>>> +# Install required packages
>>>> +RUN dnf update -y && \
>>>> +    dnf install -y \
>>>> +        attr \
>>>> +        autoconf \
>>>> +        automake \
>>>> +        autopoint \
>>>> +        bison \
>>>> +        btrfs-progs \
>>>> +        cpio \
>>>> +        cryptsetup \
>>>> +        dosfstools \
>>>> +        e2fsprogs \
>>>> +        edk2-ovmf \
>>>> +        edk2-ovmf-ia32 \
>>>> +        erofs-utils \
>>>> +        exfatprogs \
>>>> +        f2fs-tools \
>>>> +        flex \
>>>> +        gawk \
>>>> +        gettext \
>>>> +        genromfs \
>>>> +        git \
>>>> +        hfsplus-tools \
>>>> +        jfsutils \
>>>> +        libtool \
>>>> +        lzop \
>>>> +        make \
>>>> +        mtools \
>>>> +        nilfs-utils \
>>>> +        ntfsprogs \
>>>> +        parted \
>>>> +        patch \
>>>> +        pkg-config \
>>>> +        python3 \
>>>> +        qemu-system-x86 \
>>>> +        squashfs-tools \
>>>> +        swtpm-tools \
>>>> +        tpm2-tools \
>>>> +        udftools \
>>>> +        unifont \
>>>> +        unifont-fonts \
>>>> +        which \
>>>> +        words \
>>>> +        xfsprogs \
>>>> +        xorriso \
>>>> +        zfs-fuse
>>>> +
>>>> +# clone tip of grub repository
>>>> +RUN git clone --depth 1
>>>> https://https.git.savannah.gnu.org/git/grub.git /grub
>>>> +
>>>> +WORKDIR /grub
>>>> \ No newline at end of file
>>>> diff --git a/container/README b/container/README
>>>> new file mode 100644
>>>> index 0000000000..788992abb9
>>>> --- /dev/null
>>>> +++ b/container/README
>>>> @@ -0,0 +1,14 @@
>>>> +install `podman` on your favorite distro then build it with
>>>> +
>>>> +$ podman build --tag grub .
>>>> +
>>>> +once built, you can run/launch it
>>>> +
>>>> +$ podman run -it grub
>>>> +
>>>> +and execute the standard build/test commands inside it
>>>> +
>>>> +# ./bootstrap
>>>> +# ./configure
>>>> +# ./make
>>>> +# ./make check
>>>> \ No newline at end of file
>>>> --
>>>> 2.48.1
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--000000000000d34f7f0637d98e72
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Jun 18,=
 2025 at 8:02=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gma=
il.com">adhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,2=
04,204);padding-left:1ex"><div dir=3D"auto">If it=E2=80=99d help I can take=
 a crack at making a second container file for a different distribution to =
cover more users- maybe Debian?</div></blockquote><div><br></div><div>makes=
=C2=A0sense. I already had it for debian but untested so let me just double=
 check all is fine and send a v2 version together with Vlaadimir&#39;s sugg=
ested changes.</div><div><br></div><div><br></div><div>=C2=A0</div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><br></div><div =
dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div><div><br><div class=
=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Jun 16, 2025=
 at 11:35=E2=80=AFAM Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub=
-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt; wrote:<br></di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;borde=
r-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div d=
ir=3D"ltr"><br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Sat, Jun 14, 2025 at 3:38=E2=80=AFAM Vladimir &#39;phcod=
er&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blan=
k">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex"><div dir=3D"auto"><div><div>I&#39;m unsure about favour=
ing one distro over the other on this.=C2=A0</div><div dir=3D"auto">Another=
 thing: it misses arm and riscv efis in its package list</div></div></div><=
/blockquote><div><br></div><div>you mean creating a distroless container?=
=C2=A0</div><div><br></div><div>Although not explicitly indicated, this ima=
ge is intended for x64 archs and this=C2=A0is why I did not include non-x64=
 packages but I can include them for completeness..=C2=A0</div></div></div>=
<div dir=3D"ltr"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex"><div dir=3D"auto"><div><div><br></div><div>Regards<br>Vl=
adimir &#39;phcoder&#39; Serbinenko<br></div><br><div class=3D"gmail_quote"=
><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 9 juin 2025, 22:22, Leo Sand=
oval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_bl=
ank">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex">Containers bring the ability to have re=
ady-to-use environments and in<br>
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
</blockquote></div></div>

--000000000000d34f7f0637d98e72--



--===============0846916713010816074==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0846916713010816074==--


