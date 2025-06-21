Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A9A3BC71157
	for <grub-devel@archiver.kernel.org>; Sat, 21 Jun 2025 15:53:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uT0Wd-00076H-2M; Sat, 21 Jun 2025 11:53:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uT0Wb-00075k-Hq
 for grub-devel@gnu.org; Sat, 21 Jun 2025 11:53:01 -0400
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uT0WY-0003Sh-TU
 for grub-devel@gnu.org; Sat, 21 Jun 2025 11:53:01 -0400
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-607c2b96b29so4785136a12.1
 for <grub-devel@gnu.org>; Sat, 21 Jun 2025 08:52:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1750521177; x=1751125977; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=Df7KE5vhSt0hVMAFSzNczRrGNFOmtWVaUbe9CGmK9ho=;
 b=SdKYH6EfTYbE1YsqCPcJuY3GsZUAvH2jwEPtS7A+txfjjiik4baqnHGy5rRVt9manz
 3NYCT5Znnf7nEasy76xm+hTkIeY2EZiC7YhP1cD1syNAafe0qoJkj1712csUluu3pmkp
 K5tBh4FAuxiNF8vxdERoTvRiMfLFdW2v4DygpzYjODX4dWAwG/9xgOjyJchqzHBfLfnr
 Gdny2XhuOxf5C5XE6/Ght52iQ24aJ1YxyroeWlUZd8bxJu2Y+xw/G81X9mYelYo/n8H6
 /vrNrkSByz7vLrtWkl7McSpxt4WVR7pfRRibSzz/vcDnZ8dCsNoEBAMus0naY0BBs353
 qPDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750521177; x=1751125977;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Df7KE5vhSt0hVMAFSzNczRrGNFOmtWVaUbe9CGmK9ho=;
 b=E0wTg0kE6YUAOE4ajs49EDV7NTVlVjbYWcuEuYtyFq/4GyDdfBMXS1ZUyBT5pfQTXS
 RQZvUyt5YhHJh+kg7eaTmMkMX9YLqfeM1a6DXzjiODijpjLUqHKLkp21WsOtek17Uyv/
 nbU4h3TX5aGTqSKo9fve1ofkuveExDVv8Pp72r6DyyzdAsJsExA0bvQvaD1hFvQGJIDc
 5tpG0GXjWccGmA2nzAC6UDjOoPb2yO5zKT/+8TByf53oXh+vUU0Bp6AMbrlb7p7vwBp8
 bt2o1t1afnpFg1OChh0dW8X8lZf+PU7/i5lzKRoentwyIvv5JFzwX6CWwZKV0+6oYJte
 kRuA==
X-Gm-Message-State: AOJu0YxN5AqMEsRp3xMZeBFe0dsfKAYTu07+hNYvAOFHIPK/iMW5zYSr
 5ltfnNffonBTPCzT2k+8LPdKKci37b3934RzQ0AU4VeCP+7Rpo9VJqagT98CtreC732fVnwGcUk
 VzhOlpAFZ5QgdZ2P6WsHj7liZa4squANFhSlZ
X-Gm-Gg: ASbGncsDpaIdLI73r5Xif75adakXYysh1NDxeQyDkCV8rDx7BLtyJa8UepVivvK6IhB
 1ch/8McUf7hUUuuXs0Yc2WxoKYSp8/5BG6Mrzp11yMRzKegoFZ1Lb83shEHKhgdp0eFx1dhgGuO
 7LbJdyxmDAW3EiOc2PHWsDRCQ4GDQK/VDC4eD2YVCTiPXHzw==
X-Google-Smtp-Source: AGHT+IEUxDQ+iOrB5PgCulw5YMswDAr4lxv1ic0FbcxgCSu0YBxmM0sIgjPkl8k6XhaE9xXPZGWsuetvke8GIe4kFrA=
X-Received: by 2002:a17:907:cd0f:b0:ad8:af1f:938d with SMTP id
 a640c23a62f3a-ae057ad7797mr676997666b.37.1750521175860; Sat, 21 Jun 2025
 08:52:55 -0700 (PDT)
MIME-Version: 1.0
References: <20250621000343.2843347-1-lsandova@redhat.com>
In-Reply-To: <20250621000343.2843347-1-lsandova@redhat.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 21 Jun 2025 10:52:43 -0500
X-Gm-Features: AX0GCFtZvl9ioUIpyJSixFYm0gQPvC315b_lo0Qtz-5iJFZjBkKTDr0NANTULv0
Message-ID: <CA+04=DYvLN2Lfw2+aV=hiq7df5qCCxPwa0WYPZXh54JZNmiAMA@mail.gmail.com>
Subject: Re: [PATCH v2] Create Containerfiles with required grub packages for
 development
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x52c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FREEMAIL_REPLY=1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============6302403887694232624=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6302403887694232624==
Content-Type: multipart/alternative; boundary="000000000000dbec02063816f8d7"

--000000000000dbec02063816f8d7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for doing this, this is very helpful.

I tested both and they worked well for me. I submitted a separate patch
just a moment ago to fix 2 of the test failures (not caused by this update)=
.

Reviewed-by: Andrew Hamilton <adhamilt@gmail.com>


Thanks,
Andrew

On Fri, Jun 20, 2025 at 7:04=E2=80=AFPM Leo Sandoval via Grub-devel <
grub-devel@gnu.org> wrote:

> Containers bring the ability to have ready-to-use environments and in
> this case complete Fedora and Debian container files are described
> containing all required packages for building and testing grub2.
>
> Once users manually build it, they can run the desired container, jump
> into a setup ready for development. On the other hand, if users
> prefer to use bare metal instead of a containerized environment, it is
> still useful to have a file explicitly indicating the required packages.
>
> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> ---
> Some facts observed while creating and testing these containes:
>
> NOTE: all the below results are based on
>
>     root@a613d2d32efa:/grub# git log --oneline
>     db506b3 (grafted, HEAD -> master, origin/master, origin/HEAD)
> gnulib/regexec: Fix resource leak
>
> * compilation time
>
> Done on my mostly idle-laptop (20 i7-12800H cores) so this is not really
> an isolated system, as any other benchmark,
> do not trust too much on these numbers
>
> Debian:
>     root@a613d2d32efa:/grub# time make &>/dev/null
>
>     real        1m15.486s
>     user        0m51.869s
>     sys         0m23.338s
>
> Fedora:
>     [root@4eabb29f0ef2 grub]# time make &>/dev/null
>
>     real        1m18.679s
>     user        0m51.352s
>     sys         0m27.417s
>
>
> * image sizes:
>
>     $ podman images | grep '\-grub'
>     localhost/debian-grub                      latest      e789c1f8da26
> About a minute ago  2.34 GB
>     localhost/fedora-grub                      latest      b2dd8ef96b85
> 15 minutes ago      2.04 GB
>
> so debian is a 'bit' heavier than fedora.
>
> * compilation issue
>
> Due to a more recent gcc version on Fedora compared to Debian, compilatio=
n
> failed on the Fedora container
> with the following error (already reported but not yet at upstream)
>
>     lib/gnulib/base64.c:65:3: error: initializer-string for array of
> =E2=80=98char=E2=80=99 truncates NUL terminator but destination lacks =E2=
=80=98nonstring=E2=80=99 attribute
> (65 chars into 64 available) [-Werror=3Dunterminated-string-initializatio=
n]
>        65 |
>  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
>     |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>
> whereas not observed in Debian. To fix the above, one can install b4 and
> patch the repo
>
>     [root@4eabb29f0ef2 grub]# b4 shazam
> https://lore.kernel.org/grub-devel/20250618015826.270234-2-adhamilt@gmail=
.com/
>     Grabbing thread from
> lore.kernel.org/all/20250618015826.270234-2-adhamilt@gmail.com/t.mbox.gz
>     Checking for newer revisions
>     Grabbing search results from lore.kernel.org
>     Analyzing 6 messages in the thread
>     Analyzing 3 code-review messages
>     Checking attestation on all messages, may take a moment...
>     ---
>       =E2=9C=97 [PATCH v2 1/2] gnulib: Add patch to allow GRUB w/GCC-15 c=
ompile
>         + Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com> (=E2=
=9C=97
> DKIM/ibm.com)
>       =E2=9C=97 [PATCH v2 2/2] util/grub-protect: Correct uninit 'err' Va=
riable
>         + Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com> (=E2=
=9C=97
> DKIM/ibm.com)
>       ---
>       =E2=9C=97 BADSIG: DKIM/gmail.com
>     ---
>     Total patches: 2
>     ---
>     Applying: gnulib: Add patch to allow GRUB w/GCC-15 compile
>     Applying: util/grub-protect: Correct uninit 'err' Variable
>
>
> * make check results
>
> Debian:
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>     Testsuite summary for GRUB 2.13
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>     # TOTAL: 88
>     # PASS:  64
>     # SKIP:  3
>     # XFAIL: 0
>     # FAIL:  2
>     # XPASS: 0
>     # ERROR: 19
>
> Fedora:
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>     Testsuite summary for GRUB 2.13
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>     # TOTAL: 88
>     # PASS:  63
>     # SKIP:  3
>     # XFAIL: 0
>     # FAIL:  3
>     # XPASS: 0
>     # ERROR: 19
>
> In general, the same results in both distros.
> ---
>  container/Containerfile.debian | 56
> +++++++++++++++++++++++++++++++++++++++++
>  container/Containerfile.fedora | 57
> ++++++++++++++++++++++++++++++++++++++++++
>  container/README               | 22 ++++++++++++++++
>  3 files changed, 135 insertions(+)
>  create mode 100644 container/Containerfile.debian
>  create mode 100644 container/Containerfile.fedora
>  create mode 100644 container/README
>
> diff --git a/container/Containerfile.debian
> b/container/Containerfile.debian
> new file mode 100644
> index 0000000000..8906b2921e
> --- /dev/null
> +++ b/container/Containerfile.debian
> @@ -0,0 +1,56 @@
> +FROM debian
> +
> +# Install required packages for configuration & compilation & check
> +RUN apt update -y  && \
> +    apt install -y \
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
> +        erofs-utils \
> +        exfatprogs \
> +        f2fs-tools \
> +        flex \
> +        gawk \
> +        genromfs \
> +        gettext \
> +        git \
> +        hfsplus \
> +        jfsutils \
> +        libtool \
> +        lzop \
> +        make \
> +        mtools \
> +        nilfs-tools \
> +        ntfs-3g \
> +        ovmf \
> +        ovmf-ia32 \
> +        parted \
> +        patch \
> +        pkg-config \
> +        python3 \
> +        qemu-efi-aarch64 \
> +        qemu-efi-arm \
> +        qemu-system \
> +        squashfs-tools \
> +        swtpm-tools \
> +        tpm2-tools \
> +        udftools \
> +        unifont \
> +        wamerican \
> +        which \
> +        xfonts-unifont \
> +        xfsprogs \
> +        xorriso \
> +        zfs-fuse
> +
> +# clone tip of grub repository
> +RUN git clone --depth 1 https://https.git.savannah.gnu.org/git/grub.git
> /grub
> +
> +WORKDIR /grub
> diff --git a/container/Containerfile.fedora
> b/container/Containerfile.fedora
> new file mode 100644
> index 0000000000..e5b33bfd71
> --- /dev/null
> +++ b/container/Containerfile.fedora
> @@ -0,0 +1,57 @@
> +FROM registry.fedoraproject.org/fedora
> +
> +# Install required packages for configuration & compilation & check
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
> +        genromfs \
> +        gettext \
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
> +        qemu-system-arm \
> +        qemu-system-aarch64 \
> +        qemu-system-riscv \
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
> diff --git a/container/README b/container/README
> new file mode 100644
> index 0000000000..be5e988b9d
> --- /dev/null
> +++ b/container/README
> @@ -0,0 +1,22 @@
> +install `podman` on your favorite distro then build it with
> +
> +$ podman build -t fedora-grub -f Containerfile.fedora .
> +
> +or in case you prefer Debian
> +
> +$ podman build -t debian-grub -f Containerfile.debian .
> +
> +once built, you can run/launch any of the above
> +
> +$ podman run -it fedora-grub
> +
> +or
> +
> +$ podman run -it debian-grub
> +
> +and execute the standard build/test commands inside it, e.g
> +
> +# ./bootstrap
> +# ./configure
> +# ./make
> +# ./make check
> \ No newline at end of file
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000dbec02063816f8d7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">Thank you for doing this=
, this is very helpful.<div><br></div><div>I tested both and they worked we=
ll for me. I submitted a separate patch just a moment ago to fix 2 of the t=
est failures (not caused by this update).</div><div><br></div><div>Reviewed=
-by:=C2=A0Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com">adhamil=
t@gmail.com</a>&gt;</div><div><br></div><div><br></div><div>Thanks,</div><d=
iv>Andrew</div></div></div></div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Jun 20, 2025 at 7:=
04=E2=80=AFPM Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@=
gnu.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex">Containers bring the ability to have ready-to-us=
e environments and in<br>
this case complete Fedora and Debian container files are described<br>
containing all required packages for building and testing grub2.<br>
<br>
Once users manually build it, they can run the desired container, jump<br>
into a setup ready for development. On the other hand, if users<br>
prefer to use bare metal instead of a containerized environment, it is<br>
still useful to have a file explicitly indicating the required packages.<br=
>
<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" targ=
et=3D"_blank">lsandova@redhat.com</a>&gt;<br>
---<br>
Some facts observed while creating and testing these containes:<br>
<br>
NOTE: all the below results are based on<br>
<br>
=C2=A0 =C2=A0 root@a613d2d32efa:/grub# git log --oneline<br>
=C2=A0 =C2=A0 db506b3 (grafted, HEAD -&gt; master, origin/master, origin/HE=
AD) gnulib/regexec: Fix resource leak<br>
<br>
* compilation time<br>
<br>
Done on my mostly idle-laptop (20 i7-12800H cores) so this is not really an=
 isolated system, as any other benchmark,<br>
do not trust too much on these numbers<br>
<br>
Debian:<br>
=C2=A0 =C2=A0 root@a613d2d32efa:/grub# time make &amp;&gt;/dev/null<br>
<br>
=C2=A0 =C2=A0 real=C2=A0 =C2=A0 =C2=A0 =C2=A0 1m15.486s<br>
=C2=A0 =C2=A0 user=C2=A0 =C2=A0 =C2=A0 =C2=A0 0m51.869s<br>
=C2=A0 =C2=A0 sys=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00m23.338s<br>
<br>
Fedora:<br>
=C2=A0 =C2=A0 [root@4eabb29f0ef2 grub]# time make &amp;&gt;/dev/null<br>
<br>
=C2=A0 =C2=A0 real=C2=A0 =C2=A0 =C2=A0 =C2=A0 1m18.679s<br>
=C2=A0 =C2=A0 user=C2=A0 =C2=A0 =C2=A0 =C2=A0 0m51.352s<br>
=C2=A0 =C2=A0 sys=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00m27.417s<br>
<br>
<br>
* image sizes:<br>
<br>
=C2=A0 =C2=A0 $ podman images | grep &#39;\-grub&#39;<br>
=C2=A0 =C2=A0 localhost/debian-grub=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 latest=C2=A0 =C2=A0 =C2=A0 e789c1f8d=
a26=C2=A0 About a minute ago=C2=A0 2.34 GB<br>
=C2=A0 =C2=A0 localhost/fedora-grub=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 latest=C2=A0 =C2=A0 =C2=A0 b2dd8ef96=
b85=C2=A0 15 minutes ago=C2=A0 =C2=A0 =C2=A0 2.04 GB<br>
<br>
so debian is a &#39;bit&#39; heavier than fedora.<br>
<br>
* compilation issue<br>
<br>
Due to a more recent gcc version on Fedora compared to Debian, compilation =
failed on the Fedora container<br>
with the following error (already reported but not yet at upstream)<br>
<br>
=C2=A0 =C2=A0 lib/gnulib/base64.c:65:3: error: initializer-string for array=
 of =E2=80=98char=E2=80=99 truncates NUL terminator but destination lacks =
=E2=80=98nonstring=E2=80=99 attribute (65 chars into 64 available) [-Werror=
=3Dunterminated-string-initialization]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A065 |=C2=A0 =C2=A0&quot;ABCDEFGHIJKLMNOPQRSTUVWXY=
Zabcdefghijklmnopqrstuvwxyz0123456789+/&quot;;<br>
=C2=A0 =C2=A0 |=C2=A0 =C2=A0^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~<br>
<br>
whereas not observed in Debian. To fix the above, one can install b4 and pa=
tch the repo<br>
<br>
=C2=A0 =C2=A0 [root@4eabb29f0ef2 grub]# b4 shazam <a href=3D"https://lore.k=
ernel.org/grub-devel/20250618015826.270234-2-adhamilt@gmail.com/" rel=3D"no=
referrer" target=3D"_blank">https://lore.kernel.org/grub-devel/202506180158=
26.270234-2-adhamilt@gmail.com/</a><br>
=C2=A0 =C2=A0 Grabbing thread from <a href=3D"http://lore.kernel.org/all/20=
250618015826.270234-2-adhamilt@gmail.com/t.mbox.gz" rel=3D"noreferrer" targ=
et=3D"_blank">lore.kernel.org/all/20250618015826.270234-2-adhamilt@gmail.co=
m/t.mbox.gz</a><br>
=C2=A0 =C2=A0 Checking for newer revisions<br>
=C2=A0 =C2=A0 Grabbing search results from <a href=3D"http://lore.kernel.or=
g" rel=3D"noreferrer" target=3D"_blank">lore.kernel.org</a><br>
=C2=A0 =C2=A0 Analyzing 6 messages in the thread<br>
=C2=A0 =C2=A0 Analyzing 3 code-review messages<br>
=C2=A0 =C2=A0 Checking attestation on all messages, may take a moment...<br=
>
=C2=A0 =C2=A0 ---<br>
=C2=A0 =C2=A0 =C2=A0 =E2=9C=97 [PATCH v2 1/2] gnulib: Add patch to allow GR=
UB w/GCC-15 compile<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 + Reviewed-by: Sudhakar Kuppusamy &lt;<a href=
=3D"mailto:sudhakar@linux.ibm.com" target=3D"_blank">sudhakar@linux.ibm.com=
</a>&gt; (=E2=9C=97 DKIM/<a href=3D"http://ibm.com" rel=3D"noreferrer" targ=
et=3D"_blank">ibm.com</a>)<br>
=C2=A0 =C2=A0 =C2=A0 =E2=9C=97 [PATCH v2 2/2] util/grub-protect: Correct un=
init &#39;err&#39; Variable<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 + Reviewed-by: Sudhakar Kuppusamy &lt;<a href=
=3D"mailto:sudhakar@linux.ibm.com" target=3D"_blank">sudhakar@linux.ibm.com=
</a>&gt; (=E2=9C=97 DKIM/<a href=3D"http://ibm.com" rel=3D"noreferrer" targ=
et=3D"_blank">ibm.com</a>)<br>
=C2=A0 =C2=A0 =C2=A0 ---<br>
=C2=A0 =C2=A0 =C2=A0 =E2=9C=97 BADSIG: DKIM/<a href=3D"http://gmail.com" re=
l=3D"noreferrer" target=3D"_blank">gmail.com</a><br>
=C2=A0 =C2=A0 ---<br>
=C2=A0 =C2=A0 Total patches: 2<br>
=C2=A0 =C2=A0 ---<br>
=C2=A0 =C2=A0 Applying: gnulib: Add patch to allow GRUB w/GCC-15 compile<br=
>
=C2=A0 =C2=A0 Applying: util/grub-protect: Correct uninit &#39;err&#39; Var=
iable<br>
<br>
<br>
* make check results<br>
<br>
Debian:<br>
=C2=A0 =C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D<br>
=C2=A0 =C2=A0 Testsuite summary for GRUB 2.13<br>
=C2=A0 =C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D<br>
=C2=A0 =C2=A0 # TOTAL: 88<br>
=C2=A0 =C2=A0 # PASS:=C2=A0 64<br>
=C2=A0 =C2=A0 # SKIP:=C2=A0 3<br>
=C2=A0 =C2=A0 # XFAIL: 0<br>
=C2=A0 =C2=A0 # FAIL:=C2=A0 2<br>
=C2=A0 =C2=A0 # XPASS: 0<br>
=C2=A0 =C2=A0 # ERROR: 19<br>
<br>
Fedora:<br>
=C2=A0 =C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D<br>
=C2=A0 =C2=A0 Testsuite summary for GRUB 2.13<br>
=C2=A0 =C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D<br>
=C2=A0 =C2=A0 # TOTAL: 88<br>
=C2=A0 =C2=A0 # PASS:=C2=A0 63<br>
=C2=A0 =C2=A0 # SKIP:=C2=A0 3<br>
=C2=A0 =C2=A0 # XFAIL: 0<br>
=C2=A0 =C2=A0 # FAIL:=C2=A0 3<br>
=C2=A0 =C2=A0 # XPASS: 0<br>
=C2=A0 =C2=A0 # ERROR: 19<br>
<br>
In general, the same results in both distros.<br>
---<br>
=C2=A0container/Containerfile.debian | 56 +++++++++++++++++++++++++++++++++=
++++++++<br>
=C2=A0container/Containerfile.fedora | 57 +++++++++++++++++++++++++++++++++=
+++++++++<br>
=C2=A0container/README=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 22 ++++++++++++++++<br>
=C2=A03 files changed, 135 insertions(+)<br>
=C2=A0create mode 100644 container/Containerfile.debian<br>
=C2=A0create mode 100644 container/Containerfile.fedora<br>
=C2=A0create mode 100644 container/README<br>
<br>
diff --git a/container/Containerfile.debian b/container/Containerfile.debia=
n<br>
new file mode 100644<br>
index 0000000000..8906b2921e<br>
--- /dev/null<br>
+++ b/container/Containerfile.debian<br>
@@ -0,0 +1,56 @@<br>
+FROM debian<br>
+<br>
+# Install required packages for configuration &amp; compilation &amp; chec=
k<br>
+RUN apt update -y=C2=A0 &amp;&amp; \<br>
+=C2=A0 =C2=A0 apt install -y \<br>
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 erofs-utils \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 exfatprogs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 f2fs-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 flex \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gawk \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 genromfs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gettext \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 git \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 hfsplus \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 jfsutils \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 libtool \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 lzop \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 make \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 mtools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 nilfs-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ntfs-3g \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ovmf \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ovmf-ia32 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 parted \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 patch \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkg-config \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-efi-aarch64 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-efi-arm \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 squashfs-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 swtpm-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 tpm2-tools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 udftools \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 wamerican \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 which \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 xfonts-unifont \<br>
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
diff --git a/container/Containerfile.fedora b/container/Containerfile.fedor=
a<br>
new file mode 100644<br>
index 0000000000..e5b33bfd71<br>
--- /dev/null<br>
+++ b/container/Containerfile.fedora<br>
@@ -0,0 +1,57 @@<br>
+FROM <a href=3D"http://registry.fedoraproject.org/fedora" rel=3D"noreferre=
r" target=3D"_blank">registry.fedoraproject.org/fedora</a><br>
+<br>
+# Install required packages for configuration &amp; compilation &amp; chec=
k<br>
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 genromfs \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gettext \<br>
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-arm \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-aarch64 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-riscv \<br>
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
diff --git a/container/README b/container/README<br>
new file mode 100644<br>
index 0000000000..be5e988b9d<br>
--- /dev/null<br>
+++ b/container/README<br>
@@ -0,0 +1,22 @@<br>
+install `podman` on your favorite distro then build it with<br>
+<br>
+$ podman build -t fedora-grub -f Containerfile.fedora .<br>
+<br>
+or in case you prefer Debian<br>
+<br>
+$ podman build -t debian-grub -f Containerfile.debian .<br>
+<br>
+once built, you can run/launch any of the above<br>
+<br>
+$ podman run -it fedora-grub<br>
+<br>
+or<br>
+<br>
+$ podman run -it debian-grub<br>
+<br>
+and execute the standard build/test commands inside it, e.g<br>
+<br>
+# ./bootstrap<br>
+# ./configure<br>
+# ./make<br>
+# ./make check<br>
\ No newline at end of file<br>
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

--000000000000dbec02063816f8d7--


--===============6302403887694232624==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6302403887694232624==--

