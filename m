Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 65043C83F0A
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 16:58:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZY6c-0003dr-Az; Wed, 09 Jul 2025 12:57:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uZY4j-0002gR-UW
 for grub-devel@gnu.org; Wed, 09 Jul 2025 12:55:18 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uZY4f-0004Ci-CW
 for grub-devel@gnu.org; Wed, 09 Jul 2025 12:55:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1752080109;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=0yIRolf3bwsdRM6/K+pLLHWrL2hNi9aHt11r4FKLokw=;
 b=CW7ZyCcWVVJCKpsjMKqyDh+tpmTSYn2P2SiwHOJfFuXlMJc88YJQsTI6snc3ueGIfqPWxq
 65xjapXuaMQdi3rpHT9S9ZG7PbGwFfxWbGU2Oj1GewVNpK3QNn9haE1+eCS6xkxoy1MU0c
 UbyUylU0I52H/eESafPTeqlfKDAwjuA=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-144-mCVWFp7_MDaP7gltj-byGg-1; Wed, 09 Jul 2025 12:55:08 -0400
X-MC-Unique: mCVWFp7_MDaP7gltj-byGg-1
X-Mimecast-MFC-AGG-ID: mCVWFp7_MDaP7gltj-byGg_1752080107
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-4a9e1de6f5cso2534861cf.1
 for <grub-devel@gnu.org>; Wed, 09 Jul 2025 09:55:07 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752080107; x=1752684907;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=0yIRolf3bwsdRM6/K+pLLHWrL2hNi9aHt11r4FKLokw=;
 b=K9Vw07Bh+dEmWmaWnW3oipppUwYxLiDgcDBLyEnpFh/1PcsVbxdZbB1pRigOD105ku
 TtKTzvdg2rPpuClCMfZFj/jkenPschRpUI9m2fm9RYRr+YiNApDPcZ5cdIVSs3NrbZpz
 MkwptZYL75hznz/1q7AZs09Tb9S5i7sOqrX6Gh5Jq5F0WLLeRm0Oqs/gXi+zL2zq5f8d
 qh/1Tz8/XydFRT89CJVGx7eIqEn3nQz8sL4ZWmYB5bytfoIzjZjiZyrP2qVoY5cOTQ+O
 qEeAoGNIdrCF/mMlOk1flW9kMs3LbWeuXw/ycsDy4bpV4dTADdEVgulxX1Bdx0pSI16f
 pA4w==
X-Gm-Message-State: AOJu0YzwhnELkrIxljO2kaS2Y4orvtCbTf6QrmDWuhRlUNSHs1vhOQ3r
 uNCdC/zXmsmTBkebiBJnmue06wUneRVBIWJNGT7wajS7fhDK7M5CBw2fKwCzUEWtOTmWV1rP+Pa
 7GBnZqFGpOEaRcz2i0CjALRsBC/WCCyA4wNqbi/atfy0VzE3CnNV7foYZggJ0UTjiqvo7uvkvy5
 tMKkWjvVRx2Zu6Bm6bvZb3SgLJayc=
X-Gm-Gg: ASbGncsFQ7SFZmn/EU8BmA6gu+fOtJTLBvrbOZuD+2VrLVcYuxRiqdtyxsxjVmTubOU
 UuzARzm5vuxGHx3qkZKKwiGA9WKYE8++T0+SgszkZHNbonGboAR/3UGsOcBYP59HNYRNrLGK9o4
 fT9NWoWKxAcZuRb3jXcC6NT19o8uiir5/uhD4=
X-Received: by 2002:a05:6214:c81:b0:6fd:75ef:3dc3 with SMTP id
 6a1803df08f44-7048ba2e982mr52331856d6.28.1752080107162; 
 Wed, 09 Jul 2025 09:55:07 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IELrQwk66SIZ7jAjN7s/4OXxIq50eGkBqr1M0FbNEr7NnAhjrmDxbk2cNyKrUgy7ZkUZK9cFZApnaECRQhc2J4=
X-Received: by 2002:a05:6214:c81:b0:6fd:75ef:3dc3 with SMTP id
 6a1803df08f44-7048ba2e982mr52331176d6.28.1752080106540; Wed, 09 Jul 2025
 09:55:06 -0700 (PDT)
MIME-Version: 1.0
References: <20250621000343.2843347-1-lsandova@redhat.com>
 <20250630144533.33167057@crass-HP-ZBook-15-G2>
 <CACF7NTgwSgJVuZHh5gX-PWbPXoq=6fSAWLwvTw8FU_zp8S8ztQ@mail.gmail.com>
 <20250708202411.04f5c752@crass-HP-ZBook-15-G2>
In-Reply-To: <20250708202411.04f5c752@crass-HP-ZBook-15-G2>
Date: Wed, 9 Jul 2025 10:54:54 -0600
X-Gm-Features: Ac12FXy8mjOH6anWY4yME-F3vMBrG9NYRGNE87HI_lByEpra3jHUngydzudPdkI
Message-ID: <CACF7NTgcJrziney0DsSqKSk6-GDrkJqvyXwAD6F9Ai5Uzes1vg@mail.gmail.com>
Subject: Re: [PATCH v2] Create Containerfiles with required grub packages for
 development
To: development@efficientek.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BMhvwRYEIWyYrDZXxZKRbiTlhX6HCF67MNWMRU8lYRk_1752080107
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============6477116971284160284=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6477116971284160284==
Content-Type: multipart/alternative; boundary="0000000000005e6ccf063981f088"

--0000000000005e6ccf063981f088
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 8, 2025 at 7:26=E2=80=AFPM Glenn Washburn <development@efficien=
tek.com>
wrote:

> On Mon, 30 Jun 2025 14:15:59 -0600
> Leo Sandoval <lsandova@redhat.com> wrote:
>
> > On Mon, Jun 30, 2025 at 1:45=E2=80=AFPM Glenn Washburn <
> development@efficientek.com>
> > wrote:
> >
> > > On Fri, 20 Jun 2025 18:03:41 -0600
> > > Leo Sandoval via Grub-devel <grub-devel@gnu.org> wrote:
> > >
> > > > Containers bring the ability to have ready-to-use environments and =
in
> > > > this case complete Fedora and Debian container files are described
> > > > containing all required packages for building and testing grub2.
> > > >
> > > > Once users manually build it, they can run the desired container,
> jump
> > > > into a setup ready for development. On the other hand, if users
> > > > prefer to use bare metal instead of a containerized environment, it
> is
> > > > still useful to have a file explicitly indicating the required
> packages.
> > >
> > > As noted there already is a list of packages in the INSTALL file. In
> > > contrast to Daniel, I actually prefer code as documentation, and have
> > > the INSTALL point to here. Or perhaps the container file can be
> > > modified to extract the list of packages from the INSTALL file (which=
,
> > > I imagine, would require a more machine readable format of the packag=
e
> > > list).
> > >
> >
> > I will try following dkiper's suggestion but I am not 100% convience.
> >
> > >
> > > >
> > > > Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> > > > ---
> > > > Some facts observed while creating and testing these containes:
> > > >
> > > > NOTE: all the below results are based on
> > > >
> > > >     root@a613d2d32efa:/grub# git log --oneline
> > > >     db506b3 (grafted, HEAD -> master, origin/master, origin/HEAD)
> > > gnulib/regexec: Fix resource leak
> > > >
> > > > * compilation time
> > > >
> > > > Done on my mostly idle-laptop (20 i7-12800H cores) so this is not
> really
> > > an isolated system, as any other benchmark,
> > > > do not trust too much on these numbers
> > > >
> > > > Debian:
> > > >     root@a613d2d32efa:/grub# time make &>/dev/null
> > > >
> > > >     real      1m15.486s
> > > >     user      0m51.869s
> > > >     sys               0m23.338s
> > > >
> > > > Fedora:
> > > >     [root@4eabb29f0ef2 grub]# time make &>/dev/null
> > > >
> > > >     real      1m18.679s
> > > >     user      0m51.352s
> > > >     sys               0m27.417s
> > > >
> > > >
> > > > * image sizes:
> > > >
> > > >     $ podman images | grep '\-grub'
> > > >     localhost/debian-grub                      latest
> e789c1f8da26
> > > About a minute ago  2.34 GB
> > > >     localhost/fedora-grub                      latest
> b2dd8ef96b85
> > > 15 minutes ago      2.04 GB
> > > >
> > > > so debian is a 'bit' heavier than fedora.
> > > >
> > > > * compilation issue
> > > >
> > > > Due to a more recent gcc version on Fedora compared to Debian,
> > > compilation failed on the Fedora container
> > > > with the following error (already reported but not yet at upstream)
> > > >
> > > >     lib/gnulib/base64.c:65:3: error: initializer-string for array o=
f
> > > =E2=80=98char=E2=80=99 truncates NUL terminator but destination lacks=
 =E2=80=98nonstring=E2=80=99
> attribute
> > > (65 chars into 64 available)
> [-Werror=3Dunterminated-string-initialization]
> > > >        65 |
> > >  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
> > > >     |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> > > >
> > > > whereas not observed in Debian. To fix the above, one can install b=
4
> and
> > > patch the repo
> > > >
> > > >     [root@4eabb29f0ef2 grub]# b4 shazam
> > >
> https://lore.kernel.org/grub-devel/20250618015826.270234-2-adhamilt@gmail=
.com/
> > > >     Grabbing thread from
> > >
> lore.kernel.org/all/20250618015826.270234-2-adhamilt@gmail.com/t.mbox.gz
> > > >     Checking for newer revisions
> > > >     Grabbing search results from lore.kernel.org
> > > >     Analyzing 6 messages in the thread
> > > >     Analyzing 3 code-review messages
> > > >     Checking attestation on all messages, may take a moment...
> > > >     ---
> > > >       =E2=9C=97 [PATCH v2 1/2] gnulib: Add patch to allow GRUB w/GC=
C-15
> compile
> > > >         + Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
> (=E2=9C=97
> > > DKIM/ibm.com)
> > > >       =E2=9C=97 [PATCH v2 2/2] util/grub-protect: Correct uninit 'e=
rr'
> Variable
> > > >         + Reviewed-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
> (=E2=9C=97
> > > DKIM/ibm.com)
> > > >       ---
> > > >       =E2=9C=97 BADSIG: DKIM/gmail.com
> > > >     ---
> > > >     Total patches: 2
> > > >     ---
> > > >     Applying: gnulib: Add patch to allow GRUB w/GCC-15 compile
> > > >     Applying: util/grub-protect: Correct uninit 'err' Variable
> > > >
> > > >
> > > > * make check results
> > > >
> > > > Debian:
> > > >
> > >
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> > > >     Testsuite summary for GRUB 2.13
> > > >
> > >
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> > > >     # TOTAL: 88
> > > >     # PASS:  64
> > > >     # SKIP:  3
> > > >     # XFAIL: 0
> > > >     # FAIL:  2
> > > >     # XPASS: 0
> > > >     # ERROR: 19
> > >
> > > This indicates that you're not properly running the tests. There shou=
ld
> > > be no errors, IIRC. Look at the
> >
> >
> > That's what I expected also but that is not the case when running insid=
e
> > these containers.
>
> I'm not sure I understand you. What is "not the case"? Please provide
> a list of the 19 tests which cause an ERROR. I realize this is not
> technically related to the building of the container and thus this
> patch. However, I'd like to figure out why there are tests erroring and
> what needs to be done to get them working. I suspect its the filesystem
> tests which require root. If so, does that mean podman doesn't do UID
> mapping, or is that something you need to enable in the container file?
>

I do not know. I did not spend much time digging into each error but let me
get them and share. BTW, you can also get them now that we have (well not
yet at upstream) containers. Perhaps this is worth another email thread.


>
> >
> >
> > >
> > >
> > > >
> > > > Fedora:
> > > >
> > >
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> > > >     Testsuite summary for GRUB 2.13
> > > >
> > >
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> > > >     # TOTAL: 88
> > > >     # PASS:  63
> > > >     # SKIP:  3
> > > >     # XFAIL: 0
> > > >     # FAIL:  3
> > > >     # XPASS: 0
> > > >     # ERROR: 19
> > > >
> > > > In general, the same results in both distros.
> > > > ---
> > > >  container/Containerfile.debian | 56
> > > +++++++++++++++++++++++++++++++++++++++++
> > > >  container/Containerfile.fedora | 57
> > > ++++++++++++++++++++++++++++++++++++++++++
> > > >  container/README               | 22 ++++++++++++++++
> > > >  3 files changed, 135 insertions(+)
> > > >  create mode 100644 container/Containerfile.debian
> > > >  create mode 100644 container/Containerfile.fedora
> > > >  create mode 100644 container/README
> > > >
> > > > diff --git a/container/Containerfile.debian
> > > b/container/Containerfile.debian
> > > > new file mode 100644
> > > > index 0000000000..8906b2921e
> > > > --- /dev/null
> > > > +++ b/container/Containerfile.debian
> > > > @@ -0,0 +1,56 @@
> > > > +FROM debian
> > > > +
> > > > +# Install required packages for configuration & compilation & chec=
k
> > > > +RUN apt update -y  && \
> > > > +    apt install -y \
> > > > +        attr \
> > > > +        autoconf \
> > > > +        automake \
> > > > +        autopoint \
> > > > +        bison \
> > > > +        btrfs-progs \
> > > > +        cpio \
> > > > +        cryptsetup \
> > > > +        dosfstools \
> > > > +        e2fsprogs \
> > > > +        erofs-utils \
> > > > +        exfatprogs \
> > > > +        f2fs-tools \
> > > > +        flex \
> > > > +        gawk \
> > > > +        genromfs \
> > > > +        gettext \
> > > > +        git \
> > > > +        hfsplus \
> > > > +        jfsutils \
> > > > +        libtool \
> > > > +        lzop \
> > > > +        make \
> > > > +        mtools \
> > > > +        nilfs-tools \
> > > > +        ntfs-3g \
> > > > +        ovmf \
> > > > +        ovmf-ia32 \
> > > > +        parted \
> > > > +        patch \
> > > > +        pkg-config \
> > > > +        python3 \
> > > > +        qemu-efi-aarch64 \
> > > > +        qemu-efi-arm \
> > > > +        qemu-system \
> > > > +        squashfs-tools \
> > > > +        swtpm-tools \
> > > > +        tpm2-tools \
> > > > +        udftools \
> > > > +        unifont \
> > > > +        wamerican \
> > > > +        which \
> > > > +        xfonts-unifont \
> > > > +        xfsprogs \
> > > > +        xorriso \
> > > > +        zfs-fuse
> > > > +
> > > > +# clone tip of grub repository
> > > > +RUN git clone --depth 1
> https://https.git.savannah.gnu.org/git/grub.git
> > > /grub
> > > > +
> > > > +WORKDIR /grub
> > > > diff --git a/container/Containerfile.fedora
> > > b/container/Containerfile.fedora
> > > > new file mode 100644
> > > > index 0000000000..e5b33bfd71
> > > > --- /dev/null
> > > > +++ b/container/Containerfile.fedora
> > > > @@ -0,0 +1,57 @@
> > > > +FROM registry.fedoraproject.org/fedora
> > > > +
> > > > +# Install required packages for configuration & compilation & chec=
k
> > > > +RUN dnf update -y && \
> > > > +    dnf install -y \
> > > > +        attr \
> > > > +        autoconf \
> > > > +        automake \
> > > > +        autopoint \
> > > > +        bison \
> > > > +        btrfs-progs \
> > > > +        cpio \
> > > > +        cryptsetup \
> > > > +        dosfstools \
> > > > +        e2fsprogs \
> > > > +        edk2-ovmf \
> > > > +        edk2-ovmf-ia32 \
> > > > +        erofs-utils \
> > > > +        exfatprogs \
> > > > +        f2fs-tools \
> > > > +        flex \
> > > > +        gawk \
> > > > +        genromfs \
> > > > +        gettext \
> > > > +        git \
> > > > +        hfsplus-tools \
> > > > +        jfsutils \
> > > > +        libtool \
> > > > +        lzop \
> > > > +        make \
> > > > +        mtools \
> > > > +        nilfs-utils \
> > > > +        ntfsprogs \
> > > > +        parted \
> > > > +        patch \
> > > > +        pkg-config \
> > > > +        python3 \
> > > > +        qemu-system-arm \
> > > > +        qemu-system-aarch64 \
> > > > +        qemu-system-riscv \
> > > > +        qemu-system-x86 \
> > > > +        squashfs-tools \
> > > > +        swtpm-tools \
> > > > +        tpm2-tools \
> > > > +        udftools \
> > > > +        unifont \
> > > > +        unifont-fonts \
> > > > +        which \
> > > > +        words \
> > > > +        xfsprogs \
> > > > +        xorriso \
> > > > +        zfs-fuse
> > > > +
> > > > +# clone tip of grub repository
> > > > +RUN git clone --depth 1
> https://https.git.savannah.gnu.org/git/grub.git
> > > /grub
> > > > +
> > > > +WORKDIR /grub
> > > > diff --git a/container/README b/container/README
> > > > new file mode 100644
> > > > index 0000000000..be5e988b9d
> > > > --- /dev/null
> > > > +++ b/container/README
> > > > @@ -0,0 +1,22 @@
> > > > +install `podman` on your favorite distro then build it with
> > > > +
> > > > +$ podman build -t fedora-grub -f Containerfile.fedora .
> > > > +
> > > > +or in case you prefer Debian
> > > > +
> > > > +$ podman build -t debian-grub -f Containerfile.debian .
> > > > +
> > > > +once built, you can run/launch any of the above
> > > > +
> > > > +$ podman run -it fedora-grub
> > > > +
> > > > +or
> > > > +
> > > > +$ podman run -it debian-grub
> > > > +
> > > > +and execute the standard build/test commands inside it, e.g
> > > > +
> > >
> > > An issue I suspect unrelated to the errors is that you've not include=
d
> > > step #2 nor #9 of the section "Building the GRUB" in the INSTALL file=
.
> > >
> >
> > for step #2, grub code is based on a shallow clone so  the ./bootstrap
> > applies in this case.
>
> Not sure which INSTALL version you're reading, but the one I'm looking
> at has ./bootstrap as #3. #2 is "If you want translations type
> `./linguas.sh'" It would be useful to add this because its commonly
> forgotten.
>

you are right. I missed that step, I will document it in the next series
bump.


>
> Glenn
>
> >
> > for step #9, this is related to documentation,  and I can include on th=
e
> > commit description
> >
> >
> > > Also it should be noted that this does not test non-native
> > > architectures.
> > >
> >
> > good point.
> >
> >
> > >
> > > > +# ./bootstrap
> > > > +# ./configure
> > > > +# ./make
> > > > +# ./make check
> > >
> > > Would this series of commands leave residual files that can be seen
> > > upon a second invocation of the container? I have some build/test
> > > scripts that would probably be good for this script to leverage.
> > >
> >
> > yes, build artifacts, I believe most of the stuff described on the
> > .gitignore
> >
> > The image just contains the set of required packages and a shallow clon=
e
> of
> > grub, so any command executed inside the container that results on new
> > files will be lost after exiting the environment, as any standard
> container.
> >
> >
> > > Glenn
> > >
> > > > \ No newline at end of file
> > > >
> > > >
> > > > _______________________________________________
> > > > Grub-devel mailing list
> > > > Grub-devel@gnu.org
> > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> > >
>
>

--0000000000005e6ccf063981f088
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Jul 8, =
2025 at 7:26=E2=80=AFPM Glenn Washburn &lt;<a href=3D"mailto:development@ef=
ficientek.com">development@efficientek.com</a>&gt; wrote:<br></div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex">On Mon, 30 Jun 2025 14:15:59 -060=
0<br>
Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" target=3D"_blank">l=
sandova@redhat.com</a>&gt; wrote:<br>
<br>
&gt; On Mon, Jun 30, 2025 at 1:45=E2=80=AFPM Glenn Washburn &lt;<a href=3D"=
mailto:development@efficientek.com" target=3D"_blank">development@efficient=
ek.com</a>&gt;<br>
&gt; wrote:<br>
&gt; <br>
&gt; &gt; On Fri, 20 Jun 2025 18:03:41 -0600<br>
&gt; &gt; Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.=
org" target=3D"_blank">grub-devel@gnu.org</a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; &gt; Containers bring the ability to have ready-to-use environmen=
ts and in<br>
&gt; &gt; &gt; this case complete Fedora and Debian container files are des=
cribed<br>
&gt; &gt; &gt; containing all required packages for building and testing gr=
ub2.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Once users manually build it, they can run the desired conta=
iner, jump<br>
&gt; &gt; &gt; into a setup ready for development. On the other hand, if us=
ers<br>
&gt; &gt; &gt; prefer to use bare metal instead of a containerized environm=
ent, it is<br>
&gt; &gt; &gt; still useful to have a file explicitly indicating the requir=
ed packages.<br>
&gt; &gt;<br>
&gt; &gt; As noted there already is a list of packages in the INSTALL file.=
 In<br>
&gt; &gt; contrast to Daniel, I actually prefer code as documentation, and =
have<br>
&gt; &gt; the INSTALL point to here. Or perhaps the container file can be<b=
r>
&gt; &gt; modified to extract the list of packages from the INSTALL file (w=
hich,<br>
&gt; &gt; I imagine, would require a more machine readable format of the pa=
ckage<br>
&gt; &gt; list).<br>
&gt; &gt;<br>
&gt; <br>
&gt; I will try following dkiper&#39;s suggestion but I am not 100% convien=
ce.<br>
&gt; <br>
&gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@r=
edhat.com" target=3D"_blank">lsandova@redhat.com</a>&gt;<br>
&gt; &gt; &gt; ---<br>
&gt; &gt; &gt; Some facts observed while creating and testing these contain=
es:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; NOTE: all the below results are based on<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0root@a613d2d32efa:/grub# git log --onelin=
e<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0db506b3 (grafted, HEAD -&gt; master, orig=
in/master, origin/HEAD)<br>
&gt; &gt; gnulib/regexec: Fix resource leak<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; * compilation time<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Done on my mostly idle-laptop (20 i7-12800H cores) so this i=
s not really<br>
&gt; &gt; an isolated system, as any other benchmark,<br>
&gt; &gt; &gt; do not trust too much on these numbers<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Debian:<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0root@a613d2d32efa:/grub# time make &amp;&=
gt;/dev/null<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0real=C2=A0 =C2=A0 =C2=A0 1m15.486s<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0user=C2=A0 =C2=A0 =C2=A0 0m51.869s<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0sys=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A00m23.338s<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Fedora:<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0[root@4eabb29f0ef2 grub]# time make &amp;=
&gt;/dev/null<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0real=C2=A0 =C2=A0 =C2=A0 1m18.679s<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0user=C2=A0 =C2=A0 =C2=A0 0m51.352s<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0sys=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A00m27.417s<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; * image sizes:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0$ podman images | grep &#39;\-grub&#39;<b=
r>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0localhost/debian-grub=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 latest=C2=A0 =C2=
=A0 =C2=A0 e789c1f8da26<br>
&gt; &gt; About a minute ago=C2=A0 2.34 GB<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0localhost/fedora-grub=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 latest=C2=A0 =C2=
=A0 =C2=A0 b2dd8ef96b85<br>
&gt; &gt; 15 minutes ago=C2=A0 =C2=A0 =C2=A0 2.04 GB<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; so debian is a &#39;bit&#39; heavier than fedora.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; * compilation issue<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Due to a more recent gcc version on Fedora compared to Debia=
n,<br>
&gt; &gt; compilation failed on the Fedora container<br>
&gt; &gt; &gt; with the following error (already reported but not yet at up=
stream)<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0lib/gnulib/base64.c:65:3: error: initiali=
zer-string for array of<br>
&gt; &gt; =E2=80=98char=E2=80=99 truncates NUL terminator but destination l=
acks =E2=80=98nonstring=E2=80=99 attribute<br>
&gt; &gt; (65 chars into 64 available) [-Werror=3Dunterminated-string-initi=
alization]<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 65 |<br>
&gt; &gt;=C2=A0 &quot;ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0=
123456789+/&quot;;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0^~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~~~~~~~~~~~~~~~<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; whereas not observed in Debian. To fix the above, one can in=
stall b4 and<br>
&gt; &gt; patch the repo<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0[root@4eabb29f0ef2 grub]# b4 shazam<br>
&gt; &gt; <a href=3D"https://lore.kernel.org/grub-devel/20250618015826.2702=
34-2-adhamilt@gmail.com/" rel=3D"noreferrer" target=3D"_blank">https://lore=
.kernel.org/grub-devel/20250618015826.270234-2-adhamilt@gmail.com/</a><br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Grabbing thread from<br>
&gt; &gt; <a href=3D"http://lore.kernel.org/all/20250618015826.270234-2-adh=
amilt@gmail.com/t.mbox.gz" rel=3D"noreferrer" target=3D"_blank">lore.kernel=
.org/all/20250618015826.270234-2-adhamilt@gmail.com/t.mbox.gz</a><br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Checking for newer revisions<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Grabbing search results from <a href=3D"h=
ttp://lore.kernel.org" rel=3D"noreferrer" target=3D"_blank">lore.kernel.org=
</a><br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Analyzing 6 messages in the thread<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Analyzing 3 code-review messages<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Checking attestation on all messages, may=
 take a moment...<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=9C=97 [PATCH v2 1/2] gnulib: A=
dd patch to allow GRUB w/GCC-15 compile<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ Reviewed-by: Sudhakar Kup=
pusamy &lt;<a href=3D"mailto:sudhakar@linux.ibm.com" target=3D"_blank">sudh=
akar@linux.ibm.com</a>&gt; (=E2=9C=97<br>
&gt; &gt; DKIM/<a href=3D"http://ibm.com" rel=3D"noreferrer" target=3D"_bla=
nk">ibm.com</a>)<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=9C=97 [PATCH v2 2/2] util/grub=
-protect: Correct uninit &#39;err&#39; Variable<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ Reviewed-by: Sudhakar Kup=
pusamy &lt;<a href=3D"mailto:sudhakar@linux.ibm.com" target=3D"_blank">sudh=
akar@linux.ibm.com</a>&gt; (=E2=9C=97<br>
&gt; &gt; DKIM/<a href=3D"http://ibm.com" rel=3D"noreferrer" target=3D"_bla=
nk">ibm.com</a>)<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0---<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=9C=97 BADSIG: DKIM/<a href=3D"=
http://gmail.com" rel=3D"noreferrer" target=3D"_blank">gmail.com</a><br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Total patches: 2<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Applying: gnulib: Add patch to allow GRUB=
 w/GCC-15 compile<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Applying: util/grub-protect: Correct unin=
it &#39;err&#39; Variable<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; * make check results<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Debian:<br>
&gt; &gt; &gt;<br>
&gt; &gt;=C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Testsuite summary for GRUB 2.13<br>
&gt; &gt; &gt;<br>
&gt; &gt;=C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# TOTAL: 88<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# PASS:=C2=A0 64<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# SKIP:=C2=A0 3<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# XFAIL: 0<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# FAIL:=C2=A0 2<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# XPASS: 0<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# ERROR: 19<br>
&gt; &gt;<br>
&gt; &gt; This indicates that you&#39;re not properly running the tests. Th=
ere should<br>
&gt; &gt; be no errors, IIRC. Look at the<br>
&gt; <br>
&gt; <br>
&gt; That&#39;s what I expected also but that is not the case when running =
inside<br>
&gt; these containers.<br>
<br>
I&#39;m not sure I understand you. What is &quot;not the case&quot;? Please=
 provide<br>
a list of the 19 tests which cause an ERROR. I realize this is not<br>
technically related to the building of the container and thus this<br>
patch. However, I&#39;d like to figure out why there are tests erroring and=
<br>
what needs to be done to get them working. I suspect its the filesystem<br>
tests which require root. If so, does that mean podman doesn&#39;t do UID<b=
r>
mapping, or is that something you need to enable in the container file?<br>=
</blockquote><div><br></div><div>I do not know. I did not spend much time d=
igging into each error but let me get them and share. BTW, you can also get=
 them now that we have (well not yet at upstream) containers. Perhaps this =
is worth another email thread.</div><div>=C2=A0</div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">
<br>
&gt; <br>
&gt; <br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Fedora:<br>
&gt; &gt; &gt;<br>
&gt; &gt;=C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0Testsuite summary for GRUB 2.13<br>
&gt; &gt; &gt;<br>
&gt; &gt;=C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# TOTAL: 88<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# PASS:=C2=A0 63<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# SKIP:=C2=A0 3<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# XFAIL: 0<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# FAIL:=C2=A0 3<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# XPASS: 0<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0# ERROR: 19<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; In general, the same results in both distros.<br>
&gt; &gt; &gt; ---<br>
&gt; &gt; &gt;=C2=A0 container/Containerfile.debian | 56<br>
&gt; &gt; +++++++++++++++++++++++++++++++++++++++++<br>
&gt; &gt; &gt;=C2=A0 container/Containerfile.fedora | 57<br>
&gt; &gt; ++++++++++++++++++++++++++++++++++++++++++<br>
&gt; &gt; &gt;=C2=A0 container/README=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0| 22 ++++++++++++++++<br>
&gt; &gt; &gt;=C2=A0 3 files changed, 135 insertions(+)<br>
&gt; &gt; &gt;=C2=A0 create mode 100644 container/Containerfile.debian<br>
&gt; &gt; &gt;=C2=A0 create mode 100644 container/Containerfile.fedora<br>
&gt; &gt; &gt;=C2=A0 create mode 100644 container/README<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; diff --git a/container/Containerfile.debian<br>
&gt; &gt; b/container/Containerfile.debian<br>
&gt; &gt; &gt; new file mode 100644<br>
&gt; &gt; &gt; index 0000000000..8906b2921e<br>
&gt; &gt; &gt; --- /dev/null<br>
&gt; &gt; &gt; +++ b/container/Containerfile.debian<br>
&gt; &gt; &gt; @@ -0,0 +1,56 @@<br>
&gt; &gt; &gt; +FROM debian<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +# Install required packages for configuration &amp; compila=
tion &amp; check<br>
&gt; &gt; &gt; +RUN apt update -y=C2=A0 &amp;&amp; \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 apt install -y \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 attr \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 autoconf \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 automake \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 autopoint \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 bison \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 btrfs-progs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 cpio \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 cryptsetup \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 dosfstools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 e2fsprogs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 erofs-utils \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 exfatprogs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 f2fs-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 flex \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 gawk \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 genromfs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 gettext \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 git \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 hfsplus \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 jfsutils \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 libtool \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 lzop \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 make \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 mtools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 nilfs-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ntfs-3g \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ovmf \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ovmf-ia32 \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 parted \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 patch \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkg-config \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3 \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-efi-aarch64 \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-efi-arm \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 squashfs-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 swtpm-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 tpm2-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 udftools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 wamerican \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 which \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xfonts-unifont \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xfsprogs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xorriso \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 zfs-fuse<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +# clone tip of grub repository<br>
&gt; &gt; &gt; +RUN git clone --depth 1 <a href=3D"https://https.git.savann=
ah.gnu.org/git/grub.git" rel=3D"noreferrer" target=3D"_blank">https://https=
.git.savannah.gnu.org/git/grub.git</a><br>
&gt; &gt; /grub<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +WORKDIR /grub<br>
&gt; &gt; &gt; diff --git a/container/Containerfile.fedora<br>
&gt; &gt; b/container/Containerfile.fedora<br>
&gt; &gt; &gt; new file mode 100644<br>
&gt; &gt; &gt; index 0000000000..e5b33bfd71<br>
&gt; &gt; &gt; --- /dev/null<br>
&gt; &gt; &gt; +++ b/container/Containerfile.fedora<br>
&gt; &gt; &gt; @@ -0,0 +1,57 @@<br>
&gt; &gt; &gt; +FROM <a href=3D"http://registry.fedoraproject.org/fedora" r=
el=3D"noreferrer" target=3D"_blank">registry.fedoraproject.org/fedora</a><b=
r>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +# Install required packages for configuration &amp; compila=
tion &amp; check<br>
&gt; &gt; &gt; +RUN dnf update -y &amp;&amp; \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 dnf install -y \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 attr \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 autoconf \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 automake \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 autopoint \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 bison \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 btrfs-progs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 cpio \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 cryptsetup \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 dosfstools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 e2fsprogs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 edk2-ovmf \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 edk2-ovmf-ia32 \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 erofs-utils \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 exfatprogs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 f2fs-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 flex \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 gawk \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 genromfs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 gettext \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 git \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 hfsplus-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 jfsutils \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 libtool \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 lzop \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 make \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 mtools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 nilfs-utils \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ntfsprogs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 parted \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 patch \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkg-config \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3 \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-arm \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-aarch64 \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-riscv \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu-system-x86 \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 squashfs-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 swtpm-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 tpm2-tools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 udftools \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 unifont-fonts \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 which \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 words \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xfsprogs \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 xorriso \<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 zfs-fuse<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +# clone tip of grub repository<br>
&gt; &gt; &gt; +RUN git clone --depth 1 <a href=3D"https://https.git.savann=
ah.gnu.org/git/grub.git" rel=3D"noreferrer" target=3D"_blank">https://https=
.git.savannah.gnu.org/git/grub.git</a><br>
&gt; &gt; /grub<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +WORKDIR /grub<br>
&gt; &gt; &gt; diff --git a/container/README b/container/README<br>
&gt; &gt; &gt; new file mode 100644<br>
&gt; &gt; &gt; index 0000000000..be5e988b9d<br>
&gt; &gt; &gt; --- /dev/null<br>
&gt; &gt; &gt; +++ b/container/README<br>
&gt; &gt; &gt; @@ -0,0 +1,22 @@<br>
&gt; &gt; &gt; +install `podman` on your favorite distro then build it with=
<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +$ podman build -t fedora-grub -f Containerfile.fedora .<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +or in case you prefer Debian<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +$ podman build -t debian-grub -f Containerfile.debian .<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +once built, you can run/launch any of the above<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +$ podman run -it fedora-grub<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +or<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +$ podman run -it debian-grub<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +and execute the standard build/test commands inside it, e.g=
<br>
&gt; &gt; &gt; +<br>
&gt; &gt;<br>
&gt; &gt; An issue I suspect unrelated to the errors is that you&#39;ve not=
 included<br>
&gt; &gt; step #2 nor #9 of the section &quot;Building the GRUB&quot; in th=
e INSTALL file.<br>
&gt; &gt;<br>
&gt; <br>
&gt; for step #2, grub code is based on a shallow clone so=C2=A0 the ./boot=
strap<br>
&gt; applies in this case.<br>
<br>
Not sure which INSTALL version you&#39;re reading, but the one I&#39;m look=
ing<br>
at has ./bootstrap as #3. #2 is &quot;If you want translations type<br>
`./linguas.sh&#39;&quot; It would be useful to add this because its commonl=
y<br>
forgotten.<br></blockquote><div><br></div><div>you are right. I missed that=
 step, I will document it in the next series bump.</div><div>=C2=A0</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Glenn<br>
<br>
&gt; <br>
&gt; for step #9, this is related to documentation,=C2=A0 and I can include=
 on the<br>
&gt; commit description<br>
&gt; <br>
&gt; <br>
&gt; &gt; Also it should be noted that this does not test non-native<br>
&gt; &gt; architectures.<br>
&gt; &gt;<br>
&gt; <br>
&gt; good point.<br>
&gt; <br>
&gt; <br>
&gt; &gt;<br>
&gt; &gt; &gt; +# ./bootstrap<br>
&gt; &gt; &gt; +# ./configure<br>
&gt; &gt; &gt; +# ./make<br>
&gt; &gt; &gt; +# ./make check<br>
&gt; &gt;<br>
&gt; &gt; Would this series of commands leave residual files that can be se=
en<br>
&gt; &gt; upon a second invocation of the container? I have some build/test=
<br>
&gt; &gt; scripts that would probably be good for this script to leverage.<=
br>
&gt; &gt;<br>
&gt; <br>
&gt; yes, build artifacts, I believe most of the stuff described on the<br>
&gt; .gitignore<br>
&gt; <br>
&gt; The image just contains the set of required packages and a shallow clo=
ne of<br>
&gt; grub, so any command executed inside the container that results on new=
<br>
&gt; files will be lost after exiting the environment, as any standard cont=
ainer.<br>
&gt; <br>
&gt; <br>
&gt; &gt; Glenn<br>
&gt; &gt;<br>
&gt; &gt; &gt; \ No newline at end of file<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; _______________________________________________<br>
&gt; &gt; &gt; Grub-devel mailing list<br>
&gt; &gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub=
-devel@gnu.org</a><br>
&gt; &gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel=
" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listin=
fo/grub-devel</a><br>
&gt; &gt;<br>
&gt; &gt;<br>
<br>
</blockquote></div></div>

--0000000000005e6ccf063981f088--



--===============6477116971284160284==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6477116971284160284==--


