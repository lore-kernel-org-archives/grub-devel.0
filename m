Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D6CE3C3ABD7
	for <grub-devel@archiver.kernel.org>; Tue, 13 May 2025 14:18:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEqRl-0005bS-QH; Tue, 13 May 2025 10:17:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1uEqRe-0005Jj-4h
 for grub-devel@gnu.org; Tue, 13 May 2025 10:17:23 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1uEqRa-0005m0-NQ
 for grub-devel@gnu.org; Tue, 13 May 2025 10:17:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1747145830;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=BdbGDTub9C36FlloUwJGYOQy1EF24wq1p0LAEuraufY=;
 b=GrvSvp+/W9xCcOGvrjrXHWECpeS8AkaS6UPUwoz5+w9Hq+zkf4KyV/xEzcRTLi96CTYc9z
 RFl1cqhMCpd1Uo+fLdfxIJn94CZGfzwHJh5TdbLFdySktAOIQg/l7BOSmXXEKg+9oZw3j1
 BMXm1gWBOwLCH0zvmuylM2dm2jDcJAo=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-iQhu2-UEM763SOh1wOIzoQ-1; Tue, 13 May 2025 10:17:06 -0400
X-MC-Unique: iQhu2-UEM763SOh1wOIzoQ-1
X-Mimecast-MFC-AGG-ID: iQhu2-UEM763SOh1wOIzoQ_1747145825
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-22fb8cfff31so40249925ad.1
 for <grub-devel@gnu.org>; Tue, 13 May 2025 07:17:05 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747145825; x=1747750625;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=BdbGDTub9C36FlloUwJGYOQy1EF24wq1p0LAEuraufY=;
 b=GRQnugjRiH0Eb6YrL2BXvikgW7AOXR65XzamaleMqQhj0rbT/3L6xyoqPvUAu/WbpH
 9oFhTm288VQs/5ly0/Ux8PMPyCzgbBWceFEzEicQ7bwEF6yfVCXT1kuwTg4sunWKyXFO
 gU+Wkf2mzCAnVygCXUvfjYPPNAgGvwD/EAMwDk1DVPWBED7U8n5dHQXGNviBKUJAAhIR
 pTsIXTjHImlvXCRUy465XeSppnm9E/WO8eBrzy7zH3ciL+uMC0Ronc5NtxYhMxW24nsz
 B8MPgZTAb2U7tY/4GSPfQX5Ok0P52jFrXOKbigesBBHHdX8iTmdN1qRr8ldNK8Yl8+Us
 /ipQ==
X-Gm-Message-State: AOJu0YxIuewcIDviDlTWGDrTritJ4tdel4KyZDzowWLjH866ts0yppz5
 UYDPQBsbb8VQyW2KPU4N2TeeYKeIe5yOHP2V/0kC/inrfJV3PHgQPc/Jq+HDbeRTsIGDd6rp7lo
 idxNVrU94w1u8wZp921HEseBOrSniKbtiHz97TUNvgs2x36p1hT+XXcQ1twNhN64TfYNRP8EcCN
 BG/Kn8Oj7jk8l8J/50MhRyqDc=
X-Gm-Gg: ASbGncs6GihACMsUq87cUeelCVMPGPdHHMMqtaOy4OsagQTW4QQyK68dhmqTGdN2Qcr
 EfC1Xj4PiqmZiZF/Yc2PkTXxI4om78zsQIH1+V45Cyu2UMzUnoWmaXB+6xIHXwXtQ9bnl
X-Received: by 2002:a17:903:3bc5:b0:22e:364b:4f3e with SMTP id
 d9443c01a7336-22fc91a887cmr232912915ad.49.1747145824829; 
 Tue, 13 May 2025 07:17:04 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IE+2w3TPOZPZUJNd3hhqJOde3HsJ5TAeZeF0UabknXu0LF+jNQ6l9HMF7S7oa4YFaaYmIkrn6CWisiGe3oStMQ=
X-Received: by 2002:a17:903:3bc5:b0:22e:364b:4f3e with SMTP id
 d9443c01a7336-22fc91a887cmr232912495ad.49.1747145824322; Tue, 13 May 2025
 07:17:04 -0700 (PDT)
MIME-Version: 1.0
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
In-Reply-To: <20250326193242.703506-1-sudhakar@linux.ibm.com>
Date: Tue, 13 May 2025 16:16:52 +0200
X-Gm-Features: AX0GCFsFJ_1EuVuL7N1lrbgTOXOB6g8Xd4xhqodNvJYdTIjewO65nOFnPjAXu_U
Message-ID: <CA+tGYp587jm5RMwgE6hmQVO+yHV+VEouB0_jPi5kwrk-m3ENzA@mail.gmail.com>
Subject: Re: [PATCH v2 00/21] Appended Signature Secure Boot Support for
 PowerPC
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: S8qcpVIXpSSykBal5_AVKZjV_gsdfaI3ig9IXNKKxIc_1747145825
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.549,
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
From: Marta Lewandowska via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marta Lewandowska <mlewando@redhat.com>, grub-devel@gnu.org, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com
Content-Type: multipart/mixed; boundary="===============8046164797497809370=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8046164797497809370==
Content-Type: multipart/alternative; boundary="0000000000003aece9063505165d"

--0000000000003aece9063505165d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Red Hat has been carrying patches 1-13 of this set for like four years now.
We would be willing to test the remainder, with the hope that at least
those first 13 will get accepted sometime soon. Is that reasonable?

thanks,
marta

On Wed, Mar 26, 2025 at 8:33=E2=80=AFPM Sudhakar Kuppusamy <sudhakar@linux.=
ibm.com>
wrote:

> This patch set contains v2 of the consolidated version of the patch
> sets for secure boot using appended signatures on powerpc,
> rebased on top of git HEAD.
>
> The v1 series is at
> https://lists.gnu.org/archive/html/grub-devel/2024-12/msg00071.html
>
> Linux on Power LPAR secure boot ensures the integrity of the Linux boot
> stack. The hypervisor and partition firmware are part of the core root of
> trust. The partition firmware verifies the signature on the GRUB image
> before handing control to GRUB. Similarly, GRUB verifies the signature on
> the kernel image before booting the OS. This ensures that every image
> running at the boot time is verified and trusted. UEFI platforms relies
> on PECOFF based signature scheme. Since Power is not a UEFI platform, an
> alternative mechanism is needed. Power already uses appended signatures
> on the Linux Kernel, and is now extended to sign the grub as well.
>
> Linux on Power also allows multiple signers, and if any one of the
> signature passes, then the image passes the validation. Appended signatur=
e
> scheme uses CMS structure to contain signatures. On Power, the multiple
> signature support relies on the multiple signers features already support=
ed
> by CMS standards. It does require that all the signers should sign at the
> same time and are not allowed to add or remove the signatures randomly.
>
> By default, Linux LPAR secure boot uses static key management[1]. This
> means
> that each image embeds the keys it needs to verify the image it loads.
> For example, the keys used to verify the GRUB image are built into the
> firmware image. Similarly, the keys used for verifying the kernel image
> are built into the GRUB image. These are pre-defined keys and they cannot
> be modified at runtime. The drawback of this approach is that key rotatio=
ns
> results in both firmware and OS updates. This is where dynamic key
> management is useful.
>
> An admin can switch from static keys to dynamic keys by coordinating with
> Hardware Management Console(HMC) admin and enabling the required flags
> for the given LPAR.
>
> The dynamic key management relies on the Platform KeyStore(PKS)[2] storag=
e
> allocation for each LPAR with individually managed access controls to
> store sensitive information securely. Once switched to dynamic keys, HMC
> advertises this flag to the PowerVM, which then initializes the PKS
> with the default secvars. It also creates a variable SB_VERSION that
> represents the secure boot key management mode. The default secvars are
> used by Partition firmware, grub and the linux kernel to reads keys for
> verification. These secvars can be managed by user interface exposed via
> linux kernel. The linux kernel already supports this interface and
> it is available in the upstream kernel.
>
> This patchset adds the appended signature support both for signing and
> verification and the key management to the grub component. The whole
> patchset can be split into following four main parts:
>
> The series has following four main parts:
>
> 1.) Sign grub.elf with an appended signature. (Patches 1 - 3)
>
> These patches provide some infrastructure and documentation for
> signing grub's core.elf with a Linux-kernel-module style appended
> signature.
>
> An appended signature is a 'dumb' signature over the contents of a
> file. (It is distinct from schemes like Authenticode that are aware of
> the structure of the file and only sign certain parts.) The signature
> is wrapped in a PKCS#7 message, and is appended to the signed file
> along with some metadata and a magic string. The signatures are
> validated against a public key which is usually provided as an x509
> certificate.
>
> Because some platforms, such as powerpc-ieee1275, may load grub from a
> raw disk partition rather than a filesystem, we extend grub-install to
> add an ELF note that allows us to specify the size and location of the
> signature.
>
> 2.) Enable appended signature verification using builtin keys (Patches 4 =
-
> 10).
>
> Part of a secure boot chain is allowing grub to verify the boot
> kernel. For UEFI platforms, this is usually delegated to the
> shim. However, for platforms that do not implement UEFI, an
> alternative scheme is required.
>
> This part teaches grub how to verify Linux kernel-style appended
> signatures. Kernels on powerpc are already signed with this scheme and
> can be verified by IMA for kexec.
>
> As PKCS#7 messages and x509 certificates are both based on ASN.1, we
> import libtasn1 to parse them. Because ASN.1 isn't self-documenting,
> we import from GNUTLS the information we need to navigate their
> structure.
>
> This section is composed of the following patches:
>
>  - patch 4 is a small fix to allow persistent modules to work on the
>    emu target.
>
>  - patches 5 and 6 are small refactorings.
>
>  - patch 7 allows x509 certificates to be built in to the grub core
>    in much the same way as PGP keys.
>
>  - patch 8 brings in the code from GNUTLS that allows us to parse
>    PKCS#7 and x509 with libtasn1.
>
>  - patch 9 is our PKCS#7 and x509 parser. They're minimal and fairly
>    strict parsers that extract only the bits we need to verify the
>    signatures.
>
>  - patch 10 is the guts of the appended signature verifier. It uses
>    the verifier infrastructure like pgp, and adds a number of
>    user-friendly commands that mirror the pgp module.
>
>  - patch 11 adds tests, and patch 12 adds documentation.
>
> 3.) Enable lockdown if secure boot is enabled (Patch 13)
>
> If the 'ibm,secure-boot' property of the root node is 2 or greater,
> enter lockdown.The main appended signature module now tests for lockdown =
to
> enter 'forced' mode.
>
> 4.) Enable accessing keys dynamically from Platform KeyStore (Patch 14 -
> 21)
>
> This part teaches grub how to read db and dbx variables from platform
> keystore
> using client interface call then load keys from those two variable, and
> use it
> to verify Linux kernel.
>
> This section is composed of the following patches:
>
>  - patch 14 is an exposes an interface in ieee1275 for reading secure boo=
t
> variable
>    db and dbx from Platform Keystore.
>
>  - patch 15 is a read secure boot variables such as db and dbx from PKS
> and
> extract certificates from ESL.
>
>  - patch 16 is creates the trusted and distrusted lists.
>
>  - patch 17 is verify the kernel using trusted and distrusted lists
>
>  - patch 18 sets the use_static_keys flag if DB not available in PKS,
>    and patch 19  is reads the DB default keys from ELF Note and
>    store it in trusted lists if use_static_keys flag is set.
>
>  - patch 20 adds trusted and distrusted commands, and patch 21 adds
> documentation.
>
>  Thanks to Stefan Berger, Avnish Chouhan, Michal Suchanek, and
>  Vladimir Serbinenko for providing review comments on v1.
>
> I've pushed this all to
> https://github.com/SudhakarKuppusamy1/grub/tree/appendedsig-2.13
>
> [1]
> https://www.ibm.com/docs/en/linux-on-systems?topic=3Dservers-guest-secure=
-boot-static-keys
> [2]
> https://community.ibm.com/community/user/power/blogs/chris-engel1/2020/11=
/20/powervm-introduces-the-platform-keystore
>
> Alastair D'Silva (1):
>   grub-install: support embedding x509 certificates
>
> Daniel Axtens (11):
>   docs/grub: Document signing grub under UEFI
>   docs/grub: Document signing grub with an appended signature
>   dl: provide a fake grub_dl_set_persistent for the emu target
>   pgp: factor out rsa_pad
>   crypto: move storage for grub_crypto_pk_* to crypto.c
>   appended signatures: import GNUTLS's ASN.1 description files
>   appended signatures: parse PKCS#7 signedData and X.509 certificates
>   appended signatures: support verifying appended signatures
>   appended signatures: verification tests
>   appended signatures: documentation
>   ieee1275: enter lockdown based on /ibm,secure-boot
>
> Rashmica Gupta (1):
>   powerpc-ieee1275: Add support for signing grub with an appended
>     signature
>
> Sudhakar Kuppusamy (8):
>   ieee1275: Platform Keystore (PKS) Support
>   ieee1275: Read the DB and DBX secure boot variables
>   appendedsig: The creation of trusted and distrusted lists
>   appendedsig: While verifying the kernel, use trusted and distrusted
>     lists
>   powerpc_ieee1275: set use_static_keys flag
>   appendedsig: Reads the default DB keys from ELF Note
>   appendedsig: The grub command's trusted and distrusted support
>   appendedsig: documentation
>
>  docs/grub.texi                                |  283 +++-
>  grub-core/Makefile.am                         |    2 +
>  grub-core/Makefile.core.def                   |   31 +
>  grub-core/commands/appendedsig/appendedsig.c  | 1411 +++++++++++++++++
>  grub-core/commands/appendedsig/appendedsig.h  |  110 ++
>  grub-core/commands/appendedsig/asn1util.c     |   98 ++
>  .../commands/appendedsig/gnutls_asn1_tab.c    |  121 ++
>  grub-core/commands/appendedsig/pkcs7.c        |  460 ++++++
>  .../commands/appendedsig/pkix_asn1_tab.c      |  484 ++++++
>  grub-core/commands/appendedsig/x509.c         |  953 +++++++++++
>  grub-core/commands/pgp.c                      |   34 +-
>  grub-core/kern/file.c                         |   34 +
>  grub-core/kern/ieee1275/init.c                |   46 +
>  grub-core/kern/powerpc/ieee1275/ieee1275.c    |  140 ++
>  .../kern/powerpc/ieee1275/platform_keystore.c |  346 ++++
>  grub-core/lib/crypto.c                        |    4 +
>  grub-core/lib/pkcs1_v15.c                     |   59 +
>  grub-core/term/tparm.c                        |    1 -
>  grub-core/tests/appended_signature_test.c     |  258 +++
>  grub-core/tests/appended_signatures.h         |  975 ++++++++++++
>  grub-core/tests/lib/functional_test.c         |    1 +
>  include/grub/dl.h                             |   11 +
>  include/grub/file.h                           |    3 +
>  include/grub/kernel.h                         |    2 +
>  include/grub/lockdown.h                       |    3 +-
>  include/grub/pkcs1_v15.h                      |   27 +
>  include/grub/powerpc/ieee1275/ieee1275.h      |   14 +
>  .../grub/powerpc/ieee1275/platform_keystore.h |  226 +++
>  include/grub/types.h                          |   11 +
>  include/grub/util/install.h                   |   10 +-
>  include/grub/util/mkimage.h                   |    4 +-
>  util/grub-install-common.c                    |   34 +-
>  util/grub-mkimage.c                           |   25 +-
>  util/grub-mkimagexx.c                         |   38 +-
>  util/mkimage.c                                |   39 +-
>  35 files changed, 6229 insertions(+), 69 deletions(-)
>  create mode 100644 grub-core/commands/appendedsig/appendedsig.c
>  create mode 100644 grub-core/commands/appendedsig/appendedsig.h
>  create mode 100644 grub-core/commands/appendedsig/asn1util.c
>  create mode 100644 grub-core/commands/appendedsig/gnutls_asn1_tab.c
>  create mode 100644 grub-core/commands/appendedsig/pkcs7.c
>  create mode 100644 grub-core/commands/appendedsig/pkix_asn1_tab.c
>  create mode 100644 grub-core/commands/appendedsig/x509.c
>  create mode 100644 grub-core/kern/powerpc/ieee1275/ieee1275.c
>  create mode 100644 grub-core/kern/powerpc/ieee1275/platform_keystore.c
>  create mode 100644 grub-core/lib/pkcs1_v15.c
>  create mode 100644 grub-core/tests/appended_signature_test.c
>  create mode 100644 grub-core/tests/appended_signatures.h
>  create mode 100644 include/grub/pkcs1_v15.h
>  create mode 100644 include/grub/powerpc/ieee1275/platform_keystore.h
>
> --
> 2.43.5
>
>

--0000000000003aece9063505165d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Red Hat has been carrying patches 1-13 of this set fo=
r like four years now. We would be willing to test the remainder, with the =
hope that at least those first 13 will get accepted sometime soon. Is that =
reasonable?</div><div><br></div><div>thanks,</div><div>marta</div></div><br=
><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D=
"gmail_attr">On Wed, Mar 26, 2025 at 8:33=E2=80=AFPM Sudhakar Kuppusamy &lt=
;<a href=3D"mailto:sudhakar@linux.ibm.com">sudhakar@linux.ibm.com</a>&gt; w=
rote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">This patch=
 set contains v2 of the consolidated version of the patch<br>
sets for secure boot using appended signatures on powerpc,<br>
rebased on top of git HEAD.<br>
<br>
The v1 series is at <a href=3D"https://lists.gnu.org/archive/html/grub-deve=
l/2024-12/msg00071.html" rel=3D"noreferrer" target=3D"_blank">https://lists=
.gnu.org/archive/html/grub-devel/2024-12/msg00071.html</a><br>
<br>
Linux on Power LPAR secure boot ensures the integrity of the Linux boot<br>
stack. The hypervisor and partition firmware are part of the core root of<b=
r>
trust. The partition firmware verifies the signature on the GRUB image<br>
before handing control to GRUB. Similarly, GRUB verifies the signature on<b=
r>
the kernel image before booting the OS. This ensures that every image<br>
running at the boot time is verified and trusted. UEFI platforms relies<br>
on PECOFF based signature scheme. Since Power is not a UEFI platform, an<br=
>
alternative mechanism is needed. Power already uses appended signatures<br>
on the Linux Kernel, and is now extended to sign the grub as well.<br>
<br>
Linux on Power also allows multiple signers, and if any one of the<br>
signature passes, then the image passes the validation. Appended signature<=
br>
scheme uses CMS structure to contain signatures. On Power, the multiple<br>
signature support relies on the multiple signers features already supported=
<br>
by CMS standards. It does require that all the signers should sign at the<b=
r>
same time and are not allowed to add or remove the signatures randomly.<br>
<br>
By default, Linux LPAR secure boot uses static key management[1]. This mean=
s<br>
that each image embeds the keys it needs to verify the image it loads.<br>
For example, the keys used to verify the GRUB image are built into the<br>
firmware image. Similarly, the keys used for verifying the kernel image<br>
are built into the GRUB image. These are pre-defined keys and they cannot<b=
r>
be modified at runtime. The drawback of this approach is that key rotations=
<br>
results in both firmware and OS updates. This is where dynamic key<br>
management is useful.<br>
<br>
An admin can switch from static keys to dynamic keys by coordinating with<b=
r>
Hardware Management Console(HMC) admin and enabling the required flags<br>
for the given LPAR.<br>
<br>
The dynamic key management relies on the Platform KeyStore(PKS)[2] storage<=
br>
allocation for each LPAR with individually managed access controls to<br>
store sensitive information securely. Once switched to dynamic keys, HMC<br=
>
advertises this flag to the PowerVM, which then initializes the PKS<br>
with the default secvars. It also creates a variable SB_VERSION that<br>
represents the secure boot key management mode. The default secvars are<br>
used by Partition firmware, grub and the linux kernel to reads keys for<br>
verification. These secvars can be managed by user interface exposed via<br=
>
linux kernel. The linux kernel already supports this interface and<br>
it is available in the upstream kernel.<br>
<br>
This patchset adds the appended signature support both for signing and<br>
verification and the key management to the grub component. The whole<br>
patchset can be split into following four main parts:<br>
<br>
The series has following four main parts:<br>
<br>
1.) Sign grub.elf with an appended signature. (Patches 1 - 3)<br>
<br>
These patches provide some infrastructure and documentation for<br>
signing grub&#39;s core.elf with a Linux-kernel-module style appended<br>
signature.<br>
<br>
An appended signature is a &#39;dumb&#39; signature over the contents of a<=
br>
file. (It is distinct from schemes like Authenticode that are aware of<br>
the structure of the file and only sign certain parts.) The signature<br>
is wrapped in a PKCS#7 message, and is appended to the signed file<br>
along with some metadata and a magic string. The signatures are<br>
validated against a public key which is usually provided as an x509<br>
certificate.<br>
<br>
Because some platforms, such as powerpc-ieee1275, may load grub from a<br>
raw disk partition rather than a filesystem, we extend grub-install to<br>
add an ELF note that allows us to specify the size and location of the<br>
signature.<br>
<br>
2.) Enable appended signature verification using builtin keys (Patches 4 - =
10).<br>
<br>
Part of a secure boot chain is allowing grub to verify the boot<br>
kernel. For UEFI platforms, this is usually delegated to the<br>
shim. However, for platforms that do not implement UEFI, an<br>
alternative scheme is required.<br>
<br>
This part teaches grub how to verify Linux kernel-style appended<br>
signatures. Kernels on powerpc are already signed with this scheme and<br>
can be verified by IMA for kexec.<br>
<br>
As PKCS#7 messages and x509 certificates are both based on ASN.1, we<br>
import libtasn1 to parse them. Because ASN.1 isn&#39;t self-documenting,<br=
>
we import from GNUTLS the information we need to navigate their<br>
structure.<br>
<br>
This section is composed of the following patches:<br>
<br>
=C2=A0- patch 4 is a small fix to allow persistent modules to work on the<b=
r>
=C2=A0 =C2=A0emu target.<br>
<br>
=C2=A0- patches 5 and 6 are small refactorings.<br>
<br>
=C2=A0- patch 7 allows x509 certificates to be built in to the grub core<br=
>
=C2=A0 =C2=A0in much the same way as PGP keys.<br>
<br>
=C2=A0- patch 8 brings in the code from GNUTLS that allows us to parse<br>
=C2=A0 =C2=A0PKCS#7 and x509 with libtasn1.<br>
<br>
=C2=A0- patch 9 is our PKCS#7 and x509 parser. They&#39;re minimal and fair=
ly<br>
=C2=A0 =C2=A0strict parsers that extract only the bits we need to verify th=
e<br>
=C2=A0 =C2=A0signatures.<br>
<br>
=C2=A0- patch 10 is the guts of the appended signature verifier. It uses<br=
>
=C2=A0 =C2=A0the verifier infrastructure like pgp, and adds a number of<br>
=C2=A0 =C2=A0user-friendly commands that mirror the pgp module.<br>
<br>
=C2=A0- patch 11 adds tests, and patch 12 adds documentation.<br>
<br>
3.) Enable lockdown if secure boot is enabled (Patch 13)<br>
<br>
If the &#39;ibm,secure-boot&#39; property of the root node is 2 or greater,=
<br>
enter lockdown.The main appended signature module now tests for lockdown to=
<br>
enter &#39;forced&#39; mode.<br>
<br>
4.) Enable accessing keys dynamically from Platform KeyStore (Patch 14 - 21=
)<br>
<br>
This part teaches grub how to read db and dbx variables from platform keyst=
ore<br>
using client interface call then load keys from those two variable, and use=
 it<br>
to verify Linux kernel.<br>
<br>
This section is composed of the following patches:<br>
<br>
=C2=A0- patch 14 is an exposes an interface in ieee1275 for reading secure =
boot <br>
variable<br>
=C2=A0 =C2=A0db and dbx from Platform Keystore.<br>
<br>
=C2=A0- patch 15 is a read secure boot variables such as db and dbx from PK=
S and <br>
extract certificates from ESL.<br>
<br>
=C2=A0- patch 16 is creates the trusted and distrusted lists.<br>
<br>
=C2=A0- patch 17 is verify the kernel using trusted and distrusted lists<br=
>
<br>
=C2=A0- patch 18 sets the use_static_keys flag if DB not available in PKS,<=
br>
=C2=A0 =C2=A0and patch 19=C2=A0 is reads the DB default keys from ELF Note =
and<br>
=C2=A0 =C2=A0store it in trusted lists if use_static_keys flag is set.<br>
<br>
=C2=A0- patch 20 adds trusted and distrusted commands, and patch 21 adds <b=
r>
documentation.<br>
<br>
=C2=A0Thanks to Stefan Berger, Avnish Chouhan, Michal Suchanek, and<br>
=C2=A0Vladimir Serbinenko for providing review comments on v1.<br>
<br>
I&#39;ve pushed this all to<br>
<a href=3D"https://github.com/SudhakarKuppusamy1/grub/tree/appendedsig-2.13=
" rel=3D"noreferrer" target=3D"_blank">https://github.com/SudhakarKuppusamy=
1/grub/tree/appendedsig-2.13</a><br>
<br>
[1]<a href=3D"https://www.ibm.com/docs/en/linux-on-systems?topic=3Dservers-=
guest-secure-boot-static-keys" rel=3D"noreferrer" target=3D"_blank">https:/=
/www.ibm.com/docs/en/linux-on-systems?topic=3Dservers-guest-secure-boot-sta=
tic-keys</a><br>
[2]<a href=3D"https://community.ibm.com/community/user/power/blogs/chris-en=
gel1/2020/11/20/powervm-introduces-the-platform-keystore" rel=3D"noreferrer=
" target=3D"_blank">https://community.ibm.com/community/user/power/blogs/ch=
ris-engel1/2020/11/20/powervm-introduces-the-platform-keystore</a><br>
<br>
Alastair D&#39;Silva (1):<br>
=C2=A0 grub-install: support embedding x509 certificates<br>
<br>
Daniel Axtens (11):<br>
=C2=A0 docs/grub: Document signing grub under UEFI<br>
=C2=A0 docs/grub: Document signing grub with an appended signature<br>
=C2=A0 dl: provide a fake grub_dl_set_persistent for the emu target<br>
=C2=A0 pgp: factor out rsa_pad<br>
=C2=A0 crypto: move storage for grub_crypto_pk_* to crypto.c<br>
=C2=A0 appended signatures: import GNUTLS&#39;s ASN.1 description files<br>
=C2=A0 appended signatures: parse PKCS#7 signedData and X.509 certificates<=
br>
=C2=A0 appended signatures: support verifying appended signatures<br>
=C2=A0 appended signatures: verification tests<br>
=C2=A0 appended signatures: documentation<br>
=C2=A0 ieee1275: enter lockdown based on /ibm,secure-boot<br>
<br>
Rashmica Gupta (1):<br>
=C2=A0 powerpc-ieee1275: Add support for signing grub with an appended<br>
=C2=A0 =C2=A0 signature<br>
<br>
Sudhakar Kuppusamy (8):<br>
=C2=A0 ieee1275: Platform Keystore (PKS) Support<br>
=C2=A0 ieee1275: Read the DB and DBX secure boot variables<br>
=C2=A0 appendedsig: The creation of trusted and distrusted lists<br>
=C2=A0 appendedsig: While verifying the kernel, use trusted and distrusted<=
br>
=C2=A0 =C2=A0 lists<br>
=C2=A0 powerpc_ieee1275: set use_static_keys flag<br>
=C2=A0 appendedsig: Reads the default DB keys from ELF Note<br>
=C2=A0 appendedsig: The grub command&#39;s trusted and distrusted support<b=
r>
=C2=A0 appendedsig: documentation<br>
<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 283 +++-<b=
r>
=C2=A0grub-core/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A031 +<br>
=C2=A0grub-core/commands/appendedsig/appendedsig.c=C2=A0 | 1411 +++++++++++=
++++++<br>
=C2=A0grub-core/commands/appendedsig/appendedsig.h=C2=A0 |=C2=A0 110 ++<br>
=C2=A0grub-core/commands/appendedsig/asn1util.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
=C2=A098 ++<br>
=C2=A0.../commands/appendedsig/gnutls_asn1_tab.c=C2=A0 =C2=A0 |=C2=A0 121 +=
+<br>
=C2=A0grub-core/commands/appendedsig/pkcs7.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 460 ++++++<br>
=C2=A0.../commands/appendedsig/pkix_asn1_tab.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
484 ++++++<br>
=C2=A0grub-core/commands/appendedsig/x509.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 953 +++++++++++<br>
=C2=A0grub-core/commands/pgp.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A034 +-<br>
=C2=A0grub-core/kern/file.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A034 +<br>
=C2=A0grub-core/kern/ieee1275/init.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A046 +<br>
=C2=A0grub-core/kern/powerpc/ieee1275/ieee1275.c=C2=A0 =C2=A0 |=C2=A0 140 +=
+<br>
=C2=A0.../kern/powerpc/ieee1275/platform_keystore.c |=C2=A0 346 ++++<br>
=C2=A0grub-core/lib/crypto.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 4 +<br>
=C2=A0grub-core/lib/pkcs1_v15.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A059 +<br>
=C2=A0grub-core/term/tparm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 1 -<br>
=C2=A0grub-core/tests/appended_signature_test.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
258 +++<br>
=C2=A0grub-core/tests/appended_signatures.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 975 ++++++++++++<br>
=C2=A0grub-core/tests/lib/functional_test.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A0 1 +<br>
=C2=A0include/grub/dl.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A011 +<br>
=C2=A0include/grub/file.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 3 +<br>
=C2=A0include/grub/kernel.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +<br>
=C2=A0include/grub/lockdown.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 3 +-<br>
=C2=A0include/grub/pkcs1_v15.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A027 +<br>
=C2=A0include/grub/powerpc/ieee1275/ieee1275.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A014 +<br>
=C2=A0.../grub/powerpc/ieee1275/platform_keystore.h |=C2=A0 226 +++<br>
=C2=A0include/grub/types.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A011 +<br>
=C2=A0include/grub/util/install.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A010 +-<br>
=C2=A0include/grub/util/mkimage.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 4 +-<br>
=C2=A0util/grub-install-common.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A034 +-<br>
=C2=A0util/grub-mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A025 +-<br>
=C2=A0util/grub-mkimagexx.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A038 +-<br>
=C2=A0util/mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A039 +=
-<br>
=C2=A035 files changed, 6229 insertions(+), 69 deletions(-)<br>
=C2=A0create mode 100644 grub-core/commands/appendedsig/appendedsig.c<br>
=C2=A0create mode 100644 grub-core/commands/appendedsig/appendedsig.h<br>
=C2=A0create mode 100644 grub-core/commands/appendedsig/asn1util.c<br>
=C2=A0create mode 100644 grub-core/commands/appendedsig/gnutls_asn1_tab.c<b=
r>
=C2=A0create mode 100644 grub-core/commands/appendedsig/pkcs7.c<br>
=C2=A0create mode 100644 grub-core/commands/appendedsig/pkix_asn1_tab.c<br>
=C2=A0create mode 100644 grub-core/commands/appendedsig/x509.c<br>
=C2=A0create mode 100644 grub-core/kern/powerpc/ieee1275/ieee1275.c<br>
=C2=A0create mode 100644 grub-core/kern/powerpc/ieee1275/platform_keystore.=
c<br>
=C2=A0create mode 100644 grub-core/lib/pkcs1_v15.c<br>
=C2=A0create mode 100644 grub-core/tests/appended_signature_test.c<br>
=C2=A0create mode 100644 grub-core/tests/appended_signatures.h<br>
=C2=A0create mode 100644 include/grub/pkcs1_v15.h<br>
=C2=A0create mode 100644 include/grub/powerpc/ieee1275/platform_keystore.h<=
br>
<br>
-- <br>
2.43.5<br>
<br>
</blockquote></div>

--0000000000003aece9063505165d--



--===============8046164797497809370==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8046164797497809370==--


