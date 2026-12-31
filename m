Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8D8606A31F
	for <grub-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wixgFORS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xj5Ig-0007rr-1p; Wed, 30 Dec 2026 20:49:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1xj5DK-0004HI-Qx
 for grub-devel@gnu.org; Wed, 30 Dec 2026 20:44:30 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1xj5DA-0005hQ-0A
 for grub-devel@gnu.org; Wed, 30 Dec 2026 20:44:22 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c559930c761so984130966b.2
 for <grub-devel@gnu.org>; Wed, 30 Dec 2026 17:44:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798681450; cv=none;
 d=google.com; s=arc-20260327;
 b=I6rHBZ5OXQAZQe02H0AuJl+JNTpwe3GsSJk4Qo2ZYZOlW437MR+tpw8xGAVpG9r/dW
 xOcW/6ukvgMewFWE2FZcoTJ4Ba+8Bq254Tg9+riOmeu+xeY3J3OO6+sCmEiHvRO148C8
 8Mw+QE6e7cpF9FNbUqcxY7blK/fIXhAi3o3x8eiyzWaid96jLaQSSC+pCzmSgaNWDBqu
 p9qCnVxAqpfoSQjnzJBZtcGsD3IQZHFjm19HyXiqkgq7bBwXWpe4Eb7/D1J09bkQLfYZ
 VpnwYBf7A+X5ss48fQvGp67d8eBYAa1mD3VwUWfjT5J+NySho4SJ1rElrXxPnEP8lGO3
 ZdjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eCwiGYgQyTDqfsTiXyr9iqKG10u9nD/ure7qDpsewaI=;
 fh=qleVwznqO21TaTAmVDp2FIuzo/nwHj+QAqmENFmtr0s=;
 b=NN/Ik4iZNq3/r1osvP6CJ7UudHGMXM9H2OruvNRZmNhSEc9ZBZ6Ah8Isj8Ec/1h4o1
 Jj/49dyYbQXW//U1EN4f/KEzh4ccQuF/WM1Il/ogn57G0HCpbhmFHfC2EomJd9VRbJVh
 1bfHjUYqHAjCs0Jihndp8kdZLOuWLWR/zzNwX5ZQfVbaYp7aIAjM6pPac5FC0pEoim7L
 /LEOVpeTck1Tsjrjp7NowVHIvKKnB3QWx0o6wsE0y0zYWaY4smW3kxSSFqzEUeWWV+cB
 9mLSsOCMocL8EB3f4dJuN5NIxFEuJziQmrwjW6NaqAF9kDQC+/+ilTlZq63QleF1aW1C
 cZtQ==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798681450; x=1799286250; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eCwiGYgQyTDqfsTiXyr9iqKG10u9nD/ure7qDpsewaI=;
 b=wixgFORSHhy8cCfryvNNem0U+kGuL8ld/XCCib+koYijklSCKSblhMJFjHPgo5i1Cd
 74GCgHRLORuMz+a//LiVpTXPRjLHM9s96jbwFE2fhVtXifMBf40e4sw1z4/4d5f6iDG4
 EMs9ObIF2FFhIavZCcpI30YEnooj+Rhwr9nVKjPFZ9sUwlv+VmsB7++3BC4AxEnHJvxX
 bu5DT66xFQPKsfAtZKqEGuRQ4ZEKy3NMSsVLyYsEB4v3yS4YVybUuN82UdE0XemeUzVu
 Uzu6RMexf25+edOpY8ZH6Mx75X0tUVMNIO7tT3kXEDF5UBHFK5ErM0c8C2zE7tk/tthd
 XYdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798681450; x=1799286250;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eCwiGYgQyTDqfsTiXyr9iqKG10u9nD/ure7qDpsewaI=;
 b=ZrLnPmNb5+JohzuxUhUEHWWG5VZ7Ca2GNKqlwgKIyB4ZLrQUpoiGYUebA6bPW9PI9y
 mYYXkYsMCvLAJxZWUcWsVNwaDOdVyUKII49pQPSXNDvp4f05hcEjz6HAnIqImaVMQ97V
 LC7RTm5zN8ZWUCp58aP5JV2ooL9kWZ51LdkosGe4tD4OBCj+0x/+mNbfIE/m2qSctgFo
 ePpkwWlUxBSbWM4i06+Pzz5bjG3XB7TB0LqlDqMxzzEbCFTX9nuwur8lhMJtpnMkq7cb
 yq9vPMNAwVrZej2BW5A09LKK81VeS9c5UFMIFR02HpJoLRw6Sz7t4OPwSQGAGVJPGp1y
 osBw==
X-Gm-Message-State: AB4q+uEdDmPVQsDpKnO2J21ur8xX3e1tZqwLEytOttjiEirXJ4pwNQJx
 KrfB0V7htZcJsGHClLh+StHsmBfk4iozcJ8CdBIUEywBssXrXfJaBlGu1gxxELjLQvqh92UGq2U
 Fx3jaURfPzHu1egy6U6SVB3o3idkVlSNIUA==
X-Gm-Gg: AZFdTZdbHArB4RjXnJC1m97KqPy9avuN0dIx9uTZ1TBPHRtQ/FQnziwTuygPN14eN7j
 Bgq5F1yRK9JVwllPIwYZZ8R+PB6DC0ezMg62s2VzPfl+kN9v2klaCX8OuX0OZnGBxLZNGS9TVcg
 J8DsuA52nfxCK86qSuYygGhnM0bBuJTLIoaNDIvjQEBnm/68psRFdhik+LwowZSPLLf8kNPlHYg
 3M1JzTO+HyMOk3aJ5kFoChLChOW7VlUQjk2F7TnWjyTkZNYtKZJgcsqlf/glXPRgTO1Z333DyFN
 Gr4Q4uD5UHQ1dPC5BxzvMHTpuw561fuDN5WNX5Mg1o2Wjdg87VdS/pqxHBIWSgh69vzJywDEW0A
 vLo+7EQgHsB95jV0Rq8uKZG9gDj1CIe28wUeMvyFDsudHvtWqrmtZYOw0CwU=
X-Received: by 2002:a17:907:1ca7:b0:c59:8d70:d266 with SMTP id
 a640c23a62f3a-c59ea93a5efmr1687534466b.40.1798681449005; Wed, 30 Dec 2026
 17:44:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <aCcyj77F11G1cbdl@waldemar-brodkorb.de>
In-Reply-To: <aCcyj77F11G1cbdl@waldemar-brodkorb.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 31 Dec 2026 04:43:58 +0300
X-Gm-Features: Aa3M54o7SzvKfDRuFQxdRNp9uFWTdJzINI6vY4HXk13oQcH_-PJHvug1gyueXdM
Message-ID: <CAEaD8JNYPYXoMTqu0Y0XW80H4EbgiD1n=285UuG=36wuQbdDOg@mail.gmail.com>
Subject: Re: [RFC] Add xHCI support
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Waldemar Brodkorb <wbx@openadk.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62e.google.com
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
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6009526940110189205=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6009526940110189205==
Content-Type: multipart/alternative; boundary="000000000000d505060663e42856"

--000000000000d505060663e42856
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Can you upload it to the new gitlab or should I?

Regards
Vladimir 'phcoder' Serbinenko

Le ven. 16 mai 2025, 15:43, Waldemar Brodkorb <wbx@openadk.org> a =C3=A9cri=
t :

> Add support for xHCI USB controllers.
> The code is based on seabios implementation, but has been heavily
> modified to match grubs internals.
>
> A version of this patch was suggested to Qemu developers in 12/2020.
> Since then it was modified by Eltan to work on more hardware.
> Afterwards my colleague Deividas Puplauskas fixed a lot of bugs, which
> were found while using xHCI support on our own hardware.
>
> xHCI support was tested in Qemu and on MSC C6B-CFLR=C2=B9 boards.
>
> Support for following devices was tested:
> - USB mass storage
> - USB DVD burner
> - USB 2.0 hub
>
> =C2=B9 https://embedded.avnet.com/product/msc-c6b-cflr/
>
> Signed-off-by: Patrick Rudolph <patrick.rudolph@9elements.com>
> Signed-off-by: sylv <sylv@sylv.io>
> Signed-off-by: Frans Hendriks <fhendriks@eltan.com>
> Signed-off-by: Erik van den Bogaert <ebogaert@eltan.com>
> Signed-off-by: Deividas Puplauskas <d.puplauskas@infodas.de>
> Signed-off-by: Waldemar Brodkorb <w.brodkorb@infodas.de>
> ---
>
> This patch is meant as a RFC. I know it is rather big patch, please
> tell me what is required to get a review. What parts should be
> splitted into parts? We would like to get these changes into
> upstream.
>
> ---
>  Makefile.am                       |    2 +-
>  grub-core/Makefile.core.def       |    7 +
>  grub-core/bus/usb/ehci.c          |    2 +
>  grub-core/bus/usb/ohci.c          |    2 +
>  grub-core/bus/usb/serial/common.c |    2 +-
>  grub-core/bus/usb/uhci.c          |    2 +
>  grub-core/bus/usb/usb.c           |   46 +-
>  grub-core/bus/usb/usbhub.c        |  121 +-
>  grub-core/bus/usb/usbtrans.c      |    6 +-
>  grub-core/bus/usb/xhci-pci.c      |  194 +++
>  grub-core/bus/usb/xhci.c          | 2578 +++++++++++++++++++++++++++++
>  grub-core/commands/usbtest.c      |    2 +-
>  grub-core/disk/usbms.c            |    2 +-
>  grub-core/term/usb_keyboard.c     |    3 +-
>  include/grub/usb.h                |   22 +-
>  include/grub/usbdesc.h            |   12 +-
>  include/grub/usbtrans.h           |    5 +
>  17 files changed, 2963 insertions(+), 45 deletions(-)
>  create mode 100644 grub-core/bus/usb/xhci-pci.c
>  create mode 100644 grub-core/bus/usb/xhci.c
>
> diff --git a/Makefile.am b/Makefile.am
> index 43635d5ff..65016f856 100644
> --- a/Makefile.am
> +++ b/Makefile.am
> @@ -434,7 +434,7 @@ if COND_i386_coreboot
>  FS_PAYLOAD_MODULES ?=3D $(shell cat grub-core/fs.lst)
>  default_payload.elf: grub-mkstandalone grub-mkimage FORCE
>         test -f $@ && rm $@ || true
> -       pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimag=
e -O
> i386-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci usb_keyboard us=
bms
> part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
> --install-modules=3D'ls linux search configfile normal cbtime cbls memrw =
iorw
> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi cha=
in
> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu
> $(FS_PAYLOAD_MODULES) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)' --fonts=
=3D
> --themes=3D --locales=3D -d grub-core/
> /boot/grub/grub.cfg=3D$(srcdir)/coreboot.cfg
> +       pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimag=
e -O
> i386-coreboot -o $@ --modules=3D'ahci pata xhci ehci uhci ohci usb_keyboa=
rd
> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
> --install-modules=3D'ls linux search configfile normal cbtime cbls memrw =
iorw
> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi cha=
in
> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu
> $(FS_PAYLOAD_MODULES) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)' --fonts=
=3D
> --themes=3D --locales=3D -d grub-core/
> /boot/grub/grub.cfg=3D$(srcdir)/coreboot.cfg
>  endif
>
>  endif
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index f70e02e69..b89243317 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -667,6 +667,13 @@ module =3D {
>    enable =3D arm_coreboot;
>  };
>
> +module =3D {
> +  name =3D xhci;
> +  common =3D bus/usb/xhci.c;
> +  pci =3D bus/usb/xhci-pci.c;
> +  enable =3D pci;
> +};
> +
>  module =3D {
>    name =3D pci;
>    common =3D bus/pci.c;
> diff --git a/grub-core/bus/usb/ehci.c b/grub-core/bus/usb/ehci.c
> index 2db07c7c0..1ee056015 100644
> --- a/grub-core/bus/usb/ehci.c
> +++ b/grub-core/bus/usb/ehci.c
> @@ -1812,6 +1812,8 @@ static struct grub_usb_controller_dev usb_controlle=
r
> =3D {
>    .hubports =3D grub_ehci_hubports,
>    .portstatus =3D grub_ehci_portstatus,
>    .detect_dev =3D grub_ehci_detect_dev,
> +  .attach_dev =3D NULL,
> +  .detach_dev =3D NULL,
>    /* estimated max. count of TDs for one bulk transfer */
>    .max_bulk_tds =3D GRUB_EHCI_N_TD * 3 / 4
>  };
> diff --git a/grub-core/bus/usb/ohci.c b/grub-core/bus/usb/ohci.c
> index 5363a61f6..7a3f3e154 100644
> --- a/grub-core/bus/usb/ohci.c
> +++ b/grub-core/bus/usb/ohci.c
> @@ -1440,6 +1440,8 @@ static struct grub_usb_controller_dev usb_controlle=
r
> =3D
>    .hubports =3D grub_ohci_hubports,
>    .portstatus =3D grub_ohci_portstatus,
>    .detect_dev =3D grub_ohci_detect_dev,
> +  .attach_dev =3D NULL,
> +  .detach_dev =3D NULL,
>    /* estimated max. count of TDs for one bulk transfer */
>    .max_bulk_tds =3D GRUB_OHCI_TDS * 3 / 4
>  };
> diff --git a/grub-core/bus/usb/serial/common.c
> b/grub-core/bus/usb/serial/common.c
> index e9c995a0a..fc847d66d 100644
> --- a/grub-core/bus/usb/serial/common.c
> +++ b/grub-core/bus/usb/serial/common.c
> @@ -72,7 +72,7 @@ grub_usbserial_attach (grub_usb_device_t usbdev, int
> configno, int interfno,
>    for (j =3D 0; j < interf->endpointcnt; j++)
>      {
>        struct grub_usb_desc_endp *endp;
> -      endp =3D &usbdev->config[0].interf[interfno].descendp[j];
> +      endp =3D usbdev->config[0].interf[interfno].descendp[j];
>
>        if ((endp->endp_addr & 128) && (endp->attrib & 3) =3D=3D 2
>           && (in_endp =3D=3D GRUB_USB_SERIAL_ENDPOINT_LAST_MATCHING
> diff --git a/grub-core/bus/usb/uhci.c b/grub-core/bus/usb/uhci.c
> index 0fdea4c1e..03c4605b2 100644
> --- a/grub-core/bus/usb/uhci.c
> +++ b/grub-core/bus/usb/uhci.c
> @@ -845,6 +845,8 @@ static struct grub_usb_controller_dev usb_controller =
=3D
>    .hubports =3D grub_uhci_hubports,
>    .portstatus =3D grub_uhci_portstatus,
>    .detect_dev =3D grub_uhci_detect_dev,
> +  .attach_dev =3D NULL,
> +  .detach_dev =3D NULL,
>    /* estimated max. count of TDs for one bulk transfer */
>    .max_bulk_tds =3D N_TD * 3 / 4
>  };
> diff --git a/grub-core/bus/usb/usb.c b/grub-core/bus/usb/usb.c
> index 7bd49d201..4e174afab 100644
> --- a/grub-core/bus/usb/usb.c
> +++ b/grub-core/bus/usb/usb.c
> @@ -118,7 +118,7 @@ grub_usb_device_initialize (grub_usb_device_t dev)
>    struct grub_usb_desc_device *descdev;
>    struct grub_usb_desc_config config;
>    grub_usb_err_t err;
> -  int i;
> +  int i, j;
>
>    /* First we have to read first 8 bytes only and determine
>     * max. size of packet */
> @@ -201,24 +201,27 @@ grub_usb_device_initialize (grub_usb_device_t dev)
>             =3D (struct grub_usb_desc_if *) &data[pos];
>           pos +=3D dev->config[i].interf[currif].descif->length;
>
> -         while (pos < config.totallen)
> +          dev->config[i].interf[currif].descendp =3D grub_malloc (
> +            dev->config[i].interf[currif].descif->endpointcnt *
> +            sizeof(struct grub_usb_desc_endp));
> +
> +          j =3D 0;
> +         while (pos < config.totallen && j <
> dev->config[i].interf[currif].descif->endpointcnt)
>              {
>                desc =3D (struct grub_usb_desc *)&data[pos];
> -              if (desc->type =3D=3D GRUB_USB_DESCRIPTOR_ENDPOINT)
> -                break;
> -              if (!desc->length)
> -                {
> -                  err =3D GRUB_USB_ERR_BADDEVICE;
> -                  goto fail;
> -                }
> -              pos +=3D desc->length;
> -            }
> -
> -         /* Point to the first endpoint.  */
> -         dev->config[i].interf[currif].descendp
> -           =3D (struct grub_usb_desc_endp *) &data[pos];
> -         pos +=3D (sizeof (struct grub_usb_desc_endp)
> -                 * dev->config[i].interf[currif].descif->endpointcnt);
> +              if (desc->type =3D=3D GRUB_USB_DESCRIPTOR_ENDPOINT) {
> +                dev->config[i].interf[currif].descendp[j++] =3D
> +                  (struct grub_usb_desc_endp *) &data[pos];
> +                pos +=3D desc->length;
> +              } else {
> +                if (!desc->length)
> +                  {
> +                    err =3D GRUB_USB_ERR_BADDEVICE;
> +                    goto fail;
> +                  }
> +                pos +=3D desc->length;
> +             }
> +         }
>         }
>      }
>
> @@ -227,7 +230,14 @@ grub_usb_device_initialize (grub_usb_device_t dev)
>   fail:
>
>    for (i =3D 0; i < GRUB_USB_MAX_CONF; i++)
> -    grub_free (dev->config[i].descconf);
> +    {
> +      int currif;
> +
> +      for (currif =3D 0; currif < dev->config[i].descconf->numif; currif=
++)
> +          grub_free (dev->config[i].interf[currif].descendp);
> +
> +      grub_free (dev->config[i].descconf);
> +    }
>
>    return err;
>  }
> diff --git a/grub-core/bus/usb/usbhub.c b/grub-core/bus/usb/usbhub.c
> index f5608e330..9de4c7da0 100644
> --- a/grub-core/bus/usb/usbhub.c
> +++ b/grub-core/bus/usb/usbhub.c
> @@ -48,8 +48,11 @@ static grub_usb_controller_dev_t grub_usb_list;
>     CONTROLLER, the Hub reported that the device speed is SPEED.  */
>  static grub_usb_device_t
>  grub_usb_hub_add_dev (grub_usb_controller_t controller,
> +                      grub_usb_device_t parent,
>                        grub_usb_speed_t speed,
> -                      int split_hubport, int split_hubaddr)
> +                      int split_hubport, int split_hubaddr,
> +                      int root_portno,
> +                      grub_uint32_t route)
>  {
>    grub_usb_device_t dev;
>    int i;
> @@ -62,9 +65,21 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller=
,
>      return NULL;
>
>    dev->controller =3D *controller;
> +  dev->parent =3D parent;
>    dev->speed =3D speed;
>    dev->split_hubport =3D split_hubport;
>    dev->split_hubaddr =3D split_hubaddr;
> +  dev->root_port =3D root_portno;
> +  dev->route =3D route;
> +
> +  if (controller->dev->attach_dev) {
> +    err =3D controller->dev->attach_dev (controller, dev);
> +    if (err)
> +      {
> +        grub_free (dev);
> +        return NULL;
> +      }
> +  }
>
>    err =3D grub_usb_device_initialize (dev);
>    if (err)
> @@ -83,7 +98,14 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller=
,
>      {
>        grub_error (GRUB_ERR_IO, "can't assign address to USB device");
>        for (i =3D 0; i < GRUB_USB_MAX_CONF; i++)
> -        grub_free (dev->config[i].descconf);
> +        {
> +         int currif;
> +
> +         for (currif =3D 0; currif < dev->config[i].descconf->numif;
> currif++)
> +           grub_free (dev->config[i].interf[currif].descendp);
> +
> +         grub_free (dev->config[i].descconf);
> +        }
>        grub_free (dev);
>        return NULL;
>      }
> @@ -97,7 +119,14 @@ grub_usb_hub_add_dev (grub_usb_controller_t controlle=
r,
>    if (err)
>      {
>        for (i =3D 0; i < GRUB_USB_MAX_CONF; i++)
> -        grub_free (dev->config[i].descconf);
> +        {
> +          int currif;
> +
> +         for (currif =3D 0; currif < dev->config[i].descconf->numif;
> currif++)
> +           grub_free (dev->config[i].interf[currif].descendp);
> +
> +          grub_free (dev->config[i].descconf);
> +        }
>        grub_free (dev);
>        return NULL;
>      }
> @@ -124,21 +153,39 @@ grub_usb_hub_add_dev (grub_usb_controller_t
> controller,
>  }
>
>
> +static grub_usb_err_t
> +grub_usb_set_hub_depth(grub_usb_device_t dev, grub_uint8_t depth)
> +{
> +  return grub_usb_control_msg (dev, (GRUB_USB_REQTYPE_OUT
> +                                   | GRUB_USB_REQTYPE_CLASS
> +                                   | GRUB_USB_REQTYPE_TARGET_DEV),
> +                             GRUB_USB_HUB_REQ_SET_HUB_DEPTH, depth,
> +                             0, 0, NULL);
> +}
> +
>  static grub_usb_err_t
>  grub_usb_add_hub (grub_usb_device_t dev)
>  {
>    struct grub_usb_usb_hubdesc hubdesc;
>    grub_usb_err_t err;
> +  grub_uint16_t req;
>    int i;
>
> +  req =3D (dev->speed =3D=3D GRUB_USB_SPEED_SUPER) ? GRUB_USB_DESCRIPTOR=
_SS_HUB
> :
> +    GRUB_USB_DESCRIPTOR_HUB;
> +
>    err =3D grub_usb_control_msg (dev, (GRUB_USB_REQTYPE_IN
>                                     | GRUB_USB_REQTYPE_CLASS
>                                     | GRUB_USB_REQTYPE_TARGET_DEV),
>                                GRUB_USB_REQ_GET_DESCRIPTOR,
> -                             (GRUB_USB_DESCRIPTOR_HUB << 8) | 0,
> +                             (req << 8) | 0,
>                               0, sizeof (hubdesc), (char *) &hubdesc);
>    if (err)
>      return err;
> +
> +  if (dev->speed =3D=3D GRUB_USB_SPEED_HIGH)
> +      dev->tt_think_time =3D ((hubdesc.characteristics >> 5) & 0x3);
> +
>    grub_dprintf ("usb", "Hub descriptor:\n\t\t len:%d, typ:0x%02x, cnt:%d=
,
> char:0x%02x, pwg:%d, curr:%d\n",
>                  hubdesc.length, hubdesc.type, hubdesc.portcnt,
>                  hubdesc.characteristics, hubdesc.pwdgood,
> @@ -158,6 +205,19 @@ grub_usb_add_hub (grub_usb_device_t dev)
>        return GRUB_USB_ERR_INTERNAL;
>      }
>
> +  if (dev->speed =3D=3D GRUB_USB_SPEED_SUPER)
> +    {
> +      grub_uint8_t depth;
> +      grub_uint32_t route;
> +      /* Depth maximum value is 5, but root hubs doesn't count */
> +      for (depth =3D 0, route =3D dev->route; (route & 0xf) > 0; route >=
>=3D 4)
> +       depth++;
> +
> +      err =3D grub_usb_set_hub_depth(dev, depth);
> +      if (err)
> +        return err;
> +    }
> +
>    /* Power on all Hub ports.  */
>    for (i =3D 1; i <=3D hubdesc.portcnt; i++)
>      {
> @@ -176,7 +236,7 @@ grub_usb_add_hub (grub_usb_device_t dev)
>         i++)
>      {
>        struct grub_usb_desc_endp *endp =3D NULL;
> -      endp =3D &dev->config[0].interf[0].descendp[i];
> +      endp =3D dev->config[0].interf[0].descendp[i];
>
>        if ((endp->endp_addr & 128) && grub_usb_get_ep_type(endp)
>           =3D=3D GRUB_USB_EP_INTERRUPT)
> @@ -224,7 +284,7 @@ attach_root_port (struct grub_usb_hub *hub, int portn=
o,
>       and full/low speed device connected to OHCI/UHCI needs not
>       transaction translation - e.g. hubport and hubaddr should be
>       always none (zero) for any device connected to any root hub. */
> -  dev =3D grub_usb_hub_add_dev (hub->controller, speed, 0, 0);
> +  dev =3D grub_usb_hub_add_dev (hub->controller, NULL, speed, 0, 0, port=
no,
> 0);
>    hub->controller->dev->pending_reset =3D 0;
>    npending--;
>    if (! dev)
> @@ -344,8 +404,13 @@ grub_usb_controller_dev_register
> (grub_usb_controller_dev_t usb)
>                 if (hub->ports[portno].state =3D=3D
> PORT_STATE_WAITING_FOR_STABLE_POWER
>                     && speed =3D=3D GRUB_USB_SPEED_NONE)
>                   {
> +                   /* xHCI: USB2 port got disconnected */
> +                   if (changed) {
> +                     hub->ports[portno].state =3D PORT_STATE_FAILED_DEVI=
CE;
> +                     continue_waiting--;
> +                     continue;
> +                   }
>                     hub->ports[portno].soft_limit_time =3D grub_get_time_=
ms
> () + 250;
> -                   continue;
>                   }
>                 if (hub->ports[portno].state =3D=3D
> PORT_STATE_WAITING_FOR_STABLE_POWER
>                     && grub_get_time_ms () >
> hub->ports[portno].soft_limit_time)
> @@ -393,6 +458,8 @@ static void
>  detach_device (grub_usb_device_t dev)
>  {
>    unsigned i;
> +  grub_usb_err_t err;
> +
>    int k;
>    if (!dev)
>      return;
> @@ -413,6 +480,14 @@ detach_device (grub_usb_device_t dev)
>           if (inter && inter->detach_hook)
>             inter->detach_hook (dev, i, k);
>         }
> +  if (dev->controller.dev->detach_dev) {
> +    err =3D dev->controller.dev->detach_dev (&dev->controller, dev);
> +    if (err)
> +    {
> +           // XXX
> +    }
> +  }
> +
>    grub_usb_devs[dev->addr] =3D 0;
>  }
>
> @@ -602,21 +677,24 @@ poll_nonroot_hub (grub_usb_device_t dev)
>               int split_hubaddr =3D 0;
>
>               /* Determine the device speed.  */
> -             if (status & GRUB_USB_HUB_STATUS_PORT_LOWSPEED)
> -               speed =3D GRUB_USB_SPEED_LOW;
> +             if (dev->speed =3D=3D GRUB_USB_SPEED_SUPER)
> +               speed =3D GRUB_USB_SPEED_SUPER;
>               else
> -               {
> -                 if (status & GRUB_USB_HUB_STATUS_PORT_HIGHSPEED)
> -                   speed =3D GRUB_USB_SPEED_HIGH;
> -                 else
> -                   speed =3D GRUB_USB_SPEED_FULL;
> -               }
> +               if (status & GRUB_USB_HUB_STATUS_PORT_LOWSPEED)
> +                 speed =3D GRUB_USB_SPEED_LOW;
> +               else
> +                 {
> +                   if (status & GRUB_USB_HUB_STATUS_PORT_HIGHSPEED)
> +                     speed =3D GRUB_USB_SPEED_HIGH;
> +                   else
> +                     speed =3D GRUB_USB_SPEED_FULL;
> +                 }
>
>               /* Wait a recovery time after reset, spec. says 10ms */
>               grub_millisleep (10);
>
>                /* Find correct values for SPLIT hubport and hubaddr */
> -             if (speed =3D=3D GRUB_USB_SPEED_HIGH)
> +             if (speed =3D=3D GRUB_USB_SPEED_HIGH || speed =3D=3D
> GRUB_USB_SPEED_SUPER)
>                 {
>                   /* HIGH speed device needs not transaction translation =
*/
>                   split_hubport =3D 0;
> @@ -643,9 +721,16 @@ poll_nonroot_hub (grub_usb_device_t dev)
>                     split_hubaddr =3D dev->split_hubaddr;
>                   }
>
> +             grub_uint8_t depth;
> +             grub_uint32_t route;
> +             /* Depth maximum value is 5, but root hubs doesn't count */
> +             for (depth =3D 0, route =3D dev->route; (route & 0xf) > 0; =
route
> >>=3D 4)
> +               depth++;
> +
>               /* Add the device and assign a device address to it.  */
> -             next_dev =3D grub_usb_hub_add_dev (&dev->controller, speed,
> -                                              split_hubport,
> split_hubaddr);
> +             next_dev =3D grub_usb_hub_add_dev (&dev->controller, dev,
> speed,
> +                                              split_hubport,
> split_hubaddr, dev->root_port,
> +                                              dev->route | ((i & 0xf) <<
> (4 * depth)));
>               if (dev->controller.dev->pending_reset)
>                 {
>                   dev->controller.dev->pending_reset =3D 0;
> diff --git a/grub-core/bus/usb/usbtrans.c b/grub-core/bus/usb/usbtrans.c
> index c5680b33a..c1080bb33 100644
> --- a/grub-core/bus/usb/usbtrans.c
> +++ b/grub-core/bus/usb/usbtrans.c
> @@ -128,8 +128,12 @@ grub_usb_control_msg (grub_usb_device_t dev,
>    setupdata_addr =3D grub_dma_get_phys (setupdata_chunk);
>
>    /* Determine the maximum packet size.  */
> -  if (dev->descdev.maxsize0)
> +  if (dev->descdev.maxsize0 && dev->speed !=3D GRUB_USB_SPEED_SUPER)
>      max =3D dev->descdev.maxsize0;
> +  else if (dev->descdev.maxsize0 && dev->speed =3D=3D GRUB_USB_SPEED_SUP=
ER)
> +    max =3D 1UL << dev->descdev.maxsize0;
> +  else if (dev->speed =3D=3D GRUB_USB_SPEED_SUPER)
> +    max =3D 512;
>    else
>      max =3D 64;
>
> diff --git a/grub-core/bus/usb/xhci-pci.c b/grub-core/bus/usb/xhci-pci.c
> new file mode 100644
> index 000000000..5cd3c2f61
> --- /dev/null
> +++ b/grub-core/bus/usb/xhci-pci.c
> @@ -0,0 +1,194 @@
> +/* xhci.c - XHCI Support.  */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2020 9elements Cyber Security
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/pci.h>
> +#include <grub/cpu/pci.h>
> +#include <grub/cs5536.h>
> +#include <grub/misc.h>
> +#include <grub/mm.h>
> +#include <grub/time.h>
> +#include <grub/usb.h>
> +
> +#define GRUB_XHCI_PCI_SBRN_REG  0x60
> +#define GRUB_XHCI_ADDR_MEM_MASK        (~0xff)
> +
> +/* USBLEGSUP bits and related OS OWNED byte offset */
> +enum
> +{
> +  GRUB_XHCI_BIOS_OWNED =3D (1 << 16),
> +  GRUB_XHCI_OS_OWNED =3D (1 << 24)
> +};
> +
> +/* PCI iteration function... */
> +static int
> +grub_xhci_pci_iter (grub_pci_device_t dev, grub_pci_id_t pciid,
> +                   void *data __attribute__ ((unused)))
> +{
> +  volatile grub_uint32_t *regs;
> +  grub_uint32_t base, base_h;
> +  grub_uint32_t eecp_offset;
> +  grub_uint32_t usblegsup =3D 0;
> +  grub_uint64_t maxtime;
> +  grub_uint32_t interf;
> +  grub_uint32_t subclass;
> +  grub_uint32_t class;
> +  grub_uint8_t release;
> +  grub_uint32_t class_code;
> +
> +  grub_dprintf ("xhci", "XHCI grub_xhci_pci_iter: begin\n");
> +
> +  if (pciid =3D=3D GRUB_CS5536_PCIID)
> +    {
> +       grub_dprintf ("xhci", "CS5536 not supported\n");
> +       return 0;
> +    }
> +  else
> +    {
> +      grub_pci_address_t addr;
> +      addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
> +      class_code =3D grub_pci_read (addr) >> 8;
> +      interf =3D class_code & 0xFF;
> +      subclass =3D (class_code >> 8) & 0xFF;
> +      class =3D class_code >> 16;
> +
> +      /* If this is not an XHCI controller, just return.  */
> +      if (class !=3D 0x0c || subclass !=3D 0x03 || interf !=3D 0x30)
> +       return 0;
> +
> +      grub_dprintf ("xhci", "XHCI grub_xhci_pci_iter: class OK\n");
> +
> +      /* Check Serial Bus Release Number */
> +      addr =3D grub_pci_make_address (dev, GRUB_XHCI_PCI_SBRN_REG);
> +      release =3D grub_pci_read_byte (addr);
> +      if ((release < 0x30) || (release > 0x32))
> +       {
> +         grub_dprintf ("xhci", "XHCI grub_xhci_pci_iter: Wrong SBRN:
> %0x\n",
> +                       release);
> +         return 0;
> +       }
> +      grub_dprintf ("xhci", "XHCI grub_xhci_pci_iter: bus rev. num.
> OK\n");
> +
> +      /* Determine XHCI XHCC registers base address.  */
> +      addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_ADDRESS_REG0);
> +      base =3D grub_pci_read (addr);
> +      addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_ADDRESS_REG1);
> +      base_h =3D grub_pci_read (addr);
> +      /*
> +       * Stop if registers are mapped above 4G - GRUB does not currently
> +       * work with registers mapped above 4G
> +       */
> +      if (((base & GRUB_PCI_ADDR_MEM_TYPE_MASK) !=3D
> GRUB_PCI_ADDR_MEM_TYPE_32)
> +         && (base_h !=3D 0))
> +       {
> +         grub_dprintf ("xhci",
> +                       "XHCI grub_xhci_pci_iter: registers above 4G are
> not supported\n");
> +         return 0;
> +       }
> +      base &=3D GRUB_PCI_ADDR_MEM_MASK;
> +      if (!base)
> +       {
> +         grub_dprintf ("xhci",
> +                       "XHCI: XHCI is not mapped\n");
> +         return 0;
> +       }
> +
> +      /* Set bus master - needed for coreboot, VMware, broken BIOSes etc=
.
> */
> +      addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
> +      grub_pci_write_word(addr,
> +                         GRUB_PCI_COMMAND_MEM_ENABLED
> +                         | GRUB_PCI_COMMAND_BUS_MASTER
> +                         | grub_pci_read_word(addr));
> +
> +      grub_dprintf ("xhci", "XHCI grub_xhci_pci_iter: 32-bit XHCI OK\n")=
;
> +    }
> +
> +  grub_dprintf ("xhci", "XHCI grub_xhci_pci_iter: iobase of XHCC: %08x\n=
",
> +               (base & GRUB_XHCI_ADDR_MEM_MASK));
> +
> +  regs =3D grub_pci_device_map_range (dev,
> +                                   (base & GRUB_XHCI_ADDR_MEM_MASK),
> +                                   0x100);
> +
> +  /* Is there EECP ? */
> +  eecp_offset =3D (grub_le_to_cpu32 (regs[2]) >> 8) & 0xff;
> +
> +    /* Determine and change ownership. */
> +  /* EECP offset valid in HCCPARAMS */
> +  /* Ownership can be changed via EECP only */
> +  if (pciid !=3D GRUB_CS5536_PCIID && eecp_offset >=3D 0x40)
> +    {
> +      grub_pci_address_t pciaddr_eecp;
> +      pciaddr_eecp =3D grub_pci_make_address (dev, eecp_offset);
> +
> +      usblegsup =3D grub_pci_read (pciaddr_eecp);
> +      if (usblegsup & GRUB_XHCI_BIOS_OWNED)
> +       {
> +         grub_boot_time ("Taking ownership of XHCI controller");
> +         grub_dprintf ("xhci",
> +                       "XHCI grub_xhci_pci_iter: XHCI owned by: BIOS\n")=
;
> +         /* Ownership change - set OS_OWNED bit */
> +         grub_pci_write (pciaddr_eecp, usblegsup | GRUB_XHCI_OS_OWNED);
> +         /* Ensure PCI register is written */
> +         grub_pci_read (pciaddr_eecp);
> +
> +         /* Wait for finish of ownership change, XHCI specification
> +          * doesn't say how long it can take... */
> +         maxtime =3D grub_get_time_ms () + 1000;
> +         while ((grub_pci_read (pciaddr_eecp) & GRUB_XHCI_BIOS_OWNED)
> +                && (grub_get_time_ms () < maxtime));
> +         if (grub_pci_read (pciaddr_eecp) & GRUB_XHCI_BIOS_OWNED)
> +           {
> +             grub_dprintf ("xhci",
> +                           "XHCI grub_xhci_pci_iter: XHCI change
> ownership timeout");
> +             /* Change ownership in "hard way" - reset BIOS ownership */
> +             grub_pci_write (pciaddr_eecp, GRUB_XHCI_OS_OWNED);
> +             /* Ensure PCI register is written */
> +             grub_pci_read (pciaddr_eecp);
> +           }
> +       }
> +      else if (usblegsup & GRUB_XHCI_OS_OWNED)
> +       grub_dprintf ("xhci", "XHCI grub_xhci_pci_iter: XHCI owned by:
> OS\n");
> +      else
> +       {
> +         grub_dprintf ("xhci",
> +                       "XHCI grub_Xhci_pci_iter: XHCI owned by: NONE\n")=
;
> +         /* Ownership change - set OS_OWNED bit */
> +         grub_pci_write (pciaddr_eecp, GRUB_XHCI_OS_OWNED);
> +         /* Ensure PCI register is written */
> +         grub_pci_read (pciaddr_eecp);
> +       }
> +
> +      /* Disable SMI, just to be sure.  */
> +      pciaddr_eecp =3D grub_pci_make_address (dev, eecp_offset + 4);
> +      grub_pci_write (pciaddr_eecp, 0);
> +      /* Ensure PCI register is written */
> +      grub_pci_read (pciaddr_eecp);
> +    }
> +
> +  grub_dprintf ("xhci", "inithw: XHCI grub_xhci_pci_iter: ownership
> OK\n");
> +
> +  grub_xhci_init_device (regs);
> +  return 0;
> +}
> +
> +void
> +grub_xhci_pci_scan (void)
> +{
> +  grub_pci_iterate (grub_xhci_pci_iter, NULL);
> +}
> diff --git a/grub-core/bus/usb/xhci.c b/grub-core/bus/usb/xhci.c
> new file mode 100644
> index 000000000..64a03b3eb
> --- /dev/null
> +++ b/grub-core/bus/usb/xhci.c
> @@ -0,0 +1,2578 @@
> +/* xhci.c - XHCI Support.  */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2020 9elements Cyber Security
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + *
> + * Big parts of this software are inspired by seabios XHCI implementatio=
n
> + * Released under LGPLv3. Credits to:
> + *
> + * Copyright (C) 2013  Gerd Hoffmann <kraxel@redhat.com>
> + * Copyright (C) 2014  Kevin O'Connor <kevin@koconnor.net>
> + */
> +
> +#include <grub/dl.h>
> +#include <grub/err.h>
> +#include <grub/mm.h>
> +#include <grub/usb.h>
> +#include <grub/usbtrans.h>
> +#include <grub/misc.h>
> +#include <grub/time.h>
> +#include <grub/loader.h>
> +#include <grub/disk.h>
> +#include <grub/dma.h>
> +#include <grub/cache.h>
> +#include <grub/i386/cpuid.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +/* This simple GRUB implementation of XHCI driver */
> +/*
> + * Based on the specification
> + * "eXtensible Host Controller Interface for Universal Serial Bus"
> Revision 1.2
> + */
> +
> +
> +#define xhci_get_field(data, field)         \
> +    (((data) >> field##_SHIFT) & field##_MASK)
> +#define XHCI_PORTSC_PLS_MASK     0xf
> +#define XHCI_PORTSC_PLS_SHIFT    5
> +#define XHCI_PORTSC_SPEED_MASK   0xf
> +#define XHCI_PORTSC_SPEED_SHIFT  10
> +
> +enum
> +{
> +  XHCI_USB_FULLSPEED =3D 1,
> +  XHCI_USB_LOWSPEED,
> +  XHCI_USB_HIGHSPEED,
> +  XHCI_USB_SUPERSPEED
> +};
> +
> +/* Chapter 5.3 Host Controller Capability Registers */
> +struct grub_xhci_caps {
> +    grub_uint8_t  caplength;
> +    grub_uint8_t  reserved_01;
> +    grub_uint16_t hciversion;
> +    grub_uint32_t hcsparams1;
> +    grub_uint32_t hcsparams2;
> +    grub_uint32_t hcsparams3;
> +    grub_uint32_t hccparams;
> +    grub_uint32_t dboff;
> +    grub_uint32_t rtsoff;
> +    grub_uint32_t hccparams2;
> +} GRUB_PACKED;
> +
> +/* extended capabilities */
> +struct grub_xhci_xcap {
> +    grub_uint32_t cap;
> +    grub_uint32_t data[];
> +} GRUB_PACKED;
> +
> +#define XHCI_CAP_LEGACY_SUPPORT 1
> +#define XHCI_CAP_SUPPORTED_PROTOCOL 2
> +
> +struct xhci_portmap {
> +    grub_uint8_t start;
> +    grub_uint8_t count;
> +} GRUB_PACKED;
> +
> +struct grub_xhci_op {
> +    grub_uint32_t usbcmd;
> +    grub_uint32_t usbsts;
> +    grub_uint32_t pagesize;
> +    grub_uint32_t reserved_01[2];
> +    grub_uint32_t dnctl;
> +    grub_uint32_t crcr_low;
> +    grub_uint32_t crcr_high;
> +    grub_uint32_t reserved_02[4];
> +    grub_uint32_t dcbaap_low;
> +    grub_uint32_t dcbaap_high;
> +    grub_uint32_t config;
> +} GRUB_PACKED;
> +
> +enum
> +{
> +  GRUB_XHCI_CMD_RS =3D (1<<0),
> +  GRUB_XHCI_CMD_HCRST =3D (1<<1),
> +  GRUB_XHCI_CMD_INTE =3D (1<<2),
> +  GRUB_XHCI_CMD_HSEE =3D (1<<3),
> +  GRUB_XHCI_CMD_LHCRST =3D (1<<7),
> +  GRUB_XHCI_CMD_CSS =3D (1<<8),
> +  GRUB_XHCI_CMD_CRS =3D (1<<9),
> +  GRUB_XHCI_CMD_EWE =3D (1<<10),
> +  GRUB_XHCI_CMD_EU3S =3D (1<<11)
> +};
> +
> +enum
> +{
> +  GRUB_XHCI_STS_HCH =3D (1<<0),
> +  GRUB_XHCI_STS_HSE =3D (1<<2),
> +  GRUB_XHCI_STS_EINT =3D (1<<3),
> +  GRUB_XHCI_STS_PCD =3D (1<<4),
> +  GRUB_XHCI_STS_SSS =3D (1<<8),
> +  GRUB_XHCI_STS_RSS =3D (1<<9),
> +  GRUB_XHCI_STS_SRE =3D (1<<10),
> +  GRUB_XHCI_STS_CNR =3D (1<<11),
> +  GRUB_XHCI_STS_HCE =3D (1<<12)
> +};
> +
> +
> +/* Port Registers Offset */
> +#define GRUB_XHCI_PR_OFFSET 0x400
> +/* Interrupter Registers Offset */
> +#define GRUB_XHCI_IR_OFFSET 0x20
> +
> +/* Port Status and Control registers offsets */
> +
> +/* Chapter 6 Data Structures */
> +#define ALIGN_SPBA 64
> +#define ALIGN_DCBAA 64
> +#define ALIGN_CMD_RING_SEG 64
> +#define ALIGN_EVT_RING_SEG 64
> +#define ALIGN_EVT_RING_TABLE 64
> +#define ALIGN_TRB 16
> +#define ALIGN_INCTX 64
> +#define ALIGN_SLOTCTX 32
> +
> +#define BOUNDARY_RING 0x10000
> +
> +enum
> +{
> +  GRUB_XHCI_PORTSC_CCS =3D (1<<0),
> +  GRUB_XHCI_PORTSC_PED =3D (1<<1),
> +  GRUB_XHCI_PORTSC_OCA =3D (1<<3),
> +  GRUB_XHCI_PORTSC_PR =3D (1<<4),
> +  GRUB_XHCI_PORTSC_PP =3D (1<<9),
> +  GRUB_XHCI_PORTSC_SPEED_FULL =3D (1<<10),
> +  GRUB_XHCI_PORTSC_SPEED_LOW =3D (2<<10),
> +  GRUB_XHCI_PORTSC_SPEED_HIGH =3D (3<<10),
> +  GRUB_XHCI_PORTSC_SPEED_SUPER =3D (4<<10),
> +  GRUB_XHCI_PORTSC_LWS =3D (1<<16),
> +  GRUB_XHCI_PORTSC_CSC =3D (1<<17),
> +  GRUB_XHCI_PORTSC_PEC =3D (1<<18),
> +  GRUB_XHCI_PORTSC_WRC =3D (1<<19),
> +  GRUB_XHCI_PORTSC_OCC =3D (1<<20),
> +  GRUB_XHCI_PORTSC_PRC =3D (1<<21),
> +  GRUB_XHCI_PORTSC_PLC =3D (1<<22),
> +  GRUB_XHCI_PORTSC_CEC =3D (1<<23),
> +  GRUB_XHCI_PORTSC_CAS =3D (1<<24),
> +  GRUB_XHCI_PORTSC_WCE =3D (1<<25),
> +  GRUB_XHCI_PORTSC_WDE =3D (1<<26),
> +  GRUB_XHCI_PORTSC_WOE =3D (1<<27),
> +  GRUB_XHCI_PORTSC_DR =3D (1<<30),
> +  GRUB_XHCI_PORTSC_WPR =3D (1<<31)
> +};
> +
> +/* XHCI PSCEG mask */
> +#define GRUB_XHCI_PSCE_MASK (GRUB_XHCI_PORTSC_CSC \
> +  | GRUB_XHCI_PORTSC_PEC | GRUB_XHCI_PORTSC_WRC | GRUB_XHCI_PORTSC_OCC \
> +  | GRUB_XHCI_PORTSC_PRC | GRUB_XHCI_PORTSC_PLC | GRUB_XHCI_PORTSC_CEC)
> +
> +/* XHCI memory data structs */
> +#define GRUB_XHCI_MAX_ENDPOINTS 32
> +
> +#define GRUB_XHCI_RING_ITEMS 128
> +#define GRUB_XHCI_RING_SIZE (GRUB_XHCI_RING_ITEMS*sizeof(struct
> grub_xhci_trb))
> +/*
> + *  xhci_ring structs are allocated with XHCI_RING_SIZE alignment,
> + *  then we can get it from a trb pointer (provided by evt ring).
> + */
> +#define XHCI_RING(_trb)          \
> +    ((struct grub_xhci_ring*)((grub_uint32_t)(_trb) &
> ~(GRUB_XHCI_RING_SIZE-1)))
> +
> +/* slot context */
> +struct grub_xhci_slotctx {
> +  grub_uint32_t ctx[4];
> +  grub_uint32_t reserved_01[4];
> +} GRUB_PACKED;
> +
> +/* endpoint context */
> +struct grub_xhci_epctx {
> +  grub_uint32_t ctx[2];
> +  grub_uint32_t deq_low;
> +  grub_uint32_t deq_high;
> +  grub_uint32_t length;
> +  grub_uint32_t reserved_01[3];
> +} GRUB_PACKED;
> +
> +/* device context array element */
> +struct grub_xhci_devlist {
> +  grub_uint32_t ptr_low;
> +  grub_uint32_t ptr_high;
> +} GRUB_PACKED;
> +
> +/* input context */
> +struct grub_xhci_inctx {
> +  grub_uint32_t del;
> +  grub_uint32_t add;
> +  grub_uint32_t reserved_01[6];
> +} GRUB_PACKED;
> +
> +/* transfer block (ring element) */
> +struct grub_xhci_trb {
> +  grub_uint32_t ptr_low;
> +  grub_uint32_t ptr_high;
> +  grub_uint32_t status;
> +  grub_uint32_t control;
> +} GRUB_PACKED;
> +
> +#define TRB_C         (1<<0)
> +#define TRB_TYPE_SHIFT   10
> +#define TRB_TYPE_MASK       0x3f
> +#define TRB_TYPE(t)     (((t) >> TRB_TYPE_SHIFT) & TRB_TYPE_MASK)
> +
> +#define TRB_EV_ED         (1<<2)
> +
> +#define TRB_TR_ENT       (1<<1)
> +#define TRB_TR_ISP       (1<<2)
> +#define TRB_TR_NS         (1<<3)
> +#define TRB_TR_CH         (1<<4)
> +#define TRB_TR_IOC       (1<<5)
> +#define TRB_TR_IDT       (1<<6)
> +#define TRB_TR_TBC_SHIFT       7
> +#define TRB_TR_TBC_MASK     0x3
> +#define TRB_TR_BEI       (1<<9)
> +#define TRB_TR_TLBPC_SHIFT      16
> +#define TRB_TR_TLBPC_MASK   0xf
> +#define TRB_TR_FRAMEID_SHIFT    20
> +#define TRB_TR_FRAMEID_MASK 0x7ff
> +#define TRB_TR_SIA       (1<<31)
> +
> +#define TRB_TR_DIR       (1<<16)
> +
> +#define TRB_CR_SLOTID_SHIFT     24
> +#define TRB_CR_SLOTID_MASK  0xff
> +#define TRB_CR_EPID_SHIFT       16
> +#define TRB_CR_EPID_MASK    0x1f
> +
> +#define TRB_CR_BSR       (1<<9)
> +#define TRB_CR_DC         (1<<9)
> +
> +#define TRB_LK_TC         (1<<1)
> +
> +#define TRB_INTR_SHIFT   22
> +#define TRB_INTR_MASK       0x3ff
> +#define TRB_INTR(t)     (((t).status >> TRB_INTR_SHIFT) & TRB_INTR_MASK)
> +
> +typedef enum TRBType {
> +    TRB_RESERVED =3D 0,
> +    TR_NORMAL,
> +    TR_SETUP,
> +    TR_DATA,
> +    TR_STATUS,
> +    TR_ISOCH,
> +    TR_LINK,
> +    TR_EVDATA,
> +    TR_NOOP,
> +    CR_ENABLE_SLOT,
> +    CR_DISABLE_SLOT,
> +    CR_ADDRESS_DEVICE,
> +    CR_CONFIGURE_ENDPOINT,
> +    CR_EVALUATE_CONTEXT,
> +    CR_RESET_ENDPOINT,
> +    CR_STOP_ENDPOINT,
> +    CR_SET_TR_DEQUEUE,
> +    CR_RESET_DEVICE,
> +    CR_FORCE_EVENT,
> +    CR_NEGOTIATE_BW,
> +    CR_SET_LATENCY_TOLERANCE,
> +    CR_GET_PORT_BANDWIDTH,
> +    CR_FORCE_HEADER,
> +    CR_NOOP,
> +    ER_TRANSFER =3D 32,
> +    ER_COMMAND_COMPLETE,
> +    ER_PORT_STATUS_CHANGE,
> +    ER_BANDWIDTH_REQUEST,
> +    ER_DOORBELL,
> +    ER_HOST_CONTROLLER,
> +    ER_DEVICE_NOTIFICATION,
> +    ER_MFINDEX_WRAP,
> +} TRBType;
> +
> +typedef enum TRBCCode {
> +    CC_INVALID =3D 0,
> +    CC_SUCCESS,
> +    CC_DATA_BUFFER_ERROR,
> +    CC_BABBLE_DETECTED,
> +    CC_USB_TRANSACTION_ERROR,
> +    CC_TRB_ERROR,
> +    CC_STALL_ERROR,
> +    CC_RESOURCE_ERROR,
> +    CC_BANDWIDTH_ERROR,
> +    CC_NO_SLOTS_ERROR,
> +    CC_INVALID_STREAM_TYPE_ERROR,
> +    CC_SLOT_NOT_ENABLED_ERROR,
> +    CC_EP_NOT_ENABLED_ERROR,
> +    CC_SHORT_PACKET,
> +    CC_RING_UNDERRUN,
> +    CC_RING_OVERRUN,
> +    CC_VF_ER_FULL,
> +    CC_PARAMETER_ERROR,
> +    CC_BANDWIDTH_OVERRUN,
> +    CC_CONTEXT_STATE_ERROR,
> +    CC_NO_PING_RESPONSE_ERROR,
> +    CC_EVENT_RING_FULL_ERROR,
> +    CC_INCOMPATIBLE_DEVICE_ERROR,
> +    CC_MISSED_SERVICE_ERROR,
> +    CC_COMMAND_RING_STOPPED,
> +    CC_COMMAND_ABORTED,
> +    CC_STOPPED,
> +    CC_STOPPED_LENGTH_INVALID,
> +    CC_MAX_EXIT_LATENCY_TOO_LARGE_ERROR =3D 29,
> +    CC_ISOCH_BUFFER_OVERRUN =3D 31,
> +    CC_EVENT_LOST_ERROR,
> +    CC_UNDEFINED_ERROR,
> +    CC_INVALID_STREAM_ID_ERROR,
> +    CC_SECONDARY_BANDWIDTH_ERROR,
> +    CC_SPLIT_TRANSACTION_ERROR
> +} TRBCCode;
> +
> +enum {
> +    PLS_U0           =3D  0,
> +    PLS_U1           =3D  1,
> +    PLS_U2           =3D  2,
> +    PLS_U3           =3D  3,
> +    PLS_DISABLED       =3D  4,
> +    PLS_RX_DETECT       =3D  5,
> +    PLS_INACTIVE       =3D  6,
> +    PLS_POLLING         =3D  7,
> +    PLS_RECOVERY       =3D  8,
> +    PLS_HOT_RESET       =3D  9,
> +    PLS_COMPILANCE_MODE =3D 10,
> +    PLS_TEST_MODE       =3D 11,
> +    PLS_RESUME   =3D 15,
> +};
> +
> +/* event ring segment */
> +struct grub_xhci_er_seg {
> +  grub_uint32_t ptr_low;
> +  grub_uint32_t ptr_high;
> +  grub_uint32_t size;
> +  grub_uint32_t reserved_01;
> +} GRUB_PACKED;
> +
> +struct grub_xhci_ring {
> +    struct grub_xhci_trb      ring[GRUB_XHCI_RING_ITEMS];
> +    struct grub_xhci_trb      evt;
> +    grub_uint32_t           eidx;
> +    grub_uint32_t           nidx;
> +    grub_uint32_t           cs;
> +};
> +
> +/* port registers */
> +struct grub_xhci_pr {
> +    grub_uint32_t portsc;
> +    grub_uint32_t portpmsc;
> +    grub_uint32_t portli;
> +    grub_uint32_t reserved_01;
> +} GRUB_PACKED;
> +
> +/* doorbell registers */
> +struct grub_xhci_db {
> +    grub_uint32_t doorbell;
> +} GRUB_PACKED;
> +
> +/* runtime registers */
> +struct grub_xhci_rts {
> +    grub_uint32_t mfindex;
> +} GRUB_PACKED;
> +
> +/* interrupter registers */
> +struct grub_xhci_ir {
> +    grub_uint32_t iman;
> +    grub_uint32_t imod;
> +    grub_uint32_t erstsz;
> +    grub_uint32_t reserved_01;
> +    grub_uint32_t erstba_low;
> +    grub_uint32_t erstba_high;
> +    grub_uint32_t erdp_low;
> +    grub_uint32_t erdp_high;
> +} GRUB_PACKED;
> +
> +struct grub_xhci
> +{
> +  grub_uint8_t shutdown; /* 1 if preparing shutdown of controller */
> +  /* xhci registers */
> +  volatile struct grub_xhci_caps *caps;        /* Capability registers *=
/
> +  volatile struct grub_xhci_op *op;    /* Operational registers */
> +  volatile struct grub_xhci_pr *pr;    /* Port Registers */
> +  volatile struct grub_xhci_db *db;    /* doorbell */
> +  volatile struct grub_xhci_ir *ir;    /* Interrupt Registers */
> +  /* devinfo */
> +  grub_uint32_t xcap;
> +  grub_uint32_t ports;
> +  grub_uint32_t slots;
> +  grub_uint8_t flag64;
> +  grub_uint16_t spb;
> +  grub_uint32_t pagesize;
> +  struct xhci_portmap usb2;
> +  struct xhci_portmap usb3;
> +  /* xhci data structures */
> +  struct grub_pci_dma_chunk *devs_dma;
> +  volatile struct grub_xhci_devlist *devs;
> +  struct grub_pci_dma_chunk *cmds_dma;
> +  volatile struct grub_xhci_ring *cmds;
> +  struct grub_pci_dma_chunk *evts_dma;
> +  volatile struct grub_xhci_ring *evts;
> +  struct grub_pci_dma_chunk *eseg_dma;
> +  volatile struct grub_xhci_er_seg *eseg;
> +  struct grub_pci_dma_chunk *spba_dma;
> +  struct grub_pci_dma_chunk *spad_dma;
> +
> +  grub_uint32_t reset;         /* bits 1-15 are flags if port was reset
> from connected time or not */
> +  struct grub_xhci *next;
> +};
> +
> +struct grub_xhci_priv {
> +  grub_uint8_t             slotid;
> +  grub_uint32_t                   max_packet; /* maximum packet size */
> +  struct grub_pci_dma_chunk       *enpoint_trbs_dma[32];
> +  volatile struct grub_xhci_ring  *enpoint_trbs[32];
> +  struct grub_pci_dma_chunk       *slotctx_dma;
> +};
> +
> +struct grub_xhci_port {
> +    grub_uint32_t portsc;
> +    grub_uint32_t portpmsc;
> +    grub_uint32_t portli;
> +    grub_uint32_t reserved_01;
> +};
> +
> +
> +struct grub_xhci_transfer_controller_data {
> +    grub_uint32_t           transfer_size;
> +};
> +
> +static struct grub_xhci *xhci;
> +
> +/*
> + ****************************************************************
> + * general access functions
> + ****************************************************************
> + */
> +
> +static inline grub_uint32_t
> +grub_xhci_pre_write(grub_uint32_t portsc) {
> +  /* Do not change PED, PR, CSC or PLS bits */
> +  portsc &=3D ~(GRUB_XHCI_PORTSC_PED | GRUB_XHCI_PORTSC_PR |
> GRUB_XHCI_PORTSC_CSC);
> +  portsc &=3D ~(XHCI_PORTSC_PLS_MASK << XHCI_PORTSC_PLS_SHIFT);
> +  portsc |=3D (1 << XHCI_PORTSC_PLS_SHIFT);
> +  return portsc;
> +}
> +
> +static inline void
> +grub_xhci_write32(volatile void *addr, grub_uint32_t val) {
> +    *(volatile grub_uint32_t *)addr =3D val;
> +}
> +static inline void
> +grub_xhci_write16(volatile void *addr, grub_uint16_t val) {
> +    *(volatile grub_uint16_t *)addr =3D val;
> +}
> +static inline void
> +grub_xhci_write8(void *addr, grub_uint8_t val) {
> +    *(volatile grub_uint8_t *)addr =3D val;
> +}
> +
> +static inline grub_uint32_t
> +grub_xhci_read32(volatile void *addr) {
> +  return grub_le_to_cpu32 (*((volatile grub_uint32_t *)addr));
> +}
> +
> +static inline grub_uint16_t
> +grub_xhci_read16(volatile void *addr) {
> +  return grub_le_to_cpu16 (*((volatile grub_uint32_t *)addr));
> +}
> +static inline grub_uint8_t
> +grub_xhci_read8(volatile void *addr) {
> +  return (*((volatile grub_uint32_t *)addr));
> +}
> +
> +static inline grub_uint32_t
> +grub_xhci_port_read (struct grub_xhci *x, grub_uint32_t port)
> +{
> +  return grub_xhci_read32(&x->pr[port].portsc);
> +}
> +
> +static inline void
> +grub_xhci_port_resbits (struct grub_xhci *x, grub_uint32_t port,
> +                       grub_uint32_t bits)
> +{
> +  grub_xhci_write32(&x->pr[port].portsc,
> +               grub_xhci_read32(&x->pr[port].portsc) &
> +               ~(bits));
> +}
> +
> +static inline void
> +grub_xhci_port_setbits (struct grub_xhci *x, grub_uint32_t port,
> +                       grub_uint32_t bits)
> +{
> +  grub_xhci_write32(&x->pr[port].portsc,
> +               grub_xhci_read32(&x->pr[port].portsc) |
> +                 (bits));
> +}
> +
> +/*
> + ****************************************************************
> + * xhci status and support functions
> + ****************************************************************
> + */
> +
> +static grub_uint32_t xhci_get_pagesize(struct grub_xhci *x)
> +{
> +  /* Chapter 5.4.3 Page Size Register (PAGESIZE) */
> +  for (grub_uint8_t i =3D 0; i < 16; i++)
> +    {
> +      if (grub_xhci_read32(&x->op->pagesize) & (1 << i))
> +       return 1 << (12 + i);
> +    }
> +  return 0;
> +}
> +
> +static grub_uint8_t xhci_is_halted(struct grub_xhci *x)
> +{
> +  return !!(grub_xhci_read32(&x->op->usbsts) & 1);
> +}
> +
> +/* Just for debugging */
> +static void xhci_check_status(struct grub_xhci *x)
> +{
> +  grub_uint32_t reg;
> +
> +  reg =3D grub_xhci_read32(&x->op->usbsts);
> +  if (reg & 1)
> +    grub_dprintf("xhci", "%s: xHCI halted\n", __func__);
> +  if (reg & 2)
> +    grub_dprintf("xhci", "%s: Host system error detected\n", __func__);
> +  if (reg & (1 << 12))
> +    grub_dprintf("xhci", "%s: Internal error detected\n", __func__);
> +  reg =3D grub_xhci_read32(&x->op->crcr_low);
> +  if (reg & (1 << 3))
> +    grub_dprintf("xhci2", "%s: Command ring running\n", __func__);
> +}
> +
> +/*
> + * xhci_memalign_dma32 allocates DMA memory satisfying alignment and
> boundary
> + * requirements without wasting to much memory
> + */
> +static struct grub_pci_dma_chunk *
> +xhci_memalign_dma32(grub_size_t align,
> +                   grub_size_t size,
> +                   grub_size_t boundary)
> +{
> +       struct grub_pci_dma_chunk *tmp;
> +       const grub_uint32_t mask =3D boundary - 1;
> +       grub_uint32_t start, end;
> +
> +       /* Allocate some memory and check if it doesn't cross boundary */
> +       tmp =3D grub_memalign_dma32(align, size);
> +       start =3D grub_dma_get_phys(tmp);
> +       end =3D start + size - 1;
> +       if ((start & mask) =3D=3D (end & mask))
> +               return tmp;
> +       /* Buffer isn't usable, allocate bigger one */
> +       grub_dma_free(tmp);
> +
> +       return grub_memalign_dma32(boundary, size);
> +}
> +
> +/*
> + ****************************************************************
> + * helper functions for in context DMA buffer
> + ****************************************************************
> + */
> +
> +static int
> +grub_xhci_inctx_size(struct grub_xhci *x)
> +{
> +  const grub_uint8_t cnt =3D GRUB_XHCI_MAX_ENDPOINTS + 1;
> +  return (sizeof(struct grub_xhci_inctx) * cnt) << x->flag64;
> +}
> +
> +static void
> +grub_xhci_inctx_sync_dma_caches(struct grub_xhci *x, struct
> grub_pci_dma_chunk *inctx)
> +{
> +  grub_arch_sync_dma_caches(inctx, grub_xhci_inctx_size(x));
> +}
> +
> +static struct grub_pci_dma_chunk *
> +grub_xhci_alloc_inctx(struct grub_xhci *x, int maxepid,
> +                     struct grub_usb_device *dev)
> +{
> +  int size =3D grub_xhci_inctx_size(x);
> +  struct grub_pci_dma_chunk *dma =3D xhci_memalign_dma32(ALIGN_INCTX, si=
ze,
> +                                                      x->pagesize);
> +  if (!dma)
> +    return NULL;
> +
> +  volatile struct grub_xhci_inctx *in =3D grub_dma_get_virt(dma);
> +  grub_memset((void *)in, 0, size);
> +
> +  struct grub_xhci_slotctx *slot =3D (void*)&in[1 << x->flag64];
> +  slot->ctx[0]    |=3D maxepid << 27; // context entries
> +  grub_dprintf("xhci", "%s: %d\n", __func__, dev->speed);
> +  switch (dev->speed) {
> +    case GRUB_USB_SPEED_FULL:
> +      slot->ctx[0]    |=3D XHCI_USB_FULLSPEED << 20;
> +      break;
> +    case GRUB_USB_SPEED_HIGH:
> +     slot->ctx[0]     |=3D XHCI_USB_HIGHSPEED << 20;
> +      break;
> +    case GRUB_USB_SPEED_LOW:
> +      slot->ctx[0]    |=3D XHCI_USB_LOWSPEED << 20;
> +      break;
> +    case GRUB_USB_SPEED_SUPER:
> +      slot->ctx[0]    |=3D XHCI_USB_SUPERSPEED << 20;
> +      break;
> +    case GRUB_USB_SPEED_NONE:
> +      slot->ctx[0]    |=3D 0 << 20;
> +      break;
> +  }
> +
> +  /* Device is connected to a non root hub */
> +  if (dev->parent)
> +    {
> +      if (dev->speed =3D=3D GRUB_USB_SPEED_LOW || dev->speed =3D=3D
> GRUB_USB_SPEED_FULL)
> +        {
> +          if (dev->parent->speed =3D=3D GRUB_USB_SPEED_HIGH)
> +            {
> +              struct grub_xhci_priv *parent_priv =3D dev->parent->xhci_p=
riv;
> +              /* Set Parent Hub Slot ID and Parent Port Number (6.2.2) *=
/
> +              slot->ctx[2] |=3D parent_priv->slotid & 0xff;
> +              slot->ctx[2] |=3D (dev->split_hubport & 0xff) << 8;
> +            }
> +        }
> +    }
> +
> +  slot->ctx[0]    |=3D dev->route;
> +  slot->ctx[1]    |=3D (dev->root_port+1) << 16;
> +
> +  if (dev->nports > 0)
> +    {
> +      slot->ctx[0] |=3D (1 << 26);
> +      slot->ctx[1] |=3D (dev->nports << 24);
> +
> +      /* Set TT Think Time for HS hubs (6.2.2) */
> +      if (dev->speed =3D=3D GRUB_USB_SPEED_HIGH)
> +        slot->ctx[2] |=3D (dev->tt_think_time << 16);
> +    }
> +
> +  grub_arch_sync_dma_caches(in, size);
> +
> +  return dma;
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI event processing
> + ****************************************************************
> + */
> +
> +/* Dequeue events on the XHCI event ring generated by the hardware */
> +static void xhci_process_events(struct grub_xhci *x)
> +{
> +    volatile struct grub_xhci_ring *evts =3D x->evts;
> +
> +    for (;;) {
> +       /* check for event */
> +       grub_uint32_t nidx =3D grub_xhci_read32(&evts->nidx);
> +       grub_uint32_t cs =3D grub_xhci_read32(&evts->cs);
> +       volatile struct grub_xhci_trb *etrb =3D evts->ring + nidx;
> +       grub_uint32_t control =3D grub_xhci_read32(&etrb->control);
> +       if ((control & TRB_C) !=3D (cs ? 1 : 0))
> +           return;
> +
> +       /* process event */
> +       grub_uint32_t evt_type =3D TRB_TYPE(control);
> +       grub_uint32_t evt_cc =3D (grub_xhci_read32(&etrb->status) >> 24) =
&
> 0xff;
> +
> +       switch (evt_type) {
> +       case ER_TRANSFER:
> +       case ER_COMMAND_COMPLETE:
> +       {
> +           struct grub_xhci_trb  *rtrb =3D
> (void*)grub_xhci_read32(&etrb->ptr_low);
> +           struct grub_xhci_ring *ring =3D XHCI_RING(rtrb);
> +           volatile struct grub_xhci_trb  *evt =3D &ring->evt;
> +           grub_uint32_t eidx =3D rtrb - ring->ring + 1;
> +           grub_dprintf("xhci", "%s: ring %p [trb %p, evt %p, type %d,
> eidx %d, cc %d]\n",
> +                   __func__, ring, rtrb, evt, evt_type, eidx, evt_cc);
> +           *evt =3D *etrb;
> +           grub_xhci_write32(&ring->eidx, eidx);
> +           break;
> +       }
> +       case ER_PORT_STATUS_CHANGE:
> +       {
> +           grub_uint32_t port =3D ((etrb->ptr_low >> 24) & 0xff) - 1;
> +           /*
> +            * Read status, and clear port status change bits
> +            * CSC bit needs to be cleared in detect_dev() hook!
> +            */
> +           grub_uint32_t portsc =3D grub_xhci_read32(&x->pr[port].portsc=
);
> +           grub_uint32_t pclear =3D grub_xhci_pre_write(portsc);
> +           grub_xhci_write32(&x->pr[port].portsc, pclear);
> +           break;
> +       }
> +       default:
> +           grub_dprintf("xhci", "%s: unknown event, type %d, cc %d\n",
> +                   __func__, evt_type, evt_cc);
> +           break;
> +       }
> +
> +       /* move ring index, notify xhci */
> +       nidx++;
> +       if (nidx =3D=3D GRUB_XHCI_RING_ITEMS) {
> +           nidx =3D 0;
> +           cs =3D cs ? 0 : 1;
> +           grub_xhci_write32(&evts->cs, cs);
> +       }
> +       grub_xhci_write32(&evts->nidx, nidx);
> +       volatile struct grub_xhci_ir *ir =3D x->ir;
> +       grub_uint32_t erdp =3D (grub_uint32_t)(evts->ring + nidx);
> +       grub_xhci_write32(&ir->erdp_low, erdp);
> +       grub_xhci_write32(&ir->erdp_high, 0);
> +    }
> +}
> +
> +/*
> + *****************************************************************
> + * TRB handling
> + *****************************************************************
> + */
> +
> +/* Signal the hardware to process events on a TRB ring */
> +static void xhci_doorbell(struct grub_xhci *x, grub_uint32_t slotid,
> grub_uint32_t value)
> +{
> +  xhci_check_status(x);
> +  grub_dprintf("xhci", "%s: slotid %d, epid %d\n", __func__, slotid,
> value);
> +  grub_xhci_write32(&x->db[slotid].doorbell, value);
> +}
> +
> +/* Check if a ring has any pending TRBs */
> +static int xhci_ring_busy(volatile struct grub_xhci_ring *ring)
> +{
> +  grub_uint32_t eidx =3D grub_xhci_read32(&ring->eidx);
> +  grub_uint32_t nidx =3D grub_xhci_read32(&ring->nidx);
> +
> +  return (eidx !=3D nidx);
> +}
> +
> +/* Returns free space in ring */
> +static int xhci_ring_free_space(volatile struct grub_xhci_ring *ring)
> +{
> +  grub_uint32_t eidx =3D grub_xhci_read32(&ring->eidx);
> +  grub_uint32_t nidx =3D grub_xhci_read32(&ring->nidx);
> +
> +  /* nidx is never 0, so reduce ring buffer size by one */
> +  return (eidx > nidx) ? eidx-nidx
> +               : (ARRAY_SIZE(ring->ring) - 1) - nidx + eidx;
> +}
> +
> +/* Check if a ring is full */
> +static int xhci_ring_full(volatile struct grub_xhci_ring *ring)
> +{
> +  /* Might need to insert one link TRB */
> +  return xhci_ring_free_space(ring) <=3D 1;
> +}
> +
> +/* Check if a ring is almost full */
> +static int xhci_ring_almost_full(volatile struct grub_xhci_ring *ring)
> +{
> +  /* Might need to insert one link TRB */
> +  return xhci_ring_free_space(ring) <=3D 2;
> +}
> +
> +/* Wait for a ring to empty (all TRBs processed by hardware) */
> +static int xhci_event_wait(struct grub_xhci *x,
> +                          volatile struct grub_xhci_ring *ring,
> +                          grub_uint32_t timeout)
> +{
> +    grub_uint32_t end =3D grub_get_time_ms () + timeout;
> +
> +    for (;;) {
> +       xhci_check_status(x);
> +       xhci_process_events(x);
> +       if (!xhci_ring_busy(ring)) {
> +           grub_uint32_t status =3D ring->evt.status;
> +           return (status >> 24) & 0xff;
> +       }
> +       if (grub_get_time_ms () > end) {
> +           xhci_check_status(x);
> +           grub_dprintf("xhci", "%s: Timeout waiting for event\n",
> __func__);
> +           return -1;
> +       }
> +    }
> +}
> +
> +/* Add a TRB to the given ring, either regular or inline */
> +static void xhci_trb_fill(volatile struct grub_xhci_ring *ring,
> +                         grub_uint64_t ptr, grub_uint32_t xferlen,
> +                         grub_uint32_t flags)
> +{
> +  volatile struct grub_xhci_trb *dst =3D &ring->ring[ring->nidx];
> +  dst->ptr_low =3D ptr & 0xffffffff;
> +  dst->ptr_high =3D ptr >> 32;
> +  dst->status =3D xferlen;
> +  dst->control =3D flags | (ring->cs ? TRB_C : 0);
> +
> +  grub_arch_sync_dma_caches(dst, sizeof(ring->ring[0]));
> +}
> +
> +/*
> + * Queue a TRB onto a ring.
> + *
> + * The caller must pass a pointer to the data in physical address-space
> or the
> + * data itself (but no more than 8 bytes) in data_or_addr. Inline data
> must have
> + * the flag TRB_TR_IDT set.
> + */
> +static void xhci_trb_queue(volatile struct grub_xhci_ring *ring,
> +                          grub_uint64_t data_or_addr,
> +                          grub_uint32_t xferlen, grub_uint32_t flags)
> +{
> +  grub_dprintf("xhci", "%s: ring %p data %llx len %d flags 0x%x remain
> 0x%x\n", __func__,
> +      ring, data_or_addr, xferlen & 0x1ffff, flags, xferlen >> 17);
> +
> +  if (xhci_ring_full(ring))
> +    {
> +      grub_dprintf("xhci", "%s: ERROR: ring %p is full, discarding TRB\n=
",
> +       __func__, ring);
> +      return;
> +    }
> +
> +  if (ring->nidx >=3D ARRAY_SIZE(ring->ring) - 1)
> +    {
> +      /* Reset to command buffer pointer to the first element */
> +      xhci_trb_fill(ring, (grub_addr_t)ring->ring, 0, (TR_LINK << 10) |
> TRB_LK_TC);
> +      ring->nidx =3D 0;
> +      ring->cs ^=3D 1;
> +      grub_dprintf("xhci", "%s: ring %p [linked]\n", __func__, ring);
> +    }
> +
> +  xhci_trb_fill(ring, data_or_addr, xferlen, flags);
> +  ring->nidx++;
> +  grub_dprintf("xhci", "%s: ring %p [nidx %d, len %d]\n",
> +         __func__, ring, ring->nidx, xferlen);
> +}
> +
> +/*
> + * Queue a TRB onto a ring and flush it if necessary.
> + *
> + * The caller must pass a pointer to the data in physical address-space
> or the
> + * data itself (but no more than 8 bytes) in data_or_addr. Inline data
> must have
> + * the flag TRB_TR_IDT set.
> + */
> +static int xhci_trb_queue_and_flush(struct grub_xhci *x,
> +                                   grub_uint32_t slotid,
> +                                   grub_uint32_t epid,
> +                                   volatile struct grub_xhci_ring *ring,
> +                                   grub_uint64_t data_or_addr,
> +                                   grub_uint32_t xferlen, grub_uint32_t
> flags)
> +{
> +  grub_uint8_t submit =3D 0;
> +  if (xhci_ring_almost_full(ring)) {
> +    grub_dprintf("xhci", "%s: almost full e %d n %d\n", __func__,
> ring->eidx, ring->nidx);
> +    flags |=3D TRB_TR_IOC;
> +    submit =3D 1;
> +  }
> +  /*
> +   * Note: xhci_trb_queue might queue on or two elements, if the end of
> the TRB
> +   * has been reached. The caller must account for that when filling the
> TRB.
> +   */
> +  xhci_trb_queue(ring, data_or_addr, xferlen, flags);
> +  /*
> +   * Submit if less no free slot is remaining, we might need an addition=
al
> +   * one on the next call to this function.
> +   */
> +  if (submit)
> +    {
> +      xhci_doorbell(x, slotid, epid);
> +      int rc =3D xhci_event_wait(x, ring, 1000);
> +      grub_dprintf("xhci", "%s: xhci_event_wait =3D %d\n", __func__, rc)=
;
> +      return rc;
> +    }
> +  return 0;
> +}
> +
> +/*
> + ****************************************************************
> + * xHCI command functions
> + ****************************************************************
> + */
> +
> +/* Submit a command to the xHCI command TRB */
> +static int xhci_cmd_submit(struct grub_xhci *x,
> +                          struct grub_pci_dma_chunk *inctx_dma,
> +                          grub_uint32_t flags)
> +{
> +  volatile struct grub_xhci_inctx *inctx;
> +  /* Don't submit if halted, it will fail */
> +  if (xhci_is_halted(x))
> +    return -1;
> +
> +  if (inctx_dma)
> +    {
> +      grub_xhci_inctx_sync_dma_caches(x, inctx_dma);
> +
> +      inctx =3D grub_dma_get_virt(inctx_dma);
> +
> +      struct grub_xhci_slotctx *slot =3D (void*)&inctx[1 << x->flag64];
> +      grub_uint32_t port =3D ((slot->ctx[1] >> 16) & 0xff) - 1;
> +      grub_uint32_t portsc =3D grub_xhci_read32(&x->pr[port].portsc);
> +      if (!(portsc & GRUB_XHCI_PORTSC_CCS))
> +       {
> +         grub_dprintf("xhci", "%s: root port %d no longer connected\n",
> +           __func__, port);
> +         return -1;
> +       }
> +      xhci_trb_queue(x->cmds, grub_dma_get_phys(inctx_dma), 0, flags);
> +    }
> +    else
> +    {
> +      xhci_trb_queue(x->cmds, 0, 0, flags);
> +    }
> +
> +    xhci_doorbell(x, 0, 0);
> +    int rc =3D xhci_event_wait(x, x->cmds, 1000);
> +    grub_dprintf("xhci", "%s: xhci_event_wait =3D %d\n", __func__, rc);
> +
> +    return rc;
> +}
> +
> +static int xhci_cmd_enable_slot(struct grub_xhci *x)
> +{
> +  grub_uint32_t flags =3D 0;
> +  flags |=3D (CR_ENABLE_SLOT << 10);
> +
> +  grub_dprintf("xhci", "%s:\n", __func__);
> +  int cc =3D xhci_cmd_submit(x, NULL, flags);
> +  if (cc !=3D CC_SUCCESS)
> +      return -1;
> +  grub_dprintf("xhci", "%s: %p\n", __func__, &x->cmds->evt.control);
> +  grub_dprintf("xhci", "%s: %x\n", __func__,
> grub_xhci_read32(&x->cmds->evt.control));
> +
> +    return (grub_xhci_read32(&x->cmds->evt.control) >> 24) & 0xff;
> +}
> +
> +static int xhci_cmd_disable_slot(struct grub_xhci *x, grub_uint32_t
> slotid)
> +{
> +  grub_uint32_t flags =3D 0;
> +  flags |=3D (CR_DISABLE_SLOT << 10);
> +  flags |=3D (slotid << 24);
> +
> +  grub_dprintf("xhci", "%s: slotid %d\n", __func__, slotid);
> +  return xhci_cmd_submit(x, NULL, flags);
> +}
> +
> +static int xhci_cmd_stop_endpoint(struct grub_xhci *x, grub_uint32_t
> slotid
> +                                      , grub_uint32_t epid
> +                                      , grub_uint32_t suspend)
> +{
> +  grub_uint32_t flags =3D 0;
> +  flags |=3D (CR_STOP_ENDPOINT << 10);
> +  flags |=3D (epid << 16);
> +  flags |=3D (suspend << 23) ;
> +  flags |=3D (slotid << 24);
> +
> +  return xhci_cmd_submit(x, NULL, flags);
> +}
> +
> +static int xhci_cmd_reset_endpoint(struct grub_xhci *x, grub_uint32_t
> slotid
> +                                      , grub_uint32_t epid
> +                                      , grub_uint32_t preserve)
> +{
> +  grub_uint32_t flags =3D 0;
> +  flags |=3D (preserve << 9);
> +  flags |=3D (CR_RESET_ENDPOINT << 10);
> +  flags |=3D (epid << 16);
> +  flags |=3D (slotid << 24);
> +
> +  return xhci_cmd_submit(x, NULL, flags);
> +}
> +
> +static int xhci_cmd_set_dequeue_pointer(struct grub_xhci *x,
> grub_uint32_t slotid
> +                                      , grub_uint32_t epid
> +                                      , grub_addr_t tr_deque_pointer)
> +{
> +  grub_uint32_t flags =3D 0;
> +  flags |=3D (CR_SET_TR_DEQUEUE << 10);
> +  flags |=3D (epid << 16);
> +  flags |=3D (slotid << 24);
> +
> +  xhci_trb_queue(x->cmds, tr_deque_pointer, 0, flags);
> +
> +  xhci_doorbell(x, 0, 0);
> +  int rc =3D xhci_event_wait(x, x->cmds, 1000);
> +  grub_dprintf("xhci", "%s: xhci_event_wait =3D %d\n", __func__, rc);
> +
> +  return rc;
> +}
> +
> +static int xhci_cmd_address_device(struct grub_xhci *x, grub_uint32_t
> slotid,
> +                                  struct grub_pci_dma_chunk *inctx_dma)
> +{
> +  grub_uint32_t flags =3D 0;
> +  flags |=3D (CR_ADDRESS_DEVICE << 10);
> +  flags |=3D (slotid << 24);
> +
> +  grub_dprintf("xhci", "%s: slotid %d\n", __func__, slotid);
> +  return xhci_cmd_submit(x, inctx_dma, flags);
> +}
> +
> +static int xhci_cmd_configure_endpoint(struct grub_xhci *x, grub_uint32_=
t
> slotid,
> +                                      struct grub_pci_dma_chunk
> *inctx_dma)
> +{
> +  grub_uint32_t flags =3D 0;
> +  flags |=3D (CR_CONFIGURE_ENDPOINT << 10);
> +  flags |=3D (slotid << 24);
> +
> +  grub_dprintf("xhci", "%s: slotid %d\n", __func__, slotid);
> +  return xhci_cmd_submit(x, inctx_dma, flags);
> +}
> +
> +static int xhci_cmd_evaluate_context(struct grub_xhci *x, grub_uint32_t
> slotid,
> +                                    struct grub_pci_dma_chunk *inctx_dma=
)
> +{
> +  grub_uint32_t flags =3D 0;
> +  flags |=3D (CR_EVALUATE_CONTEXT << 10);
> +  flags |=3D (slotid << 24);
> +
> +  grub_dprintf("xhci", "%s: slotid %d\n", __func__, slotid);
> +  return xhci_cmd_submit(x, inctx_dma, flags);
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI host controller initialization
> + *****************************************************************
> + */
> +
> +static grub_usb_err_t
> +grub_xhci_reset (struct grub_xhci *x)
> +{
> +  grub_uint32_t reg;
> +  grub_uint32_t end;
> +
> +  reg =3D grub_xhci_read32(&x->op->usbcmd);
> +  if (reg & GRUB_XHCI_CMD_RS)
> +    {
> +      reg &=3D ~GRUB_XHCI_CMD_RS;
> +      grub_xhci_write32(&x->op->usbcmd, reg);
> +
> +      end =3D grub_get_time_ms () + 32;
> +      while (grub_xhci_read32(&x->op->usbcmd) & GRUB_XHCI_STS_HCH)
> +       {
> +         if (grub_get_time_ms () > end)
> +             return GRUB_USB_ERR_TIMEOUT;
> +
> +         grub_millisleep(1);
> +       }
> +    }
> +
> +  grub_dprintf("xhci", "grub_xhci_reset: resetting HC\n");
> +  grub_xhci_write32(&x->op->usbcmd, GRUB_XHCI_CMD_HCRST);
> +
> +  /* Wait for device to complete reset and be enabled */
> +  end =3D grub_get_time_ms () + 100;
> +  while (grub_xhci_read32(&x->op->usbcmd) & GRUB_XHCI_CMD_HCRST)
> +    {
> +      if (grub_get_time_ms () > end)
> +         return GRUB_USB_ERR_TIMEOUT;
> +
> +      grub_millisleep(1);
> +    }
> +
> +  /* Wait for device to complete reset and be enabled */
> +  end =3D grub_get_time_ms () + 100;
> +  while (grub_xhci_read32(&x->op->usbsts) & GRUB_XHCI_STS_CNR)
> +    {
> +      if (grub_get_time_ms () > end)
> +         return GRUB_USB_ERR_TIMEOUT;
> +
> +      grub_millisleep(1);
> +    }
> +
> +  grub_xhci_write32(&x->op->config, x->slots);
> +  grub_xhci_write32(&x->op->dcbaap_low, grub_dma_get_phys(x->devs_dma));
> +  grub_xhci_write32(&x->op->dcbaap_high, 0);
> +  grub_xhci_write32(&x->op->crcr_low, grub_dma_get_phys(x->cmds_dma)| 1)=
;
> +  grub_xhci_write32(&x->op->crcr_high, 0);
> +  x->cmds->cs =3D 1;
> +
> +  grub_arch_sync_dma_caches(x->cmds, sizeof(*x->cmds));
> +
> +  x->eseg->ptr_low =3D grub_dma_get_phys(x->evts_dma);
> +  x->eseg->ptr_high =3D 0;
> +  x->eseg->size =3D GRUB_XHCI_RING_ITEMS;
> +
> +  grub_arch_sync_dma_caches(x->eseg, sizeof(*x->eseg));
> +
> +  grub_xhci_write32(&x->ir->erstsz, 1);
> +  grub_xhci_write32(&x->ir->erdp_low, grub_dma_get_phys(x->evts_dma));
> +  grub_xhci_write32(&x->ir->erdp_high, 0);
> +  grub_xhci_write32(&x->ir->erstba_low, grub_dma_get_phys(x->eseg_dma));
> +  grub_xhci_write32(&x->ir->erstba_high, 0);
> +  x->evts->cs =3D 1;
> +
> +  grub_arch_sync_dma_caches(x->evts, sizeof(*x->eseg));
> +
> +  xhci_check_status(x);
> +
> +  grub_dprintf ("xhci", "XHCI OP COMMAND: %08x\n",
> +               grub_xhci_read32 (&x->op->usbcmd));
> +  grub_dprintf ("xhci", "XHCI OP STATUS: %08x\n",
> +               grub_xhci_read32 (&x->op->usbsts));
> +  grub_dprintf ("xhci", "XHCI OP PAGESIZE: %08x\n",
> +               grub_xhci_read32 (&x->op->pagesize));
> +  grub_dprintf ("xhci", "XHCI OP DNCTRL: %08x\n",
> +               grub_xhci_read32 (&x->op->dnctl));
> +  grub_dprintf ("xhci", "XHCI OP CRCR_LOW: %08x\n",
> +               grub_xhci_read32 (&x->op->crcr_low));
> +  grub_dprintf ("xhci", "XHCI OP CRCR_HIGH: %08x\n",
> +               grub_xhci_read32 (&x->op->crcr_high));
> +  grub_dprintf ("xhci", "XHCI OP DCBAAP_LOW: %08x\n",
> +               grub_xhci_read32 (&x->op->dcbaap_low));
> +  grub_dprintf ("xhci", "XHCI OP DCBAAP_HIGH: %08x\n",
> +               grub_xhci_read32 (&x->op->dcbaap_high));
> +  grub_dprintf ("xhci", "XHCI OP CONFIG: %08x\n",
> +               grub_xhci_read32 (&x->op->config));
> +  grub_dprintf ("xhci", "XHCI IR ERSTSZ: %08x\n",
> +               grub_xhci_read32 (&x->ir->erstsz));
> +  grub_dprintf ("xhci", "XHCI IR ERDP: %08x\n",
> +               grub_xhci_read32 (&x->ir->erdp_low));
> +  grub_dprintf ("xhci", "XHCI IR ERSTBA: %08x\n",
> +               grub_xhci_read32 (&x->ir->erstba_low));
> +
> +  xhci_check_status(x);
> +
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +static grub_usb_err_t
> +grub_xhci_request_legacy_handoff(volatile struct grub_xhci_xcap *xcap)
> +{
> +  grub_uint32_t end;
> +
> +  end =3D grub_get_time_ms () + 10;
> +  for (;;)
> +    {
> +      grub_uint32_t cap =3D grub_xhci_read32(&xcap->cap);
> +      if (cap & (1 << 16))
> +       grub_xhci_write32(&xcap->cap, cap | (1 << 24));
> +      else
> +        break;
> +
> +      if (grub_get_time_ms () > end)
> +       {
> +         grub_dprintf ("xhci","ERROR: %s TIMEOUT\n", __func__);
> +         return GRUB_USB_ERR_TIMEOUT;
> +       }
> +      grub_millisleep(1);
> +    }
> +    return GRUB_USB_ERR_NONE;
> +}
> +
> +/* PCI iteration function... */
> +void
> +grub_xhci_init_device (volatile void *regs)
> +{
> +  struct grub_xhci *x;
> +  grub_uint32_t hcs1, hcc, reg;
> +
> +  /* Allocate memory for the controller and fill basic values. */
> +  x =3D grub_zalloc (sizeof (*x));
> +  if (!x)
> +    {
> +      grub_dprintf("xhci", "Failed to allocate memory\n");
> +      return;
> +    }
> +  x->caps =3D (volatile struct grub_xhci_caps *) regs;
> +  x->op =3D (volatile struct grub_xhci_op *) (((grub_uint8_t *)regs) +
> +      grub_xhci_read8(&x->caps->caplength));
> +  x->pr =3D (volatile struct grub_xhci_pr *) (((grub_uint8_t *)x->op) +
> +      GRUB_XHCI_PR_OFFSET);
> +  x->db =3D (volatile struct grub_xhci_db *) (((grub_uint8_t *)regs) +
> +      grub_xhci_read32(&x->caps->dboff));
> +  x->ir =3D (volatile struct grub_xhci_ir *) (((grub_uint8_t *)regs) +
> +                 grub_xhci_read32(&x->caps->rtsoff) +
> GRUB_XHCI_IR_OFFSET);
> +
> +  grub_dprintf ("xhci", "XHCI init: CAPLENGTH: 0x%02x\n",
> +               grub_xhci_read8 (&x->caps->caplength));
> +  grub_dprintf ("xhci", "XHCI init: HCIVERSION: 0x%04x\n",
> +               grub_xhci_read16 (&x->caps->hciversion));
> +  grub_dprintf ("xhci", "XHCI init: HCSPARAMS1: 0x%08x\n",
> +               grub_xhci_read32 (&x->caps->hcsparams1));
> +  grub_dprintf ("xhci", "XHCI init: HCSPARAMS2: 0x%08x\n",
> +               grub_xhci_read32 (&x->caps->hcsparams2));
> +  grub_dprintf ("xhci", "XHCI init: HCSPARAMS3: 0x%08x\n",
> +               grub_xhci_read32 (&x->caps->hcsparams3));
> +  grub_dprintf ("xhci", "XHCI init: HCCPARAMS: 0x%08x\n",
> +               grub_xhci_read32 (&x->caps->hcsparams3));
> +  grub_dprintf ("xhci", "XHCI init: DBOFF: 0x%08x\n",
> +               grub_xhci_read32 (&x->caps->dboff));
> +  grub_dprintf ("xhci", "XHCI init: RTOFF: 0x%08x\n",
> +               grub_xhci_read32 (&x->caps->rtsoff));
> +
> +  hcs1 =3D grub_xhci_read32(&x->caps->hcsparams1);
> +  hcc =3D grub_xhci_read32(&x->caps->hccparams);
> +  x->ports =3D (grub_uint32_t) ((hcs1 >> 24) & 0xff);
> +  x->slots =3D (grub_uint32_t) (hcs1      & 0xff);
> +  x->xcap  =3D (grub_uint32_t) ((hcc >> 16) & 0xffff) *
> sizeof(grub_uint32_t);
> +  x->flag64 =3D (grub_uint8_t) ((hcc & 0x04) ? 1 : 0);
> +  grub_dprintf("xhci", "XHCI init: %d ports, %d slots, %d byte contexts\=
n"
> +              , x->ports, x->slots, x->flag64 ? 64 : 32);
> +
> +  if (x->xcap)
> +    {
> +      grub_uint32_t off;
> +      volatile grub_uint8_t *addr =3D (grub_uint8_t *) x->caps + x->xcap=
;
> +      do
> +       {
> +         volatile struct grub_xhci_xcap *xcap =3D (void *)addr;
> +         grub_uint32_t ports, name, cap =3D grub_xhci_read32(&xcap->cap)=
;
> +         switch (cap & 0xff) {
> +         case XHCI_CAP_LEGACY_SUPPORT:
> +           if (grub_xhci_request_legacy_handoff(xcap) !=3D
> GRUB_USB_ERR_NONE)
> +             {
> +               grub_dprintf("xhci", "XHCI init: Failed to get xHCI
> ownership\n");
> +               goto fail;
> +             }
> +           break;
> +         case XHCI_CAP_SUPPORTED_PROTOCOL:
> +           name  =3D grub_xhci_read32(&xcap->data[0]);
> +           ports =3D grub_xhci_read32(&xcap->data[1]);
> +           const grub_uint8_t major =3D (cap >> 24) & 0xff;
> +           const grub_uint8_t minor =3D (cap >> 16) & 0xff;
> +           const grub_uint8_t count =3D (ports >> 8) & 0xff;
> +           const grub_uint8_t start =3D (ports >> 0) & 0xff;
> +           grub_dprintf("xhci", "XHCI init protocol %c%c%c%c %x.%02x"
> +                        ", %d ports (offset %d), def %x\n"
> +                       , (name >>  0) & 0xff
> +                       , (name >>  8) & 0xff
> +                       , (name >> 16) & 0xff
> +                       , (name >> 24) & 0xff
> +                       , major, minor
> +                       , count, start
> +                       , ports >> 16);
> +           if (name =3D=3D 0x20425355 /* "USB " */)
> +             {
> +               if (major =3D=3D 2)
> +                 {
> +                   x->usb2.count =3D count;
> +                 }
> +               else if (major =3D=3D 3)
> +                 {
> +                   x->usb3.start =3D start;
> +                   x->usb3.count =3D count;
> +                 }
> +             }
> +           break;
> +         default:
> +           grub_dprintf("xhci", "XHCI    extcap 0x%x @ %p\n", cap & 0xff=
,
> addr);
> +           break;
> +         }
> +       off =3D (cap >> 8) & 0xff;
> +       addr +=3D off << 2;
> +       }
> +      while (off > 0);
> +    }
> +
> +  x->pagesize =3D xhci_get_pagesize(x);
> +  grub_dprintf("xhci", "XHCI init: Minimum supported page size 0x%x\n",
> +              x->pagesize);
> +
> +  /* Chapter 6.1 Device Context Base Address Array */
> +  x->devs_dma =3D xhci_memalign_dma32(ALIGN_DCBAA,
> +                                   sizeof(*x->devs) * (x->slots + 1),
> +                                   x->pagesize);
> +  if (!x->devs_dma)
> +      goto fail;
> +  x->devs =3D grub_dma_get_virt(x->devs_dma);
> +  grub_memset((void *)x->devs, 0, sizeof(*x->devs) * (x->slots + 1));
> +  grub_arch_sync_dma_caches(x->devs, sizeof(*x->devs) * (x->slots + 1));
> +  grub_dprintf ("xhci", "XHCI init: device memory %p (%x)\n",
> +               grub_dma_get_virt(x->devs_dma),
> +               grub_dma_get_phys(x->devs_dma));
> +
> +  /* Chapter 6.5 Event Ring Segment Table */
> +  x->eseg_dma =3D xhci_memalign_dma32(ALIGN_EVT_RING_TABLE,
> sizeof(*x->eseg), 0);
> +  if (!x->eseg_dma)
> +      goto fail;
> +  x->eseg =3D grub_dma_get_virt(x->eseg_dma);
> +  grub_memset((void *)x->eseg, 0, sizeof(*x->eseg));
> +  grub_arch_sync_dma_caches(x->eseg, sizeof(*x->eseg));
> +  grub_dprintf ("xhci", "XHCI init: event ring table memory %p (%x)\n",
> +               grub_dma_get_virt(x->eseg_dma),
> +               grub_dma_get_phys(x->eseg_dma));
> +
> +  x->cmds_dma =3D xhci_memalign_dma32(ALIGN_CMD_RING_SEG, sizeof(*x->cmd=
s),
> +                                   BOUNDARY_RING);
> +  if (!x->cmds_dma)
> +      goto fail;
> +  x->cmds =3D grub_dma_get_virt(x->cmds_dma);
> +  grub_memset((void *)x->cmds, 0, sizeof(*x->cmds));
> +  grub_arch_sync_dma_caches(x->cmds, sizeof(*x->cmds));
> +  grub_dprintf ("xhci", "XHCI init: command ring memory %p (%x)\n",
> +               grub_dma_get_virt(x->cmds_dma),
> +               grub_dma_get_phys(x->cmds_dma));
> +
> +  x->evts_dma =3D xhci_memalign_dma32(ALIGN_EVT_RING_SEG, sizeof(*x->evt=
s),
> +                                   BOUNDARY_RING);
> +  if (!x->evts_dma)
> +      goto fail;
> +  x->evts =3D grub_dma_get_virt(x->evts_dma);
> +  grub_memset((void *)x->evts, 0, sizeof(*x->evts));
> +  grub_arch_sync_dma_caches(x->evts, sizeof(*x->evts));
> +  grub_dprintf ("xhci", "XHCI init: event ring memory %p (%x)\n",
> +               grub_dma_get_virt(x->evts_dma),
> +               grub_dma_get_phys(x->evts_dma));
> +
> +  /* Chapter 4.20 Scratchpad Buffers */
> +  reg =3D grub_xhci_read32(&x->caps->hcsparams2);
> +  x->spb =3D (reg >> 21 & 0x1f) << 5 | reg >> 27;
> +  if (x->spb)
> +    {
> +      volatile grub_uint64_t *spba;
> +      grub_dprintf("xhci", "%s: setup %d scratch pad buffers\n",
> __func__, x->spb);
> +      x->spba_dma =3D xhci_memalign_dma32(ALIGN_SPBA, sizeof(*spba) *
> x->spb,
> +                                       x->pagesize);
> +      if (!x->spba_dma)
> +       goto fail;
> +
> +      x->spad_dma =3D xhci_memalign_dma32(x->pagesize, x->pagesize * x->=
spb,
> +                                       x->pagesize);
> +      if (!x->spad_dma)
> +       {
> +         grub_dma_free(x->spba_dma);
> +         goto fail;
> +       }
> +
> +      spba =3D grub_dma_get_virt(x->spba_dma);
> +      for (grub_uint32_t i =3D 0; i < x->spb; i++)
> +       spba[i] =3D (grub_addr_t)grub_dma_get_phys(x->spad_dma) + (i *
> x->pagesize);
> +      grub_arch_sync_dma_caches(x->spba_dma, sizeof(*spba) * x->spb);
> +
> +      x->devs[0].ptr_low =3D grub_dma_get_phys(x->spba_dma);
> +      x->devs[0].ptr_high =3D 0;
> +      grub_arch_sync_dma_caches(x->devs_dma, sizeof(x->devs[0]));
> +      grub_dprintf ("xhci", "XHCI init: Allocated %d scratch buffers of
> size 0x%x\n",
> +                   x->spb, x->pagesize);
> +    }
> +
> +  grub_xhci_reset(x);
> +
> +  /* Set the running bit */
> +  reg =3D grub_xhci_read32 (&x->op->usbcmd);
> +  reg |=3D GRUB_XHCI_CMD_RS;
> +  grub_xhci_write32 (&x->op->usbcmd, reg);
> +
> +  /* Link to xhci now that initialisation is successful.  */
> +  x->next =3D xhci;
> +  xhci =3D x;
> +
> +  return;
> +
> +fail:
> +  grub_dprintf ("xhci", "XHCI grub_xhci_pci_iter: FAILED!\n");
> +  if (x)
> +    {
> +      if (x->devs_dma)
> +       grub_dma_free (x->devs_dma);
> +      if (x->eseg_dma)
> +       grub_dma_free (x->eseg_dma);
> +      if (x->cmds_dma)
> +       grub_dma_free (x->cmds_dma);
> +      if (x->evts_dma)
> +       grub_dma_free (x->evts_dma);
> +      if (x->spad_dma)
> +       grub_dma_free (x->spad_dma);
> +      if (x->spba_dma)
> +       grub_dma_free (x->spba_dma);
> +    }
> +  grub_free (x);
> +
> +  return;
> +}
> +
> +static int
> +grub_xhci_iterate (grub_usb_controller_iterate_hook_t hook, void
> *hook_data)
> +{
> +  struct grub_xhci *x;
> +  struct grub_usb_controller dev;
> +
> +  for (x =3D xhci; x; x =3D x->next)
> +    {
> +      dev.data =3D x;
> +      if (hook (&dev, hook_data))
> +       return 1;
> +    }
> +
> +  return 0;
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI maintainance functions
> + *****************************************************************
> + */
> +
> +static grub_usb_err_t
> +grub_xhci_update_hub_portcount (struct grub_xhci *x,
> +                               grub_usb_transfer_t transfer,
> +                               grub_uint32_t slotid)
> +{
> +  struct grub_pci_dma_chunk *in_dma;
> +  volatile struct grub_xhci_slotctx *hdslot;
> +
> +  if (!transfer || !transfer->dev || !transfer->dev->nports)
> +    return GRUB_USB_ERR_NONE;
> +
> +  hdslot =3D grub_dma_phys2virt(x->devs[slotid].ptr_low, x->devs_dma);
> +  if ((hdslot->ctx[3] >> 27) =3D=3D 3)
> +    /* Already configured */
> +    return 0;
> +
> +  grub_dprintf("xhci", "%s: updating hub config to %d ports\n", __func__=
,
> +              transfer->dev->nports);
> +
> +  xhci_check_status(x);
> +
> +  /* Allocate input context. */
> +  in_dma =3D grub_xhci_alloc_inctx(x, 1, transfer->dev);
> +  if (!in_dma)
> +    return GRUB_USB_ERR_INTERNAL;
> +  volatile struct grub_xhci_inctx *in =3D grub_dma_get_virt(in_dma);
> +
> +  /* Only Slot Context is affected */
> +  in->add =3D 0x1;
> +
> +  /* Hub fields are already set in grub_xhci_alloc_inctx() */
> +  int cc =3D xhci_cmd_configure_endpoint(x, slotid, in_dma);
> +  grub_dma_free(in_dma);
> +
> +  if (cc !=3D CC_SUCCESS)
> +    {
> +      grub_dprintf("xhci", "%s: reconf ctl endpoint: failed (cc %d)\n",
> +                  __func__, cc);
> +      return GRUB_USB_ERR_BADDEVICE;
> +    }
> +
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +static grub_usb_err_t
> +grub_xhci_update_max_paket_size (struct grub_xhci *x,
> +                                grub_usb_transfer_t transfer,
> +                                grub_uint32_t slotid)
> +{
> +  struct grub_pci_dma_chunk *in_dma;
> +  grub_uint32_t epid =3D 1;
> +
> +  if (!transfer || !transfer->dev || !transfer->dev->descdev.maxsize0)
> +    return GRUB_USB_ERR_NONE;
> +
> +  grub_dprintf("xhci", "%s: updating max packet size to 0x%x\n", __func_=
_,
> +              transfer->dev->descdev.maxsize0);
> +
> +  xhci_check_status(x);
> +
> +  /* Allocate input context and initialize endpoint info. */
> +  in_dma =3D grub_xhci_alloc_inctx(x, epid, transfer->dev);
> +  if (!in_dma)
> +    return GRUB_USB_ERR_INTERNAL;
> +  volatile struct grub_xhci_inctx *in =3D grub_dma_get_virt(in_dma);
> +  in->add =3D (1 << epid);
> +
> +  struct grub_xhci_epctx *ep =3D (void*)&in[(epid+1) << x->flag64];
> +  ep->ctx[1]   |=3D (transfer->max << 16);
> +
> +  int cc =3D xhci_cmd_evaluate_context(x, slotid, in_dma);
> +  grub_dma_free(in_dma);
> +
> +  if (cc !=3D CC_SUCCESS)
> +    {
> +      grub_dprintf("xhci", "%s: reconf ctl endpoint: failed (cc %d)\n",
> +                  __func__, cc);
> +      return GRUB_USB_ERR_BADDEVICE;
> +    }
> +
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI endpoint enablement functions
> + *****************************************************************
> + */
> +
> +static inline grub_uint32_t
> +grub_xhci_calc_interval(grub_usb_speed_t speed,
> +                        grub_uint16_t bInterval)
> +{
> +  grub_uint32_t calcInterval;
> +  grub_uint16_t temp;
> +
> +  /* Interval is calculated depending on device speed (6.2.3.6) */
> +  calcInterval =3D 0;
> +  switch (speed)
> +    {
> +      case GRUB_USB_SPEED_LOW:
> +      case GRUB_USB_SPEED_FULL:
> +        /* Map 1-255 to 3-10 */
> +        temp =3D grub_min(grub_max(bInterval, 1), 255);
> +        for (calcInterval =3D 0; temp !=3D 1; calcInterval++)
> +          temp =3D temp >> 1;
> +        calcInterval +=3D 3;
> +        break;
> +      case GRUB_USB_SPEED_HIGH:
> +      case GRUB_USB_SPEED_SUPER:
> +        /* Map 1-16 to 0-15 */
> +        calcInterval =3D grub_min(grub_max(bInterval, 1), 16) - 1;
> +        break;
> +      default:
> +        grub_dprintf("xhci", "%s: No device speed provided!\n", __func__=
);
> +        break;
> +    }
> +
> +  return calcInterval;
> +}
> +
> +static inline struct grub_usb_desc_endp*
> +grub_xhci_get_endp(struct grub_usb_device *dev,
> +                   grub_uint8_t endp_addr)
> +{
> +  for (int currif =3D 0; currif < dev->config[0].descconf->numif; ++curr=
if)
> +    for (int currep =3D 0; currep <
> dev->config[0].interf[currif].descif->endpointcnt; ++currep)
> +      if (dev->config[0].interf[currif].descendp[currep]->endp_addr =3D=
=3D
> endp_addr)
> +        return dev->config[0].interf[currif].descendp[currep];
> +
> +  return NULL;
> +}
> +
> +static grub_usb_err_t
> +grub_xhci_prepare_endpoint (struct grub_xhci *x,
> +                           struct grub_usb_device *dev,
> +                           grub_uint8_t endpoint,
> +                           grub_transfer_type_t dir,
> +                           grub_uint32_t maxpaket,
> +                           struct grub_xhci_priv *priv)
> +{
> +  grub_uint32_t epid;
> +  struct grub_pci_dma_chunk *reqs_dma;
> +  struct grub_pci_dma_chunk *in_dma;
> +  volatile struct grub_xhci_ring *reqs;
> +  volatile struct grub_xhci_slotctx *slotctx;
> +  struct grub_usb_desc_endp *endp;
> +
> +  if (!x || !priv)
> +    return GRUB_USB_ERR_INTERNAL;
> +
> +  xhci_check_status(x);
> +
> +  if (endpoint =3D=3D 0)
> +    {
> +      epid =3D 1;
> +    }
> +  else
> +    {
> +      epid =3D (endpoint & 0x0f) * 2;
> +      epid +=3D (dir =3D=3D GRUB_USB_TRANSFER_TYPE_IN) ? 1 : 0;
> +    }
> +  grub_dprintf("xhci", "%s: epid %d\n", __func__, epid);
> +
> +  /* Test if already prepared */
> +  if (priv->slotid > 0 && priv->enpoint_trbs[epid] !=3D NULL)
> +    return GRUB_USB_ERR_NONE;
> +
> +  /* Allocate DMA buffer as endpoint cmd TRB */
> +  reqs_dma =3D xhci_memalign_dma32(ALIGN_TRB, sizeof(*reqs),
> +                                BOUNDARY_RING);
> +  if (!reqs_dma)
> +    return GRUB_USB_ERR_INTERNAL;
> +  reqs =3D grub_dma_get_virt(reqs_dma);
> +  grub_memset((void *)reqs, 0, sizeof(*reqs));
> +  reqs->cs =3D 1;
> +
> +  grub_arch_sync_dma_caches(reqs, sizeof(*reqs));
> +
> +  /* Allocate input context and initialize endpoint info. */
> +  in_dma =3D grub_xhci_alloc_inctx(x, epid, dev);
> +  if (!in_dma)
> +    {
> +      grub_dma_free(reqs_dma);
> +      return GRUB_USB_ERR_INTERNAL;
> +    }
> +  volatile struct grub_xhci_inctx *in =3D grub_dma_get_virt(in_dma);
> +  in->add =3D 0x01 | (1 << epid);
> +
> +  struct grub_xhci_epctx *ep =3D (void *) &in[(epid + 1) << x->flag64];
> +  if (endpoint =3D=3D 0)
> +    {
> +      /* Control EP 0 does not have a descriptor */
> +      ep->ctx[1] |=3D GRUB_USB_EP_CONTROL << 3;
> +      ep->ctx[1] |=3D 1 << 5;  //Input
> +      if (priv->max_packet =3D=3D 0)
> +        priv->max_packet =3D maxpaket;
> +    }
> +  else
> +    {
> +      endp =3D grub_xhci_get_endp(dev, endpoint);
> +      if (endp =3D=3D NULL)
> +        {
> +          grub_dprintf ("xhci", "%s: Failed to get EP=3D0x%x
> descriptor!\n", __func__, endpoint);
> +          grub_dma_free (reqs_dma);
> +          grub_dma_free (in_dma);
> +          return GRUB_USB_ERR_INTERNAL;
> +        }
> +      ep->ctx[1] |=3D (grub_usb_get_ep_type (endp) << 3);
> +      /* Set bit 5 when EP =3D input */
> +      if (endp->endp_addr & 0x80)
> +        ep->ctx[1] |=3D 1 << 5;
> +
> +      if (grub_usb_get_ep_type (endp) =3D=3D GRUB_USB_EP_INTERRUPT)
> +        ep->ctx[0] |=3D (grub_xhci_calc_interval (dev->speed,
> endp->interval) & 0xff) << 16;
> +    }
> +
> +  ep->ctx[1]   |=3D maxpaket << 16;
> +  ep->deq_low  =3D grub_dma_get_phys(reqs_dma);
> +  ep->deq_low  |=3D 1;    /* dcs */
> +  ep->length   =3D maxpaket;
> +
> +  grub_dprintf("xhci", "%s: ring %p, epid %d, max %d\n", __func__,
> +              reqs, epid, maxpaket);
> +  if (epid =3D=3D 1 || priv->slotid =3D=3D 0) {
> +    /* Enable slot. */
> +    int slotid =3D xhci_cmd_enable_slot(x);
> +    if (slotid < 0)
> +      {
> +       grub_dprintf("xhci", "%s: enable slot: failed\n", __func__);
> +       grub_dma_free(reqs_dma);
> +       grub_dma_free(in_dma);
> +       return GRUB_USB_ERR_BADDEVICE;
> +      }
> +    grub_dprintf("xhci", "%s: get slot %d assigned\n", __func__, slotid)=
;
> +
> +    grub_uint32_t size =3D (sizeof(struct grub_xhci_slotctx) * 32) <<
> x->flag64;
> +
> +    /* Allocate memory for the device specific slot context */
> +    priv->slotctx_dma =3D xhci_memalign_dma32(ALIGN_SLOTCTX, size,
> +                                           x->pagesize);
> +    if (!priv->slotctx_dma)
> +      {
> +       grub_dprintf("xhci", "%s: grub_memalign_dma32 failed\n", __func__=
);
> +       grub_dma_free(reqs_dma);
> +       grub_dma_free(in_dma);
> +       return GRUB_USB_ERR_INTERNAL;
> +      }
> +    slotctx =3D grub_dma_get_virt(priv->slotctx_dma);
> +
> +    grub_dprintf("xhci", "%s: enable slot: got slotid %d\n", __func__,
> slotid);
> +    grub_memset((void *)slotctx, 0, size);
> +    grub_arch_sync_dma_caches(slotctx, size);
> +
> +    x->devs[slotid].ptr_low =3D grub_dma_get_phys(priv->slotctx_dma);
> +    x->devs[slotid].ptr_high =3D 0;
> +    grub_arch_sync_dma_caches(&x->devs[slotid], sizeof(x->devs[0]));
> +
> +    /* Send set_address command. */
> +    int cc =3D xhci_cmd_address_device(x, slotid, in_dma);
> +    if (cc !=3D CC_SUCCESS)
> +      {
> +       grub_dprintf("xhci","%s: address device: failed (cc %d)\n",
> __func__, cc);
> +       cc =3D xhci_cmd_disable_slot(x, slotid);
> +       if (cc !=3D CC_SUCCESS) {
> +           grub_dprintf("xhci", "%s: disable failed (cc %d)\n", __func__=
,
> cc);
> +       } else {
> +         x->devs[slotid].ptr_low =3D 0;
> +         x->devs[slotid].ptr_high =3D 0;
> +         grub_arch_sync_dma_caches(&x->devs[slotid], sizeof(x->devs[0]))=
;
> +       }
> +       grub_dma_free(priv->slotctx_dma);
> +       grub_dma_free(reqs_dma);
> +       grub_dma_free(in_dma);
> +       return GRUB_USB_ERR_BADDEVICE;
> +      }
> +    priv->enpoint_trbs[epid] =3D reqs;
> +    priv->enpoint_trbs_dma[epid] =3D reqs_dma;
> +    priv->slotid =3D slotid;
> +  }
> +  if (epid !=3D 1)
> +    {
> +       /* Send configure command. */
> +       int cc =3D xhci_cmd_configure_endpoint(x, priv->slotid, in_dma);
> +       if (cc !=3D CC_SUCCESS)
> +         {
> +           grub_dprintf("xhci", "%s: configure endpoint: failed (cc
> %d)\n",
> +                        __func__, cc);
> +           grub_dma_free(reqs_dma);
> +           grub_dma_free(in_dma);
> +           return GRUB_USB_ERR_BADDEVICE;
> +         }
> +      priv->enpoint_trbs[epid] =3D reqs;
> +      priv->enpoint_trbs_dma[epid] =3D reqs_dma;
> +    }
> +
> +  grub_dprintf("xhci", "%s: done\n", __func__);
> +  grub_dma_free(in_dma);
> +
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +
> +/*
> + *****************************************************************
> + * xHCI transfer helper functions
> + *****************************************************************
> + */
> +
> +static grub_usb_err_t
> +grub_xhci_usb_to_grub_err (unsigned char status)
> +{
> +  if (status !=3D CC_SUCCESS)
> +    grub_dprintf("xhci", "%s: xfer failed (cc %d)\n", __func__, status);
> +  else
> +    grub_dprintf("xhci", "%s: xfer done   (cc %d)\n", __func__, status);
> +
> +  if (status =3D=3D CC_BABBLE_DETECTED)
> +    return GRUB_USB_ERR_BABBLE;
> +  else if (status =3D=3D CC_DATA_BUFFER_ERROR)
> +    return GRUB_USB_ERR_DATA;
> +  else if (status =3D=3D CC_STALL_ERROR)
> +    return GRUB_USB_ERR_STALL;
> +  else if (status !=3D CC_SUCCESS)
> +    return GRUB_USB_ERR_NAK;
> +
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +static int
> +grub_xhci_transfer_is_zlp(grub_usb_transfer_t transfer, int idx)
> +{
> +  if (idx >=3D transfer->transcnt)
> +    return 0;
> +
> +  grub_usb_transaction_t tr =3D &transfer->transactions[idx];
> +
> +  return (tr->size =3D=3D 0) &&
> +    ((tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_OUT) ||
> +    (tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_IN));
> +}
> +
> +static int
> +grub_xhci_transfer_is_last(grub_usb_transfer_t transfer, int idx)
> +{
> +    return (idx + 1) =3D=3D transfer->transcnt;
> +}
> +
> +static int
> +grub_xhci_transfer_is_data(grub_usb_transfer_t transfer, int idx)
> +{
> +  grub_usb_transaction_t tr;
> +
> +  if (idx >=3D transfer->transcnt)
> +    return 0;
> +
> +  tr =3D &transfer->transactions[idx];
> +  if (tr->size =3D=3D 0 ||
> +      (tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_SETUP))
> +    return 0;
> +
> +  /* If there's are no DATA packets before it's a DATA packet */
> +  for (int i =3D idx - 1; i >=3D 0; i--)
> +    {
> +      tr =3D &transfer->transactions[i];
> +      if (tr->size > 0 &&
> +         ((tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_OUT) ||
> +         (tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_IN)))
> +           return 0;
> +
> +    }
> +  return 1;
> +}
> +
> +static int
> +grub_xhci_transfer_is_in(grub_usb_transfer_t transfer, int idx)
> +{
> +  grub_usb_transaction_t tr;
> +
> +  if (idx >=3D transfer->transcnt)
> +    return 0;
> +
> +  tr =3D &transfer->transactions[idx];
> +
> +  return tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_IN;
> +}
> +
> +static int
> +grub_xhci_transfer_is_normal(grub_usb_transfer_t transfer, int idx)
> +{
> +  grub_usb_transaction_t tr;
> +
> +  if (idx >=3D transfer->transcnt)
> +    return 0;
> +
> +  tr =3D &transfer->transactions[idx];
> +  if (tr->size =3D=3D 0 ||
> +      (tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_SETUP))
> +    return 0;
> +
> +  /* If there's at least one DATA packet before it's a normal */
> +  for (int i =3D idx - 1; i >=3D 0; i--)
> +    {
> +      tr =3D &transfer->transactions[i];
> +      if (tr->size > 0 &&
> +         ((tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_OUT) ||
> +         (tr->pid =3D=3D GRUB_USB_TRANSFER_TYPE_IN)))
> +           return 1;
> +
> +    }
> +  return 0;
> +}
> +
> +static int
> +grub_xhci_transfer_next_is_normal(grub_usb_transfer_t transfer, int idx)
> +{
> +  return grub_xhci_transfer_is_normal(transfer, idx + 1);
> +}
> +
> +static int
> +grub_xhci_transfer_next_is_in(grub_usb_transfer_t transfer, int idx)
> +{
> +  return grub_xhci_transfer_is_in(transfer, idx + 1);
> +}
> +
> +static grub_uint8_t grub_xhci_epid_from_transfer(grub_usb_transfer_t
> transfer)
> +{
> +  grub_uint8_t epid;
> +
> +  if (transfer->endpoint =3D=3D 0) {
> +      epid =3D 1;
> +  } else {
> +    epid =3D (transfer->endpoint & 0x0f) * 2;
> +    epid +=3D (transfer->dir =3D=3D GRUB_USB_TRANSFER_TYPE_IN) ? 1 : 0;
> +  }
> +  return epid;
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI transfer functions
> + *****************************************************************
> + */
> +
> +static grub_usb_err_t
> +grub_xhci_setup_transfer (grub_usb_controller_t dev,
> +                         grub_usb_transfer_t transfer)
> +{
> +  struct grub_xhci_transfer_controller_data *cdata;
> +  struct grub_xhci *x =3D (struct grub_xhci *) dev->data;
> +  grub_uint8_t epid;
> +  grub_usb_err_t err;
> +  volatile struct grub_xhci_ring *reqs;
> +  int rc;
> +  struct grub_xhci_priv *priv;
> +
> +   xhci_check_status(x);
> +
> +  if (!dev || !transfer || !transfer->dev || !transfer->dev->xhci_priv)
> +    return GRUB_USB_ERR_INTERNAL;
> +
> +  priv =3D transfer->dev->xhci_priv;
> +  err =3D grub_xhci_prepare_endpoint(x, transfer->dev,
> +                                  transfer->endpoint,
> +                                  transfer->dir,
> +                                  transfer->max,
> +                                  priv);
> +
> +  if (err !=3D GRUB_USB_ERR_NONE)
> +    return err;
> +
> +  epid =3D grub_xhci_epid_from_transfer(transfer);
> +  reqs =3D priv->enpoint_trbs[epid];
> +
> +
> +  if (xhci_ring_full (reqs)) {
> +       grub_dprintf("xhci_event", "%s: ERROR: ring %p is full, discardin=
g
> TRB, eidx %d nidx %d\n",
> +                                __func__, reqs, reqs->eidx, reqs->nidx);
> +
> +       xhci_process_events (x);
> +       return GRUB_USB_ERR_INTERNAL;
> +  }
> +
> +  /* Update the max packet size once descdev.maxsize0 is valid */
> +  if (epid =3D=3D 1 &&
> +      (transfer->dev->descdev.maxsize0 > 0) &&
> +      (priv->max_packet !=3D transfer->dev->descdev.maxsize0))
> +    {
> +      priv->max_packet =3D transfer->dev->descdev.maxsize0;
> +      err =3D grub_xhci_update_max_paket_size(x, transfer, priv->slotid)=
;
> +      if (err !=3D GRUB_USB_ERR_NONE)
> +        {
> +          grub_dprintf("xhci", "%s: Updating max packet size failed\n",
> __func__);
> +          return err;
> +        }
> +    }
> +  if (epid =3D=3D 1 &&
> +      transfer->dev->descdev.class =3D=3D 9 &&
> +      transfer->dev->nports > 0)
> +    {
> +      err =3D grub_xhci_update_hub_portcount(x, transfer, priv->slotid);
> +      if (err !=3D GRUB_USB_ERR_NONE)
> +        {
> +          grub_dprintf("xhci", "%s: Updating max packet size failed\n",
> __func__);
> +          return err;
> +        }
> +    }
> +
> +  /* Allocate private data for the transfer */
> +  cdata =3D grub_zalloc(sizeof(*cdata));
> +  if (!cdata)
> +    return GRUB_USB_ERR_INTERNAL;
> +
> +
> +  transfer->controller_data =3D cdata;
> +
> +  /* Now queue the transfer onto the TRB */
> +  if (transfer->type =3D=3D GRUB_USB_TRANSACTION_TYPE_CONTROL)
> +  {
> +    volatile struct grub_usb_packet_setup *setupdata;
> +    setupdata =3D (void *)transfer->transactions[0].data;
> +    grub_dprintf("xhci", "%s: CONTROLL TRANS req %d\n", __func__,
> setupdata->request);
> +    grub_dprintf("xhci", "%s: CONTROLL TRANS length %d\n", __func__,
> setupdata->length);
> +
> +    if (setupdata && setupdata->request =3D=3D GRUB_USB_REQ_SET_ADDRESS)
> +      return GRUB_USB_ERR_NONE;
> +
> +    if (transfer->transcnt < 2)
> +      return GRUB_USB_ERR_INTERNAL;
> +
> +    for (int i =3D 0; i < transfer->transcnt; i++)
> +      {
> +       grub_uint32_t flags =3D 0;
> +       grub_uint64_t inline_data;
> +       grub_usb_transaction_t tr =3D &transfer->transactions[i];
> +
> +       switch (tr->pid) {
> +         case GRUB_USB_TRANSFER_TYPE_SETUP:
> +             grub_dprintf("xhci", "%s: SETUP PKG\n", __func__);
> +             grub_dprintf("xhci", "%s: transfer->size %d\n", __func__,
> transfer->size);
> +             grub_dprintf("xhci", "%s: tr->size %d SETUP PKG\n",
> __func__, tr->size);
> +
> +           flags |=3D (TR_SETUP << 10);
> +           flags |=3D TRB_TR_IDT;
> +
> +           if (transfer->size > 0)
> +             {
> +               if (grub_xhci_transfer_next_is_in(transfer, i))
> +                 flags |=3D (3 << 16); /* TRT IN */
> +               else
> +                 flags |=3D (2 << 16); /* TRT OUT */
> +             }
> +           break;
> +         case GRUB_USB_TRANSFER_TYPE_OUT:
> +           grub_dprintf("xhci", "%s: OUT PKG\n", __func__);
> +           cdata->transfer_size +=3D tr->size;
> +           break;
> +         case GRUB_USB_TRANSFER_TYPE_IN:
> +           grub_dprintf("xhci", "%s: IN PKG\n", __func__);
> +           cdata->transfer_size +=3D tr->size;
> +           flags |=3D TRB_TR_DIR;
> +           break;
> +       }
> +
> +       if (grub_xhci_transfer_is_normal(transfer, i))
> +         flags |=3D (TR_NORMAL << 10);
> +       else if (grub_xhci_transfer_is_data(transfer, i))
> +         flags |=3D (TR_DATA << 10);
> +       else if (grub_xhci_transfer_is_zlp(transfer, i))
> +         flags |=3D (TR_STATUS << 10);
> +
> +       if (grub_xhci_transfer_next_is_normal(transfer, i))
> +         flags |=3D TRB_TR_CH;
> +
> +       if (grub_xhci_transfer_is_last(transfer, i))
> +         flags |=3D TRB_TR_IOC;
> +
> +       /* Assume the ring has enough free space for all TRBs */
> +       if (flags & TRB_TR_IDT && tr->size <=3D (int)sizeof(inline_data))
> +         {
> +           grub_memcpy(&inline_data, (void *)tr->data, tr->size);
> +           xhci_trb_queue(reqs, inline_data, tr->size, flags);
> +         }
> +       else
> +         {
> +           xhci_trb_queue(reqs, tr->data, tr->size, flags);
> +         }
> +      }
> +  }
> +  else if (transfer->type =3D=3D GRUB_USB_TRANSACTION_TYPE_BULK)
> +    {
> +      for (int i =3D 0; i < transfer->transcnt; i++)
> +       {
> +         grub_uint32_t flags =3D (TR_NORMAL << 10);
> +         grub_usb_transaction_t tr =3D &transfer->transactions[i];
> +         switch (tr->pid) {
> +           case GRUB_USB_TRANSFER_TYPE_OUT:
> +             grub_dprintf("xhci", "%s: OUT PKG\n", __func__);
> +             cdata->transfer_size +=3D tr->size;
> +             break;
> +           case GRUB_USB_TRANSFER_TYPE_IN:
> +             grub_dprintf("xhci", "%s: IN PKG\n", __func__);
> +             cdata->transfer_size +=3D tr->size;
> +             flags |=3D TRB_TR_DIR;
> +             break;
> +           case GRUB_USB_TRANSFER_TYPE_SETUP:
> +             break;
> +         }
> +         if (grub_xhci_transfer_is_last(transfer, i))
> +           flags |=3D TRB_TR_IOC;
> +
> +         /* The ring might be to small, submit while adding new entries =
*/
> +         rc =3D xhci_trb_queue_and_flush(x, priv->slotid, epid,
> +                                 reqs, tr->data, tr->size, flags);
> +         if (rc < 0)
> +           return GRUB_USB_ERR_TIMEOUT;
> +         else if (rc > 1)
> +           return grub_xhci_usb_to_grub_err(rc);
> +
> +       }
> +    }
> +  xhci_doorbell(x, priv->slotid, epid);
> +
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +static grub_usb_err_t
> +grub_xhci_check_transfer (grub_usb_controller_t dev,
> +                         grub_usb_transfer_t transfer, grub_size_t *
> actual)
> +{
> +  grub_uint32_t status;
> +  grub_uint32_t remaining;
> +  grub_uint8_t epid;
> +  volatile struct grub_xhci_ring *reqs;
> +  grub_usb_err_t err;
> +  int rc;
> +
> +  if (!dev->data || !transfer->controller_data || !transfer->dev ||
> +      !transfer->dev->xhci_priv)
> +    return GRUB_USB_ERR_INTERNAL;
> +
> +
> +  struct grub_xhci_priv *priv =3D transfer->dev->xhci_priv;
> +  struct grub_xhci *x =3D (struct grub_xhci *) dev->data;
> +  struct grub_xhci_transfer_controller_data *cdata =3D
> +    transfer->controller_data;
> +
> +  xhci_check_status(x);
> +  xhci_process_events(x);
> +
> +  epid =3D grub_xhci_epid_from_transfer(transfer);
> +
> +  reqs =3D priv->enpoint_trbs[epid];
> +
> +  /* Get current status from event ring buffer */
> +  status =3D (reqs->evt.status>> 24) & 0xff;
> +  remaining =3D reqs->evt.status & 0xffffff;
> +
> +  /* Ignore CC Short Packets */
> +  if (status =3D=3D CC_SHORT_PACKET)
> +    status =3D CC_SUCCESS;
> +
> +  if (status !=3D CC_STOPPED_LENGTH_INVALID) {
> +    *actual =3D cdata->transfer_size - remaining;
> +  } else {
> +    *actual =3D 0;
> +  }
> +
> +  if (xhci_ring_busy(reqs))
> +      return GRUB_USB_ERR_WAIT;
> +
> +  grub_free(cdata);
> +
> +  grub_dprintf("xhci", "%s: xfer done\n", __func__);
> +
> +  err =3D grub_xhci_usb_to_grub_err(status);
> +  if (err !=3D GRUB_USB_ERR_NONE)
> +    {
> +      if (status =3D=3D CC_STALL_ERROR)
> +       {
> +         /* Clear the stall by resetting the endpoint */
> +         rc =3D xhci_cmd_reset_endpoint(x, priv->slotid, epid, 1);
> +
> +         if (rc < 0)
> +           return GRUB_USB_ERR_TIMEOUT;
> +
> +         return GRUB_USB_ERR_STALL;
> +       }
> +      else if (remaining > 0)
> +       {
> +       return GRUB_USB_ERR_DATA;
> +       }
> +    }
> +
> +  return err;
> +}
> +
> +static grub_usb_err_t
> +grub_xhci_cancel_transfer (grub_usb_controller_t dev,
> +                       grub_usb_transfer_t transfer)
> +{
> +  grub_uint8_t epid;
> +  volatile struct grub_xhci_ring *reqs;
> +  struct grub_pci_dma_chunk *enpoint_trbs_dma;
> +  grub_addr_t deque_pointer;
> +  int rc;
> +  volatile struct grub_xhci_epctx *epctx;
> +  int ep_state;
> +
> +  if (!dev->data || !transfer->controller_data || !transfer->dev ||
> +      !transfer->dev->xhci_priv)
> +      return GRUB_USB_ERR_INTERNAL;
> +
> +  struct grub_xhci *x =3D (struct grub_xhci *) dev->data;
> +  struct grub_xhci_transfer_controller_data *cdata =3D
> +    transfer->controller_data;
> +  struct grub_xhci_priv *priv =3D transfer->dev->xhci_priv;
> +
> +  epid =3D grub_xhci_epid_from_transfer(transfer);
> +
> +  enpoint_trbs_dma =3D priv->enpoint_trbs_dma[epid];
> +  reqs =3D priv->enpoint_trbs[epid];
> +
> +  /* check endpoint state */
> +  epctx =3D grub_dma_get_virt(priv->slotctx_dma);
> +  ep_state =3D (epctx + epid)->ctx[0] & 0x7;
> +  grub_dprintf("xhci_event", "%s: epid %d ep_state %d\n", __func__, epid=
,
> ep_state);
> +
> +  if (ep_state =3D=3D 1) {
> +       /* running state: abort the current command */
> +       rc =3D xhci_cmd_stop_endpoint(x, priv->slotid, epid, 0);
> +  } else if (ep_state =3D=3D 2) {
> +       /* halted state: reset endpoint */
> +       rc =3D xhci_cmd_reset_endpoint(x, priv->slotid, epid, 0);
> +  } else {
> +         grub_dprintf("xhci_event", "%s: WRONG EP STATE! ep_state %d\n",
> __func__, ep_state);
> +         rc =3D 0;
> +  }
> +
> +  if (rc < 0) {
> +       grub_dprintf("xhci_event", "%s: GRUB_USB_ERR_TIMEOUT! rc %d\n",
> __func__, rc);
> +       return GRUB_USB_ERR_TIMEOUT;
> +  }
> +
> +  /* reset buffers too */
> +  grub_memset((void *)reqs->ring, 0, sizeof(struct grub_xhci_trb) *
> GRUB_XHCI_RING_ITEMS);
> +
> +
> +  /* Reset state */
> +  reqs->nidx =3D 0;
> +  reqs->eidx =3D 0;
> +  reqs->cs =3D 1;
> +
> +  grub_arch_sync_dma_caches(reqs, sizeof(*reqs));
> +
> +  /* Reset the dequeue pointer to the begging of the TRB */
> +  deque_pointer =3D grub_dma_get_phys(enpoint_trbs_dma);
> +  rc =3D xhci_cmd_set_dequeue_pointer(x, priv->slotid, epid, deque_point=
er|
> 1 );
> +  if (rc < 0)
> +    return GRUB_USB_ERR_TIMEOUT;
> +
> +  reqs->evt.ptr_low =3D 0;
> +  reqs->evt.ptr_high =3D 0;
> +  reqs->evt.control =3D 0;
> +  reqs->evt.status =3D 0;
> +
> +  grub_arch_sync_dma_caches(reqs, sizeof(*reqs));
> +
> +  grub_free (cdata);
> +  transfer->controller_data =3D NULL;
> +
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI port status functions
> + *****************************************************************
> + */
> +
> +static int
> +grub_xhci_hubports (grub_usb_controller_t dev)
> +{
> +  struct grub_xhci *x =3D (struct grub_xhci *) dev->data;
> +  grub_uint32_t portinfo;
> +
> +  portinfo =3D x->ports;
> +  grub_dprintf ("xhci", "root hub ports=3D%d\n", portinfo);
> +  return portinfo;
> +}
> +
> +static grub_usb_err_t
> +grub_xhci_portstatus (grub_usb_controller_t dev,
> +                         unsigned int port, unsigned int enable)
> +{
> +  struct grub_xhci *x =3D (struct grub_xhci *) dev->data;
> +  grub_uint32_t portsc, pls;
> +  grub_uint32_t end;
> +
> +  portsc =3D grub_xhci_read32(&x->pr[port].portsc);
> +  pls =3D xhci_get_field(portsc, XHCI_PORTSC_PLS);
> +
> +  grub_dprintf("xhci", "grub_xhci_portstatus port #%d: 0x%08x,%s%s pls %=
d
> enable %d\n",
> +              port, portsc,
> +              (portsc & GRUB_XHCI_PORTSC_PP)  ? " powered," : "",
> +              (portsc & GRUB_XHCI_PORTSC_PED) ? " enabled," : "",
> +              pls, enable);
> +  xhci_check_status(x);
> +
> +  if ((enable && (portsc & GRUB_XHCI_PORTSC_PED)) ||
> +      (!enable && !(portsc & GRUB_XHCI_PORTSC_PED)))
> +    return GRUB_USB_ERR_NONE;
> +
> +  if (!enable)
> +    {
> +      /* Disable port */
> +      grub_xhci_write32(&x->pr[port].portsc, portsc |
> GRUB_XHCI_PORTSC_PED);
> +      return GRUB_USB_ERR_NONE;
> +   }
> +
> +  grub_dprintf ("xhci", "portstatus: XHCI STATUS: %08x\n",
> +               grub_xhci_read32(&x->op->usbsts));
> +  grub_dprintf ("xhci",
> +               "portstatus: begin, iobase=3D%p, port=3D%d, status=3D0x%0=
8x\n",
> +               x->caps, port, portsc);
> +
> +  switch (pls) {
> +  case PLS_U0:
> +      /* A USB3 port - controller automatically performs reset */
> +      break;
> +  case PLS_POLLING:
> +      /* A USB2 port - perform device reset */
> +      grub_xhci_write32(&x->pr[port].portsc, portsc |
> GRUB_XHCI_PORTSC_PR);
> +      break;
> +  default:
> +      return GRUB_USB_ERR_NONE;
> +  }
> +
> +  /* Wait for device to complete reset and be enabled */
> +  end =3D grub_get_time_ms () + 100;
> +  for (;;)
> +    {
> +      portsc =3D grub_xhci_read32(&x->pr[port].portsc);
> +      if (!(portsc & GRUB_XHCI_PORTSC_CCS))
> +       {
> +         /* Device disconnected during reset */
> +         grub_dprintf ("xhci","ERROR: %s device disconnected\n",
> __func__);
> +         return GRUB_USB_ERR_BADDEVICE;
> +       }
> +      if (portsc & GRUB_XHCI_PORTSC_PED)
> +         /* Reset complete */
> +         break;
> +      if (grub_get_time_ms () > end)
> +       {
> +         grub_dprintf ("xhci","ERROR: %s TIMEOUT\n", __func__);
> +         return GRUB_USB_ERR_TIMEOUT;
> +       }
> +    }
> +  xhci_check_status(x);
> +
> +  /* Software Port Reset generates PSCE */
> +  xhci_process_events(x);
> +
> +  /* USB2 port might switch to RxDetect state and let USB3 port handle
> the device */
> +  portsc =3D grub_xhci_read32(&x->pr[port].portsc);
> +  if (!(portsc & GRUB_XHCI_PORTSC_CCS))
> +    return GRUB_USB_ERR_BADDEVICE;
> +
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI detect device functions
> + *****************************************************************
> + */
> +
> +static grub_usb_speed_t
> +grub_xhci_detect_dev (grub_usb_controller_t dev, int port, int *changed)
> +{
> +  struct grub_xhci *x =3D (struct grub_xhci *) dev->data;
> +  grub_uint32_t portsc, speed, pclear;
> +
> +  *changed =3D 0;
> +
> +  /*
> +   * On shutdown advertise all ports as disconnected. This will trigger
> +   * a gracefull detatch.
> +   */
> +  if (x->shutdown)
> +    {
> +      *changed =3D 1;
> +      return GRUB_USB_SPEED_NONE;
> +    }
> +
> +  /* Don't advertise new devices, connecting will fail if halted */
> +  if (xhci_is_halted(x))
> +    return GRUB_USB_SPEED_NONE;
> +
> +  portsc =3D grub_xhci_read32(&x->pr[port].portsc);
> +  /* If any status bit is set, events should be processed */
> +  if (portsc & GRUB_XHCI_PSCE_MASK)
> +    {
> +      xhci_process_events(x);
> +      portsc =3D grub_xhci_read32(&x->pr[port].portsc);
> +    }
> +
> +  speed =3D xhci_get_field(portsc, XHCI_PORTSC_SPEED);
> +
> +  /* USB2.0 port is reset and enabled, so notify about the change */
> +  if ((x->reset & (1 << port)) && (portsc & GRUB_XHCI_PORTSC_PED))
> +  {
> +    *changed =3D 1;
> +    x->reset &=3D ~(1 << port);
> +  }
> +
> +  /* Connect Status Change bit - it detects change of connection */
> +  if (portsc & GRUB_XHCI_PORTSC_CSC)
> +    {
> +      /* Reset bit Connect Status Change */
> +      pclear =3D grub_xhci_pre_write (portsc);
> +      pclear |=3D GRUB_XHCI_PORTSC_CSC;
> +      grub_xhci_write32 (&x->pr[port].portsc, pclear);
> +
> +      /* Check if port is still connected */
> +      if (portsc & GRUB_XHCI_PORTSC_CCS)
> +        /* USB3.0 devices advance directly to enabled state */
> +        if (portsc & GRUB_XHCI_PORTSC_PED)
> +          *changed =3D 1;
> +        else
> +          {
> +            /* USB2.0 devices need to be reset first */
> +            grub_xhci_write32 (&x->pr[port].portsc, portsc |
> GRUB_XHCI_PORTSC_PR);
> +            /* Set the "reset" flag for this port */
> +            x->reset |=3D (1 << port);
> +          }
> +      else
> +        *changed =3D 1;
> +    }
> +
> +
> +  if (!(portsc & GRUB_XHCI_PORTSC_CCS))
> +    {
> +      /* Reset related "reset" flag in "not connected" state */
> +      x->reset &=3D ~(1 << port);
> +      return GRUB_USB_SPEED_NONE;
> +    }
> +
> +  switch (speed) {
> +         case XHCI_USB_HIGHSPEED:
> +                 return GRUB_USB_SPEED_HIGH;
> +         case XHCI_USB_FULLSPEED:
> +                 return GRUB_USB_SPEED_FULL;
> +         case XHCI_USB_LOWSPEED:
> +                 return GRUB_USB_SPEED_LOW;
> +         case XHCI_USB_SUPERSPEED:
> +                 return GRUB_USB_SPEED_SUPER;
> +  }
> +
> +  return GRUB_USB_SPEED_NONE;
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI attach/detach functions
> + *****************************************************************
> + */
> +
> +static grub_usb_err_t
> +grub_xhci_attach_dev (grub_usb_controller_t ctrl, grub_usb_device_t dev)
> +{
> +  struct grub_xhci *x =3D (struct grub_xhci *) ctrl->data;
> +  grub_usb_err_t err;
> +  grub_uint32_t max;
> +
> +  grub_dprintf("xhci", "%s: dev=3D%p\n", __func__, dev);
> +
> +  if (!dev || !x)
> +    return GRUB_USB_ERR_INTERNAL;
> +
> +  dev->xhci_priv =3D grub_zalloc (sizeof (struct grub_xhci_priv));
> +  if (!dev->xhci_priv)
> +    return GRUB_USB_ERR_INTERNAL;
> +
> +
> +  switch (dev->speed) {
> +    case GRUB_USB_SPEED_LOW:
> +      max =3D 8;
> +      break;
> +    case GRUB_USB_SPEED_FULL:
> +    case GRUB_USB_SPEED_HIGH:
> +      max =3D 64;
> +      break;
> +    case GRUB_USB_SPEED_SUPER:
> +      max =3D 512;
> +      break;
> +    default:
> +    case GRUB_USB_SPEED_NONE:
> +     max =3D 0;
> +  }
> +
> +  /* Assign a slot, assign an address and configure endpoint 0 */
> +  err =3D grub_xhci_prepare_endpoint(x, dev,
> +                                 0,
> +                                 0,
> +                                 max,
> +                                 dev->xhci_priv);
> +
> +  return err;
> +}
> +
> +static grub_usb_err_t
> +grub_xhci_detach_dev (grub_usb_controller_t ctrl, grub_usb_device_t dev)
> +{
> +  struct grub_xhci *x =3D (struct grub_xhci *) ctrl->data;
> +  struct grub_xhci_priv *priv;
> +  int cc =3D CC_SUCCESS;
> +
> +  grub_dprintf("xhci", "%s: dev=3D%p\n", __func__, dev);
> +
> +  if (!dev)
> +    return GRUB_USB_ERR_INTERNAL;
> +
> +  if (dev->xhci_priv)
> +    {
> +      priv =3D dev->xhci_priv;
> +      /* Stop endpoints and free ring buffer */
> +      for (int i =3D 0; i < GRUB_XHCI_MAX_ENDPOINTS; i++)
> +       {
> +         if (priv->enpoint_trbs[i] !=3D NULL)
> +           {
> +             cc =3D xhci_cmd_stop_endpoint(x, priv->slotid, i, 1);
> +             if (cc !=3D CC_SUCCESS)
> +               grub_dprintf("xhci", "Failed to disable EP%d on slot
> %d\n", i, priv->slotid);
> +
> +             grub_dprintf("xhci", "grub_dma_free[%d]\n", i);
> +
> +             grub_dma_free(priv->enpoint_trbs_dma[i]);
> +             priv->enpoint_trbs[i] =3D NULL;
> +             priv->enpoint_trbs_dma[i] =3D NULL;
> +           }
> +       }
> +
> +      cc =3D xhci_cmd_disable_slot(x, priv->slotid);
> +      if (cc =3D=3D CC_SUCCESS)
> +       {
> +         if (priv->slotctx_dma)
> +           grub_dma_free(priv->slotctx_dma);
> +         x->devs[priv->slotid].ptr_low =3D 0;
> +         x->devs[priv->slotid].ptr_high =3D 0;
> +         grub_arch_sync_dma_caches(&x->devs[priv->slotid],
> sizeof(x->devs[0]));
> +       }
> +       else
> +         grub_dprintf("xhci", "Failed to disable slot %d\n",
> priv->slotid);
> +
> +      grub_free(dev->xhci_priv);
> +    }
> +
> +  dev->xhci_priv =3D NULL;
> +
> +  if (cc !=3D CC_SUCCESS)
> +    return GRUB_USB_ERR_BADDEVICE;
> +  return GRUB_USB_ERR_NONE;
> +}
> +
> +/*
> + *****************************************************************
> + * xHCI terminate functions
> + *****************************************************************
> + */
> +
> +static void
> +grub_xhci_halt(struct grub_xhci *x)
> +{
> +  grub_uint32_t reg;
> +
> +  /* Halt the command ring */
> +  reg =3D grub_xhci_read32(&x->op->crcr_low);
> +  grub_xhci_write32(&x->op->crcr_low, reg | 4);
> +
> +  int rc =3D xhci_event_wait(x, x->cmds, 100);
> +  grub_dprintf("xhci", "%s: xhci_event_wait =3D %d\n", __func__, rc);
> +  if (rc < 0)
> +    return;
> +
> +  /* Stop the controller */
> +  reg =3D grub_xhci_read32(&x->op->usbcmd);
> +  if (reg & GRUB_XHCI_CMD_RS)
> +    {
> +      reg &=3D ~GRUB_XHCI_CMD_RS;
> +      grub_xhci_write32(&x->op->usbcmd, reg);
> +    }
> +
> +  return;
> +}
> +
> +static grub_err_t
> +grub_xhci_fini_hw (int noreturn __attribute__ ((unused)))
> +{
> +  struct grub_xhci *x;
> +
> +  /* We should disable all xHCI HW to prevent any DMA access etc. */
> +  for (x =3D xhci; x; x =3D x->next)
> +    {
> +      x->shutdown =3D 1;
> +
> +      /* Gracefully detach active devices */
> +      grub_usb_poll_devices(0);
> +
> +      /* Check if xHCI is halted and halt it if not */
> +      grub_xhci_halt (x);
> +
> +      /* Reset xHCI */
> +      if (grub_xhci_reset (x) !=3D GRUB_USB_ERR_NONE)
> +       return GRUB_ERR_BAD_DEVICE;
> +    }
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static struct grub_usb_controller_dev usb_controller =3D {
> +  .name =3D "xhci",
> +  .iterate =3D grub_xhci_iterate,
> +  .setup_transfer =3D grub_xhci_setup_transfer,
> +  .check_transfer =3D grub_xhci_check_transfer,
> +  .cancel_transfer =3D grub_xhci_cancel_transfer,
> +  .hubports =3D grub_xhci_hubports,
> +  .portstatus =3D grub_xhci_portstatus,
> +  .detect_dev =3D grub_xhci_detect_dev,
> +  .attach_dev =3D grub_xhci_attach_dev,
> +  .detach_dev =3D grub_xhci_detach_dev,
> +  /* estimated max. count of TDs for one bulk transfer */
> +  .max_bulk_tds =3D GRUB_XHCI_RING_ITEMS * 3 / 4
> +};
> +
> +GRUB_MOD_INIT (xhci)
> +{
> +  grub_stop_disk_firmware ();
> +
> +  grub_boot_time ("Initing XHCI hardware");
> +  grub_xhci_pci_scan ();
> +  grub_boot_time ("Registering XHCI driver");
> +  grub_usb_controller_dev_register (&usb_controller);
> +  grub_boot_time ("XHCI driver registered");
> +}
> +
> +GRUB_MOD_FINI (xhci)
> +{
> +  grub_xhci_fini_hw (0);
> +  grub_usb_controller_dev_unregister (&usb_controller);
> +}
> diff --git a/grub-core/commands/usbtest.c b/grub-core/commands/usbtest.c
> index 2c6d93fe6..55a657635 100644
> --- a/grub-core/commands/usbtest.c
> +++ b/grub-core/commands/usbtest.c
> @@ -185,7 +185,7 @@ usb_iterate (grub_usb_device_t dev, void *data
> __attribute__ ((unused)))
>        for (j =3D 0; j < interf->endpointcnt; j++)
>         {
>           struct grub_usb_desc_endp *endp;
> -         endp =3D &dev->config[0].interf[i].descendp[j];
> +         endp =3D dev->config[0].interf[i].descendp[j];
>
>           grub_printf ("Endpoint #%d: %s, max packed size: %d, transfer
> type: %s, latency: %d\n",
>                        endp->endp_addr & 15,
> diff --git a/grub-core/disk/usbms.c b/grub-core/disk/usbms.c
> index b81e3ad9d..b1512dc12 100644
> --- a/grub-core/disk/usbms.c
> +++ b/grub-core/disk/usbms.c
> @@ -184,7 +184,7 @@ grub_usbms_attach (grub_usb_device_t usbdev, int
> configno, int interfno)
>    for (j =3D 0; j < interf->endpointcnt; j++)
>      {
>        struct grub_usb_desc_endp *endp;
> -      endp =3D &usbdev->config[0].interf[interfno].descendp[j];
> +      endp =3D usbdev->config[0].interf[interfno].descendp[j];
>
>        if ((endp->endp_addr & 128) && (endp->attrib & 3) =3D=3D 2)
>         /* Bulk IN endpoint.  */
> diff --git a/grub-core/term/usb_keyboard.c b/grub-core/term/usb_keyboard.=
c
> index 7322d8dff..a30579009 100644
> --- a/grub-core/term/usb_keyboard.c
> +++ b/grub-core/term/usb_keyboard.c
> @@ -175,7 +175,7 @@ grub_usb_keyboard_attach (grub_usb_device_t usbdev,
> int configno, int interfno)
>    for (j =3D 0; j <
> usbdev->config[configno].interf[interfno].descif->endpointcnt;
>         j++)
>      {
> -      endp =3D &usbdev->config[configno].interf[interfno].descendp[j];
> +      endp =3D usbdev->config[configno].interf[interfno].descendp[j];
>
>        if ((endp->endp_addr & 128) && grub_usb_get_ep_type(endp)
>           =3D=3D GRUB_USB_EP_INTERRUPT)
> @@ -255,6 +255,7 @@ grub_usb_keyboard_attach (grub_usb_device_t usbdev,
> int configno, int interfno)
>    data->last_key =3D -1;
>    data->mods =3D 0;
>    data->dead =3D 0;
> +  data->index =3D 0;
>
>    grub_term_register_input_active ("usb_keyboard",
> &grub_usb_keyboards[curnum]);
>
> diff --git a/include/grub/usb.h b/include/grub/usb.h
> index 0f346af12..f60978ca0 100644
> --- a/include/grub/usb.h
> +++ b/include/grub/usb.h
> @@ -51,7 +51,8 @@ typedef enum
>      GRUB_USB_SPEED_NONE,
>      GRUB_USB_SPEED_LOW,
>      GRUB_USB_SPEED_FULL,
> -    GRUB_USB_SPEED_HIGH
> +    GRUB_USB_SPEED_HIGH,
> +    GRUB_USB_SPEED_SUPER
>    } grub_usb_speed_t;
>
>  typedef int (*grub_usb_iterate_hook_t) (grub_usb_device_t dev, void
> *data);
> @@ -125,6 +126,10 @@ struct grub_usb_controller_dev
>
>    grub_usb_speed_t (*detect_dev) (grub_usb_controller_t dev, int port,
> int *changed);
>
> +  grub_usb_err_t (*attach_dev) (grub_usb_controller_t ctrl,
> grub_usb_device_t dev);
> +
> +  grub_usb_err_t (*detach_dev) (grub_usb_controller_t ctrl,
> grub_usb_device_t dev);
> +
>    /* Per controller flag - port reset pending, don't do another reset */
>    grub_uint64_t pending_reset;
>
> @@ -153,7 +158,7 @@ struct grub_usb_interface
>  {
>    struct grub_usb_desc_if *descif;
>
> -  struct grub_usb_desc_endp *descendp;
> +  struct grub_usb_desc_endp **descendp;
>
>    /* A driver is handling this interface. Do we need to support multiple
> drivers
>       for single interface?
> @@ -228,10 +233,19 @@ struct grub_usb_device
>
>    struct grub_usb_desc_endp *hub_endpoint;
>
> +  /* HS hub TT Think Time (USB2.0 spec 11.23.2.1) */
> +  grub_uint8_t tt_think_time;
> +
>    /* EHCI Split Transfer information */
>    int split_hubport;
>
>    int split_hubaddr;
> +
> +  /* xHCI specific information */
> +  grub_usb_device_t parent;
> +  int root_port;
> +  grub_uint32_t route;
> +  void *xhci_priv;
>  };
>
>
> @@ -329,5 +343,9 @@ void
>  grub_ehci_init_device (volatile void *regs);
>  void
>  grub_ehci_pci_scan (void);
> +void
> +grub_xhci_init_device (volatile void *regs);
> +void
> +grub_xhci_pci_scan (void);
>
>  #endif /* GRUB_USB_H */
> diff --git a/include/grub/usbdesc.h b/include/grub/usbdesc.h
> index aac5ab05a..1697aa465 100644
> --- a/include/grub/usbdesc.h
> +++ b/include/grub/usbdesc.h
> @@ -29,7 +29,9 @@ typedef enum {
>    GRUB_USB_DESCRIPTOR_INTERFACE,
>    GRUB_USB_DESCRIPTOR_ENDPOINT,
>    GRUB_USB_DESCRIPTOR_DEBUG =3D 10,
> -  GRUB_USB_DESCRIPTOR_HUB =3D 0x29
> +  GRUB_USB_DESCRIPTOR_HUB =3D 0x29,
> +  GRUB_USB_DESCRIPTOR_SS_HUB =3D 0x2a,
> +  GRUB_USB_DESCRIPTOR_SS_ENDPOINT_COMPANION =3D 0x30
>  } grub_usb_descriptor_t;
>
>  struct grub_usb_desc
> @@ -105,6 +107,14 @@ struct grub_usb_desc_endp
>    grub_uint8_t interval;
>  } GRUB_PACKED;
>
> +struct grub_usb_desc_ssep {
> +  grub_uint8_t  length;
> +  grub_uint8_t  type;
> +  grub_uint8_t  maxburst;
> +  grub_uint8_t  attrib;
> +  grub_uint16_t interval;
> +} GRUB_PACKED;
> +
>  struct grub_usb_desc_str
>  {
>    grub_uint8_t length;
> diff --git a/include/grub/usbtrans.h b/include/grub/usbtrans.h
> index 039ebed65..2b79425a4 100644
> --- a/include/grub/usbtrans.h
> +++ b/include/grub/usbtrans.h
> @@ -111,6 +111,11 @@ enum
>      GRUB_USB_REQ_SYNC_FRAME =3D 0x0C
>    };
>
> +enum
> +  {
> +    GRUB_USB_HUB_REQ_SET_HUB_DEPTH =3D 0x0C,
> +  };
> +
>  #define GRUB_USB_FEATURE_ENDP_HALT     0x00
>  #define GRUB_USB_FEATURE_DEV_REMOTE_WU 0x01
>  #define GRUB_USB_FEATURE_TEST_MODE     0x02
> --
> 2.39.5
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d505060663e42856
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div>Can you upload it to the new gitlab or should I=
?</div><div><br></div><div data-smartmail=3D"gmail_signature">Regards<br>Vl=
adimir &#39;phcoder&#39; Serbinenko<br></div><br><div class=3D"gmail_quote =
gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 16 mai=
 2025, 15:43, Waldemar Brodkorb &lt;<a href=3D"mailto:wbx@openadk.org">wbx@=
openadk.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Add support for xHCI USB controllers.<br>
The code is based on seabios implementation, but has been heavily<br>
modified to match grubs internals.<br>
<br>
A version of this patch was suggested to Qemu developers in 12/2020.<br>
Since then it was modified by Eltan to work on more hardware.<br>
Afterwards my colleague Deividas Puplauskas fixed a lot of bugs, which<br>
were found while using xHCI support on our own hardware.<br>
<br>
xHCI support was tested in Qemu and on MSC C6B-CFLR=C2=B9 boards.<br>
<br>
Support for following devices was tested:<br>
- USB mass storage<br>
- USB DVD burner<br>
- USB 2.0 hub<br>
<br>
=C2=B9 <a href=3D"https://embedded.avnet.com/product/msc-c6b-cflr/" rel=3D"=
noreferrer noreferrer" target=3D"_blank">https://embedded.avnet.com/product=
/msc-c6b-cflr/</a><br>
<br>
Signed-off-by: Patrick Rudolph &lt;<a href=3D"mailto:patrick.rudolph@9eleme=
nts.com" target=3D"_blank" rel=3D"noreferrer">patrick.rudolph@9elements.com=
</a>&gt;<br>
Signed-off-by: sylv &lt;<a href=3D"mailto:sylv@sylv.io" target=3D"_blank" r=
el=3D"noreferrer">sylv@sylv.io</a>&gt;<br>
Signed-off-by: Frans Hendriks &lt;<a href=3D"mailto:fhendriks@eltan.com" ta=
rget=3D"_blank" rel=3D"noreferrer">fhendriks@eltan.com</a>&gt;<br>
Signed-off-by: Erik van den Bogaert &lt;<a href=3D"mailto:ebogaert@eltan.co=
m" target=3D"_blank" rel=3D"noreferrer">ebogaert@eltan.com</a>&gt;<br>
Signed-off-by: Deividas Puplauskas &lt;<a href=3D"mailto:d.puplauskas@infod=
as.de" target=3D"_blank" rel=3D"noreferrer">d.puplauskas@infodas.de</a>&gt;=
<br>
Signed-off-by: Waldemar Brodkorb &lt;<a href=3D"mailto:w.brodkorb@infodas.d=
e" target=3D"_blank" rel=3D"noreferrer">w.brodkorb@infodas.de</a>&gt;<br>
---<br>
<br>
This patch is meant as a RFC. I know it is rather big patch, please<br>
tell me what is required to get a review. What parts should be<br>
splitted into parts? We would like to get these changes into<br>
upstream.<br>
<br>
---<br>
=C2=A0Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 2 +-<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 =
7 +<br>
=C2=A0grub-core/bus/usb/ehci.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A0 2 +<br>
=C2=A0grub-core/bus/usb/ohci.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A0 2 +<br>
=C2=A0grub-core/bus/usb/serial/common.c |=C2=A0 =C2=A0 2 +-<br>
=C2=A0grub-core/bus/usb/uhci.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A0 2 +<br>
=C2=A0grub-core/bus/usb/usb.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 =C2=A046 +-<br>
=C2=A0grub-core/bus/usb/usbhub.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 121 +-<=
br>
=C2=A0grub-core/bus/usb/usbtrans.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 6 +-<=
br>
=C2=A0grub-core/bus/usb/xhci-pci.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 194 +++<br>
=C2=A0grub-core/bus/usb/xhci.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2578 +++=
++++++++++++++++++++++++++<br>
=C2=A0grub-core/commands/usbtest.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 2 +-<=
br>
=C2=A0grub-core/disk/usbms.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=
=A0 =C2=A0 2 +-<br>
=C2=A0grub-core/term/usb_keyboard.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0 3 +-<=
br>
=C2=A0include/grub/usb.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 =C2=A022 +-<br>
=C2=A0include/grub/usbdesc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=
=A0 =C2=A012 +-<br>
=C2=A0include/grub/usbtrans.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 =C2=A0 5 +<br>
=C2=A017 files changed, 2963 insertions(+), 45 deletions(-)<br>
=C2=A0create mode 100644 grub-core/bus/usb/xhci-pci.c<br>
=C2=A0create mode 100644 grub-core/bus/usb/xhci.c<br>
<br>
diff --git a/Makefile.am b/Makefile.am<br>
index 43635d5ff..65016f856 100644<br>
--- a/Makefile.am<br>
+++ b/Makefile.am<br>
@@ -434,7 +434,7 @@ if COND_i386_coreboot<br>
=C2=A0FS_PAYLOAD_MODULES ?=3D $(shell cat grub-core/fs.lst)<br>
=C2=A0default_payload.elf: grub-mkstandalone grub-mkimage FORCE<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 test -f $@ &amp;&amp; rm $@ || true<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0pkgdatadir=3D. ./grub-mkstandalone --grub-mkima=
ge=3D./grub-mkimage -O i386-coreboot -o $@ --modules=3D&#39;ahci pata ehci =
uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt usbse=
rial_usbdebug cbfs&#39; --install-modules=3D&#39;ls linux search configfile=
 normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdump pci=
dump regexp setpci lsacpi chain test serial multiboot cbmemc linux16 gzio e=
cho help syslinuxcfg xnu $(FS_PAYLOAD_MODULES) password_pbkdf2 $(EXTRA_PAYL=
OAD_MODULES)&#39; --fonts=3D --themes=3D --locales=3D -d grub-core/ /boot/g=
rub/grub.cfg=3D$(srcdir)/coreboot.cfg<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pkgdatadir=3D. ./grub-mkstandalone --grub-mkima=
ge=3D./grub-mkimage -O i386-coreboot -o $@ --modules=3D&#39;ahci pata xhci =
ehci uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt =
usbserial_usbdebug cbfs&#39; --install-modules=3D&#39;ls linux search confi=
gfile normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdum=
p pcidump regexp setpci lsacpi chain test serial multiboot cbmemc linux16 g=
zio echo help syslinuxcfg xnu $(FS_PAYLOAD_MODULES) password_pbkdf2 $(EXTRA=
_PAYLOAD_MODULES)&#39; --fonts=3D --themes=3D --locales=3D -d grub-core/ /b=
oot/grub/grub.cfg=3D$(srcdir)/coreboot.cfg<br>
=C2=A0endif<br>
<br>
=C2=A0endif<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index f70e02e69..b89243317 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -667,6 +667,13 @@ module =3D {<br>
=C2=A0 =C2=A0enable =3D arm_coreboot;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D xhci;<br>
+=C2=A0 common =3D bus/usb/xhci.c;<br>
+=C2=A0 pci =3D bus/usb/xhci-pci.c;<br>
+=C2=A0 enable =3D pci;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D pci;<br>
=C2=A0 =C2=A0common =3D bus/pci.c;<br>
diff --git a/grub-core/bus/usb/ehci.c b/grub-core/bus/usb/ehci.c<br>
index 2db07c7c0..1ee056015 100644<br>
--- a/grub-core/bus/usb/ehci.c<br>
+++ b/grub-core/bus/usb/ehci.c<br>
@@ -1812,6 +1812,8 @@ static struct grub_usb_controller_dev usb_controller =
=3D {<br>
=C2=A0 =C2=A0.hubports =3D grub_ehci_hubports,<br>
=C2=A0 =C2=A0.portstatus =3D grub_ehci_portstatus,<br>
=C2=A0 =C2=A0.detect_dev =3D grub_ehci_detect_dev,<br>
+=C2=A0 .attach_dev =3D NULL,<br>
+=C2=A0 .detach_dev =3D NULL,<br>
=C2=A0 =C2=A0/* estimated max. count of TDs for one bulk transfer */<br>
=C2=A0 =C2=A0.max_bulk_tds =3D GRUB_EHCI_N_TD * 3 / 4<br>
=C2=A0};<br>
diff --git a/grub-core/bus/usb/ohci.c b/grub-core/bus/usb/ohci.c<br>
index 5363a61f6..7a3f3e154 100644<br>
--- a/grub-core/bus/usb/ohci.c<br>
+++ b/grub-core/bus/usb/ohci.c<br>
@@ -1440,6 +1440,8 @@ static struct grub_usb_controller_dev usb_controller =
=3D<br>
=C2=A0 =C2=A0.hubports =3D grub_ohci_hubports,<br>
=C2=A0 =C2=A0.portstatus =3D grub_ohci_portstatus,<br>
=C2=A0 =C2=A0.detect_dev =3D grub_ohci_detect_dev,<br>
+=C2=A0 .attach_dev =3D NULL,<br>
+=C2=A0 .detach_dev =3D NULL,<br>
=C2=A0 =C2=A0/* estimated max. count of TDs for one bulk transfer */<br>
=C2=A0 =C2=A0.max_bulk_tds =3D GRUB_OHCI_TDS * 3 / 4<br>
=C2=A0};<br>
diff --git a/grub-core/bus/usb/serial/common.c b/grub-core/bus/usb/serial/c=
ommon.c<br>
index e9c995a0a..fc847d66d 100644<br>
--- a/grub-core/bus/usb/serial/common.c<br>
+++ b/grub-core/bus/usb/serial/common.c<br>
@@ -72,7 +72,7 @@ grub_usbserial_attach (grub_usb_device_t usbdev, int conf=
igno, int interfno,<br>
=C2=A0 =C2=A0for (j =3D 0; j &lt; interf-&gt;endpointcnt; j++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_usb_desc_endp *endp;<br>
-=C2=A0 =C2=A0 =C2=A0 endp =3D &amp;usbdev-&gt;config[0].interf[interfno].d=
escendp[j];<br>
+=C2=A0 =C2=A0 =C2=A0 endp =3D usbdev-&gt;config[0].interf[interfno].descen=
dp[j];<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if ((endp-&gt;endp_addr &amp; 128) &amp;&amp; (e=
ndp-&gt;attrib &amp; 3) =3D=3D 2<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; (in_endp =3D=3D GRUB_USB_SERI=
AL_ENDPOINT_LAST_MATCHING<br>
diff --git a/grub-core/bus/usb/uhci.c b/grub-core/bus/usb/uhci.c<br>
index 0fdea4c1e..03c4605b2 100644<br>
--- a/grub-core/bus/usb/uhci.c<br>
+++ b/grub-core/bus/usb/uhci.c<br>
@@ -845,6 +845,8 @@ static struct grub_usb_controller_dev usb_controller =
=3D<br>
=C2=A0 =C2=A0.hubports =3D grub_uhci_hubports,<br>
=C2=A0 =C2=A0.portstatus =3D grub_uhci_portstatus,<br>
=C2=A0 =C2=A0.detect_dev =3D grub_uhci_detect_dev,<br>
+=C2=A0 .attach_dev =3D NULL,<br>
+=C2=A0 .detach_dev =3D NULL,<br>
=C2=A0 =C2=A0/* estimated max. count of TDs for one bulk transfer */<br>
=C2=A0 =C2=A0.max_bulk_tds =3D N_TD * 3 / 4<br>
=C2=A0};<br>
diff --git a/grub-core/bus/usb/usb.c b/grub-core/bus/usb/usb.c<br>
index 7bd49d201..4e174afab 100644<br>
--- a/grub-core/bus/usb/usb.c<br>
+++ b/grub-core/bus/usb/usb.c<br>
@@ -118,7 +118,7 @@ grub_usb_device_initialize (grub_usb_device_t dev)<br>
=C2=A0 =C2=A0struct grub_usb_desc_device *descdev;<br>
=C2=A0 =C2=A0struct grub_usb_desc_config config;<br>
=C2=A0 =C2=A0grub_usb_err_t err;<br>
-=C2=A0 int i;<br>
+=C2=A0 int i, j;<br>
<br>
=C2=A0 =C2=A0/* First we have to read first 8 bytes only and determine<br>
=C2=A0 =C2=A0 * max. size of packet */<br>
@@ -201,24 +201,27 @@ grub_usb_device_initialize (grub_usb_device_t dev)<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D (struct grub_usb_desc_if *) &=
amp;data[pos];<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pos +=3D dev-&gt;config[i].interf[currif=
].descif-&gt;length;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (pos &lt; config.totallen)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;config[i].interf[currif].descen=
dp =3D grub_malloc (<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;config[i].interf[currif]=
.descif-&gt;endpointcnt *<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof(struct grub_usb_desc_endp=
));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 j =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while (pos &lt; config.totallen &amp;&am=
p; j &lt; dev-&gt;config[i].interf[currif].descif-&gt;endpointcnt)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0desc =3D (struct gru=
b_usb_desc *)&amp;data[pos];<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (desc-&gt;type =3D=3D =
GRUB_USB_DESCRIPTOR_ENDPOINT)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!desc-&gt;length)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D GRU=
B_USB_ERR_BADDEVICE;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail;<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pos +=3D desc-&gt;length;=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Point to the first endpoint.=C2=A0 */=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;config[i].interf[currif].descend=
p<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D (struct grub_usb_desc_endp *)=
 &amp;data[pos];<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pos +=3D (sizeof (struct grub_usb_desc_e=
ndp)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* dev-&gt;co=
nfig[i].interf[currif].descif-&gt;endpointcnt);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (desc-&gt;type =3D=3D =
GRUB_USB_DESCRIPTOR_ENDPOINT) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;config[i].=
interf[currif].descendp[j++] =3D<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (struct gru=
b_usb_desc_endp *) &amp;data[pos];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pos +=3D desc-&gt;=
length;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!desc-&gt;leng=
th)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =
=3D GRUB_USB_ERR_BADDEVICE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto=
 fail;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pos +=3D desc-&gt;=
length;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
@@ -227,7 +230,14 @@ grub_usb_device_initialize (grub_usb_device_t dev)<br>
=C2=A0 fail:<br>
<br>
=C2=A0 =C2=A0for (i =3D 0; i &lt; GRUB_USB_MAX_CONF; i++)<br>
-=C2=A0 =C2=A0 grub_free (dev-&gt;config[i].descconf);<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 int currif;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 for (currif =3D 0; currif &lt; dev-&gt;config[i].desc=
conf-&gt;numif; currif++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (dev-&gt;config[i].interf[cur=
rif].descendp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (dev-&gt;config[i].descconf);<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0return err;<br>
=C2=A0}<br>
diff --git a/grub-core/bus/usb/usbhub.c b/grub-core/bus/usb/usbhub.c<br>
index f5608e330..9de4c7da0 100644<br>
--- a/grub-core/bus/usb/usbhub.c<br>
+++ b/grub-core/bus/usb/usbhub.c<br>
@@ -48,8 +48,11 @@ static grub_usb_controller_dev_t grub_usb_list;<br>
=C2=A0 =C2=A0 CONTROLLER, the Hub reported that the device speed is SPEED.=
=C2=A0 */<br>
=C2=A0static grub_usb_device_t<br>
=C2=A0grub_usb_hub_add_dev (grub_usb_controller_t controller,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_usb_device_t parent,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_usb_speed_t speed,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 int split_hubport, int split_hubaddr)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 int split_hubport, int split_hubaddr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 int root_portno,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_uint32_t route)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_usb_device_t dev;<br>
=C2=A0 =C2=A0int i;<br>
@@ -62,9 +65,21 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller,<=
br>
=C2=A0 =C2=A0 =C2=A0return NULL;<br>
<br>
=C2=A0 =C2=A0dev-&gt;controller =3D *controller;<br>
+=C2=A0 dev-&gt;parent =3D parent;<br>
=C2=A0 =C2=A0dev-&gt;speed =3D speed;<br>
=C2=A0 =C2=A0dev-&gt;split_hubport =3D split_hubport;<br>
=C2=A0 =C2=A0dev-&gt;split_hubaddr =3D split_hubaddr;<br>
+=C2=A0 dev-&gt;root_port =3D root_portno;<br>
+=C2=A0 dev-&gt;route =3D route;<br>
+<br>
+=C2=A0 if (controller-&gt;dev-&gt;attach_dev) {<br>
+=C2=A0 =C2=A0 err =3D controller-&gt;dev-&gt;attach_dev (controller, dev);=
<br>
+=C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
<br>
=C2=A0 =C2=A0err =3D grub_usb_device_initialize (dev);<br>
=C2=A0 =C2=A0if (err)<br>
@@ -83,7 +98,14 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller,<=
br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_IO, &quot;can&#39;t assign =
address to USB device&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; GRUB_USB_MAX_CONF; i++)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (dev-&gt;config[i].descconf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int currif;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (currif =3D 0; currif &lt; dev-&gt;c=
onfig[i].descconf-&gt;numif; currif++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (dev-&gt;config[i].inte=
rf[currif].descendp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (dev-&gt;config[i].descconf);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (dev);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
@@ -97,7 +119,14 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller,=
<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; GRUB_USB_MAX_CONF; i++)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (dev-&gt;config[i].descconf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int currif;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (currif =3D 0; currif &lt; dev-&gt;c=
onfig[i].descconf-&gt;numif; currif++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (dev-&gt;config[i].inte=
rf[currif].descendp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (dev-&gt;config[i].descconf);=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (dev);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
@@ -124,21 +153,39 @@ grub_usb_hub_add_dev (grub_usb_controller_t controlle=
r,<br>
=C2=A0}<br>
<br>
<br>
+static grub_usb_err_t<br>
+grub_usb_set_hub_depth(grub_usb_device_t dev, grub_uint8_t depth)<br>
+{<br>
+=C2=A0 return grub_usb_control_msg (dev, (GRUB_USB_REQTYPE_OUT<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| GRUB_USB_REQTYPE_CLAS=
S<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| GRUB_USB_REQTYPE_TARG=
ET_DEV),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_USB_HUB_REQ_SET_HUB_DEPTH, depth,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00, 0, NULL);<br>
+}<br>
+<br>
=C2=A0static grub_usb_err_t<br>
=C2=A0grub_usb_add_hub (grub_usb_device_t dev)<br>
=C2=A0{<br>
=C2=A0 =C2=A0struct grub_usb_usb_hubdesc hubdesc;<br>
=C2=A0 =C2=A0grub_usb_err_t err;<br>
+=C2=A0 grub_uint16_t req;<br>
=C2=A0 =C2=A0int i;<br>
<br>
+=C2=A0 req =3D (dev-&gt;speed =3D=3D GRUB_USB_SPEED_SUPER) ? GRUB_USB_DESC=
RIPTOR_SS_HUB :<br>
+=C2=A0 =C2=A0 GRUB_USB_DESCRIPTOR_HUB;<br>
+<br>
=C2=A0 =C2=A0err =3D grub_usb_control_msg (dev, (GRUB_USB_REQTYPE_IN<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | GRUB_USB_REQTYPE_CLA=
SS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | GRUB_USB_REQTYPE_TAR=
GET_DEV),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_USB_REQ_GET_DESCRIPTOR,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(GRUB_USB_DESCRIPTOR_HUB &lt;&lt; 8) | 0,<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(req &lt;&lt; 8) | 0,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, sizeof (hubdesc), (char *) &amp;hubdesc)=
;<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0return err;<br>
+<br>
+=C2=A0 if (dev-&gt;speed =3D=3D GRUB_USB_SPEED_HIGH)<br>
+=C2=A0 =C2=A0 =C2=A0 dev-&gt;tt_think_time =3D ((hubdesc.characteristics &=
gt;&gt; 5) &amp; 0x3);<br>
+<br>
=C2=A0 =C2=A0grub_dprintf (&quot;usb&quot;, &quot;Hub descriptor:\n\t\t len=
:%d, typ:0x%02x, cnt:%d, char:0x%02x, pwg:%d, curr:%d\n&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hubdesc.lengt=
h, hubdesc.type, hubdesc.portcnt,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hubdesc.chara=
cteristics, hubdesc.pwdgood,<br>
@@ -158,6 +205,19 @@ grub_usb_add_hub (grub_usb_device_t dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_INTERNAL;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 if (dev-&gt;speed =3D=3D GRUB_USB_SPEED_SUPER)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint8_t depth;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t route;<br>
+=C2=A0 =C2=A0 =C2=A0 /* Depth maximum value is 5, but root hubs doesn&#39;=
t count */<br>
+=C2=A0 =C2=A0 =C2=A0 for (depth =3D 0, route =3D dev-&gt;route; (route &am=
p; 0xf) &gt; 0; route &gt;&gt;=3D 4)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0depth++;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_usb_set_hub_depth(dev, depth);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0/* Power on all Hub ports.=C2=A0 */<br>
=C2=A0 =C2=A0for (i =3D 1; i &lt;=3D hubdesc.portcnt; i++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
@@ -176,7 +236,7 @@ grub_usb_add_hub (grub_usb_device_t dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 i++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_usb_desc_endp *endp =3D NULL;<br>
-=C2=A0 =C2=A0 =C2=A0 endp =3D &amp;dev-&gt;config[0].interf[0].descendp[i]=
;<br>
+=C2=A0 =C2=A0 =C2=A0 endp =3D dev-&gt;config[0].interf[0].descendp[i];<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if ((endp-&gt;endp_addr &amp; 128) &amp;&amp; gr=
ub_usb_get_ep_type(endp)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D=3D GRUB_USB_EP_INTERRUPT)<br>
@@ -224,7 +284,7 @@ attach_root_port (struct grub_usb_hub *hub, int portno,=
<br>
=C2=A0 =C2=A0 =C2=A0 and full/low speed device connected to OHCI/UHCI needs=
 not<br>
=C2=A0 =C2=A0 =C2=A0 transaction translation - e.g. hubport and hubaddr sho=
uld be<br>
=C2=A0 =C2=A0 =C2=A0 always none (zero) for any device connected to any roo=
t hub. */<br>
-=C2=A0 dev =3D grub_usb_hub_add_dev (hub-&gt;controller, speed, 0, 0);<br>
+=C2=A0 dev =3D grub_usb_hub_add_dev (hub-&gt;controller, NULL, speed, 0, 0=
, portno, 0);<br>
=C2=A0 =C2=A0hub-&gt;controller-&gt;dev-&gt;pending_reset =3D 0;<br>
=C2=A0 =C2=A0npending--;<br>
=C2=A0 =C2=A0if (! dev)<br>
@@ -344,8 +404,13 @@ grub_usb_controller_dev_register (grub_usb_controller_=
dev_t usb)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (hub-&gt;ports[p=
ortno].state =3D=3D PORT_STATE_WAITING_FOR_STABLE_POWER<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;=
&amp; speed =3D=3D GRUB_USB_SPEED_NONE)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* xH=
CI: USB2 port got disconnected */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (c=
hanged) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0hub-&gt;ports[portno].state =3D PORT_STATE_FAILED_DEVICE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0continue_waiting--;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 hub-&=
gt;ports[portno].soft_limit_time =3D grub_get_time_ms () + 250;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0conti=
nue;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (hub-&gt;ports[p=
ortno].state =3D=3D PORT_STATE_WAITING_FOR_STABLE_POWER<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;=
&amp; grub_get_time_ms () &gt; hub-&gt;ports[portno].soft_limit_time)<br>
@@ -393,6 +458,8 @@ static void<br>
=C2=A0detach_device (grub_usb_device_t dev)<br>
=C2=A0{<br>
=C2=A0 =C2=A0unsigned i;<br>
+=C2=A0 grub_usb_err_t err;<br>
+<br>
=C2=A0 =C2=A0int k;<br>
=C2=A0 =C2=A0if (!dev)<br>
=C2=A0 =C2=A0 =C2=A0return;<br>
@@ -413,6 +480,14 @@ detach_device (grub_usb_device_t dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (inter &amp;&amp; inter-&gt;detach_ho=
ok)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 inter-&gt;detach_hook (dev, i, k)=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 if (dev-&gt;controller.dev-&gt;detach_dev) {<br>
+=C2=A0 =C2=A0 err =3D dev-&gt;controller.dev-&gt;detach_dev (&amp;dev-&gt;=
controller, dev);<br>
+=C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0// XXX<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+<br>
=C2=A0 =C2=A0grub_usb_devs[dev-&gt;addr] =3D 0;<br>
=C2=A0}<br>
<br>
@@ -602,21 +677,24 @@ poll_nonroot_hub (grub_usb_device_t dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int split_hubaddr =3D 0;<b=
r>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Determine the device sp=
eed.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (status &amp; GRUB_USB_=
HUB_STATUS_PORT_LOWSPEED)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0speed =3D GRUB_USB_=
SPEED_LOW;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dev-&gt;speed =3D=3D G=
RUB_USB_SPEED_SUPER)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0speed =3D GRUB_USB_=
SPEED_SUPER;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (status &=
amp; GRUB_USB_HUB_STATUS_PORT_HIGHSPEED)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0speed=
 =3D GRUB_USB_SPEED_HIGH;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0speed=
 =3D GRUB_USB_SPEED_FULL;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (status &amp; GR=
UB_USB_HUB_STATUS_PORT_LOWSPEED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0speed =3D GR=
UB_USB_SPEED_LOW;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (s=
tatus &amp; GRUB_USB_HUB_STATUS_PORT_HIGHSPEED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0speed =3D GRUB_USB_SPEED_HIGH;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0speed =3D GRUB_USB_SPEED_FULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Wait a recovery time af=
ter reset, spec. says 10ms */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_millisleep (10);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Find correct valu=
es for SPLIT hubport and hubaddr */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (speed =3D=3D GRUB_USB_=
SPEED_HIGH)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (speed =3D=3D GRUB_USB_=
SPEED_HIGH || speed =3D=3D GRUB_USB_SPEED_SUPER)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* HIGH spee=
d device needs not transaction translation */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 split_hubpor=
t =3D 0;<br>
@@ -643,9 +721,16 @@ poll_nonroot_hub (grub_usb_device_t dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 split=
_hubaddr =3D dev-&gt;split_hubaddr;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t depth;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t route;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Depth maximum value is =
5, but root hubs doesn&#39;t count */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (depth =3D 0, route =
=3D dev-&gt;route; (route &amp; 0xf) &gt; 0; route &gt;&gt;=3D 4)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0depth++;<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Add the device and assi=
gn a device address to it.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0next_dev =3D grub_usb_hub_=
add_dev (&amp;dev-&gt;controller, speed,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 split_hubport, split_hubaddr);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0next_dev =3D grub_usb_hub_=
add_dev (&amp;dev-&gt;controller, dev, speed,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 split_hubport, split_hubaddr, dev-&gt;root_port,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 dev-&gt;route | ((i &amp; 0xf) &lt;&lt; (4 * depth)));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (dev-&gt;controller.dev=
-&gt;pending_reset)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;cont=
roller.dev-&gt;pending_reset =3D 0;<br>
diff --git a/grub-core/bus/usb/usbtrans.c b/grub-core/bus/usb/usbtrans.c<br=
>
index c5680b33a..c1080bb33 100644<br>
--- a/grub-core/bus/usb/usbtrans.c<br>
+++ b/grub-core/bus/usb/usbtrans.c<br>
@@ -128,8 +128,12 @@ grub_usb_control_msg (grub_usb_device_t dev,<br>
=C2=A0 =C2=A0setupdata_addr =3D grub_dma_get_phys (setupdata_chunk);<br>
<br>
=C2=A0 =C2=A0/* Determine the maximum packet size.=C2=A0 */<br>
-=C2=A0 if (dev-&gt;descdev.maxsize0)<br>
+=C2=A0 if (dev-&gt;descdev.maxsize0 &amp;&amp; dev-&gt;speed !=3D GRUB_USB=
_SPEED_SUPER)<br>
=C2=A0 =C2=A0 =C2=A0max =3D dev-&gt;descdev.maxsize0;<br>
+=C2=A0 else if (dev-&gt;descdev.maxsize0 &amp;&amp; dev-&gt;speed =3D=3D G=
RUB_USB_SPEED_SUPER)<br>
+=C2=A0 =C2=A0 max =3D 1UL &lt;&lt; dev-&gt;descdev.maxsize0;<br>
+=C2=A0 else if (dev-&gt;speed =3D=3D GRUB_USB_SPEED_SUPER)<br>
+=C2=A0 =C2=A0 max =3D 512;<br>
=C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0max =3D 64;<br>
<br>
diff --git a/grub-core/bus/usb/xhci-pci.c b/grub-core/bus/usb/xhci-pci.c<br=
>
new file mode 100644<br>
index 000000000..5cd3c2f61<br>
--- /dev/null<br>
+++ b/grub-core/bus/usb/xhci-pci.c<br>
@@ -0,0 +1,194 @@<br>
+/* xhci.c - XHCI Support.=C2=A0 */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2020 9elements Cyber Security<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/pci.h&gt;<br>
+#include &lt;grub/cpu/pci.h&gt;<br>
+#include &lt;grub/cs5536.h&gt;<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/time.h&gt;<br>
+#include &lt;grub/usb.h&gt;<br>
+<br>
+#define GRUB_XHCI_PCI_SBRN_REG=C2=A0 0x60<br>
+#define GRUB_XHCI_ADDR_MEM_MASK=C2=A0 =C2=A0 =C2=A0 =C2=A0 (~0xff)<br>
+<br>
+/* USBLEGSUP bits and related OS OWNED byte offset */<br>
+enum<br>
+{<br>
+=C2=A0 GRUB_XHCI_BIOS_OWNED =3D (1 &lt;&lt; 16),<br>
+=C2=A0 GRUB_XHCI_OS_OWNED =3D (1 &lt;&lt; 24)<br>
+};<br>
+<br>
+/* PCI iteration function... */<br>
+static int<br>
+grub_xhci_pci_iter (grub_pci_device_t dev, grub_pci_id_t pciid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0void =
*data __attribute__ ((unused)))<br>
+{<br>
+=C2=A0 volatile grub_uint32_t *regs;<br>
+=C2=A0 grub_uint32_t base, base_h;<br>
+=C2=A0 grub_uint32_t eecp_offset;<br>
+=C2=A0 grub_uint32_t usblegsup =3D 0;<br>
+=C2=A0 grub_uint64_t maxtime;<br>
+=C2=A0 grub_uint32_t interf;<br>
+=C2=A0 grub_uint32_t subclass;<br>
+=C2=A0 grub_uint32_t class;<br>
+=C2=A0 grub_uint8_t release;<br>
+=C2=A0 grub_uint32_t class_code;<br>
+<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI grub_xhci_pci_iter: begi=
n\n&quot;);<br>
+<br>
+=C2=A0 if (pciid =3D=3D GRUB_CS5536_PCIID)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;, &quot;CS5536 no=
t supported\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_pci_address_t addr;<br>
+=C2=A0 =C2=A0 =C2=A0 addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_CLA=
SS);<br>
+=C2=A0 =C2=A0 =C2=A0 class_code =3D grub_pci_read (addr) &gt;&gt; 8;<br>
+=C2=A0 =C2=A0 =C2=A0 interf =3D class_code &amp; 0xFF;<br>
+=C2=A0 =C2=A0 =C2=A0 subclass =3D (class_code &gt;&gt; 8) &amp; 0xFF;<br>
+=C2=A0 =C2=A0 =C2=A0 class =3D class_code &gt;&gt; 16;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* If this is not an XHCI controller, just return.=C2=
=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 if (class !=3D 0x0c || subclass !=3D 0x03 || interf !=
=3D 0x30)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI grub_xhci_=
pci_iter: class OK\n&quot;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Check Serial Bus Release Number */<br>
+=C2=A0 =C2=A0 =C2=A0 addr =3D grub_pci_make_address (dev, GRUB_XHCI_PCI_SB=
RN_REG);<br>
+=C2=A0 =C2=A0 =C2=A0 release =3D grub_pci_read_byte (addr);<br>
+=C2=A0 =C2=A0 =C2=A0 if ((release &lt; 0x30) || (release &gt; 0x32))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;, &quot;XH=
CI grub_xhci_pci_iter: Wrong SBRN: %0x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0release);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI grub_xhci_=
pci_iter: bus rev. num. OK\n&quot;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Determine XHCI XHCC registers base address.=C2=A0 =
*/<br>
+=C2=A0 =C2=A0 =C2=A0 addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_ADD=
RESS_REG0);<br>
+=C2=A0 =C2=A0 =C2=A0 base =3D grub_pci_read (addr);<br>
+=C2=A0 =C2=A0 =C2=A0 addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_ADD=
RESS_REG1);<br>
+=C2=A0 =C2=A0 =C2=A0 base_h =3D grub_pci_read (addr);<br>
+=C2=A0 =C2=A0 =C2=A0 /*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Stop if registers are mapped above 4G - GRUB =
does not currently<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* work with registers mapped above 4G<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 =C2=A0 if (((base &amp; GRUB_PCI_ADDR_MEM_TYPE_MASK) !=3D GR=
UB_PCI_ADDR_MEM_TYPE_32)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; (base_h !=3D 0))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;XHCI grub_xhci_pci_iter: registers above 4G are not support=
ed\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 base &amp;=3D GRUB_PCI_ADDR_MEM_MASK;<br>
+=C2=A0 =C2=A0 =C2=A0 if (!base)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;XHCI: XHCI is not mapped\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Set bus master - needed for coreboot, VMware, brok=
en BIOSes etc. */<br>
+=C2=A0 =C2=A0 =C2=A0 addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COM=
MAND);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_pci_write_word(addr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0GRUB_PCI_COMMAND_MEM_ENABLED<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0| GRUB_PCI_COMMAND_BUS_MASTER<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0| grub_pci_read_word(addr));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI grub_xhci_=
pci_iter: 32-bit XHCI OK\n&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI grub_xhci_pci_iter: ioba=
se of XHCC: %08x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(base &amp; GRUB_XH=
CI_ADDR_MEM_MASK));<br>
+<br>
+=C2=A0 regs =3D grub_pci_device_map_range (dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(base &amp; GRUB_XHCI_A=
DDR_MEM_MASK),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x100);<br>
+<br>
+=C2=A0 /* Is there EECP ? */<br>
+=C2=A0 eecp_offset =3D (grub_le_to_cpu32 (regs[2]) &gt;&gt; 8) &amp; 0xff;=
<br>
+<br>
+=C2=A0 =C2=A0 /* Determine and change ownership. */<br>
+=C2=A0 /* EECP offset valid in HCCPARAMS */<br>
+=C2=A0 /* Ownership can be changed via EECP only */<br>
+=C2=A0 if (pciid !=3D GRUB_CS5536_PCIID &amp;&amp; eecp_offset &gt;=3D 0x4=
0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_pci_address_t pciaddr_eecp;<br>
+=C2=A0 =C2=A0 =C2=A0 pciaddr_eecp =3D grub_pci_make_address (dev, eecp_off=
set);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 usblegsup =3D grub_pci_read (pciaddr_eecp);<br>
+=C2=A0 =C2=A0 =C2=A0 if (usblegsup &amp; GRUB_XHCI_BIOS_OWNED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_boot_time (&quot;Taking ownership o=
f XHCI controller&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;XHCI grub_xhci_pci_iter: XHCI owned by: BIOS\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Ownership change - set OS_OWNED bit *=
/<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_pci_write (pciaddr_eecp, usblegsup =
| GRUB_XHCI_OS_OWNED);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Ensure PCI register is written */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_pci_read (pciaddr_eecp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Wait for finish of ownership change, =
XHCI specification<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * doesn&#39;t say how long it can take.=
.. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0maxtime =3D grub_get_time_ms () + 1000;<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while ((grub_pci_read (pciaddr_eecp) &am=
p; GRUB_XHCI_BIOS_OWNED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; (grub_g=
et_time_ms () &lt; maxtime));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_pci_read (pciaddr_eecp) &amp; G=
RUB_XHCI_BIOS_OWNED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&q=
uot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0&quot;XHCI grub_xhci_pci_iter: XHCI change ownershi=
p timeout&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Change ownership in &qu=
ot;hard way&quot; - reset BIOS ownership */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_pci_write (pciaddr_ee=
cp, GRUB_XHCI_OS_OWNED);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Ensure PCI register is =
written */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_pci_read (pciaddr_eec=
p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else if (usblegsup &amp; GRUB_XHCI_OS_OWNED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;, &quot;XHCI grub=
_xhci_pci_iter: XHCI owned by: OS\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;XHCI grub_Xhci_pci_iter: XHCI owned by: NONE\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Ownership change - set OS_OWNED bit *=
/<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_pci_write (pciaddr_eecp, GRUB_XHCI_=
OS_OWNED);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Ensure PCI register is written */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_pci_read (pciaddr_eecp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Disable SMI, just to be sure.=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 pciaddr_eecp =3D grub_pci_make_address (dev, eecp_off=
set + 4);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_pci_write (pciaddr_eecp, 0);<br>
+=C2=A0 =C2=A0 =C2=A0 /* Ensure PCI register is written */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_pci_read (pciaddr_eecp);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;inithw: XHCI grub_xhci_pci_it=
er: ownership OK\n&quot;);<br>
+<br>
+=C2=A0 grub_xhci_init_device (regs);<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+void<br>
+grub_xhci_pci_scan (void)<br>
+{<br>
+=C2=A0 grub_pci_iterate (grub_xhci_pci_iter, NULL);<br>
+}<br>
diff --git a/grub-core/bus/usb/xhci.c b/grub-core/bus/usb/xhci.c<br>
new file mode 100644<br>
index 000000000..64a03b3eb<br>
--- /dev/null<br>
+++ b/grub-core/bus/usb/xhci.c<br>
@@ -0,0 +1,2578 @@<br>
+/* xhci.c - XHCI Support.=C2=A0 */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2020 9elements Cyber Security<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ *<br>
+ * Big parts of this software are inspired by seabios XHCI implementation<=
br>
+ * Released under LGPLv3. Credits to:<br>
+ *<br>
+ * Copyright (C) 2013=C2=A0 Gerd Hoffmann &lt;<a href=3D"mailto:kraxel@red=
hat.com" target=3D"_blank" rel=3D"noreferrer">kraxel@redhat.com</a>&gt;<br>
+ * Copyright (C) 2014=C2=A0 Kevin O&#39;Connor &lt;<a href=3D"mailto:kevin=
@koconnor.net" target=3D"_blank" rel=3D"noreferrer">kevin@koconnor.net</a>&=
gt;<br>
+ */<br>
+<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/err.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/usb.h&gt;<br>
+#include &lt;grub/usbtrans.h&gt;<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/time.h&gt;<br>
+#include &lt;grub/loader.h&gt;<br>
+#include &lt;grub/disk.h&gt;<br>
+#include &lt;grub/dma.h&gt;<br>
+#include &lt;grub/cache.h&gt;<br>
+#include &lt;grub/i386/cpuid.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+/* This simple GRUB implementation of XHCI driver */<br>
+/*<br>
+ * Based on the specification<br>
+ * &quot;eXtensible Host Controller Interface for Universal Serial Bus&quo=
t; Revision 1.2<br>
+ */<br>
+<br>
+<br>
+#define xhci_get_field(data, field)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
+=C2=A0 =C2=A0 (((data) &gt;&gt; field##_SHIFT) &amp; field##_MASK)<br>
+#define XHCI_PORTSC_PLS_MASK=C2=A0 =C2=A0 =C2=A00xf<br>
+#define XHCI_PORTSC_PLS_SHIFT=C2=A0 =C2=A0 5<br>
+#define XHCI_PORTSC_SPEED_MASK=C2=A0 =C2=A00xf<br>
+#define XHCI_PORTSC_SPEED_SHIFT=C2=A0 10<br>
+<br>
+enum<br>
+{<br>
+=C2=A0 XHCI_USB_FULLSPEED =3D 1,<br>
+=C2=A0 XHCI_USB_LOWSPEED,<br>
+=C2=A0 XHCI_USB_HIGHSPEED,<br>
+=C2=A0 XHCI_USB_SUPERSPEED<br>
+};<br>
+<br>
+/* Chapter 5.3 Host Controller Capability Registers */<br>
+struct grub_xhci_caps {<br>
+=C2=A0 =C2=A0 grub_uint8_t=C2=A0 caplength;<br>
+=C2=A0 =C2=A0 grub_uint8_t=C2=A0 reserved_01;<br>
+=C2=A0 =C2=A0 grub_uint16_t hciversion;<br>
+=C2=A0 =C2=A0 grub_uint32_t hcsparams1;<br>
+=C2=A0 =C2=A0 grub_uint32_t hcsparams2;<br>
+=C2=A0 =C2=A0 grub_uint32_t hcsparams3;<br>
+=C2=A0 =C2=A0 grub_uint32_t hccparams;<br>
+=C2=A0 =C2=A0 grub_uint32_t dboff;<br>
+=C2=A0 =C2=A0 grub_uint32_t rtsoff;<br>
+=C2=A0 =C2=A0 grub_uint32_t hccparams2;<br>
+} GRUB_PACKED;<br>
+<br>
+/* extended capabilities */<br>
+struct grub_xhci_xcap {<br>
+=C2=A0 =C2=A0 grub_uint32_t cap;<br>
+=C2=A0 =C2=A0 grub_uint32_t data[];<br>
+} GRUB_PACKED;<br>
+<br>
+#define XHCI_CAP_LEGACY_SUPPORT 1<br>
+#define XHCI_CAP_SUPPORTED_PROTOCOL 2<br>
+<br>
+struct xhci_portmap {<br>
+=C2=A0 =C2=A0 grub_uint8_t start;<br>
+=C2=A0 =C2=A0 grub_uint8_t count;<br>
+} GRUB_PACKED;<br>
+<br>
+struct grub_xhci_op {<br>
+=C2=A0 =C2=A0 grub_uint32_t usbcmd;<br>
+=C2=A0 =C2=A0 grub_uint32_t usbsts;<br>
+=C2=A0 =C2=A0 grub_uint32_t pagesize;<br>
+=C2=A0 =C2=A0 grub_uint32_t reserved_01[2];<br>
+=C2=A0 =C2=A0 grub_uint32_t dnctl;<br>
+=C2=A0 =C2=A0 grub_uint32_t crcr_low;<br>
+=C2=A0 =C2=A0 grub_uint32_t crcr_high;<br>
+=C2=A0 =C2=A0 grub_uint32_t reserved_02[4];<br>
+=C2=A0 =C2=A0 grub_uint32_t dcbaap_low;<br>
+=C2=A0 =C2=A0 grub_uint32_t dcbaap_high;<br>
+=C2=A0 =C2=A0 grub_uint32_t config;<br>
+} GRUB_PACKED;<br>
+<br>
+enum<br>
+{<br>
+=C2=A0 GRUB_XHCI_CMD_RS =3D (1&lt;&lt;0),<br>
+=C2=A0 GRUB_XHCI_CMD_HCRST =3D (1&lt;&lt;1),<br>
+=C2=A0 GRUB_XHCI_CMD_INTE =3D (1&lt;&lt;2),<br>
+=C2=A0 GRUB_XHCI_CMD_HSEE =3D (1&lt;&lt;3),<br>
+=C2=A0 GRUB_XHCI_CMD_LHCRST =3D (1&lt;&lt;7),<br>
+=C2=A0 GRUB_XHCI_CMD_CSS =3D (1&lt;&lt;8),<br>
+=C2=A0 GRUB_XHCI_CMD_CRS =3D (1&lt;&lt;9),<br>
+=C2=A0 GRUB_XHCI_CMD_EWE =3D (1&lt;&lt;10),<br>
+=C2=A0 GRUB_XHCI_CMD_EU3S =3D (1&lt;&lt;11)<br>
+};<br>
+<br>
+enum<br>
+{<br>
+=C2=A0 GRUB_XHCI_STS_HCH =3D (1&lt;&lt;0),<br>
+=C2=A0 GRUB_XHCI_STS_HSE =3D (1&lt;&lt;2),<br>
+=C2=A0 GRUB_XHCI_STS_EINT =3D (1&lt;&lt;3),<br>
+=C2=A0 GRUB_XHCI_STS_PCD =3D (1&lt;&lt;4),<br>
+=C2=A0 GRUB_XHCI_STS_SSS =3D (1&lt;&lt;8),<br>
+=C2=A0 GRUB_XHCI_STS_RSS =3D (1&lt;&lt;9),<br>
+=C2=A0 GRUB_XHCI_STS_SRE =3D (1&lt;&lt;10),<br>
+=C2=A0 GRUB_XHCI_STS_CNR =3D (1&lt;&lt;11),<br>
+=C2=A0 GRUB_XHCI_STS_HCE =3D (1&lt;&lt;12)<br>
+};<br>
+<br>
+<br>
+/* Port Registers Offset */<br>
+#define GRUB_XHCI_PR_OFFSET 0x400<br>
+/* Interrupter Registers Offset */<br>
+#define GRUB_XHCI_IR_OFFSET 0x20<br>
+<br>
+/* Port Status and Control registers offsets */<br>
+<br>
+/* Chapter 6 Data Structures */<br>
+#define ALIGN_SPBA 64<br>
+#define ALIGN_DCBAA 64<br>
+#define ALIGN_CMD_RING_SEG 64<br>
+#define ALIGN_EVT_RING_SEG 64<br>
+#define ALIGN_EVT_RING_TABLE 64<br>
+#define ALIGN_TRB 16<br>
+#define ALIGN_INCTX 64<br>
+#define ALIGN_SLOTCTX 32<br>
+<br>
+#define BOUNDARY_RING 0x10000<br>
+<br>
+enum<br>
+{<br>
+=C2=A0 GRUB_XHCI_PORTSC_CCS =3D (1&lt;&lt;0),<br>
+=C2=A0 GRUB_XHCI_PORTSC_PED =3D (1&lt;&lt;1),<br>
+=C2=A0 GRUB_XHCI_PORTSC_OCA =3D (1&lt;&lt;3),<br>
+=C2=A0 GRUB_XHCI_PORTSC_PR =3D (1&lt;&lt;4),<br>
+=C2=A0 GRUB_XHCI_PORTSC_PP =3D (1&lt;&lt;9),<br>
+=C2=A0 GRUB_XHCI_PORTSC_SPEED_FULL =3D (1&lt;&lt;10),<br>
+=C2=A0 GRUB_XHCI_PORTSC_SPEED_LOW =3D (2&lt;&lt;10),<br>
+=C2=A0 GRUB_XHCI_PORTSC_SPEED_HIGH =3D (3&lt;&lt;10),<br>
+=C2=A0 GRUB_XHCI_PORTSC_SPEED_SUPER =3D (4&lt;&lt;10),<br>
+=C2=A0 GRUB_XHCI_PORTSC_LWS =3D (1&lt;&lt;16),<br>
+=C2=A0 GRUB_XHCI_PORTSC_CSC =3D (1&lt;&lt;17),<br>
+=C2=A0 GRUB_XHCI_PORTSC_PEC =3D (1&lt;&lt;18),<br>
+=C2=A0 GRUB_XHCI_PORTSC_WRC =3D (1&lt;&lt;19),<br>
+=C2=A0 GRUB_XHCI_PORTSC_OCC =3D (1&lt;&lt;20),<br>
+=C2=A0 GRUB_XHCI_PORTSC_PRC =3D (1&lt;&lt;21),<br>
+=C2=A0 GRUB_XHCI_PORTSC_PLC =3D (1&lt;&lt;22),<br>
+=C2=A0 GRUB_XHCI_PORTSC_CEC =3D (1&lt;&lt;23),<br>
+=C2=A0 GRUB_XHCI_PORTSC_CAS =3D (1&lt;&lt;24),<br>
+=C2=A0 GRUB_XHCI_PORTSC_WCE =3D (1&lt;&lt;25),<br>
+=C2=A0 GRUB_XHCI_PORTSC_WDE =3D (1&lt;&lt;26),<br>
+=C2=A0 GRUB_XHCI_PORTSC_WOE =3D (1&lt;&lt;27),<br>
+=C2=A0 GRUB_XHCI_PORTSC_DR =3D (1&lt;&lt;30),<br>
+=C2=A0 GRUB_XHCI_PORTSC_WPR =3D (1&lt;&lt;31)<br>
+};<br>
+<br>
+/* XHCI PSCEG mask */<br>
+#define GRUB_XHCI_PSCE_MASK (GRUB_XHCI_PORTSC_CSC \<br>
+=C2=A0 | GRUB_XHCI_PORTSC_PEC | GRUB_XHCI_PORTSC_WRC | GRUB_XHCI_PORTSC_OC=
C \<br>
+=C2=A0 | GRUB_XHCI_PORTSC_PRC | GRUB_XHCI_PORTSC_PLC | GRUB_XHCI_PORTSC_CE=
C)<br>
+<br>
+/* XHCI memory data structs */<br>
+#define GRUB_XHCI_MAX_ENDPOINTS 32<br>
+<br>
+#define GRUB_XHCI_RING_ITEMS 128<br>
+#define GRUB_XHCI_RING_SIZE (GRUB_XHCI_RING_ITEMS*sizeof(struct grub_xhci_=
trb))<br>
+/*<br>
+ *=C2=A0 xhci_ring structs are allocated with XHCI_RING_SIZE alignment,<br=
>
+ *=C2=A0 then we can get it from a trb pointer (provided by evt ring).<br>
+ */<br>
+#define XHCI_RING(_trb)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
+=C2=A0 =C2=A0 ((struct grub_xhci_ring*)((grub_uint32_t)(_trb) &amp; ~(GRUB=
_XHCI_RING_SIZE-1)))<br>
+<br>
+/* slot context */<br>
+struct grub_xhci_slotctx {<br>
+=C2=A0 grub_uint32_t ctx[4];<br>
+=C2=A0 grub_uint32_t reserved_01[4];<br>
+} GRUB_PACKED;<br>
+<br>
+/* endpoint context */<br>
+struct grub_xhci_epctx {<br>
+=C2=A0 grub_uint32_t ctx[2];<br>
+=C2=A0 grub_uint32_t deq_low;<br>
+=C2=A0 grub_uint32_t deq_high;<br>
+=C2=A0 grub_uint32_t length;<br>
+=C2=A0 grub_uint32_t reserved_01[3];<br>
+} GRUB_PACKED;<br>
+<br>
+/* device context array element */<br>
+struct grub_xhci_devlist {<br>
+=C2=A0 grub_uint32_t ptr_low;<br>
+=C2=A0 grub_uint32_t ptr_high;<br>
+} GRUB_PACKED;<br>
+<br>
+/* input context */<br>
+struct grub_xhci_inctx {<br>
+=C2=A0 grub_uint32_t del;<br>
+=C2=A0 grub_uint32_t add;<br>
+=C2=A0 grub_uint32_t reserved_01[6];<br>
+} GRUB_PACKED;<br>
+<br>
+/* transfer block (ring element) */<br>
+struct grub_xhci_trb {<br>
+=C2=A0 grub_uint32_t ptr_low;<br>
+=C2=A0 grub_uint32_t ptr_high;<br>
+=C2=A0 grub_uint32_t status;<br>
+=C2=A0 grub_uint32_t control;<br>
+} GRUB_PACKED;<br>
+<br>
+#define TRB_C=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;0)<br>
+#define TRB_TYPE_SHIFT=C2=A0 =C2=A010<br>
+#define TRB_TYPE_MASK=C2=A0 =C2=A0 =C2=A0 =C2=A00x3f<br>
+#define TRB_TYPE(t)=C2=A0 =C2=A0 =C2=A0(((t) &gt;&gt; TRB_TYPE_SHIFT) &amp=
; TRB_TYPE_MASK)<br>
+<br>
+#define TRB_EV_ED=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;2)<br>
+<br>
+#define TRB_TR_ENT=C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;1)<br>
+#define TRB_TR_ISP=C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;2)<br>
+#define TRB_TR_NS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;3)<br>
+#define TRB_TR_CH=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;4)<br>
+#define TRB_TR_IOC=C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;5)<br>
+#define TRB_TR_IDT=C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;6)<br>
+#define TRB_TR_TBC_SHIFT=C2=A0 =C2=A0 =C2=A0 =C2=A07<br>
+#define TRB_TR_TBC_MASK=C2=A0 =C2=A0 =C2=A00x3<br>
+#define TRB_TR_BEI=C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;9)<br>
+#define TRB_TR_TLBPC_SHIFT=C2=A0 =C2=A0 =C2=A0 16<br>
+#define TRB_TR_TLBPC_MASK=C2=A0 =C2=A00xf<br>
+#define TRB_TR_FRAMEID_SHIFT=C2=A0 =C2=A0 20<br>
+#define TRB_TR_FRAMEID_MASK 0x7ff<br>
+#define TRB_TR_SIA=C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;31)<br>
+<br>
+#define TRB_TR_DIR=C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;16)<br>
+<br>
+#define TRB_CR_SLOTID_SHIFT=C2=A0 =C2=A0 =C2=A024<br>
+#define TRB_CR_SLOTID_MASK=C2=A0 0xff<br>
+#define TRB_CR_EPID_SHIFT=C2=A0 =C2=A0 =C2=A0 =C2=A016<br>
+#define TRB_CR_EPID_MASK=C2=A0 =C2=A0 0x1f<br>
+<br>
+#define TRB_CR_BSR=C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;9)<br>
+#define TRB_CR_DC=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;9)<br>
+<br>
+#define TRB_LK_TC=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;1)<br>
+<br>
+#define TRB_INTR_SHIFT=C2=A0 =C2=A022<br>
+#define TRB_INTR_MASK=C2=A0 =C2=A0 =C2=A0 =C2=A00x3ff<br>
+#define TRB_INTR(t)=C2=A0 =C2=A0 =C2=A0(((t).status &gt;&gt; TRB_INTR_SHIF=
T) &amp; TRB_INTR_MASK)<br>
+<br>
+typedef enum TRBType {<br>
+=C2=A0 =C2=A0 TRB_RESERVED =3D 0,<br>
+=C2=A0 =C2=A0 TR_NORMAL,<br>
+=C2=A0 =C2=A0 TR_SETUP,<br>
+=C2=A0 =C2=A0 TR_DATA,<br>
+=C2=A0 =C2=A0 TR_STATUS,<br>
+=C2=A0 =C2=A0 TR_ISOCH,<br>
+=C2=A0 =C2=A0 TR_LINK,<br>
+=C2=A0 =C2=A0 TR_EVDATA,<br>
+=C2=A0 =C2=A0 TR_NOOP,<br>
+=C2=A0 =C2=A0 CR_ENABLE_SLOT,<br>
+=C2=A0 =C2=A0 CR_DISABLE_SLOT,<br>
+=C2=A0 =C2=A0 CR_ADDRESS_DEVICE,<br>
+=C2=A0 =C2=A0 CR_CONFIGURE_ENDPOINT,<br>
+=C2=A0 =C2=A0 CR_EVALUATE_CONTEXT,<br>
+=C2=A0 =C2=A0 CR_RESET_ENDPOINT,<br>
+=C2=A0 =C2=A0 CR_STOP_ENDPOINT,<br>
+=C2=A0 =C2=A0 CR_SET_TR_DEQUEUE,<br>
+=C2=A0 =C2=A0 CR_RESET_DEVICE,<br>
+=C2=A0 =C2=A0 CR_FORCE_EVENT,<br>
+=C2=A0 =C2=A0 CR_NEGOTIATE_BW,<br>
+=C2=A0 =C2=A0 CR_SET_LATENCY_TOLERANCE,<br>
+=C2=A0 =C2=A0 CR_GET_PORT_BANDWIDTH,<br>
+=C2=A0 =C2=A0 CR_FORCE_HEADER,<br>
+=C2=A0 =C2=A0 CR_NOOP,<br>
+=C2=A0 =C2=A0 ER_TRANSFER =3D 32,<br>
+=C2=A0 =C2=A0 ER_COMMAND_COMPLETE,<br>
+=C2=A0 =C2=A0 ER_PORT_STATUS_CHANGE,<br>
+=C2=A0 =C2=A0 ER_BANDWIDTH_REQUEST,<br>
+=C2=A0 =C2=A0 ER_DOORBELL,<br>
+=C2=A0 =C2=A0 ER_HOST_CONTROLLER,<br>
+=C2=A0 =C2=A0 ER_DEVICE_NOTIFICATION,<br>
+=C2=A0 =C2=A0 ER_MFINDEX_WRAP,<br>
+} TRBType;<br>
+<br>
+typedef enum TRBCCode {<br>
+=C2=A0 =C2=A0 CC_INVALID =3D 0,<br>
+=C2=A0 =C2=A0 CC_SUCCESS,<br>
+=C2=A0 =C2=A0 CC_DATA_BUFFER_ERROR,<br>
+=C2=A0 =C2=A0 CC_BABBLE_DETECTED,<br>
+=C2=A0 =C2=A0 CC_USB_TRANSACTION_ERROR,<br>
+=C2=A0 =C2=A0 CC_TRB_ERROR,<br>
+=C2=A0 =C2=A0 CC_STALL_ERROR,<br>
+=C2=A0 =C2=A0 CC_RESOURCE_ERROR,<br>
+=C2=A0 =C2=A0 CC_BANDWIDTH_ERROR,<br>
+=C2=A0 =C2=A0 CC_NO_SLOTS_ERROR,<br>
+=C2=A0 =C2=A0 CC_INVALID_STREAM_TYPE_ERROR,<br>
+=C2=A0 =C2=A0 CC_SLOT_NOT_ENABLED_ERROR,<br>
+=C2=A0 =C2=A0 CC_EP_NOT_ENABLED_ERROR,<br>
+=C2=A0 =C2=A0 CC_SHORT_PACKET,<br>
+=C2=A0 =C2=A0 CC_RING_UNDERRUN,<br>
+=C2=A0 =C2=A0 CC_RING_OVERRUN,<br>
+=C2=A0 =C2=A0 CC_VF_ER_FULL,<br>
+=C2=A0 =C2=A0 CC_PARAMETER_ERROR,<br>
+=C2=A0 =C2=A0 CC_BANDWIDTH_OVERRUN,<br>
+=C2=A0 =C2=A0 CC_CONTEXT_STATE_ERROR,<br>
+=C2=A0 =C2=A0 CC_NO_PING_RESPONSE_ERROR,<br>
+=C2=A0 =C2=A0 CC_EVENT_RING_FULL_ERROR,<br>
+=C2=A0 =C2=A0 CC_INCOMPATIBLE_DEVICE_ERROR,<br>
+=C2=A0 =C2=A0 CC_MISSED_SERVICE_ERROR,<br>
+=C2=A0 =C2=A0 CC_COMMAND_RING_STOPPED,<br>
+=C2=A0 =C2=A0 CC_COMMAND_ABORTED,<br>
+=C2=A0 =C2=A0 CC_STOPPED,<br>
+=C2=A0 =C2=A0 CC_STOPPED_LENGTH_INVALID,<br>
+=C2=A0 =C2=A0 CC_MAX_EXIT_LATENCY_TOO_LARGE_ERROR =3D 29,<br>
+=C2=A0 =C2=A0 CC_ISOCH_BUFFER_OVERRUN =3D 31,<br>
+=C2=A0 =C2=A0 CC_EVENT_LOST_ERROR,<br>
+=C2=A0 =C2=A0 CC_UNDEFINED_ERROR,<br>
+=C2=A0 =C2=A0 CC_INVALID_STREAM_ID_ERROR,<br>
+=C2=A0 =C2=A0 CC_SECONDARY_BANDWIDTH_ERROR,<br>
+=C2=A0 =C2=A0 CC_SPLIT_TRANSACTION_ERROR<br>
+} TRBCCode;<br>
+<br>
+enum {<br>
+=C2=A0 =C2=A0 PLS_U0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 0,<=
br>
+=C2=A0 =C2=A0 PLS_U1=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 1,<=
br>
+=C2=A0 =C2=A0 PLS_U2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 2,<=
br>
+=C2=A0 =C2=A0 PLS_U3=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 3,<=
br>
+=C2=A0 =C2=A0 PLS_DISABLED=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 4,<br>
+=C2=A0 =C2=A0 PLS_RX_DETECT=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 5,<br>
+=C2=A0 =C2=A0 PLS_INACTIVE=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 6,<br>
+=C2=A0 =C2=A0 PLS_POLLING=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 7,<br=
>
+=C2=A0 =C2=A0 PLS_RECOVERY=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 8,<br>
+=C2=A0 =C2=A0 PLS_HOT_RESET=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D=C2=A0 9,<br>
+=C2=A0 =C2=A0 PLS_COMPILANCE_MODE =3D 10,<br>
+=C2=A0 =C2=A0 PLS_TEST_MODE=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D 11,<br>
+=C2=A0 =C2=A0 PLS_RESUME=C2=A0 =C2=A0=3D 15,<br>
+};<br>
+<br>
+/* event ring segment */<br>
+struct grub_xhci_er_seg {<br>
+=C2=A0 grub_uint32_t ptr_low;<br>
+=C2=A0 grub_uint32_t ptr_high;<br>
+=C2=A0 grub_uint32_t size;<br>
+=C2=A0 grub_uint32_t reserved_01;<br>
+} GRUB_PACKED;<br>
+<br>
+struct grub_xhci_ring {<br>
+=C2=A0 =C2=A0 struct grub_xhci_trb=C2=A0 =C2=A0 =C2=A0 ring[GRUB_XHCI_RING=
_ITEMS];<br>
+=C2=A0 =C2=A0 struct grub_xhci_trb=C2=A0 =C2=A0 =C2=A0 evt;<br>
+=C2=A0 =C2=A0 grub_uint32_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0eidx;<=
br>
+=C2=A0 =C2=A0 grub_uint32_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nidx;<=
br>
+=C2=A0 =C2=A0 grub_uint32_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cs;<br=
>
+};<br>
+<br>
+/* port registers */<br>
+struct grub_xhci_pr {<br>
+=C2=A0 =C2=A0 grub_uint32_t portsc;<br>
+=C2=A0 =C2=A0 grub_uint32_t portpmsc;<br>
+=C2=A0 =C2=A0 grub_uint32_t portli;<br>
+=C2=A0 =C2=A0 grub_uint32_t reserved_01;<br>
+} GRUB_PACKED;<br>
+<br>
+/* doorbell registers */<br>
+struct grub_xhci_db {<br>
+=C2=A0 =C2=A0 grub_uint32_t doorbell;<br>
+} GRUB_PACKED;<br>
+<br>
+/* runtime registers */<br>
+struct grub_xhci_rts {<br>
+=C2=A0 =C2=A0 grub_uint32_t mfindex;<br>
+} GRUB_PACKED;<br>
+<br>
+/* interrupter registers */<br>
+struct grub_xhci_ir {<br>
+=C2=A0 =C2=A0 grub_uint32_t iman;<br>
+=C2=A0 =C2=A0 grub_uint32_t imod;<br>
+=C2=A0 =C2=A0 grub_uint32_t erstsz;<br>
+=C2=A0 =C2=A0 grub_uint32_t reserved_01;<br>
+=C2=A0 =C2=A0 grub_uint32_t erstba_low;<br>
+=C2=A0 =C2=A0 grub_uint32_t erstba_high;<br>
+=C2=A0 =C2=A0 grub_uint32_t erdp_low;<br>
+=C2=A0 =C2=A0 grub_uint32_t erdp_high;<br>
+} GRUB_PACKED;<br>
+<br>
+struct grub_xhci<br>
+{<br>
+=C2=A0 grub_uint8_t shutdown; /* 1 if preparing shutdown of controller */<=
br>
+=C2=A0 /* xhci registers */<br>
+=C2=A0 volatile struct grub_xhci_caps *caps;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*=
 Capability registers */<br>
+=C2=A0 volatile struct grub_xhci_op *op;=C2=A0 =C2=A0 /* Operational regis=
ters */<br>
+=C2=A0 volatile struct grub_xhci_pr *pr;=C2=A0 =C2=A0 /* Port Registers */=
<br>
+=C2=A0 volatile struct grub_xhci_db *db;=C2=A0 =C2=A0 /* doorbell */<br>
+=C2=A0 volatile struct grub_xhci_ir *ir;=C2=A0 =C2=A0 /* Interrupt Registe=
rs */<br>
+=C2=A0 /* devinfo */<br>
+=C2=A0 grub_uint32_t xcap;<br>
+=C2=A0 grub_uint32_t ports;<br>
+=C2=A0 grub_uint32_t slots;<br>
+=C2=A0 grub_uint8_t flag64;<br>
+=C2=A0 grub_uint16_t spb;<br>
+=C2=A0 grub_uint32_t pagesize;<br>
+=C2=A0 struct xhci_portmap usb2;<br>
+=C2=A0 struct xhci_portmap usb3;<br>
+=C2=A0 /* xhci data structures */<br>
+=C2=A0 struct grub_pci_dma_chunk *devs_dma;<br>
+=C2=A0 volatile struct grub_xhci_devlist *devs;<br>
+=C2=A0 struct grub_pci_dma_chunk *cmds_dma;<br>
+=C2=A0 volatile struct grub_xhci_ring *cmds;<br>
+=C2=A0 struct grub_pci_dma_chunk *evts_dma;<br>
+=C2=A0 volatile struct grub_xhci_ring *evts;<br>
+=C2=A0 struct grub_pci_dma_chunk *eseg_dma;<br>
+=C2=A0 volatile struct grub_xhci_er_seg *eseg;<br>
+=C2=A0 struct grub_pci_dma_chunk *spba_dma;<br>
+=C2=A0 struct grub_pci_dma_chunk *spad_dma;<br>
+<br>
+=C2=A0 grub_uint32_t reset;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* bits 1-15 =
are flags if port was reset from connected time or not */<br>
+=C2=A0 struct grub_xhci *next;<br>
+};<br>
+<br>
+struct grub_xhci_priv {<br>
+=C2=A0 grub_uint8_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0slotid;=
<br>
+=C2=A0 grub_uint32_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0max_packet; /* maximum packet size */<br>
+=C2=A0 struct grub_pci_dma_chunk=C2=A0 =C2=A0 =C2=A0 =C2=A0*enpoint_trbs_d=
ma[32];<br>
+=C2=A0 volatile struct grub_xhci_ring=C2=A0 *enpoint_trbs[32];<br>
+=C2=A0 struct grub_pci_dma_chunk=C2=A0 =C2=A0 =C2=A0 =C2=A0*slotctx_dma;<b=
r>
+};<br>
+<br>
+struct grub_xhci_port {<br>
+=C2=A0 =C2=A0 grub_uint32_t portsc;<br>
+=C2=A0 =C2=A0 grub_uint32_t portpmsc;<br>
+=C2=A0 =C2=A0 grub_uint32_t portli;<br>
+=C2=A0 =C2=A0 grub_uint32_t reserved_01;<br>
+};<br>
+<br>
+<br>
+struct grub_xhci_transfer_controller_data {<br>
+=C2=A0 =C2=A0 grub_uint32_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0transf=
er_size;<br>
+};<br>
+<br>
+static struct grub_xhci *xhci;<br>
+<br>
+/*<br>
+ ****************************************************************<br>
+ * general access functions<br>
+ ****************************************************************<br>
+ */<br>
+<br>
+static inline grub_uint32_t<br>
+grub_xhci_pre_write(grub_uint32_t portsc) {<br>
+=C2=A0 /* Do not change PED, PR, CSC or PLS bits */<br>
+=C2=A0 portsc &amp;=3D ~(GRUB_XHCI_PORTSC_PED | GRUB_XHCI_PORTSC_PR | GRUB=
_XHCI_PORTSC_CSC);<br>
+=C2=A0 portsc &amp;=3D ~(XHCI_PORTSC_PLS_MASK &lt;&lt; XHCI_PORTSC_PLS_SHI=
FT);<br>
+=C2=A0 portsc |=3D (1 &lt;&lt; XHCI_PORTSC_PLS_SHIFT);<br>
+=C2=A0 return portsc;<br>
+}<br>
+<br>
+static inline void<br>
+grub_xhci_write32(volatile void *addr, grub_uint32_t val) {<br>
+=C2=A0 =C2=A0 *(volatile grub_uint32_t *)addr =3D val;<br>
+}<br>
+static inline void<br>
+grub_xhci_write16(volatile void *addr, grub_uint16_t val) {<br>
+=C2=A0 =C2=A0 *(volatile grub_uint16_t *)addr =3D val;<br>
+}<br>
+static inline void<br>
+grub_xhci_write8(void *addr, grub_uint8_t val) {<br>
+=C2=A0 =C2=A0 *(volatile grub_uint8_t *)addr =3D val;<br>
+}<br>
+<br>
+static inline grub_uint32_t<br>
+grub_xhci_read32(volatile void *addr) {<br>
+=C2=A0 return grub_le_to_cpu32 (*((volatile grub_uint32_t *)addr));<br>
+}<br>
+<br>
+static inline grub_uint16_t<br>
+grub_xhci_read16(volatile void *addr) {<br>
+=C2=A0 return grub_le_to_cpu16 (*((volatile grub_uint32_t *)addr));<br>
+}<br>
+static inline grub_uint8_t<br>
+grub_xhci_read8(volatile void *addr) {<br>
+=C2=A0 return (*((volatile grub_uint32_t *)addr));<br>
+}<br>
+<br>
+static inline grub_uint32_t<br>
+grub_xhci_port_read (struct grub_xhci *x, grub_uint32_t port)<br>
+{<br>
+=C2=A0 return grub_xhci_read32(&amp;x-&gt;pr[port].portsc);<br>
+}<br>
+<br>
+static inline void<br>
+grub_xhci_port_resbits (struct grub_xhci *x, grub_uint32_t port,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_uint32_t bits)<br>
+{<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;pr[port].portsc,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32(&a=
mp;x-&gt;pr[port].portsc) &amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0~(bits));<br>
+}<br>
+<br>
+static inline void<br>
+grub_xhci_port_setbits (struct grub_xhci *x, grub_uint32_t port,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_uint32_t bits)<br>
+{<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;pr[port].portsc,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32(&a=
mp;x-&gt;pr[port].portsc) |<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(bits));<br>
+}<br>
+<br>
+/*<br>
+ ****************************************************************<br>
+ * xhci status and support functions<br>
+ ****************************************************************<br>
+ */<br>
+<br>
+static grub_uint32_t xhci_get_pagesize(struct grub_xhci *x)<br>
+{<br>
+=C2=A0 /* Chapter 5.4.3 Page Size Register (PAGESIZE) */<br>
+=C2=A0 for (grub_uint8_t i =3D 0; i &lt; 16; i++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_xhci_read32(&amp;x-&gt;op-&gt;pagesize) &amp=
; (1 &lt;&lt; i))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 1 &lt;&lt; (12 + i);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static grub_uint8_t xhci_is_halted(struct grub_xhci *x)<br>
+{<br>
+=C2=A0 return !!(grub_xhci_read32(&amp;x-&gt;op-&gt;usbsts) &amp; 1);<br>
+}<br>
+<br>
+/* Just for debugging */<br>
+static void xhci_check_status(struct grub_xhci *x)<br>
+{<br>
+=C2=A0 grub_uint32_t reg;<br>
+<br>
+=C2=A0 reg =3D grub_xhci_read32(&amp;x-&gt;op-&gt;usbsts);<br>
+=C2=A0 if (reg &amp; 1)<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: xHCI halted\n&quot;=
, __func__);<br>
+=C2=A0 if (reg &amp; 2)<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: Host system error d=
etected\n&quot;, __func__);<br>
+=C2=A0 if (reg &amp; (1 &lt;&lt; 12))<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: Internal error dete=
cted\n&quot;, __func__);<br>
+=C2=A0 reg =3D grub_xhci_read32(&amp;x-&gt;op-&gt;crcr_low);<br>
+=C2=A0 if (reg &amp; (1 &lt;&lt; 3))<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci2&quot;, &quot;%s: Command ring runni=
ng\n&quot;, __func__);<br>
+}<br>
+<br>
+/*<br>
+ * xhci_memalign_dma32 allocates DMA memory satisfying alignment and bound=
ary<br>
+ * requirements without wasting to much memory<br>
+ */<br>
+static struct grub_pci_dma_chunk *<br>
+xhci_memalign_dma32(grub_size_t align,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
size_t size,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
size_t boundary)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_pci_dma_chunk *tmp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_uint32_t mask =3D boundary - 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t start, end;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Allocate some memory and check if it doesn&#=
39;t cross boundary */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_memalign_dma32(align, size);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0start =3D grub_dma_get_phys(tmp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0end =3D start + size - 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if ((start &amp; mask) =3D=3D (end &amp; mask))=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return tmp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Buffer isn&#39;t usable, allocate bigger one=
 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(tmp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_memalign_dma32(boundary, size);<br>
+}<br>
+<br>
+/*<br>
+ ****************************************************************<br>
+ * helper functions for in context DMA buffer<br>
+ ****************************************************************<br>
+ */<br>
+<br>
+static int<br>
+grub_xhci_inctx_size(struct grub_xhci *x)<br>
+{<br>
+=C2=A0 const grub_uint8_t cnt =3D GRUB_XHCI_MAX_ENDPOINTS + 1;<br>
+=C2=A0 return (sizeof(struct grub_xhci_inctx) * cnt) &lt;&lt; x-&gt;flag64=
;<br>
+}<br>
+<br>
+static void<br>
+grub_xhci_inctx_sync_dma_caches(struct grub_xhci *x, struct grub_pci_dma_c=
hunk *inctx)<br>
+{<br>
+=C2=A0 grub_arch_sync_dma_caches(inctx, grub_xhci_inctx_size(x));<br>
+}<br>
+<br>
+static struct grub_pci_dma_chunk *<br>
+grub_xhci_alloc_inctx(struct grub_xhci *x, int maxepid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0struct grub_usb_device *dev)<br>
+{<br>
+=C2=A0 int size =3D grub_xhci_inctx_size(x);<br>
+=C2=A0 struct grub_pci_dma_chunk *dma =3D xhci_memalign_dma32(ALIGN_INCTX,=
 size,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 x-&gt;pagesize);<br>
+=C2=A0 if (!dma)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 volatile struct grub_xhci_inctx *in =3D grub_dma_get_virt(dma);<br>
+=C2=A0 grub_memset((void *)in, 0, size);<br>
+<br>
+=C2=A0 struct grub_xhci_slotctx *slot =3D (void*)&amp;in[1 &lt;&lt; x-&gt;=
flag64];<br>
+=C2=A0 slot-&gt;ctx[0]=C2=A0 =C2=A0 |=3D maxepid &lt;&lt; 27; // context e=
ntries<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: %d\n&quot;, __func__, dev-=
&gt;speed);<br>
+=C2=A0 switch (dev-&gt;speed) {<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_FULL:<br>
+=C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[0]=C2=A0 =C2=A0 |=3D XHCI_USB_FULLSPEED =
&lt;&lt; 20;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_HIGH:<br>
+=C2=A0 =C2=A0 =C2=A0slot-&gt;ctx[0]=C2=A0 =C2=A0 =C2=A0|=3D XHCI_USB_HIGHS=
PEED &lt;&lt; 20;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_LOW:<br>
+=C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[0]=C2=A0 =C2=A0 |=3D XHCI_USB_LOWSPEED &=
lt;&lt; 20;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_SUPER:<br>
+=C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[0]=C2=A0 =C2=A0 |=3D XHCI_USB_SUPERSPEED=
 &lt;&lt; 20;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_NONE:<br>
+=C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[0]=C2=A0 =C2=A0 |=3D 0 &lt;&lt; 20;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 /* Device is connected to a non root hub */<br>
+=C2=A0 if (dev-&gt;parent)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;speed =3D=3D GRUB_USB_SPEED_LOW || dev-&g=
t;speed =3D=3D GRUB_USB_SPEED_FULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (dev-&gt;parent-&gt;speed =3D=3D GRU=
B_USB_SPEED_HIGH)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_xhci_priv *pa=
rent_priv =3D dev-&gt;parent-&gt;xhci_priv;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Set Parent Hub Slot ID=
 and Parent Port Number (6.2.2) */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[2] |=3D pare=
nt_priv-&gt;slotid &amp; 0xff;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[2] |=3D (dev=
-&gt;split_hubport &amp; 0xff) &lt;&lt; 8;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 slot-&gt;ctx[0]=C2=A0 =C2=A0 |=3D dev-&gt;route;<br>
+=C2=A0 slot-&gt;ctx[1]=C2=A0 =C2=A0 |=3D (dev-&gt;root_port+1) &lt;&lt; 16=
;<br>
+<br>
+=C2=A0 if (dev-&gt;nports &gt; 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[0] |=3D (1 &lt;&lt; 26);<br>
+=C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[1] |=3D (dev-&gt;nports &lt;&lt; 24);<br=
>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Set TT Think Time for HS hubs (6.2.2) */<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;speed =3D=3D GRUB_USB_SPEED_HIGH)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 slot-&gt;ctx[2] |=3D (dev-&gt;tt_think_time &l=
t;&lt; 16);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_arch_sync_dma_caches(in, size);<br>
+<br>
+=C2=A0 return dma;<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI event processing<br>
+ ****************************************************************<br>
+ */<br>
+<br>
+/* Dequeue events on the XHCI event ring generated by the hardware */<br>
+static void xhci_process_events(struct grub_xhci *x)<br>
+{<br>
+=C2=A0 =C2=A0 volatile struct grub_xhci_ring *evts =3D x-&gt;evts;<br>
+<br>
+=C2=A0 =C2=A0 for (;;) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* check for event */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t nidx =3D grub_xhci_read32(&amp;ev=
ts-&gt;nidx);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t cs =3D grub_xhci_read32(&amp;evts=
-&gt;cs);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0volatile struct grub_xhci_trb *etrb =3D evts-&g=
t;ring + nidx;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t control =3D grub_xhci_read32(&amp=
;etrb-&gt;control);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if ((control &amp; TRB_C) !=3D (cs ? 1 : 0))<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* process event */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t evt_type =3D TRB_TYPE(control);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t evt_cc =3D (grub_xhci_read32(&amp=
;etrb-&gt;status) &gt;&gt; 24) &amp; 0xff;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0switch (evt_type) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0case ER_TRANSFER:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0case ER_COMMAND_COMPLETE:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_xhci_trb=C2=A0 *rtrb =
=3D (void*)grub_xhci_read32(&amp;etrb-&gt;ptr_low);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_xhci_ring *ring =3D X=
HCI_RING(rtrb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0volatile struct grub_xhci_trb=C2=
=A0 *evt =3D &amp;ring-&gt;evt;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t eidx =3D rtrb - rin=
g-&gt;ring + 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;%s: ring %p [trb %p, evt %p, type %d, eidx %d, cc %d]\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0__fun=
c__, ring, rtrb, evt, evt_type, eidx, evt_cc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*evt =3D *etrb;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_write32(&amp;ring-&gt;e=
idx, eidx);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0case ER_PORT_STATUS_CHANGE:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t port =3D ((etrb-&gt=
;ptr_low &gt;&gt; 24) &amp; 0xff) - 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Read status, and clear port st=
atus change bits<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * CSC bit needs to be cleared in=
 detect_dev() hook!<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t portsc =3D grub_xhc=
i_read32(&amp;x-&gt;pr[port].portsc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t pclear =3D grub_xhc=
i_pre_write(portsc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_write32(&amp;x-&gt;pr[p=
ort].portsc, pclear);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;%s: unknown event, type %d, cc %d\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0__fun=
c__, evt_type, evt_cc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* move ring index, notify xhci */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0nidx++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (nidx =3D=3D GRUB_XHCI_RING_ITEMS) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nidx =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cs =3D cs ? 0 : 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_write32(&amp;evts-&gt;c=
s, cs);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_write32(&amp;evts-&gt;nidx, nidx);<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0volatile struct grub_xhci_ir *ir =3D x-&gt;ir;<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t erdp =3D (grub_uint32_t)(evts-&gt=
;ring + nidx);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_write32(&amp;ir-&gt;erdp_low, erdp);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_write32(&amp;ir-&gt;erdp_high, 0);<br=
>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * TRB handling<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+/* Signal the hardware to process events on a TRB ring */<br>
+static void xhci_doorbell(struct grub_xhci *x, grub_uint32_t slotid, grub_=
uint32_t value)<br>
+{<br>
+=C2=A0 xhci_check_status(x);<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: slotid %d, epid %d\n&quot;=
, __func__, slotid, value);<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;db[slotid].doorbell, value);<br>
+}<br>
+<br>
+/* Check if a ring has any pending TRBs */<br>
+static int xhci_ring_busy(volatile struct grub_xhci_ring *ring)<br>
+{<br>
+=C2=A0 grub_uint32_t eidx =3D grub_xhci_read32(&amp;ring-&gt;eidx);<br>
+=C2=A0 grub_uint32_t nidx =3D grub_xhci_read32(&amp;ring-&gt;nidx);<br>
+<br>
+=C2=A0 return (eidx !=3D nidx);<br>
+}<br>
+<br>
+/* Returns free space in ring */<br>
+static int xhci_ring_free_space(volatile struct grub_xhci_ring *ring)<br>
+{<br>
+=C2=A0 grub_uint32_t eidx =3D grub_xhci_read32(&amp;ring-&gt;eidx);<br>
+=C2=A0 grub_uint32_t nidx =3D grub_xhci_read32(&amp;ring-&gt;nidx);<br>
+<br>
+=C2=A0 /* nidx is never 0, so reduce ring buffer size by one */<br>
+=C2=A0 return (eidx &gt; nidx) ? eidx-nidx<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0: (ARRAY_SIZE(ring-=
&gt;ring) - 1) - nidx + eidx;<br>
+}<br>
+<br>
+/* Check if a ring is full */<br>
+static int xhci_ring_full(volatile struct grub_xhci_ring *ring)<br>
+{<br>
+=C2=A0 /* Might need to insert one link TRB */<br>
+=C2=A0 return xhci_ring_free_space(ring) &lt;=3D 1;<br>
+}<br>
+<br>
+/* Check if a ring is almost full */<br>
+static int xhci_ring_almost_full(volatile struct grub_xhci_ring *ring)<br>
+{<br>
+=C2=A0 /* Might need to insert one link TRB */<br>
+=C2=A0 return xhci_ring_free_space(ring) &lt;=3D 2;<br>
+}<br>
+<br>
+/* Wait for a ring to empty (all TRBs processed by hardware) */<br>
+static int xhci_event_wait(struct grub_xhci *x,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 volatile struct grub_xhci_ring *ring,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 grub_uint32_t timeout)<br>
+{<br>
+=C2=A0 =C2=A0 grub_uint32_t end =3D grub_get_time_ms () + timeout;<br>
+<br>
+=C2=A0 =C2=A0 for (;;) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0xhci_check_status(x);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0xhci_process_events(x);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!xhci_ring_busy(ring)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t status =3D ring-&gt=
;evt.status;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return (status &gt;&gt; 24) &amp;=
 0xff;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_get_time_ms () &gt; end) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xhci_check_status(x);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;%s: Timeout waiting for event\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+/* Add a TRB to the given ring, either regular or inline */<br>
+static void xhci_trb_fill(volatile struct grub_xhci_ring *ring,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_uint64_t ptr, grub_uint32_t xferlen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_uint32_t flags)<br>
+{<br>
+=C2=A0 volatile struct grub_xhci_trb *dst =3D &amp;ring-&gt;ring[ring-&gt;=
nidx];<br>
+=C2=A0 dst-&gt;ptr_low =3D ptr &amp; 0xffffffff;<br>
+=C2=A0 dst-&gt;ptr_high =3D ptr &gt;&gt; 32;<br>
+=C2=A0 dst-&gt;status =3D xferlen;<br>
+=C2=A0 dst-&gt;control =3D flags | (ring-&gt;cs ? TRB_C : 0);<br>
+<br>
+=C2=A0 grub_arch_sync_dma_caches(dst, sizeof(ring-&gt;ring[0]));<br>
+}<br>
+<br>
+/*<br>
+ * Queue a TRB onto a ring.<br>
+ *<br>
+ * The caller must pass a pointer to the data in physical address-space or=
 the<br>
+ * data itself (but no more than 8 bytes) in data_or_addr. Inline data mus=
t have<br>
+ * the flag TRB_TR_IDT set.<br>
+ */<br>
+static void xhci_trb_queue(volatile struct grub_xhci_ring *ring,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 grub_uint64_t data_or_addr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 grub_uint32_t xferlen, grub_uint32_t flags)<br>
+{<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: ring %p data %llx len %d f=
lags 0x%x remain 0x%x\n&quot;, __func__,<br>
+=C2=A0 =C2=A0 =C2=A0 ring, data_or_addr, xferlen &amp; 0x1ffff, flags, xfe=
rlen &gt;&gt; 17);<br>
+<br>
+=C2=A0 if (xhci_ring_full(ring))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: ERROR: ring =
%p is full, discarding TRB\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0__func__, ring);<br>
+=C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (ring-&gt;nidx &gt;=3D ARRAY_SIZE(ring-&gt;ring) - 1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* Reset to command buffer pointer to the first eleme=
nt */<br>
+=C2=A0 =C2=A0 =C2=A0 xhci_trb_fill(ring, (grub_addr_t)ring-&gt;ring, 0, (T=
R_LINK &lt;&lt; 10) | TRB_LK_TC);<br>
+=C2=A0 =C2=A0 =C2=A0 ring-&gt;nidx =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 ring-&gt;cs ^=3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: ring %p [lin=
ked]\n&quot;, __func__, ring);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 xhci_trb_fill(ring, data_or_addr, xferlen, flags);<br>
+=C2=A0 ring-&gt;nidx++;<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: ring %p [nidx %d, len %d]\=
n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0__func__, ring, ring-&gt;nidx, xferlen);=
<br>
+}<br>
+<br>
+/*<br>
+ * Queue a TRB onto a ring and flush it if necessary.<br>
+ *<br>
+ * The caller must pass a pointer to the data in physical address-space or=
 the<br>
+ * data itself (but no more than 8 bytes) in data_or_addr. Inline data mus=
t have<br>
+ * the flag TRB_TR_IDT set.<br>
+ */<br>
+static int xhci_trb_queue_and_flush(struct grub_xhci *x,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t slotid,<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t epid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0volatile struct grub_xh=
ci_ring *ring,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t data_or_a=
ddr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t xferlen, =
grub_uint32_t flags)<br>
+{<br>
+=C2=A0 grub_uint8_t submit =3D 0;<br>
+=C2=A0 if (xhci_ring_almost_full(ring)) {<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: almost full e %d n =
%d\n&quot;, __func__, ring-&gt;eidx, ring-&gt;nidx);<br>
+=C2=A0 =C2=A0 flags |=3D TRB_TR_IOC;<br>
+=C2=A0 =C2=A0 submit =3D 1;<br>
+=C2=A0 }<br>
+=C2=A0 /*<br>
+=C2=A0 =C2=A0* Note: xhci_trb_queue might queue on or two elements, if the=
 end of the TRB<br>
+=C2=A0 =C2=A0* has been reached. The caller must account for that when fil=
ling the TRB.<br>
+=C2=A0 =C2=A0*/<br>
+=C2=A0 xhci_trb_queue(ring, data_or_addr, xferlen, flags);<br>
+=C2=A0 /*<br>
+=C2=A0 =C2=A0* Submit if less no free slot is remaining, we might need an =
additional<br>
+=C2=A0 =C2=A0* one on the next call to this function.<br>
+=C2=A0 =C2=A0*/<br>
+=C2=A0 if (submit)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 xhci_doorbell(x, slotid, epid);<br>
+=C2=A0 =C2=A0 =C2=A0 int rc =3D xhci_event_wait(x, ring, 1000);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: xhci_event_w=
ait =3D %d\n&quot;, __func__, rc);<br>
+=C2=A0 =C2=A0 =C2=A0 return rc;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+/*<br>
+ ****************************************************************<br>
+ * xHCI command functions<br>
+ ****************************************************************<br>
+ */<br>
+<br>
+/* Submit a command to the xHCI command TRB */<br>
+static int xhci_cmd_submit(struct grub_xhci *x,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 struct grub_pci_dma_chunk *inctx_dma,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 grub_uint32_t flags)<br>
+{<br>
+=C2=A0 volatile struct grub_xhci_inctx *inctx;<br>
+=C2=A0 /* Don&#39;t submit if halted, it will fail */<br>
+=C2=A0 if (xhci_is_halted(x))<br>
+=C2=A0 =C2=A0 return -1;<br>
+<br>
+=C2=A0 if (inctx_dma)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_inctx_sync_dma_caches(x, inctx_dma);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 inctx =3D grub_dma_get_virt(inctx_dma);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 struct grub_xhci_slotctx *slot =3D (void*)&amp;inctx[=
1 &lt;&lt; x-&gt;flag64];<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t port =3D ((slot-&gt;ctx[1] &gt;&gt; 16)=
 &amp; 0xff) - 1;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t portsc =3D grub_xhci_read32(&amp;x-&gt;=
pr[port].portsc);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!(portsc &amp; GRUB_XHCI_PORTSC_CCS))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &quot;%s:=
 root port %d no longer connected\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0__func__, port);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 xhci_trb_queue(x-&gt;cmds, grub_dma_get_phys(inctx_dm=
a), 0, flags);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 xhci_trb_queue(x-&gt;cmds, 0, 0, flags);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 xhci_doorbell(x, 0, 0);<br>
+=C2=A0 =C2=A0 int rc =3D xhci_event_wait(x, x-&gt;cmds, 1000);<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: xhci_event_wait =3D=
 %d\n&quot;, __func__, rc);<br>
+<br>
+=C2=A0 =C2=A0 return rc;<br>
+}<br>
+<br>
+static int xhci_cmd_enable_slot(struct grub_xhci *x)<br>
+{<br>
+=C2=A0 grub_uint32_t flags =3D 0;<br>
+=C2=A0 flags |=3D (CR_ENABLE_SLOT &lt;&lt; 10);<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s:\n&quot;, __func__);<br>
+=C2=A0 int cc =3D xhci_cmd_submit(x, NULL, flags);<br>
+=C2=A0 if (cc !=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: %p\n&quot;, __func__, &amp=
;x-&gt;cmds-&gt;evt.control);<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: %x\n&quot;, __func__, grub=
_xhci_read32(&amp;x-&gt;cmds-&gt;evt.control));<br>
+<br>
+=C2=A0 =C2=A0 return (grub_xhci_read32(&amp;x-&gt;cmds-&gt;evt.control) &g=
t;&gt; 24) &amp; 0xff;<br>
+}<br>
+<br>
+static int xhci_cmd_disable_slot(struct grub_xhci *x, grub_uint32_t slotid=
)<br>
+{<br>
+=C2=A0 grub_uint32_t flags =3D 0;<br>
+=C2=A0 flags |=3D (CR_DISABLE_SLOT &lt;&lt; 10);<br>
+=C2=A0 flags |=3D (slotid &lt;&lt; 24);<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: slotid %d\n&quot;, __func_=
_, slotid);<br>
+=C2=A0 return xhci_cmd_submit(x, NULL, flags);<br>
+}<br>
+<br>
+static int xhci_cmd_stop_endpoint(struct grub_xhci *x, grub_uint32_t sloti=
d<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 , grub_uint32_t=
 epid<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 , grub_uint32_t=
 suspend)<br>
+{<br>
+=C2=A0 grub_uint32_t flags =3D 0;<br>
+=C2=A0 flags |=3D (CR_STOP_ENDPOINT &lt;&lt; 10);<br>
+=C2=A0 flags |=3D (epid &lt;&lt; 16);<br>
+=C2=A0 flags |=3D (suspend &lt;&lt; 23) ;<br>
+=C2=A0 flags |=3D (slotid &lt;&lt; 24);<br>
+<br>
+=C2=A0 return xhci_cmd_submit(x, NULL, flags);<br>
+}<br>
+<br>
+static int xhci_cmd_reset_endpoint(struct grub_xhci *x, grub_uint32_t slot=
id<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 , grub_uint32_t=
 epid<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 , grub_uint32_t=
 preserve)<br>
+{<br>
+=C2=A0 grub_uint32_t flags =3D 0;<br>
+=C2=A0 flags |=3D (preserve &lt;&lt; 9);<br>
+=C2=A0 flags |=3D (CR_RESET_ENDPOINT &lt;&lt; 10);<br>
+=C2=A0 flags |=3D (epid &lt;&lt; 16);<br>
+=C2=A0 flags |=3D (slotid &lt;&lt; 24);<br>
+<br>
+=C2=A0 return xhci_cmd_submit(x, NULL, flags);<br>
+}<br>
+<br>
+static int xhci_cmd_set_dequeue_pointer(struct grub_xhci *x, grub_uint32_t=
 slotid<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 , grub_uint32_t=
 epid<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 , grub_addr_t t=
r_deque_pointer)<br>
+{<br>
+=C2=A0 grub_uint32_t flags =3D 0;<br>
+=C2=A0 flags |=3D (CR_SET_TR_DEQUEUE &lt;&lt; 10);<br>
+=C2=A0 flags |=3D (epid &lt;&lt; 16);<br>
+=C2=A0 flags |=3D (slotid &lt;&lt; 24);<br>
+<br>
+=C2=A0 xhci_trb_queue(x-&gt;cmds, tr_deque_pointer, 0, flags);<br>
+<br>
+=C2=A0 xhci_doorbell(x, 0, 0);<br>
+=C2=A0 int rc =3D xhci_event_wait(x, x-&gt;cmds, 1000);<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: xhci_event_wait =3D %d\n&q=
uot;, __func__, rc);<br>
+<br>
+=C2=A0 return rc;<br>
+}<br>
+<br>
+static int xhci_cmd_address_device(struct grub_xhci *x, grub_uint32_t slot=
id,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_pci_dma_chunk *in=
ctx_dma)<br>
+{<br>
+=C2=A0 grub_uint32_t flags =3D 0;<br>
+=C2=A0 flags |=3D (CR_ADDRESS_DEVICE &lt;&lt; 10);<br>
+=C2=A0 flags |=3D (slotid &lt;&lt; 24);<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: slotid %d\n&quot;, __func_=
_, slotid);<br>
+=C2=A0 return xhci_cmd_submit(x, inctx_dma, flags);<br>
+}<br>
+<br>
+static int xhci_cmd_configure_endpoint(struct grub_xhci *x, grub_uint32_t =
slotid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_pci=
_dma_chunk *inctx_dma)<br>
+{<br>
+=C2=A0 grub_uint32_t flags =3D 0;<br>
+=C2=A0 flags |=3D (CR_CONFIGURE_ENDPOINT &lt;&lt; 10);<br>
+=C2=A0 flags |=3D (slotid &lt;&lt; 24);<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: slotid %d\n&quot;, __func_=
_, slotid);<br>
+=C2=A0 return xhci_cmd_submit(x, inctx_dma, flags);<br>
+}<br>
+<br>
+static int xhci_cmd_evaluate_context(struct grub_xhci *x, grub_uint32_t sl=
otid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_pci_dma_ch=
unk *inctx_dma)<br>
+{<br>
+=C2=A0 grub_uint32_t flags =3D 0;<br>
+=C2=A0 flags |=3D (CR_EVALUATE_CONTEXT &lt;&lt; 10);<br>
+=C2=A0 flags |=3D (slotid &lt;&lt; 24);<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: slotid %d\n&quot;, __func_=
_, slotid);<br>
+=C2=A0 return xhci_cmd_submit(x, inctx_dma, flags);<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI host controller initialization<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_reset (struct grub_xhci *x)<br>
+{<br>
+=C2=A0 grub_uint32_t reg;<br>
+=C2=A0 grub_uint32_t end;<br>
+<br>
+=C2=A0 reg =3D grub_xhci_read32(&amp;x-&gt;op-&gt;usbcmd);<br>
+=C2=A0 if (reg &amp; GRUB_XHCI_CMD_RS)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 reg &amp;=3D ~GRUB_XHCI_CMD_RS;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;usbcmd, reg);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 end =3D grub_get_time_ms () + 32;<br>
+=C2=A0 =C2=A0 =C2=A0 while (grub_xhci_read32(&amp;x-&gt;op-&gt;usbcmd) &am=
p; GRUB_XHCI_STS_HCH)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_get_time_ms () &gt; end)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_TIMEOU=
T;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_millisleep(1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;grub_xhci_reset: resetting HC\=
n&quot;);<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;usbcmd, GRUB_XHCI_CMD_HCRST);<b=
r>
+<br>
+=C2=A0 /* Wait for device to complete reset and be enabled */<br>
+=C2=A0 end =3D grub_get_time_ms () + 100;<br>
+=C2=A0 while (grub_xhci_read32(&amp;x-&gt;op-&gt;usbcmd) &amp; GRUB_XHCI_C=
MD_HCRST)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_get_time_ms () &gt; end)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_TIMEOUT;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_millisleep(1);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Wait for device to complete reset and be enabled */<br>
+=C2=A0 end =3D grub_get_time_ms () + 100;<br>
+=C2=A0 while (grub_xhci_read32(&amp;x-&gt;op-&gt;usbsts) &amp; GRUB_XHCI_S=
TS_CNR)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_get_time_ms () &gt; end)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_TIMEOUT;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_millisleep(1);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;config, x-&gt;slots);<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;dcbaap_low, grub_dma_get_phys(x=
-&gt;devs_dma));<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;dcbaap_high, 0);<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;crcr_low, grub_dma_get_phys(x-&=
gt;cmds_dma)| 1);<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;crcr_high, 0);<br>
+=C2=A0 x-&gt;cmds-&gt;cs =3D 1;<br>
+<br>
+=C2=A0 grub_arch_sync_dma_caches(x-&gt;cmds, sizeof(*x-&gt;cmds));<br>
+<br>
+=C2=A0 x-&gt;eseg-&gt;ptr_low =3D grub_dma_get_phys(x-&gt;evts_dma);<br>
+=C2=A0 x-&gt;eseg-&gt;ptr_high =3D 0;<br>
+=C2=A0 x-&gt;eseg-&gt;size =3D GRUB_XHCI_RING_ITEMS;<br>
+<br>
+=C2=A0 grub_arch_sync_dma_caches(x-&gt;eseg, sizeof(*x-&gt;eseg));<br>
+<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;ir-&gt;erstsz, 1);<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;ir-&gt;erdp_low, grub_dma_get_phys(x-&=
gt;evts_dma));<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;ir-&gt;erdp_high, 0);<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;ir-&gt;erstba_low, grub_dma_get_phys(x=
-&gt;eseg_dma));<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;ir-&gt;erstba_high, 0);<br>
+=C2=A0 x-&gt;evts-&gt;cs =3D 1;<br>
+<br>
+=C2=A0 grub_arch_sync_dma_caches(x-&gt;evts, sizeof(*x-&gt;eseg));<br>
+<br>
+=C2=A0 xhci_check_status(x);<br>
+<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP COMMAND: %08x\n&quot;=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;usbcmd));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP STATUS: %08x\n&quot;,=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;usbsts));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP PAGESIZE: %08x\n&quot=
;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;pagesize));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP DNCTRL: %08x\n&quot;,=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;dnctl));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP CRCR_LOW: %08x\n&quot=
;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;crcr_low));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP CRCR_HIGH: %08x\n&quo=
t;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;crcr_high));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP DCBAAP_LOW: %08x\n&qu=
ot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;dcbaap_low));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP DCBAAP_HIGH: %08x\n&q=
uot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;dcbaap_high));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI OP CONFIG: %08x\n&quot;,=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;op-&gt;config));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI IR ERSTSZ: %08x\n&quot;,=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;ir-&gt;erstsz));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI IR ERDP: %08x\n&quot;,<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;ir-&gt;erdp_low));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI IR ERSTBA: %08x\n&quot;,=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;ir-&gt;erstba_low));<br>
+<br>
+=C2=A0 xhci_check_status(x);<br>
+<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_request_legacy_handoff(volatile struct grub_xhci_xcap *xcap)<br>
+{<br>
+=C2=A0 grub_uint32_t end;<br>
+<br>
+=C2=A0 end =3D grub_get_time_ms () + 10;<br>
+=C2=A0 for (;;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t cap =3D grub_xhci_read32(&amp;xcap-&gt;=
cap);<br>
+=C2=A0 =C2=A0 =C2=A0 if (cap &amp; (1 &lt;&lt; 16))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_write32(&amp;xcap-&gt;cap, cap | (1 &=
lt;&lt; 24));<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_get_time_ms () &gt; end)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;,&quot;ERR=
OR: %s TIMEOUT\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_TIMEOUT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 grub_millisleep(1);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+/* PCI iteration function... */<br>
+void<br>
+grub_xhci_init_device (volatile void *regs)<br>
+{<br>
+=C2=A0 struct grub_xhci *x;<br>
+=C2=A0 grub_uint32_t hcs1, hcc, reg;<br>
+<br>
+=C2=A0 /* Allocate memory for the controller and fill basic values. */<br>
+=C2=A0 x =3D grub_zalloc (sizeof (*x));<br>
+=C2=A0 if (!x)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;Failed to alloca=
te memory\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 return;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 x-&gt;caps =3D (volatile struct grub_xhci_caps *) regs;<br>
+=C2=A0 x-&gt;op =3D (volatile struct grub_xhci_op *) (((grub_uint8_t *)reg=
s) +<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_read8(&amp;x-&gt;caps-&gt;caplength));<br>
+=C2=A0 x-&gt;pr =3D (volatile struct grub_xhci_pr *) (((grub_uint8_t *)x-&=
gt;op) +<br>
+=C2=A0 =C2=A0 =C2=A0 GRUB_XHCI_PR_OFFSET);<br>
+=C2=A0 x-&gt;db =3D (volatile struct grub_xhci_db *) (((grub_uint8_t *)reg=
s) +<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_read32(&amp;x-&gt;caps-&gt;dboff));<br>
+=C2=A0 x-&gt;ir =3D (volatile struct grub_xhci_ir *) (((grub_uint8_t *)reg=
s) +<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_re=
ad32(&amp;x-&gt;caps-&gt;rtsoff) + GRUB_XHCI_IR_OFFSET);<br>
+<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: CAPLENGTH: 0x%02x\=
n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read8 (&a=
mp;x-&gt;caps-&gt;caplength));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: HCIVERSION: 0x%04x=
\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read16 (&=
amp;x-&gt;caps-&gt;hciversion));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: HCSPARAMS1: 0x%08x=
\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;caps-&gt;hcsparams1));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: HCSPARAMS2: 0x%08x=
\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;caps-&gt;hcsparams2));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: HCSPARAMS3: 0x%08x=
\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;caps-&gt;hcsparams3));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: HCCPARAMS: 0x%08x\=
n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;caps-&gt;hcsparams3));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: DBOFF: 0x%08x\n&qu=
ot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;caps-&gt;dboff));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: RTOFF: 0x%08x\n&qu=
ot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32 (&=
amp;x-&gt;caps-&gt;rtsoff));<br>
+<br>
+=C2=A0 hcs1 =3D grub_xhci_read32(&amp;x-&gt;caps-&gt;hcsparams1);<br>
+=C2=A0 hcc =3D grub_xhci_read32(&amp;x-&gt;caps-&gt;hccparams);<br>
+=C2=A0 x-&gt;ports =3D (grub_uint32_t) ((hcs1 &gt;&gt; 24) &amp; 0xff);<br=
>
+=C2=A0 x-&gt;slots =3D (grub_uint32_t) (hcs1=C2=A0 =C2=A0 =C2=A0 &amp; 0xf=
f);<br>
+=C2=A0 x-&gt;xcap=C2=A0 =3D (grub_uint32_t) ((hcc &gt;&gt; 16) &amp; 0xfff=
f) * sizeof(grub_uint32_t);<br>
+=C2=A0 x-&gt;flag64 =3D (grub_uint8_t) ((hcc &amp; 0x04) ? 1 : 0);<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;XHCI init: %d ports, %d slots,=
 %d byte contexts\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 , x-&gt;ports, x-&gt;slot=
s, x-&gt;flag64 ? 64 : 32);<br>
+<br>
+=C2=A0 if (x-&gt;xcap)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t off;<br>
+=C2=A0 =C2=A0 =C2=A0 volatile grub_uint8_t *addr =3D (grub_uint8_t *) x-&g=
t;caps + x-&gt;xcap;<br>
+=C2=A0 =C2=A0 =C2=A0 do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0volatile struct grub_xhci_xcap *xcap =3D=
 (void *)addr;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t ports, name, cap =3D grub_=
xhci_read32(&amp;xcap-&gt;cap);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0switch (cap &amp; 0xff) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case XHCI_CAP_LEGACY_SUPPORT:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_xhci_request_legacy_hand=
off(xcap) !=3D GRUB_USB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;=
xhci&quot;, &quot;XHCI init: Failed to get xHCI ownership\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case XHCI_CAP_SUPPORTED_PROTOCOL:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0name=C2=A0 =3D grub_xhci_read32(&=
amp;xcap-&gt;data[0]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ports =3D grub_xhci_read32(&amp;x=
cap-&gt;data[1]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_uint8_t major =3D (cap=
 &gt;&gt; 24) &amp; 0xff;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_uint8_t minor =3D (cap=
 &gt;&gt; 16) &amp; 0xff;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_uint8_t count =3D (por=
ts &gt;&gt; 8) &amp; 0xff;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_uint8_t start =3D (por=
ts &gt;&gt; 0) &amp; 0xff;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;XHCI init protocol %c%c%c%c %x.%02x&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;, %d ports (offset %d), def %x\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0, (name &gt;&gt;=C2=A0 0) &amp; 0xff<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0, (name &gt;&gt;=C2=A0 8) &amp; 0xff<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0, (name &gt;&gt; 16) &amp; 0xff<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0, (name &gt;&gt; 24) &amp; 0xff<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0, major, minor<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0, count, start<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0, ports &gt;&gt; 16);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (name =3D=3D 0x20425355 /* &qu=
ot;USB &quot; */)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (major =3D=3D 2)=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt=
;usb2.count =3D count;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (major =3D=
=3D 3)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt=
;usb3.start =3D start;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt=
;usb3.count =3D count;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;XHCI=C2=A0 =C2=A0 extcap 0x%x @ %p\n&quot;, cap &amp; 0xff, addr);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0off =3D (cap &gt;&gt; 8) &amp; 0xff;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0addr +=3D off &lt;&lt; 2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 while (off &gt; 0);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 x-&gt;pagesize =3D xhci_get_pagesize(x);<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;XHCI init: Minimum supported p=
age size 0x%x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 x-&gt;pagesize);<br>
+<br>
+=C2=A0 /* Chapter 6.1 Device Context Base Address Array */<br>
+=C2=A0 x-&gt;devs_dma =3D xhci_memalign_dma32(ALIGN_DCBAA,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof(*x-&gt;devs) * (=
x-&gt;slots + 1),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt;pagesize);<br>
+=C2=A0 if (!x-&gt;devs_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 x-&gt;devs =3D grub_dma_get_virt(x-&gt;devs_dma);<br>
+=C2=A0 grub_memset((void *)x-&gt;devs, 0, sizeof(*x-&gt;devs) * (x-&gt;slo=
ts + 1));<br>
+=C2=A0 grub_arch_sync_dma_caches(x-&gt;devs, sizeof(*x-&gt;devs) * (x-&gt;=
slots + 1));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: device memory %p (=
%x)\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_get_virt(x=
-&gt;devs_dma),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_get_phys(x=
-&gt;devs_dma));<br>
+<br>
+=C2=A0 /* Chapter 6.5 Event Ring Segment Table */<br>
+=C2=A0 x-&gt;eseg_dma =3D xhci_memalign_dma32(ALIGN_EVT_RING_TABLE, sizeof=
(*x-&gt;eseg), 0);<br>
+=C2=A0 if (!x-&gt;eseg_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 x-&gt;eseg =3D grub_dma_get_virt(x-&gt;eseg_dma);<br>
+=C2=A0 grub_memset((void *)x-&gt;eseg, 0, sizeof(*x-&gt;eseg));<br>
+=C2=A0 grub_arch_sync_dma_caches(x-&gt;eseg, sizeof(*x-&gt;eseg));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: event ring table m=
emory %p (%x)\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_get_virt(x=
-&gt;eseg_dma),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_get_phys(x=
-&gt;eseg_dma));<br>
+<br>
+=C2=A0 x-&gt;cmds_dma =3D xhci_memalign_dma32(ALIGN_CMD_RING_SEG, sizeof(*=
x-&gt;cmds),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0BOUNDARY_RING);<br>
+=C2=A0 if (!x-&gt;cmds_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 x-&gt;cmds =3D grub_dma_get_virt(x-&gt;cmds_dma);<br>
+=C2=A0 grub_memset((void *)x-&gt;cmds, 0, sizeof(*x-&gt;cmds));<br>
+=C2=A0 grub_arch_sync_dma_caches(x-&gt;cmds, sizeof(*x-&gt;cmds));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: command ring memor=
y %p (%x)\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_get_virt(x=
-&gt;cmds_dma),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_get_phys(x=
-&gt;cmds_dma));<br>
+<br>
+=C2=A0 x-&gt;evts_dma =3D xhci_memalign_dma32(ALIGN_EVT_RING_SEG, sizeof(*=
x-&gt;evts),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0BOUNDARY_RING);<br>
+=C2=A0 if (!x-&gt;evts_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 x-&gt;evts =3D grub_dma_get_virt(x-&gt;evts_dma);<br>
+=C2=A0 grub_memset((void *)x-&gt;evts, 0, sizeof(*x-&gt;evts));<br>
+=C2=A0 grub_arch_sync_dma_caches(x-&gt;evts, sizeof(*x-&gt;evts));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: event ring memory =
%p (%x)\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_get_virt(x=
-&gt;evts_dma),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_get_phys(x=
-&gt;evts_dma));<br>
+<br>
+=C2=A0 /* Chapter 4.20 Scratchpad Buffers */<br>
+=C2=A0 reg =3D grub_xhci_read32(&amp;x-&gt;caps-&gt;hcsparams2);<br>
+=C2=A0 x-&gt;spb =3D (reg &gt;&gt; 21 &amp; 0x1f) &lt;&lt; 5 | reg &gt;&gt=
; 27;<br>
+=C2=A0 if (x-&gt;spb)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 volatile grub_uint64_t *spba;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: setup %d scr=
atch pad buffers\n&quot;, __func__, x-&gt;spb);<br>
+=C2=A0 =C2=A0 =C2=A0 x-&gt;spba_dma =3D xhci_memalign_dma32(ALIGN_SPBA, si=
zeof(*spba) * x-&gt;spb,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt;pag=
esize);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!x-&gt;spba_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 x-&gt;spad_dma =3D xhci_memalign_dma32(x-&gt;pagesize=
, x-&gt;pagesize * x-&gt;spb,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt;pag=
esize);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!x-&gt;spad_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(x-&gt;spba_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 spba =3D grub_dma_get_virt(x-&gt;spba_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 for (grub_uint32_t i =3D 0; i &lt; x-&gt;spb; i++)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0spba[i] =3D (grub_addr_t)grub_dma_get_phys(x-&g=
t;spad_dma) + (i * x-&gt;pagesize);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_arch_sync_dma_caches(x-&gt;spba_dma, sizeof(*spb=
a) * x-&gt;spb);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 x-&gt;devs[0].ptr_low =3D grub_dma_get_phys(x-&gt;spb=
a_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 x-&gt;devs[0].ptr_high =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_arch_sync_dma_caches(x-&gt;devs_dma, sizeof(x-&g=
t;devs[0]));<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI init: Allo=
cated %d scratch buffers of size 0x%x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt=
;spb, x-&gt;pagesize);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_xhci_reset(x);<br>
+<br>
+=C2=A0 /* Set the running bit */<br>
+=C2=A0 reg =3D grub_xhci_read32 (&amp;x-&gt;op-&gt;usbcmd);<br>
+=C2=A0 reg |=3D GRUB_XHCI_CMD_RS;<br>
+=C2=A0 grub_xhci_write32 (&amp;x-&gt;op-&gt;usbcmd, reg);<br>
+<br>
+=C2=A0 /* Link to xhci now that initialisation is successful.=C2=A0 */<br>
+=C2=A0 x-&gt;next =3D xhci;<br>
+=C2=A0 xhci =3D x;<br>
+<br>
+=C2=A0 return;<br>
+<br>
+fail:<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;XHCI grub_xhci_pci_iter: FAIL=
ED!\n&quot;);<br>
+=C2=A0 if (x)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (x-&gt;devs_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free (x-&gt;devs_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 if (x-&gt;eseg_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free (x-&gt;eseg_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 if (x-&gt;cmds_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free (x-&gt;cmds_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 if (x-&gt;evts_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free (x-&gt;evts_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 if (x-&gt;spad_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free (x-&gt;spad_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 if (x-&gt;spba_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free (x-&gt;spba_dma);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 grub_free (x);<br>
+<br>
+=C2=A0 return;<br>
+}<br>
+<br>
+static int<br>
+grub_xhci_iterate (grub_usb_controller_iterate_hook_t hook, void *hook_dat=
a)<br>
+{<br>
+=C2=A0 struct grub_xhci *x;<br>
+=C2=A0 struct grub_usb_controller dev;<br>
+<br>
+=C2=A0 for (x =3D xhci; x; x =3D x-&gt;next)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 dev.data =3D x;<br>
+=C2=A0 =C2=A0 =C2=A0 if (hook (&amp;dev, hook_data))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI maintainance functions<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_update_hub_portcount (struct grub_xhci *x,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_usb_transfer_t transfer,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t slotid)<br>
+{<br>
+=C2=A0 struct grub_pci_dma_chunk *in_dma;<br>
+=C2=A0 volatile struct grub_xhci_slotctx *hdslot;<br>
+<br>
+=C2=A0 if (!transfer || !transfer-&gt;dev || !transfer-&gt;dev-&gt;nports)=
<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_NONE;<br>
+<br>
+=C2=A0 hdslot =3D grub_dma_phys2virt(x-&gt;devs[slotid].ptr_low, x-&gt;dev=
s_dma);<br>
+=C2=A0 if ((hdslot-&gt;ctx[3] &gt;&gt; 27) =3D=3D 3)<br>
+=C2=A0 =C2=A0 /* Already configured */<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: updating hub config to %d =
ports\n&quot;, __func__,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 transfer-&gt;dev-&gt;npor=
ts);<br>
+<br>
+=C2=A0 xhci_check_status(x);<br>
+<br>
+=C2=A0 /* Allocate input context. */<br>
+=C2=A0 in_dma =3D grub_xhci_alloc_inctx(x, 1, transfer-&gt;dev);<br>
+=C2=A0 if (!in_dma)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+=C2=A0 volatile struct grub_xhci_inctx *in =3D grub_dma_get_virt(in_dma);<=
br>
+<br>
+=C2=A0 /* Only Slot Context is affected */<br>
+=C2=A0 in-&gt;add =3D 0x1;<br>
+<br>
+=C2=A0 /* Hub fields are already set in grub_xhci_alloc_inctx() */<br>
+=C2=A0 int cc =3D xhci_cmd_configure_endpoint(x, slotid, in_dma);<br>
+=C2=A0 grub_dma_free(in_dma);<br>
+<br>
+=C2=A0 if (cc !=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: reconf ctl e=
ndpoint: failed (cc %d)\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 __func__, c=
c);<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_BADDEVICE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_update_max_paket_size (struct grub_xhci *x,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_usb_transfer_t transfer,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint32_t slotid)<br>
+{<br>
+=C2=A0 struct grub_pci_dma_chunk *in_dma;<br>
+=C2=A0 grub_uint32_t epid =3D 1;<br>
+<br>
+=C2=A0 if (!transfer || !transfer-&gt;dev || !transfer-&gt;dev-&gt;descdev=
.maxsize0)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_NONE;<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: updating max packet size t=
o 0x%x\n&quot;, __func__,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 transfer-&gt;dev-&gt;desc=
dev.maxsize0);<br>
+<br>
+=C2=A0 xhci_check_status(x);<br>
+<br>
+=C2=A0 /* Allocate input context and initialize endpoint info. */<br>
+=C2=A0 in_dma =3D grub_xhci_alloc_inctx(x, epid, transfer-&gt;dev);<br>
+=C2=A0 if (!in_dma)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+=C2=A0 volatile struct grub_xhci_inctx *in =3D grub_dma_get_virt(in_dma);<=
br>
+=C2=A0 in-&gt;add =3D (1 &lt;&lt; epid);<br>
+<br>
+=C2=A0 struct grub_xhci_epctx *ep =3D (void*)&amp;in[(epid+1) &lt;&lt; x-&=
gt;flag64];<br>
+=C2=A0 ep-&gt;ctx[1]=C2=A0 =C2=A0|=3D (transfer-&gt;max &lt;&lt; 16);<br>
+<br>
+=C2=A0 int cc =3D xhci_cmd_evaluate_context(x, slotid, in_dma);<br>
+=C2=A0 grub_dma_free(in_dma);<br>
+<br>
+=C2=A0 if (cc !=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: reconf ctl e=
ndpoint: failed (cc %d)\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 __func__, c=
c);<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_BADDEVICE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI endpoint enablement functions<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static inline grub_uint32_t<br>
+grub_xhci_calc_interval(grub_usb_speed_t speed,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_uint16_t bInterval)<br>
+{<br>
+=C2=A0 grub_uint32_t calcInterval;<br>
+=C2=A0 grub_uint16_t temp;<br>
+<br>
+=C2=A0 /* Interval is calculated depending on device speed (6.2.3.6) */<br=
>
+=C2=A0 calcInterval =3D 0;<br>
+=C2=A0 switch (speed)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 case GRUB_USB_SPEED_LOW:<br>
+=C2=A0 =C2=A0 =C2=A0 case GRUB_USB_SPEED_FULL:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Map 1-255 to 3-10 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 temp =3D grub_min(grub_max(bInterval, 1), 255)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 for (calcInterval =3D 0; temp !=3D 1; calcInte=
rval++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 temp =3D temp &gt;&gt; 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 calcInterval +=3D 3;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 case GRUB_USB_SPEED_HIGH:<br>
+=C2=A0 =C2=A0 =C2=A0 case GRUB_USB_SPEED_SUPER:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Map 1-16 to 0-15 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 calcInterval =3D grub_min(grub_max(bInterval, =
1), 16) - 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 default:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: No de=
vice speed provided!\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return calcInterval;<br>
+}<br>
+<br>
+static inline struct grub_usb_desc_endp*<br>
+grub_xhci_get_endp(struct grub_usb_device *dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
uint8_t endp_addr)<br>
+{<br>
+=C2=A0 for (int currif =3D 0; currif &lt; dev-&gt;config[0].descconf-&gt;n=
umif; ++currif)<br>
+=C2=A0 =C2=A0 for (int currep =3D 0; currep &lt; dev-&gt;config[0].interf[=
currif].descif-&gt;endpointcnt; ++currep)<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;config[0].interf[currif].descendp[currep]=
-&gt;endp_addr =3D=3D endp_addr)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return dev-&gt;config[0].interf[currif].descen=
dp[currep];<br>
+<br>
+=C2=A0 return NULL;<br>
+}<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_prepare_endpoint (struct grub_xhci *x,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0struct grub_usb_device *dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t endpoint,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_transfer_type_t dir,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t maxpaket,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0struct grub_xhci_priv *priv)<br>
+{<br>
+=C2=A0 grub_uint32_t epid;<br>
+=C2=A0 struct grub_pci_dma_chunk *reqs_dma;<br>
+=C2=A0 struct grub_pci_dma_chunk *in_dma;<br>
+=C2=A0 volatile struct grub_xhci_ring *reqs;<br>
+=C2=A0 volatile struct grub_xhci_slotctx *slotctx;<br>
+=C2=A0 struct grub_usb_desc_endp *endp;<br>
+<br>
+=C2=A0 if (!x || !priv)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+=C2=A0 xhci_check_status(x);<br>
+<br>
+=C2=A0 if (endpoint =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 epid =3D 1;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 epid =3D (endpoint &amp; 0x0f) * 2;<br>
+=C2=A0 =C2=A0 =C2=A0 epid +=3D (dir =3D=3D GRUB_USB_TRANSFER_TYPE_IN) ? 1 =
: 0;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: epid %d\n&quot;, __func__,=
 epid);<br>
+<br>
+=C2=A0 /* Test if already prepared */<br>
+=C2=A0 if (priv-&gt;slotid &gt; 0 &amp;&amp; priv-&gt;enpoint_trbs[epid] !=
=3D NULL)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_NONE;<br>
+<br>
+=C2=A0 /* Allocate DMA buffer as endpoint cmd TRB */<br>
+=C2=A0 reqs_dma =3D xhci_memalign_dma32(ALIGN_TRB, sizeof(*reqs),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BOUNDARY_RING);<br>
+=C2=A0 if (!reqs_dma)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+=C2=A0 reqs =3D grub_dma_get_virt(reqs_dma);<br>
+=C2=A0 grub_memset((void *)reqs, 0, sizeof(*reqs));<br>
+=C2=A0 reqs-&gt;cs =3D 1;<br>
+<br>
+=C2=A0 grub_arch_sync_dma_caches(reqs, sizeof(*reqs));<br>
+<br>
+=C2=A0 /* Allocate input context and initialize endpoint info. */<br>
+=C2=A0 in_dma =3D grub_xhci_alloc_inctx(x, epid, dev);<br>
+=C2=A0 if (!in_dma)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dma_free(reqs_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 volatile struct grub_xhci_inctx *in =3D grub_dma_get_virt(in_dma);<=
br>
+=C2=A0 in-&gt;add =3D 0x01 | (1 &lt;&lt; epid);<br>
+<br>
+=C2=A0 struct grub_xhci_epctx *ep =3D (void *) &amp;in[(epid + 1) &lt;&lt;=
 x-&gt;flag64];<br>
+=C2=A0 if (endpoint =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* Control EP 0 does not have a descriptor */<br>
+=C2=A0 =C2=A0 =C2=A0 ep-&gt;ctx[1] |=3D GRUB_USB_EP_CONTROL &lt;&lt; 3;<br=
>
+=C2=A0 =C2=A0 =C2=A0 ep-&gt;ctx[1] |=3D 1 &lt;&lt; 5;=C2=A0 //Input<br>
+=C2=A0 =C2=A0 =C2=A0 if (priv-&gt;max_packet =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 priv-&gt;max_packet =3D maxpaket;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 endp =3D grub_xhci_get_endp(dev, endpoint);<br>
+=C2=A0 =C2=A0 =C2=A0 if (endp =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;%=
s: Failed to get EP=3D0x%x descriptor!\n&quot;, __func__, endpoint);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dma_free (reqs_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dma_free (in_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 ep-&gt;ctx[1] |=3D (grub_usb_get_ep_type (endp) &lt;&=
lt; 3);<br>
+=C2=A0 =C2=A0 =C2=A0 /* Set bit 5 when EP =3D input */<br>
+=C2=A0 =C2=A0 =C2=A0 if (endp-&gt;endp_addr &amp; 0x80)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ep-&gt;ctx[1] |=3D 1 &lt;&lt; 5;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_usb_get_ep_type (endp) =3D=3D GRUB_USB_EP_IN=
TERRUPT)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ep-&gt;ctx[0] |=3D (grub_xhci_calc_interval (d=
ev-&gt;speed, endp-&gt;interval) &amp; 0xff) &lt;&lt; 16;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 ep-&gt;ctx[1]=C2=A0 =C2=A0|=3D maxpaket &lt;&lt; 16;<br>
+=C2=A0 ep-&gt;deq_low=C2=A0 =3D grub_dma_get_phys(reqs_dma);<br>
+=C2=A0 ep-&gt;deq_low=C2=A0 |=3D 1;=C2=A0 =C2=A0 /* dcs */<br>
+=C2=A0 ep-&gt;length=C2=A0 =C2=A0=3D maxpaket;<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: ring %p, epid %d, max %d\n=
&quot;, __func__,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 reqs, epid, maxpaket);<br=
>
+=C2=A0 if (epid =3D=3D 1 || priv-&gt;slotid =3D=3D 0) {<br>
+=C2=A0 =C2=A0 /* Enable slot. */<br>
+=C2=A0 =C2=A0 int slotid =3D xhci_cmd_enable_slot(x);<br>
+=C2=A0 =C2=A0 if (slotid &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &quot;%s: enable=
 slot: failed\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(reqs_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(in_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_BADDEVICE;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: get slot %d assigne=
d\n&quot;, __func__, slotid);<br>
+<br>
+=C2=A0 =C2=A0 grub_uint32_t size =3D (sizeof(struct grub_xhci_slotctx) * 3=
2) &lt;&lt; x-&gt;flag64;<br>
+<br>
+=C2=A0 =C2=A0 /* Allocate memory for the device specific slot context */<b=
r>
+=C2=A0 =C2=A0 priv-&gt;slotctx_dma =3D xhci_memalign_dma32(ALIGN_SLOTCTX, =
size,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0x-&gt;pagesize);<br>
+=C2=A0 =C2=A0 if (!priv-&gt;slotctx_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &quot;%s: grub_m=
emalign_dma32 failed\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(reqs_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(in_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_INTERNAL;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 slotctx =3D grub_dma_get_virt(priv-&gt;slotctx_dma);<br>
+<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: enable slot: got sl=
otid %d\n&quot;, __func__, slotid);<br>
+=C2=A0 =C2=A0 grub_memset((void *)slotctx, 0, size);<br>
+=C2=A0 =C2=A0 grub_arch_sync_dma_caches(slotctx, size);<br>
+<br>
+=C2=A0 =C2=A0 x-&gt;devs[slotid].ptr_low =3D grub_dma_get_phys(priv-&gt;sl=
otctx_dma);<br>
+=C2=A0 =C2=A0 x-&gt;devs[slotid].ptr_high =3D 0;<br>
+=C2=A0 =C2=A0 grub_arch_sync_dma_caches(&amp;x-&gt;devs[slotid], sizeof(x-=
&gt;devs[0]));<br>
+<br>
+=C2=A0 =C2=A0 /* Send set_address command. */<br>
+=C2=A0 =C2=A0 int cc =3D xhci_cmd_address_device(x, slotid, in_dma);<br>
+=C2=A0 =C2=A0 if (cc !=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;,&quot;%s: address=
 device: failed (cc %d)\n&quot;, __func__, cc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cc =3D xhci_cmd_disable_slot(x, slotid);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (cc !=3D CC_SUCCESS) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;%s: disable failed (cc %d)\n&quot;, __func__, cc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt;devs[slotid].ptr_low =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt;devs[slotid].ptr_high =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_arch_sync_dma_caches(&amp;x-&gt;dev=
s[slotid], sizeof(x-&gt;devs[0]));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(priv-&gt;slotctx_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(reqs_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(in_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_BADDEVICE;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 priv-&gt;enpoint_trbs[epid] =3D reqs;<br>
+=C2=A0 =C2=A0 priv-&gt;enpoint_trbs_dma[epid] =3D reqs_dma;<br>
+=C2=A0 =C2=A0 priv-&gt;slotid =3D slotid;<br>
+=C2=A0 }<br>
+=C2=A0 if (epid !=3D 1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Send configure command. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int cc =3D xhci_cmd_configure_endpoint(x, priv-=
&gt;slotid, in_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (cc !=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;%s: configure endpoint: failed (cc %d)\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 __func__, cc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(reqs_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(in_dma);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_BADDEVICE;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 priv-&gt;enpoint_trbs[epid] =3D reqs;<br>
+=C2=A0 =C2=A0 =C2=A0 priv-&gt;enpoint_trbs_dma[epid] =3D reqs_dma;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: done\n&quot;, __func__);<b=
r>
+=C2=A0 grub_dma_free(in_dma);<br>
+<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI transfer helper functions<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_usb_to_grub_err (unsigned char status)<br>
+{<br>
+=C2=A0 if (status !=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: xfer failed (cc %d)=
\n&quot;, __func__, status);<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: xfer done=C2=A0 =C2=
=A0(cc %d)\n&quot;, __func__, status);<br>
+<br>
+=C2=A0 if (status =3D=3D CC_BABBLE_DETECTED)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_BABBLE;<br>
+=C2=A0 else if (status =3D=3D CC_DATA_BUFFER_ERROR)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_DATA;<br>
+=C2=A0 else if (status =3D=3D CC_STALL_ERROR)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_STALL;<br>
+=C2=A0 else if (status !=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_NAK;<br>
+<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+static int<br>
+grub_xhci_transfer_is_zlp(grub_usb_transfer_t transfer, int idx)<br>
+{<br>
+=C2=A0 if (idx &gt;=3D transfer-&gt;transcnt)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 grub_usb_transaction_t tr =3D &amp;transfer-&gt;transactions[idx];<=
br>
+<br>
+=C2=A0 return (tr-&gt;size =3D=3D 0) &amp;&amp;<br>
+=C2=A0 =C2=A0 ((tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TYPE_OUT) ||<br>
+=C2=A0 =C2=A0 (tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TYPE_IN));<br>
+}<br>
+<br>
+static int<br>
+grub_xhci_transfer_is_last(grub_usb_transfer_t transfer, int idx)<br>
+{<br>
+=C2=A0 =C2=A0 return (idx + 1) =3D=3D transfer-&gt;transcnt;<br>
+}<br>
+<br>
+static int<br>
+grub_xhci_transfer_is_data(grub_usb_transfer_t transfer, int idx)<br>
+{<br>
+=C2=A0 grub_usb_transaction_t tr;<br>
+<br>
+=C2=A0 if (idx &gt;=3D transfer-&gt;transcnt)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 tr =3D &amp;transfer-&gt;transactions[idx];<br>
+=C2=A0 if (tr-&gt;size =3D=3D 0 ||<br>
+=C2=A0 =C2=A0 =C2=A0 (tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TYPE_SETUP))<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 /* If there&#39;s are no DATA packets before it&#39;s a DATA packet=
 */<br>
+=C2=A0 for (int i =3D idx - 1; i &gt;=3D 0; i--)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 tr =3D &amp;transfer-&gt;transactions[i];<br>
+=C2=A0 =C2=A0 =C2=A0 if (tr-&gt;size &gt; 0 &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0((tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TY=
PE_OUT) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TYP=
E_IN)))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return 1;<br>
+}<br>
+<br>
+static int<br>
+grub_xhci_transfer_is_in(grub_usb_transfer_t transfer, int idx)<br>
+{<br>
+=C2=A0 grub_usb_transaction_t tr;<br>
+<br>
+=C2=A0 if (idx &gt;=3D transfer-&gt;transcnt)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 tr =3D &amp;transfer-&gt;transactions[idx];<br>
+<br>
+=C2=A0 return tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TYPE_IN;<br>
+}<br>
+<br>
+static int<br>
+grub_xhci_transfer_is_normal(grub_usb_transfer_t transfer, int idx)<br>
+{<br>
+=C2=A0 grub_usb_transaction_t tr;<br>
+<br>
+=C2=A0 if (idx &gt;=3D transfer-&gt;transcnt)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 tr =3D &amp;transfer-&gt;transactions[idx];<br>
+=C2=A0 if (tr-&gt;size =3D=3D 0 ||<br>
+=C2=A0 =C2=A0 =C2=A0 (tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TYPE_SETUP))<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 /* If there&#39;s at least one DATA packet before it&#39;s a normal=
 */<br>
+=C2=A0 for (int i =3D idx - 1; i &gt;=3D 0; i--)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 tr =3D &amp;transfer-&gt;transactions[i];<br>
+=C2=A0 =C2=A0 =C2=A0 if (tr-&gt;size &gt; 0 &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0((tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TY=
PE_OUT) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(tr-&gt;pid =3D=3D GRUB_USB_TRANSFER_TYP=
E_IN)))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static int<br>
+grub_xhci_transfer_next_is_normal(grub_usb_transfer_t transfer, int idx)<b=
r>
+{<br>
+=C2=A0 return grub_xhci_transfer_is_normal(transfer, idx + 1);<br>
+}<br>
+<br>
+static int<br>
+grub_xhci_transfer_next_is_in(grub_usb_transfer_t transfer, int idx)<br>
+{<br>
+=C2=A0 return grub_xhci_transfer_is_in(transfer, idx + 1);<br>
+}<br>
+<br>
+static grub_uint8_t grub_xhci_epid_from_transfer(grub_usb_transfer_t trans=
fer)<br>
+{<br>
+=C2=A0 grub_uint8_t epid;<br>
+<br>
+=C2=A0 if (transfer-&gt;endpoint =3D=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 epid =3D 1;<br>
+=C2=A0 } else {<br>
+=C2=A0 =C2=A0 epid =3D (transfer-&gt;endpoint &amp; 0x0f) * 2;<br>
+=C2=A0 =C2=A0 epid +=3D (transfer-&gt;dir =3D=3D GRUB_USB_TRANSFER_TYPE_IN=
) ? 1 : 0;<br>
+=C2=A0 }<br>
+=C2=A0 return epid;<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI transfer functions<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_setup_transfer (grub_usb_controller_t dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_usb_transfer_t transfer)<br>
+{<br>
+=C2=A0 struct grub_xhci_transfer_controller_data *cdata;<br>
+=C2=A0 struct grub_xhci *x =3D (struct grub_xhci *) dev-&gt;data;<br>
+=C2=A0 grub_uint8_t epid;<br>
+=C2=A0 grub_usb_err_t err;<br>
+=C2=A0 volatile struct grub_xhci_ring *reqs;<br>
+=C2=A0 int rc;<br>
+=C2=A0 struct grub_xhci_priv *priv;<br>
+<br>
+=C2=A0 =C2=A0xhci_check_status(x);<br>
+<br>
+=C2=A0 if (!dev || !transfer || !transfer-&gt;dev || !transfer-&gt;dev-&gt=
;xhci_priv)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+=C2=A0 priv =3D transfer-&gt;dev-&gt;xhci_priv;<br>
+=C2=A0 err =3D grub_xhci_prepare_endpoint(x, transfer-&gt;dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 transfer-&gt;endpoint,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 transfer-&gt;dir,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 transfer-&gt;max,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 priv);<br>
+<br>
+=C2=A0 if (err !=3D GRUB_USB_ERR_NONE)<br>
+=C2=A0 =C2=A0 return err;<br>
+<br>
+=C2=A0 epid =3D grub_xhci_epid_from_transfer(transfer);<br>
+=C2=A0 reqs =3D priv-&gt;enpoint_trbs[epid];<br>
+<br>
+<br>
+=C2=A0 if (xhci_ring_full (reqs)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci_event&quot;, &quot;%s: =
ERROR: ring %p is full, discarding TRB, eidx %d nidx %d\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 __func__, reqs, reqs-&gt;eidx, reqs-=
&gt;nidx);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0xhci_process_events (x);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_INTERNAL;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 /* Update the max packet size once descdev.maxsize0 is valid */<br>
+=C2=A0 if (epid =3D=3D 1 &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 (transfer-&gt;dev-&gt;descdev.maxsize0 &gt; 0) &amp;&=
amp;<br>
+=C2=A0 =C2=A0 =C2=A0 (priv-&gt;max_packet !=3D transfer-&gt;dev-&gt;descde=
v.maxsize0))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 priv-&gt;max_packet =3D transfer-&gt;dev-&gt;descdev.=
maxsize0;<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_xhci_update_max_paket_size(x, transfer, =
priv-&gt;slotid);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_USB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s=
: Updating max packet size failed\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 if (epid =3D=3D 1 &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 transfer-&gt;dev-&gt;descdev.class =3D=3D 9 &amp;&amp=
;<br>
+=C2=A0 =C2=A0 =C2=A0 transfer-&gt;dev-&gt;nports &gt; 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_xhci_update_hub_portcount(x, transfer, p=
riv-&gt;slotid);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_USB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s=
: Updating max packet size failed\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Allocate private data for the transfer */<br>
+=C2=A0 cdata =3D grub_zalloc(sizeof(*cdata));<br>
+=C2=A0 if (!cdata)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+<br>
+=C2=A0 transfer-&gt;controller_data =3D cdata;<br>
+<br>
+=C2=A0 /* Now queue the transfer onto the TRB */<br>
+=C2=A0 if (transfer-&gt;type =3D=3D GRUB_USB_TRANSACTION_TYPE_CONTROL)<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 volatile struct grub_usb_packet_setup *setupdata;<br>
+=C2=A0 =C2=A0 setupdata =3D (void *)transfer-&gt;transactions[0].data;<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: CONTROLL TRANS req =
%d\n&quot;, __func__, setupdata-&gt;request);<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: CONTROLL TRANS leng=
th %d\n&quot;, __func__, setupdata-&gt;length);<br>
+<br>
+=C2=A0 =C2=A0 if (setupdata &amp;&amp; setupdata-&gt;request =3D=3D GRUB_U=
SB_REQ_SET_ADDRESS)<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_NONE;<br>
+<br>
+=C2=A0 =C2=A0 if (transfer-&gt;transcnt &lt; 2)<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+=C2=A0 =C2=A0 for (int i =3D 0; i &lt; transfer-&gt;transcnt; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t flags =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t inline_data;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_usb_transaction_t tr =3D &amp;transfer-&gt=
;transactions[i];<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0switch (tr-&gt;pid) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_USB_TRANSFER_TYPE_SETUP:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&qu=
ot;, &quot;%s: SETUP PKG\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&qu=
ot;, &quot;%s: transfer-&gt;size %d\n&quot;, __func__, transfer-&gt;size);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&qu=
ot;, &quot;%s: tr-&gt;size %d SETUP PKG\n&quot;, __func__, tr-&gt;size);<br=
>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D (TR_SETUP &lt;&lt; 10)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D TRB_TR_IDT;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (transfer-&gt;size &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_xhci_trans=
fer_next_is_in(transfer, i))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D (=
3 &lt;&lt; 16); /* TRT IN */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D (=
2 &lt;&lt; 16); /* TRT OUT */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_USB_TRANSFER_TYPE_OUT:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;%s: OUT PKG\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cdata-&gt;transfer_size +=3D tr-&=
gt;size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_USB_TRANSFER_TYPE_IN:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &q=
uot;%s: IN PKG\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cdata-&gt;transfer_size +=3D tr-&=
gt;size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D TRB_TR_DIR;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_xhci_transfer_is_normal(transfer, i))<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D (TR_NORMAL &lt;&lt; 10);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (grub_xhci_transfer_is_data(transfer, i=
))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D (TR_DATA &lt;&lt; 10);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (grub_xhci_transfer_is_zlp(transfer, i)=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D (TR_STATUS &lt;&lt; 10);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_xhci_transfer_next_is_normal(transfer,=
 i))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D TRB_TR_CH;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_xhci_transfer_is_last(transfer, i))<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D TRB_TR_IOC;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Assume the ring has enough free space for al=
l TRBs */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (flags &amp; TRB_TR_IDT &amp;&amp; tr-&gt;si=
ze &lt;=3D (int)sizeof(inline_data))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy(&amp;inline_data, (vo=
id *)tr-&gt;data, tr-&gt;size);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xhci_trb_queue(reqs, inline_data,=
 tr-&gt;size, flags);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xhci_trb_queue(reqs, tr-&gt;data,=
 tr-&gt;size, flags);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+=C2=A0 else if (transfer-&gt;type =3D=3D GRUB_USB_TRANSACTION_TYPE_BULK)<b=
r>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 for (int i =3D 0; i &lt; transfer-&gt;transcnt; i++)<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t flags =3D (TR_NORMAL &lt;&=
lt; 10);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_usb_transaction_t tr =3D &amp;trans=
fer-&gt;transactions[i];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0switch (tr-&gt;pid) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_USB_TRANSFER_TYPE_OUT:<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&qu=
ot;, &quot;%s: OUT PKG\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cdata-&gt;transfer_size +=
=3D tr-&gt;size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_USB_TRANSFER_TYPE_IN:<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&qu=
ot;, &quot;%s: IN PKG\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cdata-&gt;transfer_size +=
=3D tr-&gt;size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D TRB_TR_DIR;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_USB_TRANSFER_TYPE_SETUP=
:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_xhci_transfer_is_last(transfer,=
 i))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags |=3D TRB_TR_IOC;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* The ring might be to small, submit wh=
ile adding new entries */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rc =3D xhci_trb_queue_and_flush(x, priv-=
&gt;slotid, epid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0reqs, tr-&gt;data, tr-&gt;size=
, flags);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (rc &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_TIMEOUT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (rc &gt; 1)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_xhci_usb_to_grub_err(=
rc);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 xhci_doorbell(x, priv-&gt;slotid, epid);<br>
+<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_check_transfer (grub_usb_controller_t dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_usb_transfer_t transfer, grub_size_t * actual)<br>
+{<br>
+=C2=A0 grub_uint32_t status;<br>
+=C2=A0 grub_uint32_t remaining;<br>
+=C2=A0 grub_uint8_t epid;<br>
+=C2=A0 volatile struct grub_xhci_ring *reqs;<br>
+=C2=A0 grub_usb_err_t err;<br>
+=C2=A0 int rc;<br>
+<br>
+=C2=A0 if (!dev-&gt;data || !transfer-&gt;controller_data || !transfer-&gt=
;dev ||<br>
+=C2=A0 =C2=A0 =C2=A0 !transfer-&gt;dev-&gt;xhci_priv)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+<br>
+=C2=A0 struct grub_xhci_priv *priv =3D transfer-&gt;dev-&gt;xhci_priv;<br>
+=C2=A0 struct grub_xhci *x =3D (struct grub_xhci *) dev-&gt;data;<br>
+=C2=A0 struct grub_xhci_transfer_controller_data *cdata =3D<br>
+=C2=A0 =C2=A0 transfer-&gt;controller_data;<br>
+<br>
+=C2=A0 xhci_check_status(x);<br>
+=C2=A0 xhci_process_events(x);<br>
+<br>
+=C2=A0 epid =3D grub_xhci_epid_from_transfer(transfer);<br>
+<br>
+=C2=A0 reqs =3D priv-&gt;enpoint_trbs[epid];<br>
+<br>
+=C2=A0 /* Get current status from event ring buffer */<br>
+=C2=A0 status =3D (reqs-&gt;evt.status&gt;&gt; 24) &amp; 0xff;<br>
+=C2=A0 remaining =3D reqs-&gt;evt.status &amp; 0xffffff;<br>
+<br>
+=C2=A0 /* Ignore CC Short Packets */<br>
+=C2=A0 if (status =3D=3D CC_SHORT_PACKET)<br>
+=C2=A0 =C2=A0 status =3D CC_SUCCESS;<br>
+<br>
+=C2=A0 if (status !=3D CC_STOPPED_LENGTH_INVALID) {<br>
+=C2=A0 =C2=A0 *actual =3D cdata-&gt;transfer_size - remaining;<br>
+=C2=A0 } else {<br>
+=C2=A0 =C2=A0 *actual =3D 0;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (xhci_ring_busy(reqs))<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_WAIT;<br>
+<br>
+=C2=A0 grub_free(cdata);<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: xfer done\n&quot;, __func_=
_);<br>
+<br>
+=C2=A0 err =3D grub_xhci_usb_to_grub_err(status);<br>
+=C2=A0 if (err !=3D GRUB_USB_ERR_NONE)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (status =3D=3D CC_STALL_ERROR)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Clear the stall by resetting the endp=
oint */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rc =3D xhci_cmd_reset_endpoint(x, priv-&=
gt;slotid, epid, 1);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (rc &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_TIMEOUT;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_STALL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else if (remaining &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_DATA;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return err;<br>
+}<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_cancel_transfer (grub_usb_controller_t dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_usb_transfer_t transfer)<br>
+{<br>
+=C2=A0 grub_uint8_t epid;<br>
+=C2=A0 volatile struct grub_xhci_ring *reqs;<br>
+=C2=A0 struct grub_pci_dma_chunk *enpoint_trbs_dma;<br>
+=C2=A0 grub_addr_t deque_pointer;<br>
+=C2=A0 int rc;<br>
+=C2=A0 volatile struct grub_xhci_epctx *epctx;<br>
+=C2=A0 int ep_state;<br>
+<br>
+=C2=A0 if (!dev-&gt;data || !transfer-&gt;controller_data || !transfer-&gt=
;dev ||<br>
+=C2=A0 =C2=A0 =C2=A0 !transfer-&gt;dev-&gt;xhci_priv)<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+=C2=A0 struct grub_xhci *x =3D (struct grub_xhci *) dev-&gt;data;<br>
+=C2=A0 struct grub_xhci_transfer_controller_data *cdata =3D<br>
+=C2=A0 =C2=A0 transfer-&gt;controller_data;<br>
+=C2=A0 struct grub_xhci_priv *priv =3D transfer-&gt;dev-&gt;xhci_priv;<br>
+<br>
+=C2=A0 epid =3D grub_xhci_epid_from_transfer(transfer);<br>
+<br>
+=C2=A0 enpoint_trbs_dma =3D priv-&gt;enpoint_trbs_dma[epid];<br>
+=C2=A0 reqs =3D priv-&gt;enpoint_trbs[epid];<br>
+<br>
+=C2=A0 /* check endpoint state */<br>
+=C2=A0 epctx =3D grub_dma_get_virt(priv-&gt;slotctx_dma);<br>
+=C2=A0 ep_state =3D (epctx + epid)-&gt;ctx[0] &amp; 0x7;<br>
+=C2=A0 grub_dprintf(&quot;xhci_event&quot;, &quot;%s: epid %d ep_state %d\=
n&quot;, __func__, epid, ep_state);<br>
+<br>
+=C2=A0 if (ep_state =3D=3D 1) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* running state: abort the current command */<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0rc =3D xhci_cmd_stop_endpoint(x, priv-&gt;sloti=
d, epid, 0);<br>
+=C2=A0 } else if (ep_state =3D=3D 2) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* halted state: reset endpoint */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0rc =3D xhci_cmd_reset_endpoint(x, priv-&gt;slot=
id, epid, 0);<br>
+=C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci_event&quot;, &qu=
ot;%s: WRONG EP STATE! ep_state %d\n&quot;, __func__, ep_state);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rc =3D 0;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (rc &lt; 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci_event&quot;, &quot;%s: =
GRUB_USB_ERR_TIMEOUT! rc %d\n&quot;, __func__, rc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_TIMEOUT;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 /* reset buffers too */<br>
+=C2=A0 grub_memset((void *)reqs-&gt;ring, 0, sizeof(struct grub_xhci_trb) =
* GRUB_XHCI_RING_ITEMS);<br>
+<br>
+<br>
+=C2=A0 /* Reset state */<br>
+=C2=A0 reqs-&gt;nidx =3D 0;<br>
+=C2=A0 reqs-&gt;eidx =3D 0;<br>
+=C2=A0 reqs-&gt;cs =3D 1;<br>
+<br>
+=C2=A0 grub_arch_sync_dma_caches(reqs, sizeof(*reqs));<br>
+<br>
+=C2=A0 /* Reset the dequeue pointer to the begging of the TRB */<br>
+=C2=A0 deque_pointer =3D grub_dma_get_phys(enpoint_trbs_dma);<br>
+=C2=A0 rc =3D xhci_cmd_set_dequeue_pointer(x, priv-&gt;slotid, epid, deque=
_pointer| 1 );<br>
+=C2=A0 if (rc &lt; 0)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_TIMEOUT;<br>
+<br>
+=C2=A0 reqs-&gt;evt.ptr_low =3D 0;<br>
+=C2=A0 reqs-&gt;evt.ptr_high =3D 0;<br>
+=C2=A0 reqs-&gt;evt.control =3D 0;<br>
+=C2=A0 reqs-&gt;evt.status =3D 0;<br>
+<br>
+=C2=A0 grub_arch_sync_dma_caches(reqs, sizeof(*reqs));<br>
+<br>
+=C2=A0 grub_free (cdata);<br>
+=C2=A0 transfer-&gt;controller_data =3D NULL;<br>
+<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI port status functions<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static int<br>
+grub_xhci_hubports (grub_usb_controller_t dev)<br>
+{<br>
+=C2=A0 struct grub_xhci *x =3D (struct grub_xhci *) dev-&gt;data;<br>
+=C2=A0 grub_uint32_t portinfo;<br>
+<br>
+=C2=A0 portinfo =3D x-&gt;ports;<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;root hub ports=3D%d\n&quot;, =
portinfo);<br>
+=C2=A0 return portinfo;<br>
+}<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_portstatus (grub_usb_controller_t dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0unsigned int port, unsigned int enable)<br>
+{<br>
+=C2=A0 struct grub_xhci *x =3D (struct grub_xhci *) dev-&gt;data;<br>
+=C2=A0 grub_uint32_t portsc, pls;<br>
+=C2=A0 grub_uint32_t end;<br>
+<br>
+=C2=A0 portsc =3D grub_xhci_read32(&amp;x-&gt;pr[port].portsc);<br>
+=C2=A0 pls =3D xhci_get_field(portsc, XHCI_PORTSC_PLS);<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;grub_xhci_portstatus port #%d:=
 0x%08x,%s%s pls %d enable %d\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 port, portsc,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (portsc &amp; GRUB_XHCI_P=
ORTSC_PP)=C2=A0 ? &quot; powered,&quot; : &quot;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (portsc &amp; GRUB_XHCI_P=
ORTSC_PED) ? &quot; enabled,&quot; : &quot;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pls, enable);<br>
+=C2=A0 xhci_check_status(x);<br>
+<br>
+=C2=A0 if ((enable &amp;&amp; (portsc &amp; GRUB_XHCI_PORTSC_PED)) ||<br>
+=C2=A0 =C2=A0 =C2=A0 (!enable &amp;&amp; !(portsc &amp; GRUB_XHCI_PORTSC_P=
ED)))<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_NONE;<br>
+<br>
+=C2=A0 if (!enable)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* Disable port */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_write32(&amp;x-&gt;pr[port].portsc, portsc =
| GRUB_XHCI_PORTSC_PED);<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_NONE;<br>
+=C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;, &quot;portstatus: XHCI STATUS: %08x=
\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xhci_read32(&a=
mp;x-&gt;op-&gt;usbsts));<br>
+=C2=A0 grub_dprintf (&quot;xhci&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;portstatus: b=
egin, iobase=3D%p, port=3D%d, status=3D0x%08x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt;caps, port, p=
ortsc);<br>
+<br>
+=C2=A0 switch (pls) {<br>
+=C2=A0 case PLS_U0:<br>
+=C2=A0 =C2=A0 =C2=A0 /* A USB3 port - controller automatically performs re=
set */<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 case PLS_POLLING:<br>
+=C2=A0 =C2=A0 =C2=A0 /* A USB2 port - perform device reset */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_write32(&amp;x-&gt;pr[port].portsc, portsc =
| GRUB_XHCI_PORTSC_PR);<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 default:<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_ERR_NONE;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 /* Wait for device to complete reset and be enabled */<br>
+=C2=A0 end =3D grub_get_time_ms () + 100;<br>
+=C2=A0 for (;;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 portsc =3D grub_xhci_read32(&amp;x-&gt;pr[port].ports=
c);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!(portsc &amp; GRUB_XHCI_PORTSC_CCS))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Device disconnected during reset */<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;,&quot;ERR=
OR: %s device disconnected\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_BADDEVICE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 if (portsc &amp; GRUB_XHCI_PORTSC_PED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Reset complete */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_get_time_ms () &gt; end)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;xhci&quot;,&quot;ERR=
OR: %s TIMEOUT\n&quot;, __func__);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_USB_ERR_TIMEOUT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 xhci_check_status(x);<br>
+<br>
+=C2=A0 /* Software Port Reset generates PSCE */<br>
+=C2=A0 xhci_process_events(x);<br>
+<br>
+=C2=A0 /* USB2 port might switch to RxDetect state and let USB3 port handl=
e the device */<br>
+=C2=A0 portsc =3D grub_xhci_read32(&amp;x-&gt;pr[port].portsc);<br>
+=C2=A0 if (!(portsc &amp; GRUB_XHCI_PORTSC_CCS))<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_BADDEVICE;<br>
+<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI detect device functions<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static grub_usb_speed_t<br>
+grub_xhci_detect_dev (grub_usb_controller_t dev, int port, int *changed)<b=
r>
+{<br>
+=C2=A0 struct grub_xhci *x =3D (struct grub_xhci *) dev-&gt;data;<br>
+=C2=A0 grub_uint32_t portsc, speed, pclear;<br>
+<br>
+=C2=A0 *changed =3D 0;<br>
+<br>
+=C2=A0 /*<br>
+=C2=A0 =C2=A0* On shutdown advertise all ports as disconnected. This will =
trigger<br>
+=C2=A0 =C2=A0* a gracefull detatch.<br>
+=C2=A0 =C2=A0*/<br>
+=C2=A0 if (x-&gt;shutdown)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *changed =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_SPEED_NONE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Don&#39;t advertise new devices, connecting will fail if halted =
*/<br>
+=C2=A0 if (xhci_is_halted(x))<br>
+=C2=A0 =C2=A0 return GRUB_USB_SPEED_NONE;<br>
+<br>
+=C2=A0 portsc =3D grub_xhci_read32(&amp;x-&gt;pr[port].portsc);<br>
+=C2=A0 /* If any status bit is set, events should be processed */<br>
+=C2=A0 if (portsc &amp; GRUB_XHCI_PSCE_MASK)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 xhci_process_events(x);<br>
+=C2=A0 =C2=A0 =C2=A0 portsc =3D grub_xhci_read32(&amp;x-&gt;pr[port].ports=
c);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 speed =3D xhci_get_field(portsc, XHCI_PORTSC_SPEED);<br>
+<br>
+=C2=A0 /* USB2.0 port is reset and enabled, so notify about the change */<=
br>
+=C2=A0 if ((x-&gt;reset &amp; (1 &lt;&lt; port)) &amp;&amp; (portsc &amp; =
GRUB_XHCI_PORTSC_PED))<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 *changed =3D 1;<br>
+=C2=A0 =C2=A0 x-&gt;reset &amp;=3D ~(1 &lt;&lt; port);<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 /* Connect Status Change bit - it detects change of connection */<b=
r>
+=C2=A0 if (portsc &amp; GRUB_XHCI_PORTSC_CSC)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* Reset bit Connect Status Change */<br>
+=C2=A0 =C2=A0 =C2=A0 pclear =3D grub_xhci_pre_write (portsc);<br>
+=C2=A0 =C2=A0 =C2=A0 pclear |=3D GRUB_XHCI_PORTSC_CSC;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_write32 (&amp;x-&gt;pr[port].portsc, pclear=
);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Check if port is still connected */<br>
+=C2=A0 =C2=A0 =C2=A0 if (portsc &amp; GRUB_XHCI_PORTSC_CCS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* USB3.0 devices advance directly to enabled =
state */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (portsc &amp; GRUB_XHCI_PORTSC_PED)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *changed =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* USB2.0 devices need to be res=
et first */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_xhci_write32 (&amp;x-&gt;pr=
[port].portsc, portsc | GRUB_XHCI_PORTSC_PR);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Set the &quot;reset&quot; fla=
g for this port */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 x-&gt;reset |=3D (1 &lt;&lt; por=
t);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 *changed =3D 1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+<br>
+=C2=A0 if (!(portsc &amp; GRUB_XHCI_PORTSC_CCS))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* Reset related &quot;reset&quot; flag in &quot;not =
connected&quot; state */<br>
+=C2=A0 =C2=A0 =C2=A0 x-&gt;reset &amp;=3D ~(1 &lt;&lt; port);<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_USB_SPEED_NONE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 switch (speed) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case XHCI_USB_HIGHSPEED:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_=
USB_SPEED_HIGH;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case XHCI_USB_FULLSPEED:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_=
USB_SPEED_FULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case XHCI_USB_LOWSPEED:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_=
USB_SPEED_LOW;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case XHCI_USB_SUPERSPEED:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_=
USB_SPEED_SUPER;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 return GRUB_USB_SPEED_NONE;<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI attach/detach functions<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_attach_dev (grub_usb_controller_t ctrl, grub_usb_device_t dev)<b=
r>
+{<br>
+=C2=A0 struct grub_xhci *x =3D (struct grub_xhci *) ctrl-&gt;data;<br>
+=C2=A0 grub_usb_err_t err;<br>
+=C2=A0 grub_uint32_t max;<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: dev=3D%p\n&quot;, __func__=
, dev);<br>
+<br>
+=C2=A0 if (!dev || !x)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+=C2=A0 dev-&gt;xhci_priv =3D grub_zalloc (sizeof (struct grub_xhci_priv));=
<br>
+=C2=A0 if (!dev-&gt;xhci_priv)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+<br>
+=C2=A0 switch (dev-&gt;speed) {<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_LOW:<br>
+=C2=A0 =C2=A0 =C2=A0 max =3D 8;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_FULL:<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_HIGH:<br>
+=C2=A0 =C2=A0 =C2=A0 max =3D 64;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_SUPER:<br>
+=C2=A0 =C2=A0 =C2=A0 max =3D 512;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 default:<br>
+=C2=A0 =C2=A0 case GRUB_USB_SPEED_NONE:<br>
+=C2=A0 =C2=A0 =C2=A0max =3D 0;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 /* Assign a slot, assign an address and configure endpoint 0 */<br>
+=C2=A0 err =3D grub_xhci_prepare_endpoint(x, dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0max,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;xhci_priv);<br>
+<br>
+=C2=A0 return err;<br>
+}<br>
+<br>
+static grub_usb_err_t<br>
+grub_xhci_detach_dev (grub_usb_controller_t ctrl, grub_usb_device_t dev)<b=
r>
+{<br>
+=C2=A0 struct grub_xhci *x =3D (struct grub_xhci *) ctrl-&gt;data;<br>
+=C2=A0 struct grub_xhci_priv *priv;<br>
+=C2=A0 int cc =3D CC_SUCCESS;<br>
+<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: dev=3D%p\n&quot;, __func__=
, dev);<br>
+<br>
+=C2=A0 if (!dev)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_INTERNAL;<br>
+<br>
+=C2=A0 if (dev-&gt;xhci_priv)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 priv =3D dev-&gt;xhci_priv;<br>
+=C2=A0 =C2=A0 =C2=A0 /* Stop endpoints and free ring buffer */<br>
+=C2=A0 =C2=A0 =C2=A0 for (int i =3D 0; i &lt; GRUB_XHCI_MAX_ENDPOINTS; i++=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (priv-&gt;enpoint_trbs[i] !=3D NULL)<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cc =3D xhci_cmd_stop_endpo=
int(x, priv-&gt;slotid, i, 1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (cc !=3D CC_SUCCESS)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;=
xhci&quot;, &quot;Failed to disable EP%d on slot %d\n&quot;, i, priv-&gt;sl=
otid);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&qu=
ot;, &quot;grub_dma_free[%d]\n&quot;, i);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(priv-&gt;enp=
oint_trbs_dma[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0priv-&gt;enpoint_trbs[i] =
=3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0priv-&gt;enpoint_trbs_dma[=
i] =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 cc =3D xhci_cmd_disable_slot(x, priv-&gt;slotid);<br>
+=C2=A0 =C2=A0 =C2=A0 if (cc =3D=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (priv-&gt;slotctx_dma)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dma_free(priv-&gt;slotctx_dm=
a);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt;devs[priv-&gt;slotid].ptr_low =3D =
0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x-&gt;devs[priv-&gt;slotid].ptr_high =3D=
 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_arch_sync_dma_caches(&amp;x-&gt;dev=
s[priv-&gt;slotid], sizeof(x-&gt;devs[0]));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf(&quot;xhci&quot;, &quot;Fai=
led to disable slot %d\n&quot;, priv-&gt;slotid);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free(dev-&gt;xhci_priv);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 dev-&gt;xhci_priv =3D NULL;<br>
+<br>
+=C2=A0 if (cc !=3D CC_SUCCESS)<br>
+=C2=A0 =C2=A0 return GRUB_USB_ERR_BADDEVICE;<br>
+=C2=A0 return GRUB_USB_ERR_NONE;<br>
+}<br>
+<br>
+/*<br>
+ *****************************************************************<br>
+ * xHCI terminate functions<br>
+ *****************************************************************<br>
+ */<br>
+<br>
+static void<br>
+grub_xhci_halt(struct grub_xhci *x)<br>
+{<br>
+=C2=A0 grub_uint32_t reg;<br>
+<br>
+=C2=A0 /* Halt the command ring */<br>
+=C2=A0 reg =3D grub_xhci_read32(&amp;x-&gt;op-&gt;crcr_low);<br>
+=C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;crcr_low, reg | 4);<br>
+<br>
+=C2=A0 int rc =3D xhci_event_wait(x, x-&gt;cmds, 100);<br>
+=C2=A0 grub_dprintf(&quot;xhci&quot;, &quot;%s: xhci_event_wait =3D %d\n&q=
uot;, __func__, rc);<br>
+=C2=A0 if (rc &lt; 0)<br>
+=C2=A0 =C2=A0 return;<br>
+<br>
+=C2=A0 /* Stop the controller */<br>
+=C2=A0 reg =3D grub_xhci_read32(&amp;x-&gt;op-&gt;usbcmd);<br>
+=C2=A0 if (reg &amp; GRUB_XHCI_CMD_RS)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 reg &amp;=3D ~GRUB_XHCI_CMD_RS;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_write32(&amp;x-&gt;op-&gt;usbcmd, reg);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_xhci_fini_hw (int noreturn __attribute__ ((unused)))<br>
+{<br>
+=C2=A0 struct grub_xhci *x;<br>
+<br>
+=C2=A0 /* We should disable all xHCI HW to prevent any DMA access etc. */<=
br>
+=C2=A0 for (x =3D xhci; x; x =3D x-&gt;next)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 x-&gt;shutdown =3D 1;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Gracefully detach active devices */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_usb_poll_devices(0);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Check if xHCI is halted and halt it if not */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_xhci_halt (x);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Reset xHCI */<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_xhci_reset (x) !=3D GRUB_USB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_BAD_DEVICE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static struct grub_usb_controller_dev usb_controller =3D {<br>
+=C2=A0 .name =3D &quot;xhci&quot;,<br>
+=C2=A0 .iterate =3D grub_xhci_iterate,<br>
+=C2=A0 .setup_transfer =3D grub_xhci_setup_transfer,<br>
+=C2=A0 .check_transfer =3D grub_xhci_check_transfer,<br>
+=C2=A0 .cancel_transfer =3D grub_xhci_cancel_transfer,<br>
+=C2=A0 .hubports =3D grub_xhci_hubports,<br>
+=C2=A0 .portstatus =3D grub_xhci_portstatus,<br>
+=C2=A0 .detect_dev =3D grub_xhci_detect_dev,<br>
+=C2=A0 .attach_dev =3D grub_xhci_attach_dev,<br>
+=C2=A0 .detach_dev =3D grub_xhci_detach_dev,<br>
+=C2=A0 /* estimated max. count of TDs for one bulk transfer */<br>
+=C2=A0 .max_bulk_tds =3D GRUB_XHCI_RING_ITEMS * 3 / 4<br>
+};<br>
+<br>
+GRUB_MOD_INIT (xhci)<br>
+{<br>
+=C2=A0 grub_stop_disk_firmware ();<br>
+<br>
+=C2=A0 grub_boot_time (&quot;Initing XHCI hardware&quot;);<br>
+=C2=A0 grub_xhci_pci_scan ();<br>
+=C2=A0 grub_boot_time (&quot;Registering XHCI driver&quot;);<br>
+=C2=A0 grub_usb_controller_dev_register (&amp;usb_controller);<br>
+=C2=A0 grub_boot_time (&quot;XHCI driver registered&quot;);<br>
+}<br>
+<br>
+GRUB_MOD_FINI (xhci)<br>
+{<br>
+=C2=A0 grub_xhci_fini_hw (0);<br>
+=C2=A0 grub_usb_controller_dev_unregister (&amp;usb_controller);<br>
+}<br>
diff --git a/grub-core/commands/usbtest.c b/grub-core/commands/usbtest.c<br=
>
index 2c6d93fe6..55a657635 100644<br>
--- a/grub-core/commands/usbtest.c<br>
+++ b/grub-core/commands/usbtest.c<br>
@@ -185,7 +185,7 @@ usb_iterate (grub_usb_device_t dev, void *data __attrib=
ute__ ((unused)))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for (j =3D 0; j &lt; interf-&gt;endpointcnt; j++=
)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_usb_desc_endp *endp;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0endp =3D &amp;dev-&gt;config[0].interf[i=
].descendp[j];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0endp =3D dev-&gt;config[0].interf[i].des=
cendp[j];<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;Endpoint #%d: %s, max=
 packed size: %d, transfer type: %s, latency: %d\n&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0endp-&gt;endp_addr &amp; 15,<br>
diff --git a/grub-core/disk/usbms.c b/grub-core/disk/usbms.c<br>
index b81e3ad9d..b1512dc12 100644<br>
--- a/grub-core/disk/usbms.c<br>
+++ b/grub-core/disk/usbms.c<br>
@@ -184,7 +184,7 @@ grub_usbms_attach (grub_usb_device_t usbdev, int config=
no, int interfno)<br>
=C2=A0 =C2=A0for (j =3D 0; j &lt; interf-&gt;endpointcnt; j++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_usb_desc_endp *endp;<br>
-=C2=A0 =C2=A0 =C2=A0 endp =3D &amp;usbdev-&gt;config[0].interf[interfno].d=
escendp[j];<br>
+=C2=A0 =C2=A0 =C2=A0 endp =3D usbdev-&gt;config[0].interf[interfno].descen=
dp[j];<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if ((endp-&gt;endp_addr &amp; 128) &amp;&amp; (e=
ndp-&gt;attrib &amp; 3) =3D=3D 2)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Bulk IN endpoint.=C2=A0 */<br>
diff --git a/grub-core/term/usb_keyboard.c b/grub-core/term/usb_keyboard.c<=
br>
index 7322d8dff..a30579009 100644<br>
--- a/grub-core/term/usb_keyboard.c<br>
+++ b/grub-core/term/usb_keyboard.c<br>
@@ -175,7 +175,7 @@ grub_usb_keyboard_attach (grub_usb_device_t usbdev, int=
 configno, int interfno)<br>
=C2=A0 =C2=A0for (j =3D 0; j &lt; usbdev-&gt;config[configno].interf[interf=
no].descif-&gt;endpointcnt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 j++)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 endp =3D &amp;usbdev-&gt;config[configno].interf[inte=
rfno].descendp[j];<br>
+=C2=A0 =C2=A0 =C2=A0 endp =3D usbdev-&gt;config[configno].interf[interfno]=
.descendp[j];<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if ((endp-&gt;endp_addr &amp; 128) &amp;&amp; gr=
ub_usb_get_ep_type(endp)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D=3D GRUB_USB_EP_INTERRUPT)<br>
@@ -255,6 +255,7 @@ grub_usb_keyboard_attach (grub_usb_device_t usbdev, int=
 configno, int interfno)<br>
=C2=A0 =C2=A0data-&gt;last_key =3D -1;<br>
=C2=A0 =C2=A0data-&gt;mods =3D 0;<br>
=C2=A0 =C2=A0data-&gt;dead =3D 0;<br>
+=C2=A0 data-&gt;index =3D 0;<br>
<br>
=C2=A0 =C2=A0grub_term_register_input_active (&quot;usb_keyboard&quot;, &am=
p;grub_usb_keyboards[curnum]);<br>
<br>
diff --git a/include/grub/usb.h b/include/grub/usb.h<br>
index 0f346af12..f60978ca0 100644<br>
--- a/include/grub/usb.h<br>
+++ b/include/grub/usb.h<br>
@@ -51,7 +51,8 @@ typedef enum<br>
=C2=A0 =C2=A0 =C2=A0GRUB_USB_SPEED_NONE,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_USB_SPEED_LOW,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_USB_SPEED_FULL,<br>
-=C2=A0 =C2=A0 GRUB_USB_SPEED_HIGH<br>
+=C2=A0 =C2=A0 GRUB_USB_SPEED_HIGH,<br>
+=C2=A0 =C2=A0 GRUB_USB_SPEED_SUPER<br>
=C2=A0 =C2=A0} grub_usb_speed_t;<br>
<br>
=C2=A0typedef int (*grub_usb_iterate_hook_t) (grub_usb_device_t dev, void *=
data);<br>
@@ -125,6 +126,10 @@ struct grub_usb_controller_dev<br>
<br>
=C2=A0 =C2=A0grub_usb_speed_t (*detect_dev) (grub_usb_controller_t dev, int=
 port, int *changed);<br>
<br>
+=C2=A0 grub_usb_err_t (*attach_dev) (grub_usb_controller_t ctrl, grub_usb_=
device_t dev);<br>
+<br>
+=C2=A0 grub_usb_err_t (*detach_dev) (grub_usb_controller_t ctrl, grub_usb_=
device_t dev);<br>
+<br>
=C2=A0 =C2=A0/* Per controller flag - port reset pending, don&#39;t do anot=
her reset */<br>
=C2=A0 =C2=A0grub_uint64_t pending_reset;<br>
<br>
@@ -153,7 +158,7 @@ struct grub_usb_interface<br>
=C2=A0{<br>
=C2=A0 =C2=A0struct grub_usb_desc_if *descif;<br>
<br>
-=C2=A0 struct grub_usb_desc_endp *descendp;<br>
+=C2=A0 struct grub_usb_desc_endp **descendp;<br>
<br>
=C2=A0 =C2=A0/* A driver is handling this interface. Do we need to support =
multiple drivers<br>
=C2=A0 =C2=A0 =C2=A0 for single interface?<br>
@@ -228,10 +233,19 @@ struct grub_usb_device<br>
<br>
=C2=A0 =C2=A0struct grub_usb_desc_endp *hub_endpoint;<br>
<br>
+=C2=A0 /* HS hub TT Think Time (USB2.0 spec 11.23.2.1) */<br>
+=C2=A0 grub_uint8_t tt_think_time;<br>
+<br>
=C2=A0 =C2=A0/* EHCI Split Transfer information */<br>
=C2=A0 =C2=A0int split_hubport;<br>
<br>
=C2=A0 =C2=A0int split_hubaddr;<br>
+<br>
+=C2=A0 /* xHCI specific information */<br>
+=C2=A0 grub_usb_device_t parent;<br>
+=C2=A0 int root_port;<br>
+=C2=A0 grub_uint32_t route;<br>
+=C2=A0 void *xhci_priv;<br>
=C2=A0};<br>
<br>
<br>
@@ -329,5 +343,9 @@ void<br>
=C2=A0grub_ehci_init_device (volatile void *regs);<br>
=C2=A0void<br>
=C2=A0grub_ehci_pci_scan (void);<br>
+void<br>
+grub_xhci_init_device (volatile void *regs);<br>
+void<br>
+grub_xhci_pci_scan (void);<br>
<br>
=C2=A0#endif /* GRUB_USB_H */<br>
diff --git a/include/grub/usbdesc.h b/include/grub/usbdesc.h<br>
index aac5ab05a..1697aa465 100644<br>
--- a/include/grub/usbdesc.h<br>
+++ b/include/grub/usbdesc.h<br>
@@ -29,7 +29,9 @@ typedef enum {<br>
=C2=A0 =C2=A0GRUB_USB_DESCRIPTOR_INTERFACE,<br>
=C2=A0 =C2=A0GRUB_USB_DESCRIPTOR_ENDPOINT,<br>
=C2=A0 =C2=A0GRUB_USB_DESCRIPTOR_DEBUG =3D 10,<br>
-=C2=A0 GRUB_USB_DESCRIPTOR_HUB =3D 0x29<br>
+=C2=A0 GRUB_USB_DESCRIPTOR_HUB =3D 0x29,<br>
+=C2=A0 GRUB_USB_DESCRIPTOR_SS_HUB =3D 0x2a,<br>
+=C2=A0 GRUB_USB_DESCRIPTOR_SS_ENDPOINT_COMPANION =3D 0x30<br>
=C2=A0} grub_usb_descriptor_t;<br>
<br>
=C2=A0struct grub_usb_desc<br>
@@ -105,6 +107,14 @@ struct grub_usb_desc_endp<br>
=C2=A0 =C2=A0grub_uint8_t interval;<br>
=C2=A0} GRUB_PACKED;<br>
<br>
+struct grub_usb_desc_ssep {<br>
+=C2=A0 grub_uint8_t=C2=A0 length;<br>
+=C2=A0 grub_uint8_t=C2=A0 type;<br>
+=C2=A0 grub_uint8_t=C2=A0 maxburst;<br>
+=C2=A0 grub_uint8_t=C2=A0 attrib;<br>
+=C2=A0 grub_uint16_t interval;<br>
+} GRUB_PACKED;<br>
+<br>
=C2=A0struct grub_usb_desc_str<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_uint8_t length;<br>
diff --git a/include/grub/usbtrans.h b/include/grub/usbtrans.h<br>
index 039ebed65..2b79425a4 100644<br>
--- a/include/grub/usbtrans.h<br>
+++ b/include/grub/usbtrans.h<br>
@@ -111,6 +111,11 @@ enum<br>
=C2=A0 =C2=A0 =C2=A0GRUB_USB_REQ_SYNC_FRAME =3D 0x0C<br>
=C2=A0 =C2=A0};<br>
<br>
+enum<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 GRUB_USB_HUB_REQ_SET_HUB_DEPTH =3D 0x0C,<br>
+=C2=A0 };<br>
+<br>
=C2=A0#define GRUB_USB_FEATURE_ENDP_HALT=C2=A0 =C2=A0 =C2=A00x00<br>
=C2=A0#define GRUB_USB_FEATURE_DEV_REMOTE_WU 0x01<br>
=C2=A0#define GRUB_USB_FEATURE_TEST_MODE=C2=A0 =C2=A0 =C2=A00x02<br>
-- <br>
2.39.5<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000d505060663e42856--


--===============6009526940110189205==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6009526940110189205==--

