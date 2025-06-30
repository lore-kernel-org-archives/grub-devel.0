Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C0340C83030
	for <grub-devel@archiver.kernel.org>; Mon, 30 Jun 2025 20:17:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uWKve-0002vM-2G; Mon, 30 Jun 2025 16:16:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uWKvV-0002sN-Gs
 for grub-devel@gnu.org; Mon, 30 Jun 2025 16:16:31 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uWKvR-0001c1-45
 for grub-devel@gnu.org; Mon, 30 Jun 2025 16:16:28 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1751314583;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=pWSEpErlslyR/I6JT6aWqN0YSY0BNflZC9+qi+h37Q8=;
 b=EdNR056PuhmNuCBu5sTV+/M9+KcQnDf5DTlcWXpIKydFK/Fo0rtmFDhqaugK5KnI0E2eHT
 1qjvpY+HcgFEAzFXc7f6Cgx10FLPwzIxWbSWOP+6oTic2U5U+Xr/B/4xgRY6qX8vNv8paS
 mRh2MOhqLU2Ya/QYMxWj3Q5rNBKMdT8=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-656-E-ogjm6wMheOyoILMSrVZQ-1; Mon, 30 Jun 2025 16:16:12 -0400
X-MC-Unique: E-ogjm6wMheOyoILMSrVZQ-1
X-Mimecast-MFC-AGG-ID: E-ogjm6wMheOyoILMSrVZQ_1751314572
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-6facf4cf5e1so49447526d6.2
 for <grub-devel@gnu.org>; Mon, 30 Jun 2025 13:16:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751314572; x=1751919372;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=pWSEpErlslyR/I6JT6aWqN0YSY0BNflZC9+qi+h37Q8=;
 b=TEp/7RK5XhEwgakyrng8sSla+NuvWFRALqLO6p1+VFXG4L6rr5+vtnfGLXSkdz82+k
 6GxVGB+I+1EfRFbFUxXoxKGg/oT8aXaB+UAqx/3ta9NL8gm/zdGBKeV9w7tYWp1Fsg2N
 xom6e9HcIjO7tXZ2lyphsXeLyMpGzsGokkcW6Bf5JXG3gkTkYjPwFEZQLwZ3nGV1FHqX
 NfHQLCCKgl5Vlyuls1XPrfac0vSMbhymgEBj4PW4zDH0cVVYNtyITl7t3zO5BB3GDNTZ
 IqLwjfmhYlbUlykmSvYZVAk9krgK7OCJfOR3Aj/cgfn0DGkSr10ozvKAXKFzhNC7sq9U
 Mf3Q==
X-Gm-Message-State: AOJu0YwjLqSlZzFAmqO4aSCIrI8XBGEtmUn2vtCtlH8/IcEqpLmDnjFA
 fHUa2T35xfqHde4Z/HZM69ur3O9KH60yBiwGn3OrRkR58An9AsPjx2awTLHaHgxve6MecqyQKUG
 7zOIvKRxS0VGjJC2CaimhQWuxt9tf3i0oPCPldn2njrCkt0txnDsV4HeghgFo0A66SRay85CyvH
 XnXslOEauP39depPPUzAFCYcu9g6bOtMuA3WI=
X-Gm-Gg: ASbGncuzZXjCI+/EWxYKT8UNyDaue70NsEW1zP+7OR59VDqhbU1m4/mVirtXfVyv8Kn
 RFd2E30R6bhMwIscV3U9JuCmGkq/4B1QO8gxRyPBR6dpoC5gvd0tiJvEfvA2QsTbHATRxuxCpCK
 0cwTae17YGEn0hjV/xi12jNJTngfwFhHS/xg==
X-Received: by 2002:ad4:5c4b:0:b0:6fd:6e94:9dee with SMTP id
 6a1803df08f44-7001441b967mr158436246d6.41.1751314571525; 
 Mon, 30 Jun 2025 13:16:11 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEtmdj2D+O9Srdza04k/u+Sa8jB1047C0Xig330AXQ74aHU4LpCK0rYWZQSBHDvZ03UUK7rCpPYZp13/Fyif8k=
X-Received: by 2002:ad4:5c4b:0:b0:6fd:6e94:9dee with SMTP id
 6a1803df08f44-7001441b967mr158435806d6.41.1751314570838; Mon, 30 Jun 2025
 13:16:10 -0700 (PDT)
MIME-Version: 1.0
References: <20250621000343.2843347-1-lsandova@redhat.com>
 <20250630144533.33167057@crass-HP-ZBook-15-G2>
In-Reply-To: <20250630144533.33167057@crass-HP-ZBook-15-G2>
Date: Mon, 30 Jun 2025 14:15:59 -0600
X-Gm-Features: Ac12FXyGBZG9gHxY7nKgE-6pUJebNVzOtHOamNsuUcOhqek-ELezpQ57Nvv0aIQ
Message-ID: <CACF7NTgwSgJVuZHh5gX-PWbPXoq=6fSAWLwvTw8FU_zp8S8ztQ@mail.gmail.com>
Subject: Re: [PATCH v2] Create Containerfiles with required grub packages for
 development
To: development@efficientek.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oW_zJkH74ZdeCt9WMtMzHhVODo469pLe5wziLE48Lso_1751314572
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.237,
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
 Leo Sandoval via Grub-devel <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/mixed; boundary="===============3602260193645291921=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3602260193645291921==
Content-Type: multipart/alternative; boundary="000000000000e297160638cfb295"

--000000000000e297160638cfb295
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Jun 30, 2025 at 1:45=E2=80=AFPM Glenn Washburn <development@efficie=
ntek.com>
wrote:

> On Fri, 20 Jun 2025 18:03:41 -0600
> Leo Sandoval via Grub-devel <grub-devel@gnu.org> wrote:
>
> > Containers bring the ability to have ready-to-use environments and in
> > this case complete Fedora and Debian container files are described
> > containing all required packages for building and testing grub2.
> >
> > Once users manually build it, they can run the desired container, jump
> > into a setup ready for development. On the other hand, if users
> > prefer to use bare metal instead of a containerized environment, it is
> > still useful to have a file explicitly indicating the required packages=
.
>
> As noted there already is a list of packages in the INSTALL file. In
> contrast to Daniel, I actually prefer code as documentation, and have
> the INSTALL point to here. Or perhaps the container file can be
> modified to extract the list of packages from the INSTALL file (which,
> I imagine, would require a more machine readable format of the package
> list).
>

I will try following dkiper's suggestion but I am not 100% convience.

>
> >
> > Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> > ---
> > Some facts observed while creating and testing these containes:
> >
> > NOTE: all the below results are based on
> >
> >     root@a613d2d32efa:/grub# git log --oneline
> >     db506b3 (grafted, HEAD -> master, origin/master, origin/HEAD)
> gnulib/regexec: Fix resource leak
> >
> > * compilation time
> >
> > Done on my mostly idle-laptop (20 i7-12800H cores) so this is not reall=
y
> an isolated system, as any other benchmark,
> > do not trust too much on these numbers
> >
> > Debian:
> >     root@a613d2d32efa:/grub# time make &>/dev/null
> >
> >     real      1m15.486s
> >     user      0m51.869s
> >     sys               0m23.338s
> >
> > Fedora:
> >     [root@4eabb29f0ef2 grub]# time make &>/dev/null
> >
> >     real      1m18.679s
> >     user      0m51.352s
> >     sys               0m27.417s
> >
> >
> > * image sizes:
> >
> >     $ podman images | grep '\-grub'
> >     localhost/debian-grub                      latest      e789c1f8da26
> About a minute ago  2.34 GB
> >     localhost/fedora-grub                      latest      b2dd8ef96b85
> 15 minutes ago      2.04 GB
> >
> > so debian is a 'bit' heavier than fedora.
> >
> > * compilation issue
> >
> > Due to a more recent gcc version on Fedora compared to Debian,
> compilation failed on the Fedora container
> > with the following error (already reported but not yet at upstream)
> >
> >     lib/gnulib/base64.c:65:3: error: initializer-string for array of
> =E2=80=98char=E2=80=99 truncates NUL terminator but destination lacks =E2=
=80=98nonstring=E2=80=99 attribute
> (65 chars into 64 available) [-Werror=3Dunterminated-string-initializatio=
n]
> >        65 |
>  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
> >     |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >
> > whereas not observed in Debian. To fix the above, one can install b4 an=
d
> patch the repo
> >
> >     [root@4eabb29f0ef2 grub]# b4 shazam
> https://lore.kernel.org/grub-devel/20250618015826.270234-2-adhamilt@gmail=
.com/
> >     Grabbing thread from
> lore.kernel.org/all/20250618015826.270234-2-adhamilt@gmail.com/t.mbox.gz
> >     Checking for newer revisions
> >     Grabbing search results from lore.kernel.org
> >     Analyzing 6 messages in the thread
> >     Analyzing 3 code-review messages
> >     Checking attestation on all messages, may take a moment...
> >     ---
> >       =E2=9C=97 [PATCH v2 1/2] gnulib: Add patch to allow GRUB w/GCC-15=
 compile
> >         + Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com> (=E2=
=9C=97
> DKIM/ibm.com)
> >       =E2=9C=97 [PATCH v2 2/2] util/grub-protect: Correct uninit 'err' =
Variable
> >         + Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com> (=E2=
=9C=97
> DKIM/ibm.com)
> >       ---
> >       =E2=9C=97 BADSIG: DKIM/gmail.com
> >     ---
> >     Total patches: 2
> >     ---
> >     Applying: gnulib: Add patch to allow GRUB w/GCC-15 compile
> >     Applying: util/grub-protect: Correct uninit 'err' Variable
> >
> >
> > * make check results
> >
> > Debian:
> >
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >     Testsuite summary for GRUB 2.13
> >
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >     # TOTAL: 88
> >     # PASS:  64
> >     # SKIP:  3
> >     # XFAIL: 0
> >     # FAIL:  2
> >     # XPASS: 0
> >     # ERROR: 19
>
> This indicates that you're not properly running the tests. There should
> be no errors, IIRC. Look at the


That's what I expected also but that is not the case when running inside
these containers.


>
>
> >
> > Fedora:
> >
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >     Testsuite summary for GRUB 2.13
> >
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >     # TOTAL: 88
> >     # PASS:  63
> >     # SKIP:  3
> >     # XFAIL: 0
> >     # FAIL:  3
> >     # XPASS: 0
> >     # ERROR: 19
> >
> > In general, the same results in both distros.
> > ---
> >  container/Containerfile.debian | 56
> +++++++++++++++++++++++++++++++++++++++++
> >  container/Containerfile.fedora | 57
> ++++++++++++++++++++++++++++++++++++++++++
> >  container/README               | 22 ++++++++++++++++
> >  3 files changed, 135 insertions(+)
> >  create mode 100644 container/Containerfile.debian
> >  create mode 100644 container/Containerfile.fedora
> >  create mode 100644 container/README
> >
> > diff --git a/container/Containerfile.debian
> b/container/Containerfile.debian
> > new file mode 100644
> > index 0000000000..8906b2921e
> > --- /dev/null
> > +++ b/container/Containerfile.debian
> > @@ -0,0 +1,56 @@
> > +FROM debian
> > +
> > +# Install required packages for configuration & compilation & check
> > +RUN apt update -y  && \
> > +    apt install -y \
> > +        attr \
> > +        autoconf \
> > +        automake \
> > +        autopoint \
> > +        bison \
> > +        btrfs-progs \
> > +        cpio \
> > +        cryptsetup \
> > +        dosfstools \
> > +        e2fsprogs \
> > +        erofs-utils \
> > +        exfatprogs \
> > +        f2fs-tools \
> > +        flex \
> > +        gawk \
> > +        genromfs \
> > +        gettext \
> > +        git \
> > +        hfsplus \
> > +        jfsutils \
> > +        libtool \
> > +        lzop \
> > +        make \
> > +        mtools \
> > +        nilfs-tools \
> > +        ntfs-3g \
> > +        ovmf \
> > +        ovmf-ia32 \
> > +        parted \
> > +        patch \
> > +        pkg-config \
> > +        python3 \
> > +        qemu-efi-aarch64 \
> > +        qemu-efi-arm \
> > +        qemu-system \
> > +        squashfs-tools \
> > +        swtpm-tools \
> > +        tpm2-tools \
> > +        udftools \
> > +        unifont \
> > +        wamerican \
> > +        which \
> > +        xfonts-unifont \
> > +        xfsprogs \
> > +        xorriso \
> > +        zfs-fuse
> > +
> > +# clone tip of grub repository
> > +RUN git clone --depth 1 https://https.git.savannah.gnu.org/git/grub.gi=
t
> /grub
> > +
> > +WORKDIR /grub
> > diff --git a/container/Containerfile.fedora
> b/container/Containerfile.fedora
> > new file mode 100644
> > index 0000000000..e5b33bfd71
> > --- /dev/null
> > +++ b/container/Containerfile.fedora
> > @@ -0,0 +1,57 @@
> > +FROM registry.fedoraproject.org/fedora
> > +
> > +# Install required packages for configuration & compilation & check
> > +RUN dnf update -y && \
> > +    dnf install -y \
> > +        attr \
> > +        autoconf \
> > +        automake \
> > +        autopoint \
> > +        bison \
> > +        btrfs-progs \
> > +        cpio \
> > +        cryptsetup \
> > +        dosfstools \
> > +        e2fsprogs \
> > +        edk2-ovmf \
> > +        edk2-ovmf-ia32 \
> > +        erofs-utils \
> > +        exfatprogs \
> > +        f2fs-tools \
> > +        flex \
> > +        gawk \
> > +        genromfs \
> > +        gettext \
> > +        git \
> > +        hfsplus-tools \
> > +        jfsutils \
> > +        libtool \
> > +        lzop \
> > +        make \
> > +        mtools \
> > +        nilfs-utils \
> > +        ntfsprogs \
> > +        parted \
> > +        patch \
> > +        pkg-config \
> > +        python3 \
> > +        qemu-system-arm \
> > +        qemu-system-aarch64 \
> > +        qemu-system-riscv \
> > +        qemu-system-x86 \
> > +        squashfs-tools \
> > +        swtpm-tools \
> > +        tpm2-tools \
> > +        udftools \
> > +        unifont \
> > +        unifont-fonts \
> > +        which \
> > +        words \
> > +        xfsprogs \
> > +        xorriso \
> > +        zfs-fuse
> > +
> > +# clone tip of grub repository
> > +RUN git clone --depth 1 https://https.git.savannah.gnu.org/git/grub.gi=
t
> /grub
> > +
> > +WORKDIR /grub
> > diff --git a/container/README b/container/README
> > new file mode 100644
> > index 0000000000..be5e988b9d
> > --- /dev/null
> > +++ b/container/README
> > @@ -0,0 +1,22 @@
> > +install `podman` on your favorite distro then build it with
> > +
> > +$ podman build -t fedora-grub -f Containerfile.fedora .
> > +
> > +or in case you prefer Debian
> > +
> > +$ podman build -t debian-grub -f Containerfile.debian .
> > +
> > +once built, you can run/launch any of the above
> > +
> > +$ podman run -it fedora-grub
> > +
> > +or
> > +
> > +$ podman run -it debian-grub
> > +
> > +and execute the standard build/test commands inside it, e.g
> > +
>
> An issue I suspect unrelated to the errors is that you've not included
> step #2 nor #9 of the section "Building the GRUB" in the INSTALL file.
>

for step #2, grub code is based on a shallow clone so  the ./bootstrap
applies in this case.

for step #9, this is related to documentation,  and I can include on the
commit description


> Also it should be noted that this does not test non-native
> architectures.
>

good point.


>
> > +# ./bootstrap
> > +# ./configure
> > +# ./make
> > +# ./make check
>
> Would this series of commands leave residual files that can be seen
> upon a second invocation of the container? I have some build/test
> scripts that would probably be good for this script to leverage.
>

yes, build artifacts, I believe most of the stuff described on the
.gitignore

The image just contains the set of required packages and a shallow clone of
grub, so any command executed inside the container that results on new
files will be lost after exiting the environment, as any standard container=
.


> Glenn
>
> > \ No newline at end of file
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000000000000e297160638cfb295
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Jun 30,=
 2025 at 1:45=E2=80=AFPM Glenn Washburn &lt;<a href=3D"mailto:development@e=
fficientek.com">development@efficientek.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1p=
x solid rgb(204,204,204);padding-left:1ex">On Fri, 20 Jun 2025 18:03:41 -06=
00<br>
Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org" targe=
t=3D"_blank">grub-devel@gnu.org</a>&gt; wrote:<br>
<br>
&gt; Containers bring the ability to have ready-to-use environments and in<=
br>
&gt; this case complete Fedora and Debian container files are described<br>
&gt; containing all required packages for building and testing grub2.<br>
&gt; <br>
&gt; Once users manually build it, they can run the desired container, jump=
<br>
&gt; into a setup ready for development. On the other hand, if users<br>
&gt; prefer to use bare metal instead of a containerized environment, it is=
<br>
&gt; still useful to have a file explicitly indicating the required package=
s.<br>
<br>
As noted there already is a list of packages in the INSTALL file. In<br>
contrast to Daniel, I actually prefer code as documentation, and have<br>
the INSTALL point to here. Or perhaps the container file can be<br>
modified to extract the list of packages from the INSTALL file (which,<br>
I imagine, would require a more machine readable format of the package<br>
list).<br></blockquote><div><br></div><div>I will try following dkiper&#39;=
s suggestion but I am not 100% convience.=C2=A0</div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">
<br>
&gt; <br>
&gt; Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com"=
 target=3D"_blank">lsandova@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt; Some facts observed while creating and testing these containes:<br>
&gt; <br>
&gt; NOTE: all the below results are based on<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0root@a613d2d32efa:/grub# git log --oneline<br>
&gt;=C2=A0 =C2=A0 =C2=A0db506b3 (grafted, HEAD -&gt; master, origin/master,=
 origin/HEAD) gnulib/regexec: Fix resource leak<br>
&gt; <br>
&gt; * compilation time<br>
&gt; <br>
&gt; Done on my mostly idle-laptop (20 i7-12800H cores) so this is not real=
ly an isolated system, as any other benchmark,<br>
&gt; do not trust too much on these numbers<br>
&gt; <br>
&gt; Debian:<br>
&gt;=C2=A0 =C2=A0 =C2=A0root@a613d2d32efa:/grub# time make &amp;&gt;/dev/nu=
ll<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0real=C2=A0 =C2=A0 =C2=A0 1m15.486s<br>
&gt;=C2=A0 =C2=A0 =C2=A0user=C2=A0 =C2=A0 =C2=A0 0m51.869s<br>
&gt;=C2=A0 =C2=A0 =C2=A0sys=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A00m23.338s<br>
&gt; <br>
&gt; Fedora:<br>
&gt;=C2=A0 =C2=A0 =C2=A0[root@4eabb29f0ef2 grub]# time make &amp;&gt;/dev/n=
ull<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0real=C2=A0 =C2=A0 =C2=A0 1m18.679s<br>
&gt;=C2=A0 =C2=A0 =C2=A0user=C2=A0 =C2=A0 =C2=A0 0m51.352s<br>
&gt;=C2=A0 =C2=A0 =C2=A0sys=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A00m27.417s<br>
&gt; <br>
&gt; <br>
&gt; * image sizes:<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0$ podman images | grep &#39;\-grub&#39;<br>
&gt;=C2=A0 =C2=A0 =C2=A0localhost/debian-grub=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 latest=C2=A0 =C2=A0 =C2=A0=
 e789c1f8da26=C2=A0 About a minute ago=C2=A0 2.34 GB<br>
&gt;=C2=A0 =C2=A0 =C2=A0localhost/fedora-grub=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 latest=C2=A0 =C2=A0 =C2=A0=
 b2dd8ef96b85=C2=A0 15 minutes ago=C2=A0 =C2=A0 =C2=A0 2.04 GB<br>
&gt; <br>
&gt; so debian is a &#39;bit&#39; heavier than fedora.<br>
&gt; <br>
&gt; * compilation issue<br>
&gt; <br>
&gt; Due to a more recent gcc version on Fedora compared to Debian, compila=
tion failed on the Fedora container<br>
&gt; with the following error (already reported but not yet at upstream)<br=
>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0lib/gnulib/base64.c:65:3: error: initializer-string=
 for array of =E2=80=98char=E2=80=99 truncates NUL terminator but destinati=
on lacks =E2=80=98nonstring=E2=80=99 attribute (65 chars into 64 available)=
 [-Werror=3Dunterminated-string-initialization]<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 65 |=C2=A0 =C2=A0&quot;ABCDEFGHIJKLMNOPQRST=
UVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/&quot;;<br>
&gt;=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~~~~~<br>
&gt; <br>
&gt; whereas not observed in Debian. To fix the above, one can install b4 a=
nd patch the repo<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0[root@4eabb29f0ef2 grub]# b4 shazam <a href=3D"http=
s://lore.kernel.org/grub-devel/20250618015826.270234-2-adhamilt@gmail.com/"=
 rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.org/grub-devel/20=
250618015826.270234-2-adhamilt@gmail.com/</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0Grabbing thread from <a href=3D"http://lore.kernel.=
org/all/20250618015826.270234-2-adhamilt@gmail.com/t.mbox.gz" rel=3D"norefe=
rrer" target=3D"_blank">lore.kernel.org/all/20250618015826.270234-2-adhamil=
t@gmail.com/t.mbox.gz</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0Checking for newer revisions<br>
&gt;=C2=A0 =C2=A0 =C2=A0Grabbing search results from <a href=3D"http://lore=
.kernel.org" rel=3D"noreferrer" target=3D"_blank">lore.kernel.org</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0Analyzing 6 messages in the thread<br>
&gt;=C2=A0 =C2=A0 =C2=A0Analyzing 3 code-review messages<br>
&gt;=C2=A0 =C2=A0 =C2=A0Checking attestation on all messages, may take a mo=
ment...<br>
&gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=9C=97 [PATCH v2 1/2] gnulib: Add patch t=
o allow GRUB w/GCC-15 compile<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ Reviewed-by: Sudhakar Kuppusamy &lt=
;<a href=3D"mailto:sudhakar@linux.ibm.com" target=3D"_blank">sudhakar@linux=
.ibm.com</a>&gt; (=E2=9C=97 DKIM/<a href=3D"http://ibm.com" rel=3D"noreferr=
er" target=3D"_blank">ibm.com</a>)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=9C=97 [PATCH v2 2/2] util/grub-protect: =
Correct uninit &#39;err&#39; Variable<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ Reviewed-by: Sudhakar Kuppusamy &lt=
;<a href=3D"mailto:sudhakar@linux.ibm.com" target=3D"_blank">sudhakar@linux=
.ibm.com</a>&gt; (=E2=9C=97 DKIM/<a href=3D"http://ibm.com" rel=3D"noreferr=
er" target=3D"_blank">ibm.com</a>)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=9C=97 BADSIG: DKIM/<a href=3D"http://gma=
il.com" rel=3D"noreferrer" target=3D"_blank">gmail.com</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt;=C2=A0 =C2=A0 =C2=A0Total patches: 2<br>
&gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt;=C2=A0 =C2=A0 =C2=A0Applying: gnulib: Add patch to allow GRUB w/GCC-15 =
compile<br>
&gt;=C2=A0 =C2=A0 =C2=A0Applying: util/grub-protect: Correct uninit &#39;er=
r&#39; Variable<br>
&gt; <br>
&gt; <br>
&gt; * make check results<br>
&gt; <br>
&gt; Debian:<br>
&gt;=C2=A0 =C2=A0 =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
&gt;=C2=A0 =C2=A0 =C2=A0Testsuite summary for GRUB 2.13<br>
&gt;=C2=A0 =C2=A0 =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
&gt;=C2=A0 =C2=A0 =C2=A0# TOTAL: 88<br>
&gt;=C2=A0 =C2=A0 =C2=A0# PASS:=C2=A0 64<br>
&gt;=C2=A0 =C2=A0 =C2=A0# SKIP:=C2=A0 3<br>
&gt;=C2=A0 =C2=A0 =C2=A0# XFAIL: 0<br>
&gt;=C2=A0 =C2=A0 =C2=A0# FAIL:=C2=A0 2<br>
&gt;=C2=A0 =C2=A0 =C2=A0# XPASS: 0<br>
&gt;=C2=A0 =C2=A0 =C2=A0# ERROR: 19<br>
<br>
This indicates that you&#39;re not properly running the tests. There should=
<br>
be no errors, IIRC. Look at the</blockquote><div><br></div><div>That&#39;s =
what I expected also but that is not the case when running inside these con=
tainers.=C2=A0</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddin=
g-left:1ex"> <br>
<br>
&gt; <br>
&gt; Fedora:<br>
&gt;=C2=A0 =C2=A0 =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
&gt;=C2=A0 =C2=A0 =C2=A0Testsuite summary for GRUB 2.13<br>
&gt;=C2=A0 =C2=A0 =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
&gt;=C2=A0 =C2=A0 =C2=A0# TOTAL: 88<br>
&gt;=C2=A0 =C2=A0 =C2=A0# PASS:=C2=A0 63<br>
&gt;=C2=A0 =C2=A0 =C2=A0# SKIP:=C2=A0 3<br>
&gt;=C2=A0 =C2=A0 =C2=A0# XFAIL: 0<br>
&gt;=C2=A0 =C2=A0 =C2=A0# FAIL:=C2=A0 3<br>
&gt;=C2=A0 =C2=A0 =C2=A0# XPASS: 0<br>
&gt;=C2=A0 =C2=A0 =C2=A0# ERROR: 19<br>
&gt; <br>
&gt; In general, the same results in both distros.<br>
&gt; ---<br>
&gt;=C2=A0 container/Containerfile.debian | 56 ++++++++++++++++++++++++++++=
+++++++++++++<br>
&gt;=C2=A0 container/Containerfile.fedora | 57 ++++++++++++++++++++++++++++=
++++++++++++++<br>
&gt;=C2=A0 container/README=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0| 22 ++++++++++++++++<br>
&gt;=C2=A0 3 files changed, 135 insertions(+)<br>
&gt;=C2=A0 create mode 100644 container/Containerfile.debian<br>
&gt;=C2=A0 create mode 100644 container/Containerfile.fedora<br>
&gt;=C2=A0 create mode 100644 container/README<br>
&gt; <br>
&gt; diff --git a/container/Containerfile.debian b/container/Containerfile.=
debian<br>
&gt; new file mode 100644<br>
&gt; index 0000000000..8906b2921e<br>
&gt; --- /dev/null<br>
&gt; +++ b/container/Containerfile.debian<br>
&gt; @@ -0,0 +1,56 @@<br>
&gt; +FROM debian<br>
&gt; +<br>
&gt; +# Install required packages for configuration &amp; compilation &amp;=
 check<br>
&gt; +RUN apt update -y=C2=A0 &amp;&amp; \<br>
&gt; +=C2=A0 =C2=A0 apt install -y \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 attr \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 autoconf \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 automake \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 autopoint \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 bison \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 btrfs-progs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 cpio \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 cryptsetup \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 dosfstools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 e2fsprogs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 erofs-utils \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 exfatprogs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 f2fs-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 flex \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 gawk \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 genromfs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 gettext \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 git \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 hfsplus \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 jfsutils \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 libtool \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 lzop \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 make \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 mtools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 nilfs-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ntfs-3g \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ovmf \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ovmf-ia32 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 parted \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 patch \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkg-config \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-efi-aarch64 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-efi-arm \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 squashfs-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 swtpm-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 tpm2-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 udftools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 wamerican \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 which \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xfonts-unifont \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xfsprogs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xorriso \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 zfs-fuse<br>
&gt; +<br>
&gt; +# clone tip of grub repository<br>
&gt; +RUN git clone --depth 1 <a href=3D"https://https.git.savannah.gnu.org=
/git/grub.git" rel=3D"noreferrer" target=3D"_blank">https://https.git.savan=
nah.gnu.org/git/grub.git</a> /grub<br>
&gt; +<br>
&gt; +WORKDIR /grub<br>
&gt; diff --git a/container/Containerfile.fedora b/container/Containerfile.=
fedora<br>
&gt; new file mode 100644<br>
&gt; index 0000000000..e5b33bfd71<br>
&gt; --- /dev/null<br>
&gt; +++ b/container/Containerfile.fedora<br>
&gt; @@ -0,0 +1,57 @@<br>
&gt; +FROM <a href=3D"http://registry.fedoraproject.org/fedora" rel=3D"nore=
ferrer" target=3D"_blank">registry.fedoraproject.org/fedora</a><br>
&gt; +<br>
&gt; +# Install required packages for configuration &amp; compilation &amp;=
 check<br>
&gt; +RUN dnf update -y &amp;&amp; \<br>
&gt; +=C2=A0 =C2=A0 dnf install -y \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 attr \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 autoconf \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 automake \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 autopoint \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 bison \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 btrfs-progs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 cpio \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 cryptsetup \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 dosfstools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 e2fsprogs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 edk2-ovmf \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 edk2-ovmf-ia32 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 erofs-utils \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 exfatprogs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 f2fs-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 flex \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 gawk \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 genromfs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 gettext \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 git \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 hfsplus-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 jfsutils \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 libtool \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 lzop \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 make \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 mtools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 nilfs-utils \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ntfsprogs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 parted \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 patch \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkg-config \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-arm \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-aarch64 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-riscv \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-x86 \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 squashfs-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 swtpm-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 tpm2-tools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 udftools \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont-fonts \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 which \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 words \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xfsprogs \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xorriso \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 zfs-fuse<br>
&gt; +<br>
&gt; +# clone tip of grub repository<br>
&gt; +RUN git clone --depth 1 <a href=3D"https://https.git.savannah.gnu.org=
/git/grub.git" rel=3D"noreferrer" target=3D"_blank">https://https.git.savan=
nah.gnu.org/git/grub.git</a> /grub<br>
&gt; +<br>
&gt; +WORKDIR /grub<br>
&gt; diff --git a/container/README b/container/README<br>
&gt; new file mode 100644<br>
&gt; index 0000000000..be5e988b9d<br>
&gt; --- /dev/null<br>
&gt; +++ b/container/README<br>
&gt; @@ -0,0 +1,22 @@<br>
&gt; +install `podman` on your favorite distro then build it with<br>
&gt; +<br>
&gt; +$ podman build -t fedora-grub -f Containerfile.fedora .<br>
&gt; +<br>
&gt; +or in case you prefer Debian<br>
&gt; +<br>
&gt; +$ podman build -t debian-grub -f Containerfile.debian .<br>
&gt; +<br>
&gt; +once built, you can run/launch any of the above<br>
&gt; +<br>
&gt; +$ podman run -it fedora-grub<br>
&gt; +<br>
&gt; +or<br>
&gt; +<br>
&gt; +$ podman run -it debian-grub<br>
&gt; +<br>
&gt; +and execute the standard build/test commands inside it, e.g<br>
&gt; +<br>
<br>
An issue I suspect unrelated to the errors is that you&#39;ve not included<=
br>
step #2 nor #9 of the section &quot;Building the GRUB&quot; in the INSTALL =
file.<br></blockquote><div><br></div><div>for step #2, grub code is based o=
n a shallow clone so=C2=A0 the ./bootstrap applies in this case.</div><div>=
<br></div><div>for step #9, this is related to documentation,=C2=A0 and I c=
an include on the commit description</div><div>=C2=A0</div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex">
Also it should be noted that this does not test non-native<br>
architectures.<br></blockquote><div><br></div><div>good point.=C2=A0</div><=
div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
&gt; +# ./bootstrap<br>
&gt; +# ./configure<br>
&gt; +# ./make<br>
&gt; +# ./make check<br>
<br>
Would this series of commands leave residual files that can be seen<br>
upon a second invocation of the container? I have some build/test<br>
scripts that would probably be good for this script to leverage.<br></block=
quote><div><br></div><div>yes, build artifacts, I believe most of the stuff=
 described on the .gitignore=C2=A0</div><div><br></div><div>The image just =
contains the set of required packages and a shallow clone of grub, so any c=
ommand executed inside the container that results on new files will be lost=
 after exiting the environment, as any standard container.</div><div><br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bor=
der-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Glenn<br>
<br>
&gt; \ No newline at end of file<br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
</blockquote></div></div>

--000000000000e297160638cfb295--



--===============3602260193645291921==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3602260193645291921==--


