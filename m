Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2BF3C87FCA
	for <grub-devel@archiver.kernel.org>; Fri, 25 Jul 2025 20:34:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufP7Q-00082A-2k; Fri, 25 Jul 2025 16:34:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1ufP3b-0004rX-Ml
 for grub-devel@gnu.org; Fri, 25 Jul 2025 16:30:22 -0400
Received: from mail-il1-x134.google.com ([2607:f8b0:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1ufP3Z-0002xl-RN
 for grub-devel@gnu.org; Fri, 25 Jul 2025 16:30:19 -0400
Received: by mail-il1-x134.google.com with SMTP id
 e9e14a558f8ab-3e247cf3ee0so512585ab.0
 for <grub-devel@gnu.org>; Fri, 25 Jul 2025 13:30:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1753475416; x=1754080216; darn=gnu.org;
 h=mime-version:message-id:subject:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=oqaMcs5iOX0NzJqohXywTLlJDbwGQ+nZMcYiP57zthI=;
 b=QE+TjW7reY2wXe+NYk/TQ5qD6IFikmwlh0v3W3KIZ/y7g6hh0gUAYPI0DzxJM0TyQ/
 PueRAhmU/mahMxqgI0MhNrna9HgytvuhOgCJGDF08uOI/6n63jim+wLgBRyMGJTEf5Vx
 X3+mTouYYvtzf0kRZ0WLqfpQ15MptC+X8Gj/cPT4AyIvo27sMw2//9Qo02nPwpBiAgDM
 CcOR1JGiPAc4QTr1OKtTemOTa+dvIxuKtB+gpXi/4r6LyF7/xNJSbyeREWgEhIa3QYB7
 bC9M1sk+SUiEvmNvPquE/ydG8VUPbIvJT8lW5rxGiamSiasDma2Fqk1rmcT8g8jWFUcm
 5Jhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753475416; x=1754080216;
 h=mime-version:message-id:subject:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=oqaMcs5iOX0NzJqohXywTLlJDbwGQ+nZMcYiP57zthI=;
 b=nP2Ni2nNgXJSQS03erDaHT+OueL3yCG2LdBsPb87E03QWc8wp+GlZxGRP1ppaHDKl3
 j80Gs9w5i5s+304AjT6QUGYCNwtsQQ4Tob68Sb9PG9Ssn6M7609mhe7fncCtPUuNFdAN
 va3wW6Hb1hkrB1Krbw0zi8RY+0yto6DSovMV/w0QyUNSkjCvNJEVddixDsxgefhlOvlZ
 8uCTAP/9EsRtVR054gSaLz6czssbgf1/nBA1veop0rENZ11hrB4+5pVrheK4RHh2M2B4
 ta/DImXGdJgrz6BE+fAiZQdiiznD/s0Iv8RGOYdUMXqpMSrjRE+DFv8ETMG0KxcbcleO
 1jGw==
X-Gm-Message-State: AOJu0YzzsB5LhwvlOs+VRitgV4XcXTOjLhqGblyt7pNvNlLFpJTXobVZ
 X3TTFir0dh8wD+vD8YLSNyugtJtgmQ2DVrr1FbuSt9/H/57ZWklyCWvj40j/JA==
X-Gm-Gg: ASbGncuVERPfKuHrNiXDfAI43+FmH+iwdW+eFsgUcYqaYxrfhxw4z303MIESiy8dN3K
 C3ksplJP2TsCt6NKzvvGgmfqnaQAbiqLeaDwRIGSbtfNy2Wpr9n0bH5uWz1kMkgG1w3HdbtZ6bZ
 MXosImpEJfkZqM/yt9crIAlA+tBICDCViVOqCGZBpVUkLT1H7ZGmTGgpN38MCHXamX0rZnAfaB0
 0RMNeEztw5HSbHqxLrwZ3FKoHEGY39K+2Y8VhvFHFubK1hZzjOp7ietJHAyUADrMkgBeepx7CSO
 WV2XYP/tsYTSR6nH0+9FzKXPasMigjJ5j9KofCqTXSje6PuOxtFZC4M4cyjBKn8Gy0S6h1v96ZN
 ELgt0Q+SoCFUgSUTfl6n3xzGqLOUxxi4=
X-Google-Smtp-Source: AGHT+IHGeygkzLv1ex4eHWHMtapnWUCOGMLge/XnNnreDNkl39LsMVatIoJqd+ARYJBMW4JbiEGhmg==
X-Received: by 2002:a05:6e02:b28:b0:3e2:9030:47f7 with SMTP id
 e9e14a558f8ab-3e3c5302ffdmr13115095ab.6.1753475415825; 
 Fri, 25 Jul 2025 13:30:15 -0700 (PDT)
Received: from kf-m2g5 ([2607:fb90:bf84:45ad:8504:c1a1:d950:5158])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-508c91eee93sm154601173.41.2025.07.25.13.30.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Jul 2025 13:30:15 -0700 (PDT)
Date: Fri, 25 Jul 2025 15:30:12 -0500
From: Aaron Rainbolt <arraybolt3@gmail.com>
To: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Subject: [RESEND PATCH v3 0/1] kern/xen: Add Xen command line parsing
Message-ID: <20250725153012.1dd46644@kf-m2g5>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::134;
 envelope-from=arraybolt3@gmail.com; helo=mail-il1-x134.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============8100978477124852085=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8100978477124852085==
Content-Type: multipart/signed; boundary="Sig_/yhNPXsFvd_x=KLjPONaqPpe";
 protocol="application/pgp-signature"; micalg=pgp-sha512

--Sig_/yhNPXsFvd_x=KLjPONaqPpe
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

The purpose of this patch is to allow the Xen hypervisor to pass extra
data to GRUB in the form of a kernel command line, allowing the host to
customize the boot process of the guest. The command line from Xen is
parsed, and any variables within that start with the string
`xen_grub_env_` are exposed as environment variables. The grub.cfg
script can then use those environment variables as it sees fit.

The main reason for doing this is to allow implementing boot modes in
Qubes OS while also using in-VM kernels. For more context on Qubes boot
modes, see [1]. In order for this to work with in-VM kernels, it is
necessary for dom0 to pass kernel parameters to the guest without
modifying the guest's grub.cfg manually. This patch allows this to be
done, by allowing dom0 to pass kernel parameters to GRUB, which then
provides them to grub.cfg as an environment variable. The grub.cfg
script within the VM can then append those variables to the kernel
command line.

The patch's code is unchanged from the last time I sent it [2], I've
simply rebased it on top of the latest commit at the time of this
writing (0e36779). I have not run it through the full test suite used
previously, but I have ensured that both PV and PVH bootloaders build
successfully and can boot an Arch Linux virtual machine on an Arch
Linux host.

Changes from the version 2 of the patch:

* Added documentation for the future to the GRUB manual.
* Fixed error checking when allocating memory.
* Enhanced coding style, code efficiency, and comments based on Daniel
  Kiper's previous review and my own re-review.
* Added an explicit null termination check on the Xen-provided kernel
  command line before parsing.
* Fixed some memory management issues that could result in unnecessary
  memory consumption (one memory leak and a couple of places where an
  extra byte was allocated that didn't need to be).

[1] https://github.com/QubesOS/qubes-linux-pvgrub2/pull/16
[2] https://lists.gnu.org/archive/html/grub-devel/2025-06/msg00011.html

Aaron Rainbolt (1):
  kern/xen: Add Xen command line parsing

 docs/grub.texi                |  50 +++++
 grub-core/Makefile.core.def   |   2 +
 grub-core/kern/i386/xen/pvh.c |  14 ++
 grub-core/kern/main.c         |  12 ++
 grub-core/kern/xen/cmdline.c  | 343 ++++++++++++++++++++++++++++++++++
 include/grub/xen.h            |   2 +
 6 files changed, 423 insertions(+)
 create mode 100644 grub-core/kern/xen/cmdline.c

--=20
2.50.1


--Sig_/yhNPXsFvd_x=KLjPONaqPpe
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEudh48PFXwyPDa0wGpwkWDXPHkQkFAmiD6VQACgkQpwkWDXPH
kQnzIA//ZPx3c3NB3ZLxCWuOSviRAJESdifZGn8zcMxl5nMvgX1XgFetp5ipL66f
xkaDHBqtEAtI93I3Ewpc2SduU4YJg407idHKeOdq5W5qrfYG4uu9qmXu0IkrwZXi
qh98Ui+BzXud1BhTsi4SXPTgeRq+duHV8kyljZrWYsiDcpTDvloKZMtT6M7R+Fym
28j074OrCs1O0MOU+5skJcW1tjpS+zepgg5YGYRAnECXQy1Y8mbYREkvCCDwn3Ax
2hIsHsSPXjJn5XUZ6VrbKxhWKFhwAAiydb9MnhAcJ564oi8mkJE3g6VAVTZlIu0s
hGORrXRIiE+O/ga6Ju3//khksyUqiH5QiE2D5qE2mkDBft6Wexfz18qDYTDXKLiW
qErP5ro1Eqvmbm0Lidfc5d7XPHZOj2sXdVsU3EuaFOXIVedXFys4bCYLyvcjaVNL
O2BtBNlZ8RXM4tZfEVu9AbBvciuLgmpn0/tUtsTRMWUM5Gvlr+v+JVsEK5U5x6TR
w57FIPQSx7dQtZs6K8Xjj8lvBovbr0tJiR13cEybt48Sn0+Afbgxmo6x1hySCVzQ
PXemCcCUiWrpGFXfSv3fDOi3ec7ujuohIRN8JPPI2j+C9fe1PBjAGhKIeGKRGoIA
zQbj54MYhIoPFGLdToURUFTy6ewIx2mzBEeJXafJzHyZksYB3jA=
=jtKx
-----END PGP SIGNATURE-----

--Sig_/yhNPXsFvd_x=KLjPONaqPpe--


--===============8100978477124852085==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8100978477124852085==--

