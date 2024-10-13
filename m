Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47D40CF2579
	for <grub-devel@archiver.kernel.org>; Sun, 13 Oct 2024 19:41:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t04Se-0008Mk-MA; Sun, 13 Oct 2024 15:41:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t04Sa-0008MQ-U0
 for grub-devel@gnu.org; Sun, 13 Oct 2024 15:41:00 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t04SU-0002cK-W8
 for grub-devel@gnu.org; Sun, 13 Oct 2024 15:41:00 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2fb470a8b27so6788571fa.1
 for <grub-devel@gnu.org>; Sun, 13 Oct 2024 12:40:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728848452; x=1729453252; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=juQ1F7Lz68eYtIPzVp/M8XR8OUyOLzlhKMnn8kkArZ8=;
 b=YNhvEzWo6PHj1phPfMWfkTCQxGUEQQFhxymzgf+iy1HALMvD3iaHIoNXqaBoSynLrd
 p48pbw+9F5twprd3ZOJnFIIOhKu9bKhjNl4E2me5VA7K/1etkesDjAIAmUjPolk6AUN6
 fmJTUF28ps/MBVsKMIPNkOSR1O4MnaQInqOq8q3PEPObZCS/MaWM5tKde55TgwwGHSa8
 vqXBGon0xyOfyEkJ9iI/4zRpOmGxgaqA26WIhGHhHcmAmUgqco2KO38SkdxDYj8Teyys
 XAIWcAGwWrSBIEZ9Z13DZipZOLQpkSOcKaAoGIScnDd0CVKfJgA0tbIb7fF9zPTkFHHw
 a47g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728848452; x=1729453252;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=juQ1F7Lz68eYtIPzVp/M8XR8OUyOLzlhKMnn8kkArZ8=;
 b=YSfxmaz3tcCii6speH3utkSN8hii9N5Zm6vCo3uMFJDxx9rkMEBA73hO6o8N07GCMZ
 voT/rJOsozZkyl042FZLfeBPe8pLO32rufYayEoYf1TP3X4NKUrD08ghIovf4nTLom4z
 5zIBP/TKvtGt7chq2ymsfu30k2AqLXouLLQ3lEUGQY0Oh+Afwq13ZzSLnayE7z/X3JeM
 S4ic8V1bBSMAG4mPBFgifl0IODjzWnuSYBiY9Hed0QVCEax7wcvYQ+wWWMwAxdzstoBp
 Rixi4jaA6FoxIV5rRqrsA++OEzJENcCzz66HMLkzugcfsE0x+BwzYshogflIqrwCT1Al
 XjEQ==
X-Gm-Message-State: AOJu0YySpnXmlAM08C05tmuFrWjYUYFYZI1pd2M5GoRCp+XizWJ/ikZN
 eWQxUdzvevTDAk/tTPpF6CZVeXH1NmiPnR4Y9IuuvVb7lCqzopd/8xbn7YJj2YxcnQb/Bg+T3rk
 xcJgRLfCv1ceUiHFpokpi2XC1vLSvUBiU
X-Google-Smtp-Source: AGHT+IHZMmmlBfycXJJNIwz9T+X8QjYoX72isEUoItVWnkRnWIWJyamnmP26FmDyL/agrIgSkn7no1dHZr7SO+v5fxw=
X-Received: by 2002:a05:651c:2104:b0:2fb:382e:4105 with SMTP id
 38308e7fff4ca-2fb382e5a47mr26620301fa.11.1728848452060; Sun, 13 Oct 2024
 12:40:52 -0700 (PDT)
MIME-Version: 1.0
References: <20241013193652.682979-1-km@mkukri.xyz>
In-Reply-To: <20241013193652.682979-1-km@mkukri.xyz>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 13 Oct 2024 22:40:41 +0300
Message-ID: <CAEaD8JN31KP-ZnACOqiy3N78RhR=hAmVP1rGPRrqVOQPLhM_Xw@mail.gmail.com>
Subject: Re: [PATCH] Add NVMe driver for native targets
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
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
Content-Type: multipart/mixed; boundary="===============0424039219295348979=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0424039219295348979==
Content-Type: multipart/alternative; boundary="000000000000db0ddf062460e590"

--000000000000db0ddf062460e590
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for your effort but we already have nvme driver in the review
queue. See my email from 16th of May

Le dim. 13 oct. 2024, 22:38, <km@mkukri.xyz> a =C3=A9crit :

> From: Mate Kukri <km@mkukri.xyz>
>
> It is based on existing SeaBIOS code, so the license is LGPLv3.
>
> Tested as a coreboot paload on the following targets:
> - QEMU Q35 with emulated NVMe disk
> - ASUS H610M-K with Intel 660p NVME disk
>
> Signed-off-by: Mate Kukri <km@mkukri.xyz>
> ---
>  Makefile.am                     |   2 +-
>  grub-core/Makefile.core.def     |   6 +
>  grub-core/commands/nativedisk.c |   1 +
>  grub-core/disk/nvme.c           | 861 ++++++++++++++++++++++++++++++++
>  include/grub/disk.h             |   1 +
>  include/grub/nvme.h             | 225 +++++++++
>  6 files changed, 1095 insertions(+), 1 deletion(-)
>  create mode 100644 grub-core/disk/nvme.c
>  create mode 100644 include/grub/nvme.h
>
> diff --git a/Makefile.am b/Makefile.am
> index 43635d5ff..2c86dbbf6 100644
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
> i386-coreboot -o $@ --modules=3D'ahci pata nvme ehci uhci ohci usb_keyboa=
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
> index 063ef5dd7..7b4cf972a 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2606,3 +2606,9 @@ module =3D {
>    enable =3D efi;
>    depends =3D part_gpt;
>  };
> +
> +module =3D {
> +  name =3D nvme;
> +  common =3D disk/nvme.c;
> +  enable =3D pci;
> +};
> diff --git a/grub-core/commands/nativedisk.c
> b/grub-core/commands/nativedisk.c
> index 580c8d3b0..a2c766fbd 100644
> --- a/grub-core/commands/nativedisk.c
> +++ b/grub-core/commands/nativedisk.c
> @@ -78,6 +78,7 @@ get_uuid (const char *name, char **uuid, int getnative)
>      case GRUB_DISK_DEVICE_ATA_ID:
>      case GRUB_DISK_DEVICE_SCSI_ID:
>      case GRUB_DISK_DEVICE_XEN:
> +    case GRUB_DISK_DEVICE_NVME_ID:
>        if (getnative)
>         break;
>        /* FALLTHROUGH */
> diff --git a/grub-core/disk/nvme.c b/grub-core/disk/nvme.c
> new file mode 100644
> index 000000000..b6a886464
> --- /dev/null
> +++ b/grub-core/disk/nvme.c
> @@ -0,0 +1,861 @@
> +/* nvme.c - NVMe support. */
> +/*
> + * Based on SeaBIOS NVMe driver, ported to GRUB2 by Mate Kukri
> + *
> + * Copyright 2017 Amazon.com, Inc. or its affiliates.
> + * Copyright 2024 Mate Kukri <km@mkukri.xyz>
> + *
> + * This file may be distributed under the terms of the GNU LGPLv3 licens=
e.
> + */
> +
> +#include <grub/disk.h>
> +#include <grub/dl.h>
> +#include <grub/nvme.h>
> +#include <grub/pci.h>
> +#include <grub/time.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3");    /* LGPLv3 is GPLv3 compatible */
> +
> +static grub_uint32_t grub_nvme_ctrlcnt;
> +static grub_uint32_t grub_nvme_nscnt;
> +
> +static struct grub_nvme_namespace *grub_nvme_namespaces;
> +
> +/* Page aligned "dma bounce buffer" of size GRUB_NVME_PAGE_SIZE */
> +static void *nvme_dma_buffer;
> +
> +static void *
> +zalloc_page_aligned (grub_uint32_t size)
> +{
> +  void *res =3D grub_memalign (GRUB_NVME_PAGE_SIZE, size);
> +  if (res)
> +    grub_memset (res, 0, size);
> +  return res;
> +}
> +
> +static void
> +nvme_init_queue_common (struct grub_nvme_ctrl *ctrl,
> +                       struct grub_nvme_queue *q, grub_uint16_t q_idx,
> +                       grub_uint16_t length)
> +{
> +  grub_memset (q, 0, sizeof (*q));
> +  q->dbl =3D
> +    (grub_uint32_t *) ((char *) ctrl->reg + 0x1000 +
> +                      q_idx * ctrl->doorbell_stride);
> +  grub_dprintf ("nvme", " q %p q_idx %u dbl %p\n", q, q_idx, q->dbl);
> +  q->mask =3D length - 1;
> +}
> +
> +static int
> +nvme_init_sq (struct grub_nvme_ctrl *ctrl, struct grub_nvme_sq *sq,
> +             grub_uint16_t q_idx, grub_uint16_t length,
> +             struct grub_nvme_cq *cq)
> +{
> +  nvme_init_queue_common (ctrl, &sq->common, q_idx, length);
> +  sq->sqe =3D zalloc_page_aligned (sizeof (*sq->sqe) * length);
> +
> +  if (!sq->sqe)
> +    {
> +      return -1;
> +    }
> +
> +  grub_dprintf ("nvme", "sq %p q_idx %u sqe %p\n", sq, q_idx, sq->sqe);
> +  sq->cq =3D cq;
> +  sq->head =3D 0;
> +  sq->tail =3D 0;
> +
> +  return 0;
> +}
> +
> +static int
> +nvme_init_cq (struct grub_nvme_ctrl *ctrl, struct grub_nvme_cq *cq,
> +             grub_uint16_t q_idx, grub_uint16_t length)
> +{
> +  nvme_init_queue_common (ctrl, &cq->common, q_idx, length);
> +  cq->cqe =3D zalloc_page_aligned (sizeof (*cq->cqe) * length);
> +  if (!cq->cqe)
> +    {
> +      return -1;
> +    }
> +
> +  cq->head =3D 0;
> +
> +  /* All CQE phase bits are initialized to zero. This means initially we
> wait
> +     for the host controller to set these to 1. */
> +  cq->phase =3D 1;
> +
> +  return 0;
> +}
> +
> +static int
> +nvme_poll_cq (struct grub_nvme_cq *cq)
> +{
> +  grub_uint32_t dw3 =3D *(volatile grub_uint32_t *)
> &cq->cqe[cq->head].dword[3];
> +  return (!!(dw3 & GRUB_NVME_CQE_DW3_P) =3D=3D cq->phase);
> +}
> +
> +static int
> +nvme_is_cqe_success (const struct grub_nvme_cqe *cqe)
> +{
> +  return ((cqe->status >> 1) & 0xFF) =3D=3D 0;
> +}
> +
> +static struct grub_nvme_cqe
> +nvme_error_cqe (void)
> +{
> +  struct grub_nvme_cqe r;
> +
> +  /* 0xFF is a vendor specific status code !=3D success. Should be okay =
for
> +     indicating failure. */
> +  grub_memset (&r, 0xFF, sizeof (r));
> +  return r;
> +}
> +
> +static struct grub_nvme_cqe
> +nvme_consume_cqe (struct grub_nvme_sq *sq)
> +{
> +  struct grub_nvme_cq *cq =3D sq->cq;
> +
> +  if (!nvme_poll_cq (cq))
> +    {
> +      /* Cannot consume a completion queue entry, if there is none ready=
.
> */
> +      return nvme_error_cqe ();
> +    }
> +
> +  struct grub_nvme_cqe *cqe =3D &cq->cqe[cq->head];
> +  grub_uint16_t cq_next_head =3D (cq->head + 1) & cq->common.mask;
> +  grub_dprintf ("nvme", "cq %p head %u -> %u\n", cq, cq->head,
> cq_next_head);
> +  if (cq_next_head < cq->head)
> +    {
> +      grub_dprintf ("nvme", "cq %p wrap\n", cq);
> +      cq->phase =3D ~cq->phase;
> +    }
> +  cq->head =3D cq_next_head;
> +
> +  /* Update the submission queue head. */
> +  if (cqe->sq_head !=3D sq->head)
> +    {
> +      sq->head =3D cqe->sq_head;
> +      grub_dprintf ("nvme", "sq %p advanced to %u\n", sq, cqe->sq_head);
> +    }
> +
> +  /* Tell the controller that we consumed the completion. */
> +  *(volatile grub_uint32_t *) cq->common.dbl =3D cq->head;
> +
> +  return *cqe;
> +}
> +
> +static struct grub_nvme_cqe
> +nvme_wait (struct grub_nvme_sq *sq)
> +{
> +  const grub_uint64_t limit_ms =3D grub_get_time_ms () + 5000;
> +
> +  while (!nvme_poll_cq (sq->cq))
> +    {
> +      if (limit_ms < grub_get_time_ms ())
> +       {
> +         grub_dprintf ("nvme", "NVME SQ wait timeout\n");
> +         return nvme_error_cqe ();
> +       }
> +    }
> +
> +  return nvme_consume_cqe (sq);
> +}
> +
> +/* Returns the next submission queue entry (or NULL if the queue is
> full). It
> +   also fills out Command Dword 0 and clears the rest. */
> +static struct grub_nvme_sqe *
> +nvme_get_next_sqe (struct grub_nvme_sq *sq, grub_uint8_t opc, void
> *metadata,
> +                  void *data, void *data2)
> +{
> +  if (((sq->head + 1) & sq->common.mask) =3D=3D sq->tail)
> +    {
> +      grub_dprintf ("nvme", "submission queue is full\n");
> +      return NULL;
> +    }
> +
> +  struct grub_nvme_sqe *sqe =3D &sq->sqe[sq->tail];
> +  grub_dprintf ("nvme", "sq %p next_sqe %u\n", sq, sq->tail);
> +
> +  grub_memset (sqe, 0, sizeof (*sqe));
> +  sqe->cdw0 =3D opc | (sq->tail << 16 /* CID */ );
> +  sqe->mptr =3D (grub_uint32_t) metadata;
> +  sqe->dptr_prp1 =3D (grub_uint32_t) data;
> +  sqe->dptr_prp2 =3D (grub_uint32_t) data2;
> +
> +  return sqe;
> +}
> +
> +/* Call this after you've filled out an sqe that you've got from
> nvme_get_next_sqe. */
> +static void
> +nvme_commit_sqe (struct grub_nvme_sq *sq)
> +{
> +  grub_dprintf ("nvme", "sq %p commit_sqe %u\n", sq, sq->tail);
> +  sq->tail =3D (sq->tail + 1) & sq->common.mask;
> +  *(volatile grub_uint32_t *) sq->common.dbl =3D sq->tail;
> +}
> +
> +/* Perform an identify command on the admin queue and return the resulti=
ng
> +   buffer. This may be a NULL pointer, if something failed. This functio=
n
> +   cannot be used after initialization, because it uses buffers in tmp
> zone. */
> +static union nvme_identify *
> +nvme_admin_identify (struct grub_nvme_ctrl *ctrl, grub_uint8_t cns,
> +                    grub_uint32_t nsid)
> +{
> +  union nvme_identify *identify_buf =3D zalloc_page_aligned (4096);
> +  if (!identify_buf)
> +    return NULL;
> +
> +  struct grub_nvme_sqe *cmd_identify;
> +  cmd_identify =3D nvme_get_next_sqe (&ctrl->admin_sq,
> +                                   GRUB_NVME_SQE_OPC_ADMIN_IDENTIFY, NUL=
L,
> +                                   identify_buf, NULL);
> +  if (!cmd_identify)
> +    goto error;
> +
> +  cmd_identify->nsid =3D nsid;
> +  cmd_identify->dword[10] =3D cns;
> +
> +  nvme_commit_sqe (&ctrl->admin_sq);
> +
> +  struct grub_nvme_cqe cqe =3D nvme_wait (&ctrl->admin_sq);
> +
> +  if (!nvme_is_cqe_success (&cqe))
> +    {
> +      goto error;
> +    }
> +
> +  return identify_buf;
> +error:
> +  grub_free (identify_buf);
> +  return NULL;
> +}
> +
> +static struct grub_nvme_identify_ctrl *
> +nvme_admin_identify_ctrl (struct grub_nvme_ctrl *ctrl)
> +{
> +  return &nvme_admin_identify (ctrl, GRUB_NVME_ADMIN_IDENTIFY_CNS_ID_CTR=
L,
> +                              0)->ctrl;
> +}
> +
> +static struct grub_nvme_identify_ns *
> +nvme_admin_identify_ns (struct grub_nvme_ctrl *ctrl, grub_uint32_t ns_id=
)
> +{
> +  return &nvme_admin_identify (ctrl, GRUB_NVME_ADMIN_IDENTIFY_CNS_ID_NS,
> +                              ns_id)->ns;
> +}
> +
> +static void
> +nvme_probe_ns (struct grub_nvme_ctrl *ctrl, grub_uint32_t ns_idx,
> +              grub_uint8_t mdts)
> +{
> +  grub_uint32_t ns_id =3D ns_idx + 1;
> +
> +  struct grub_nvme_identify_ns *id =3D nvme_admin_identify_ns (ctrl, ns_=
id);
> +  if (!id)
> +    {
> +      grub_dprintf ("nvme", "NVMe couldn't identify namespace %u.\n",
> ns_id);
> +      goto free_buffer;
> +    }
> +
> +  grub_uint8_t current_lba_format =3D id->flbas & 0xF;
> +  if (current_lba_format > id->nlbaf)
> +    {
> +      grub_dprintf ("nvme",
> +                   "NVMe NS %u: current LBA format %u is beyond what the=
 "
> +                   " namespace supports (%u)?\n", ns_id,
> current_lba_format,
> +                   id->nlbaf + 1);
> +      goto free_buffer;
> +    }
> +
> +  if (!id->nsze)
> +    {
> +      grub_dprintf ("nvme", "NVMe NS %u is inactive.\n", ns_id);
> +      goto free_buffer;
> +    }
> +
> +  if (!nvme_dma_buffer)
> +    {
> +      nvme_dma_buffer =3D zalloc_page_aligned (GRUB_NVME_PAGE_SIZE);
> +      if (!nvme_dma_buffer)
> +       {
> +         goto free_buffer;
> +       }
> +    }
> +
> +  struct grub_nvme_namespace *ns =3D grub_malloc (sizeof (*ns));
> +  if (!ns)
> +    {
> +      goto free_buffer;
> +    }
> +  grub_memset (ns, 0, sizeof (*ns));
> +  ns->ctrl =3D ctrl;
> +  ns->ns_id =3D ns_id;
> +  ns->lba_count =3D id->nsze;
> +
> +  struct grub_nvme_lba_format *fmt =3D &id->lbaf[current_lba_format];
> +
> +  ns->block_size =3D 1U << fmt->lbads;
> +  ns->metadata_size =3D fmt->ms;
> +
> +  if (ns->block_size > GRUB_NVME_PAGE_SIZE)
> +    {
> +      /* If we see devices that trigger this path, we need to increase o=
ur
> +         buffer size. */
> +      grub_free (ns);
> +      goto free_buffer;
> +    }
> +
> +  if (mdts)
> +    {
> +      ns->max_req_size =3D
> +       ((1U << mdts) * GRUB_NVME_PAGE_SIZE) / ns->block_size;
> +      grub_dprintf ("nvme", "NVME NS %u max request size: %d sectors\n",
> +                   ns_id, ns->max_req_size);
> +    }
> +  else
> +    {
> +      ns->max_req_size =3D -1U;
> +    }
> +
> +  ns->devname =3D grub_xasprintf ("nvme%un%u", ctrl->ctrlnum, ns_id);
> +  ns->nsnum =3D grub_nvme_nscnt++;
> +
> +  grub_list_push (GRUB_AS_LIST_P (&grub_nvme_namespaces), GRUB_AS_LIST
> (ns));
> +
> +free_buffer:
> +  grub_free (id);
> +}
> +
> +
> +/* Release memory allocated for a completion queue */
> +static void
> +nvme_destroy_cq (struct grub_nvme_cq *cq)
> +{
> +  grub_free (cq->cqe);
> +  cq->cqe =3D NULL;
> +}
> +
> +/* Release memory allocated for a submission queue */
> +static void
> +nvme_destroy_sq (struct grub_nvme_sq *sq)
> +{
> +  grub_free (sq->sqe);
> +  sq->sqe =3D NULL;
> +}
> +
> +/* Returns 0 on success. */
> +static int
> +nvme_create_io_cq (struct grub_nvme_ctrl *ctrl, struct grub_nvme_cq *cq,
> +                  grub_uint16_t q_idx)
> +{
> +  int rc;
> +  struct grub_nvme_sqe *cmd_create_cq;
> +  grub_uint32_t length =3D 1 + (ctrl->reg->cap & 0xffff);
> +  if (length > GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cqe))
> +    length =3D GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cqe);
> +
> +  rc =3D nvme_init_cq (ctrl, cq, q_idx, length);
> +  if (rc)
> +    {
> +      goto err;
> +    }
> +
> +  cmd_create_cq =3D nvme_get_next_sqe (&ctrl->admin_sq,
> +                                    GRUB_NVME_SQE_OPC_ADMIN_CREATE_IO_CQ=
,
> +                                    NULL, cq->cqe, NULL);
> +  if (!cmd_create_cq)
> +    {
> +      goto err_destroy_cq;
> +    }
> +
> +  cmd_create_cq->dword[10] =3D (cq->common.mask << 16) | (q_idx >> 1);
> +  cmd_create_cq->dword[11] =3D 1 /* physically contiguous */ ;
> +
> +  nvme_commit_sqe (&ctrl->admin_sq);
> +
> +  struct grub_nvme_cqe cqe =3D nvme_wait (&ctrl->admin_sq);
> +
> +  if (!nvme_is_cqe_success (&cqe))
> +    {
> +      grub_dprintf ("nvme", "create io cq failed: %08x %08x %08x %08x\n"=
,
> +                   cqe.dword[0], cqe.dword[1], cqe.dword[2],
> cqe.dword[3]);
> +
> +      goto err_destroy_cq;
> +    }
> +
> +  return 0;
> +
> +err_destroy_cq:
> +  nvme_destroy_cq (cq);
> +err:
> +  return -1;
> +}
> +
> +/* Returns 0 on success. */
> +static int
> +nvme_create_io_sq (struct grub_nvme_ctrl *ctrl, struct grub_nvme_sq *sq,
> +                  grub_uint16_t q_idx, struct grub_nvme_cq *cq)
> +{
> +  int rc;
> +  struct grub_nvme_sqe *cmd_create_sq;
> +  grub_uint32_t length =3D 1 + (ctrl->reg->cap & 0xffff);
> +  if (length > GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cqe))
> +    length =3D GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cqe);
> +
> +  rc =3D nvme_init_sq (ctrl, sq, q_idx, length, cq);
> +  if (rc)
> +    {
> +      goto err;
> +    }
> +
> +  cmd_create_sq =3D nvme_get_next_sqe (&ctrl->admin_sq,
> +                                    GRUB_NVME_SQE_OPC_ADMIN_CREATE_IO_SQ=
,
> +                                    NULL, sq->sqe, NULL);
> +  if (!cmd_create_sq)
> +    {
> +      goto err_destroy_sq;
> +    }
> +
> +  cmd_create_sq->dword[10] =3D (sq->common.mask << 16) | (q_idx >> 1);
> +  cmd_create_sq->dword[11] =3D (q_idx >> 1) << 16 | 1 /* contiguous */ ;
> +  grub_dprintf ("nvme", "sq %p create dword10 %08x dword11 %08x\n", sq,
> +               cmd_create_sq->dword[10], cmd_create_sq->dword[11]);
> +
> +  nvme_commit_sqe (&ctrl->admin_sq);
> +
> +  struct grub_nvme_cqe cqe =3D nvme_wait (&ctrl->admin_sq);
> +
> +  if (!nvme_is_cqe_success (&cqe))
> +    {
> +      grub_dprintf ("nvme", "create io sq failed: %08x %08x %08x %08x\n"=
,
> +                   cqe.dword[0], cqe.dword[1], cqe.dword[2],
> cqe.dword[3]);
> +      goto err_destroy_sq;
> +    }
> +
> +  return 0;
> +
> +err_destroy_sq:
> +  nvme_destroy_sq (sq);
> +err:
> +  return -1;
> +}
> +
> +/* Reads count sectors into buf. The buffer cannot cross page boundaries=
.
> */
> +static int
> +nvme_io_xfer (struct grub_nvme_namespace *ns, grub_uint64_t lba, void
> *prp1,
> +             void *prp2, grub_uint16_t count, int write)
> +{
> +  if (((grub_uint32_t) prp1 & 0x3) || ((grub_uint32_t) prp2 & 0x3))
> +    {
> +      /* Buffer is misaligned */
> +      return -1;
> +    }
> +
> +  struct grub_nvme_sqe *io_read =3D nvme_get_next_sqe (&ns->ctrl->io_sq,
> +                                                    write ?
> +
> GRUB_NVME_SQE_OPC_IO_WRITE
> +                                                    :
> +
> GRUB_NVME_SQE_OPC_IO_READ,
> +                                                    NULL, prp1, prp2);
> +  io_read->nsid =3D ns->ns_id;
> +  io_read->dword[10] =3D (grub_uint32_t) lba;
> +  io_read->dword[11] =3D (grub_uint32_t) (lba >> 32);
> +  io_read->dword[12] =3D (1U << 31 /* limited retry */ ) | (count - 1);
> +
> +  nvme_commit_sqe (&ns->ctrl->io_sq);
> +
> +  struct grub_nvme_cqe cqe =3D nvme_wait (&ns->ctrl->io_sq);
> +
> +  if (!nvme_is_cqe_success (&cqe))
> +    {
> +      grub_dprintf ("nvme", "read io: %08x %08x %08x %08x\n",
> +                   cqe.dword[0], cqe.dword[1], cqe.dword[2],
> cqe.dword[3]);
> +
> +      return -1;
> +    }
> +
> +  grub_dprintf ("nvme", "ns %u %s lba %llu+%u\n", ns->ns_id,
> +               write ? "write" : "read", lba, count);
> +  return count;
> +}
> +
> +/* Transfer up to one page of data using the internal dma bounce buffer =
*/
> +static int
> +nvme_bounce_xfer (struct grub_nvme_namespace *ns, grub_uint64_t lba,
> +                 void *buf, grub_uint16_t count, int write)
> +{
> +  grub_uint16_t const max_blocks =3D GRUB_NVME_PAGE_SIZE / ns->block_siz=
e;
> +  grub_uint16_t blocks =3D count < max_blocks ? count : max_blocks;
> +
> +  if (write)
> +    grub_memcpy (nvme_dma_buffer, buf, blocks * ns->block_size);
> +
> +  int res =3D nvme_io_xfer (ns, lba, nvme_dma_buffer, NULL, blocks, writ=
e);
> +
> +  if (!write && res >=3D 0)
> +    grub_memcpy (buf, nvme_dma_buffer, res * ns->block_size);
> +
> +  return res;
> +}
> +
> +#define GRUB_NVME_MAX_PRPL_ENTRIES 15  /* Allows requests up to 64kb */
> +
> +/* Transfer data using page list (if applicable) */
> +static int
> +nvme_prpl_xfer (struct grub_nvme_namespace *ns, grub_uint64_t lba, void
> *buf,
> +               grub_uint16_t count, int write)
> +{
> +  grub_uint32_t base =3D (long) buf;
> +  grub_int32_t size;
> +
> +  if (count > ns->max_req_size)
> +    count =3D ns->max_req_size;
> +
> +  size =3D count * ns->block_size;
> +  /* Special case for transfers that fit into PRP1, but are unaligned */
> +  if (((size + (base & ~GRUB_NVME_PAGE_MASK)) <=3D GRUB_NVME_PAGE_SIZE))
> +    goto single;
> +
> +  /* Every request has to be page aligned */
> +  if (base & ~GRUB_NVME_PAGE_MASK)
> +    goto bounce;
> +
> +  /* Make sure a full block fits into the last chunk */
> +  if (size & (ns->block_size - 1ULL))
> +    goto bounce;
> +
> +  /* Build PRP list if we need to describe more than 2 pages */
> +  if ((ns->block_size * count) > (GRUB_NVME_PAGE_SIZE * 2))
> +    {
> +      grub_uint32_t prpl_len =3D 0;
> +      grub_uint64_t *prpl =3D nvme_dma_buffer;
> +      int first_page =3D 1;
> +      for (; size > 0;
> +          base +=3D GRUB_NVME_PAGE_SIZE, size -=3D GRUB_NVME_PAGE_SIZE)
> +       {
> +         if (first_page)
> +           {
> +             /* First page is special */
> +             first_page =3D 0;
> +             continue;
> +           }
> +         if (prpl_len >=3D GRUB_NVME_MAX_PRPL_ENTRIES)
> +           goto bounce;
> +         prpl[prpl_len++] =3D base;
> +       }
> +      return nvme_io_xfer (ns, lba, buf, prpl, count, write);
> +    }
> +
> +  /* Directly embed the 2nd page if we only need 2 pages */
> +  if ((ns->block_size * count) > GRUB_NVME_PAGE_SIZE)
> +    return nvme_io_xfer (ns, lba, buf, (char *) buf + GRUB_NVME_PAGE_SIZ=
E,
> +                        count, write);
> +
> +single:
> +  /* One page is enough, don't expose anything else */
> +  return nvme_io_xfer (ns, lba, buf, NULL, count, write);
> +
> +bounce:
> +  /* Use bounce buffer to make transfer */
> +  return nvme_bounce_xfer (ns, lba, buf, count, write);
> +}
> +
> +static int
> +nvme_create_io_queues (struct grub_nvme_ctrl *ctrl)
> +{
> +  if (nvme_create_io_cq (ctrl, &ctrl->io_cq, 3))
> +    goto err;
> +
> +  if (nvme_create_io_sq (ctrl, &ctrl->io_sq, 2, &ctrl->io_cq))
> +    goto err_free_cq;
> +
> +  return 0;
> +
> +err_free_cq:
> +  nvme_destroy_cq (&ctrl->io_cq);
> +err:
> +  return -1;
> +}
> +
> +/* Waits for CSTS.RDY to match rdy. Returns 0 on success. */
> +static int
> +nvme_wait_csts_rdy (struct grub_nvme_ctrl *ctrl, unsigned rdy)
> +{
> +  const grub_uint64_t limit_ms =3D
> +    grub_get_time_ms () + 500 /* ms */  * ((ctrl->reg->cap >> 24) &
> 0xFFU);
> +  grub_uint32_t csts;
> +
> +  while (rdy !=3D ((csts =3D ctrl->reg->csts) & GRUB_NVME_CSTS_RDY))
> +    {
> +      if (csts & GRUB_NVME_CSTS_FATAL)
> +       {
> +         grub_dprintf ("nvme",
> +                       "NVMe fatal error during controller shutdown\n");
> +         return -1;
> +       }
> +
> +      if (limit_ms < grub_get_time_ms ())
> +       {
> +         grub_dprintf ("nvme", "NVMe timeout waiting for CSTS.RDY\n");
> +         return -1;
> +       }
> +    }
> +
> +  return 0;
> +}
> +
> +static int
> +grub_nvme_controller_enable (struct grub_nvme_ctrl *ctrl)
> +{
> +  grub_pci_address_t addr;
> +  int rc;
> +
> +  addr =3D grub_pci_make_address (ctrl->pci, GRUB_PCI_REG_COMMAND);
> +  grub_pci_write_word (addr,
> +                      grub_pci_read_word (addr) |
> +                      GRUB_PCI_COMMAND_BUS_MASTER);
> +
> +  /* Turn the controller off. */
> +  ctrl->reg->cc =3D 0;
> +  if (nvme_wait_csts_rdy (ctrl, 0))
> +    {
> +      grub_dprintf ("nvme", "NVMe fatal error during controller
> shutdown\n");
> +      return -1;
> +    }
> +
> +  ctrl->doorbell_stride =3D 4U << ((ctrl->reg->cap >> 32) & 0xF);
> +
> +  rc =3D nvme_init_cq (ctrl, &ctrl->admin_cq, 1,
> +                    GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cqe))=
;
> +  if (rc)
> +    {
> +      return -1;
> +    }
> +
> +  rc =3D nvme_init_sq (ctrl, &ctrl->admin_sq, 0,
> +                    GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_sqe),
> +                    &ctrl->admin_cq);
> +  if (rc)
> +    {
> +      goto err_destroy_admin_cq;
> +    }
> +
> +  ctrl->reg->aqa =3D ctrl->admin_cq.common.mask << 16
> +    | ctrl->admin_sq.common.mask;
> +
> +  ctrl->reg->asq =3D (grub_uint32_t) ctrl->admin_sq.sqe;
> +  ctrl->reg->acq =3D (grub_uint32_t) ctrl->admin_cq.cqe;
> +
> +  grub_dprintf ("nvme", "  admin submission queue: %p\n",
> ctrl->admin_sq.sqe);
> +  grub_dprintf ("nvme", "  admin completion queue: %p\n",
> ctrl->admin_cq.cqe);
> +
> +  ctrl->reg->cc =3D GRUB_NVME_CC_EN | (GRUB_NVME_CQE_SIZE_LOG << 20)
> +    | (GRUB_NVME_SQE_SIZE_LOG << 16 /* IOSQES */ );
> +
> +  if (nvme_wait_csts_rdy (ctrl, 1))
> +    {
> +      grub_dprintf ("nvme", "NVMe fatal error while enabling
> controller\n");
> +      goto err_destroy_admin_sq;
> +    }
> +
> +  /* The admin queue is set up and the controller is ready. Let's figure
> out
> +     what namespaces we have. */
> +
> +  struct grub_nvme_identify_ctrl *identify =3D nvme_admin_identify_ctrl
> (ctrl);
> +
> +  if (!identify)
> +    {
> +      grub_dprintf ("nvme", "NVMe couldn't identify controller.\n");
> +      goto err_destroy_admin_sq;
> +    }
> +
> +  grub_dprintf ("nvme", "NVMe has %u namespace%s.\n",
> +               identify->nn, (identify->nn =3D=3D 1) ? "" : "s");
> +
> +  ctrl->ns_count =3D identify->nn;
> +  grub_uint8_t mdts =3D identify->mdts;
> +  grub_free (identify);
> +
> +  if ((ctrl->ns_count =3D=3D 0) || nvme_create_io_queues (ctrl))
> +    {
> +      /* No point to continue, if the controller says it doesn't have
> +         namespaces or we couldn't create I/O queues. */
> +      goto err_destroy_admin_sq;
> +    }
> +
> +  /* Give the controller a global number */
> +  ctrl->ctrlnum =3D grub_nvme_ctrlcnt++;
> +
> +  /* Populate namespace IDs */
> +  for (grub_uint32_t ns_idx =3D 0; ns_idx < ctrl->ns_count; ns_idx++)
> +    {
> +      nvme_probe_ns (ctrl, ns_idx, mdts);
> +    }
> +
> +  grub_dprintf ("nvme", "NVMe initialization complete!\n");
> +  return 0;
> +
> +err_destroy_admin_sq:
> +  nvme_destroy_sq (&ctrl->admin_sq);
> +err_destroy_admin_cq:
> +  nvme_destroy_cq (&ctrl->admin_cq);
> +  return -1;
> +}
> +
> +static int
> +grub_nvme_pci_probe (grub_pci_device_t dev, grub_pci_id_t pciid
> +                    __attribute__((unused)), void *data
> +                    __attribute__((unused)))
> +{
> +  grub_pci_address_t addr;
> +  grub_uint32_t class, bar, version;
> +  struct grub_nvme_reg volatile *reg;
> +
> +  class =3D grub_pci_read (grub_pci_make_address (dev, GRUB_PCI_REG_CLAS=
S));
> +  if (class >> 16 !=3D 0x0108)
> +    return 0;
> +  if ((class >> 8 & 0xff) !=3D 2)
> +    {                          /* as of NVM 1.0e */
> +      grub_dprintf ("nvme", "Found incompatble NVMe: prog-if=3D%02x\n",
> +                   class >> 8 & 0xff);
> +      return 0;
> +    }
> +
> +  bar =3D
> +    grub_pci_read (grub_pci_make_address (dev,
> GRUB_PCI_REG_ADDRESS_REG0));
> +  reg =3D
> +    grub_pci_device_map_range (dev, bar & GRUB_PCI_ADDR_MEM_MASK,
> +                              sizeof (*reg));
> +
> +  addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
> +  grub_pci_write_word (addr,
> +                      grub_pci_read_word (addr) |
> +                      GRUB_PCI_COMMAND_MEM_ENABLED);
> +
> +  version =3D reg->vs;
> +  grub_dprintf ("nvme", "Found NVMe controller with version %u.%u.%u.\n"=
,
> +               version >> 16, (version >> 8) & 0xFF, version & 0xFF);
> +  grub_dprintf ("nvme", "  Capabilities %016llx\n", reg->cap);
> +
> +  if (~reg->cap & GRUB_NVME_CAP_CSS_NVME)
> +    {
> +      grub_dprintf ("nvme",
> +                   "Controller doesn't speak NVMe command set.
> Skipping.\n");
> +      goto err;
> +    }
> +
> +  struct grub_nvme_ctrl *ctrl =3D grub_malloc (sizeof (*ctrl));
> +  if (!ctrl)
> +    goto err;
> +
> +  grub_memset (ctrl, 0, sizeof (*ctrl));
> +
> +  ctrl->reg =3D reg;
> +  ctrl->pci =3D dev;
> +
> +  if (grub_nvme_controller_enable (ctrl))
> +    goto err_free_ctrl;
> +
> +  return 0;
> +
> +err_free_ctrl:
> +  grub_free (ctrl);
> +err:
> +  grub_dprintf ("nvme", "Failed to enable NVMe controller.\n");
> +  return 0;
> +}
> +
> +static int
> +grub_nvme_iterate (grub_disk_dev_iterate_hook_t hook, void *hook_data,
> +                  grub_disk_pull_t pull)
> +{
> +  struct grub_nvme_namespace *ns;
> +
> +  if (pull !=3D GRUB_DISK_PULL_NONE)
> +    return 0;
> +
> +  FOR_LIST_ELEMENTS (ns, grub_nvme_namespaces)
> +    if (hook (ns->devname, hook_data))
> +    return 1;
> +
> +  return 0;
> +}
> +
> +static grub_err_t
> +grub_nvme_open (const char *name __attribute ((unused)),
> +               grub_disk_t disk __attribute ((unused)))
> +{
> +  struct grub_nvme_namespace *ns;
> +
> +  FOR_LIST_ELEMENTS (ns, grub_nvme_namespaces)
> +    if (grub_strcmp (ns->devname, name) =3D=3D 0)
> +    break;
> +
> +  if (!ns)
> +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
> +
> +  disk->total_sectors =3D ns->lba_count;
> +  disk->max_agglomerate =3D ns->max_req_size;
> +
> +  disk->id =3D ns->nsnum;                /* global id of the namespace *=
/
> +
> +  disk->data =3D ns;
> +
> +  return 0;
> +}
> +
> +static grub_err_t
> +nvme_readwrite (struct grub_nvme_namespace *ns, grub_disk_addr_t sector,
> +               grub_size_t num_sectors, char *buf, int write)
> +{
> +  for (grub_size_t i =3D 0; i < num_sectors;)
> +    {
> +      grub_uint16_t blocks_remaining =3D num_sectors - i;
> +      char *op_buf =3D buf + i * ns->block_size;
> +      int blocks =3D
> +       nvme_prpl_xfer (ns, sector + i, op_buf, blocks_remaining, write);
> +      if (blocks < 0)
> +       return GRUB_ERR_IO;
> +      i +=3D blocks;
> +    }
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_nvme_read (grub_disk_t disk, grub_disk_addr_t sector,
> +               grub_size_t num_sectors, char *buf)
> +{
> +  return nvme_readwrite ((struct grub_nvme_namespace *) disk->data,
> sector,
> +                        num_sectors, buf, 0);
> +}
> +
> +static grub_err_t
> +grub_nvme_write (grub_disk_t disk, grub_disk_addr_t sector,
> +                grub_size_t num_sectors, const char *buf)
> +{
> +  return nvme_readwrite ((struct grub_nvme_namespace *) disk->data,
> sector,
> +                        num_sectors, (char *) buf, 1);
> +}
> +
> +static struct grub_disk_dev grub_nvme_dev =3D {
> +  .name =3D "nvme",
> +  .id =3D GRUB_DISK_DEVICE_NVME_ID,
> +  .disk_iterate =3D grub_nvme_iterate,
> +  .disk_open =3D grub_nvme_open,
> +  .disk_read =3D grub_nvme_read,
> +  .disk_write =3D grub_nvme_write,
> +  .next =3D 0
> +};
> +
> +GRUB_MOD_INIT (nvme)
> +{
> +  grub_stop_disk_firmware ();
> +  grub_pci_iterate (grub_nvme_pci_probe, NULL);
> +  grub_disk_dev_register (&grub_nvme_dev);
> +}
> +
> +GRUB_MOD_FINI (nvme)
> +{
> +  grub_disk_dev_unregister (&grub_nvme_dev);
> +}
> diff --git a/include/grub/disk.h b/include/grub/disk.h
> index fbf23df7f..186e76f0b 100644
> --- a/include/grub/disk.h
> +++ b/include/grub/disk.h
> @@ -52,6 +52,7 @@ enum grub_disk_dev_id
>      GRUB_DISK_DEVICE_UBOOTDISK_ID,
>      GRUB_DISK_DEVICE_XEN,
>      GRUB_DISK_DEVICE_OBDISK_ID,
> +    GRUB_DISK_DEVICE_NVME_ID
>    };
>
>  struct grub_disk;
> diff --git a/include/grub/nvme.h b/include/grub/nvme.h
> new file mode 100644
> index 000000000..5f66aa232
> --- /dev/null
> +++ b/include/grub/nvme.h
> @@ -0,0 +1,225 @@
> +/* nvme.h - NVMe datastructures and constants */
> +/*
> + * Copyright 2017 Amazon.com, Inc. or its affiliates.
> + *
> + * This file may be distributed under the terms of the GNU LGPLv3 licens=
e.
> + */
> +
> +#ifndef GRUB_NVME_HEADER
> +#define GRUB_NVME_HEADER  1
> +
> +#include <grub/pci.h>
> +#include <grub/types.h>
> +
> +/* The register file of a NVMe host controller. This struct follows the
> naming
> +   scheme in the NVMe specification. */
> +struct grub_nvme_reg
> +{
> +  grub_uint64_t cap;           /* controller capabilities */
> +  grub_uint32_t vs;            /* version */
> +  grub_uint32_t intms;         /* interrupt mask set */
> +  grub_uint32_t intmc;         /* interrupt mask clear */
> +  grub_uint32_t cc;            /* controller configuration */
> +  grub_uint32_t _res0;
> +  grub_uint32_t csts;          /* controller status */
> +  grub_uint32_t _res1;
> +  grub_uint32_t aqa;           /* admin queue attributes */
> +  grub_uint64_t asq;           /* admin submission queue base address */
> +  grub_uint64_t acq;           /* admin completion queue base address */
> +};
> +
> +/* Submission queue entry */
> +struct grub_nvme_sqe
> +{
> +  union
> +  {
> +    grub_uint32_t dword[16];
> +    struct
> +    {
> +      grub_uint32_t cdw0;      /* Command DWORD 0 */
> +      grub_uint32_t nsid;      /* Namespace ID */
> +      grub_uint64_t _res0;
> +      grub_uint64_t mptr;      /* metadata ptr */
> +
> +      grub_uint64_t dptr_prp1;
> +      grub_uint64_t dptr_prp2;
> +    };
> +  };
> +};
> +
> +/* Completion queue entry */
> +struct grub_nvme_cqe
> +{
> +  union
> +  {
> +    grub_uint32_t dword[4];
> +    struct
> +    {
> +      grub_uint32_t cdw0;
> +      grub_uint32_t _res0;
> +      grub_uint16_t sq_head;
> +      grub_uint16_t sq_id;
> +      grub_uint16_t cid;
> +      grub_uint16_t status;
> +    };
> +  };
> +};
> +
> +/* The common part of every submission or completion queue. */
> +struct grub_nvme_queue
> +{
> +  grub_uint32_t *dbl;          /* doorbell */
> +  grub_uint16_t mask;          /* length - 1 */
> +};
> +
> +struct grub_nvme_cq
> +{
> +  struct grub_nvme_queue common;
> +  struct grub_nvme_cqe *cqe;
> +
> +  /* We have read upto (but not including) this entry in the queue. */
> +  grub_uint16_t head;
> +
> +  /* The current phase bit the controller uses to indicate that it has
> written
> +     a new entry. This is inverted after each wrap. */
> +  unsigned phase:1;
> +};
> +
> +struct grub_nvme_sq
> +{
> +  struct grub_nvme_queue common;
> +  struct grub_nvme_sqe *sqe;
> +
> +  /* Corresponding completion queue. We only support a single SQ per CQ.
> */
> +  struct grub_nvme_cq *cq;
> +
> +  /* The last entry the controller has fetched. */
> +  grub_uint16_t head;
> +
> +  /* The last value we have written to the tail doorbell. */
> +  grub_uint16_t tail;
> +};
> +
> +struct grub_nvme_ctrl
> +{
> +  grub_pci_device_t pci;
> +  struct grub_nvme_reg volatile *reg;
> +
> +  grub_uint32_t ctrlnum;
> +
> +  grub_uint32_t doorbell_stride;       /* in bytes */
> +
> +  struct grub_nvme_sq admin_sq;
> +  struct grub_nvme_cq admin_cq;
> +
> +  grub_uint32_t ns_count;
> +
> +  struct grub_nvme_sq io_sq;
> +  struct grub_nvme_cq io_cq;
> +};
> +
> +struct grub_nvme_namespace
> +{
> +  struct grub_nvme_namespace *next;
> +  struct grub_nvme_namespace **prev;
> +
> +  char *devname;
> +
> +  grub_uint32_t nsnum;
> +
> +  struct grub_nvme_ctrl *ctrl;
> +
> +  grub_uint32_t ns_id;
> +
> +  grub_uint64_t lba_count;     /* The total amount of sectors. */
> +
> +  grub_uint32_t block_size;
> +  grub_uint32_t metadata_size;
> +  grub_uint32_t max_req_size;
> +};
> +
> +/* Data structures for NVMe admin identify commands */
> +
> +struct grub_nvme_identify_ctrl
> +{
> +  grub_uint16_t vid;
> +  grub_uint16_t ssvid;
> +  char sn[20];
> +  char mn[40];
> +  char fr[8];
> +
> +  grub_uint8_t rab;
> +  grub_uint8_t ieee[3];
> +  grub_uint8_t cmic;
> +  grub_uint8_t mdts;
> +
> +  char _boring[516 - 78];
> +
> +  grub_uint32_t nn;            /* number of namespaces */
> +};
> +
> +struct grub_nvme_identify_ns_list
> +{
> +  grub_uint32_t ns_id[1024];
> +};
> +
> +struct grub_nvme_lba_format
> +{
> +  grub_uint16_t ms;
> +  grub_uint8_t lbads;
> +  grub_uint8_t rp;
> +};
> +
> +struct grub_nvme_identify_ns
> +{
> +  grub_uint64_t nsze;
> +  grub_uint64_t ncap;
> +  grub_uint64_t nuse;
> +  grub_uint8_t nsfeat;
> +  grub_uint8_t nlbaf;
> +  grub_uint8_t flbas;
> +
> +  char _boring[128 - 27];
> +
> +  struct grub_nvme_lba_format lbaf[16];
> +};
> +
> +union nvme_identify
> +{
> +  struct grub_nvme_identify_ns ns;
> +  struct grub_nvme_identify_ctrl ctrl;
> +  struct grub_nvme_identify_ns_list ns_list;
> +};
> +
> +/* NVMe constants */
> +
> +#define GRUB_NVME_CAP_CSS_NVME (1ULL << 37)
> +
> +#define GRUB_NVME_CSTS_FATAL   (1U <<  1)
> +#define GRUB_NVME_CSTS_RDY     (1U <<  0)
> +
> +#define GRUB_NVME_CC_EN        (1U <<  0)
> +
> +#define GRUB_NVME_SQE_OPC_ADMIN_CREATE_IO_SQ 1U
> +#define GRUB_NVME_SQE_OPC_ADMIN_CREATE_IO_CQ 5U
> +#define GRUB_NVME_SQE_OPC_ADMIN_IDENTIFY     6U
> +
> +#define GRUB_NVME_SQE_OPC_IO_WRITE 1U
> +#define GRUB_NVME_SQE_OPC_IO_READ  2U
> +
> +#define GRUB_NVME_ADMIN_IDENTIFY_CNS_ID_NS       0U
> +#define GRUB_NVME_ADMIN_IDENTIFY_CNS_ID_CTRL     1U
> +#define GRUB_NVME_ADMIN_IDENTIFY_CNS_GET_NS_LIST 2U
> +
> +#define GRUB_NVME_CQE_DW3_P (1U << 16)
> +
> +#define GRUB_NVME_PAGE_SIZE 4096
> +#define GRUB_NVME_PAGE_MASK ~(GRUB_NVME_PAGE_SIZE - 1)
> +
> +/* Length for the queue entries. */
> +#define GRUB_NVME_SQE_SIZE_LOG 6
> +#define GRUB_NVME_CQE_SIZE_LOG 4
> +
> +#endif
> +
> +/* EOF */
> --
> 2.39.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000db0ddf062460e590
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Thank you for your effort but we already have nvme driver=
 in the review queue. See my email from 16th of May</div><br><div class=3D"=
gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le dim. 13 oct. 2024, 22=
:38,  &lt;<a href=3D"mailto:km@mkukri.xyz">km@mkukri.xyz</a>&gt; a =C3=A9cr=
it=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">From: Mate Kukri &lt;<a h=
ref=3D"mailto:km@mkukri.xyz" target=3D"_blank" rel=3D"noreferrer">km@mkukri=
.xyz</a>&gt;<br>
<br>
It is based on existing SeaBIOS code, so the license is LGPLv3.<br>
<br>
Tested as a coreboot paload on the following targets:<br>
- QEMU Q35 with emulated NVMe disk<br>
- ASUS H610M-K with Intel 660p NVME disk<br>
<br>
Signed-off-by: Mate Kukri &lt;<a href=3D"mailto:km@mkukri.xyz" target=3D"_b=
lank" rel=3D"noreferrer">km@mkukri.xyz</a>&gt;<br>
---<br>
=C2=A0Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A02 +-<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A06 +<br>
=C2=A0grub-core/commands/nativedisk.c |=C2=A0 =C2=A01 +<br>
=C2=A0grub-core/disk/nvme.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 861 +=
+++++++++++++++++++++++++++++++<br>
=C2=A0include/grub/disk.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A01 +<br>
=C2=A0include/grub/nvme.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| =
225 +++++++++<br>
=C2=A06 files changed, 1095 insertions(+), 1 deletion(-)<br>
=C2=A0create mode 100644 grub-core/disk/nvme.c<br>
=C2=A0create mode 100644 include/grub/nvme.h<br>
<br>
diff --git a/Makefile.am b/Makefile.am<br>
index 43635d5ff..2c86dbbf6 100644<br>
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
ge=3D./grub-mkimage -O i386-coreboot -o $@ --modules=3D&#39;ahci pata nvme =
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
index 063ef5dd7..7b4cf972a 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -2606,3 +2606,9 @@ module =3D {<br>
=C2=A0 =C2=A0enable =3D efi;<br>
=C2=A0 =C2=A0depends =3D part_gpt;<br>
=C2=A0};<br>
+<br>
+module =3D {<br>
+=C2=A0 name =3D nvme;<br>
+=C2=A0 common =3D disk/nvme.c;<br>
+=C2=A0 enable =3D pci;<br>
+};<br>
diff --git a/grub-core/commands/nativedisk.c b/grub-core/commands/nativedis=
k.c<br>
index 580c8d3b0..a2c766fbd 100644<br>
--- a/grub-core/commands/nativedisk.c<br>
+++ b/grub-core/commands/nativedisk.c<br>
@@ -78,6 +78,7 @@ get_uuid (const char *name, char **uuid, int getnative)<b=
r>
=C2=A0 =C2=A0 =C2=A0case GRUB_DISK_DEVICE_ATA_ID:<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_DISK_DEVICE_SCSI_ID:<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_DISK_DEVICE_XEN:<br>
+=C2=A0 =C2=A0 case GRUB_DISK_DEVICE_NVME_ID:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (getnative)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<br>
diff --git a/grub-core/disk/nvme.c b/grub-core/disk/nvme.c<br>
new file mode 100644<br>
index 000000000..b6a886464<br>
--- /dev/null<br>
+++ b/grub-core/disk/nvme.c<br>
@@ -0,0 +1,861 @@<br>
+/* nvme.c - NVMe support. */<br>
+/*<br>
+ * Based on SeaBIOS NVMe driver, ported to GRUB2 by Mate Kukri<br>
+ *<br>
+ * Copyright 2017 Amazon.com, Inc. or its affiliates.<br>
+ * Copyright 2024 Mate Kukri &lt;<a href=3D"mailto:km@mkukri.xyz" target=
=3D"_blank" rel=3D"noreferrer">km@mkukri.xyz</a>&gt;<br>
+ *<br>
+ * This file may be distributed under the terms of the GNU LGPLv3 license.=
<br>
+ */<br>
+<br>
+#include &lt;grub/disk.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/nvme.h&gt;<br>
+#include &lt;grub/pci.h&gt;<br>
+#include &lt;grub/time.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3&quot;);=C2=A0 =C2=A0 /* LGPLv3 is GPLv3 comp=
atible */<br>
+<br>
+static grub_uint32_t grub_nvme_ctrlcnt;<br>
+static grub_uint32_t grub_nvme_nscnt;<br>
+<br>
+static struct grub_nvme_namespace *grub_nvme_namespaces;<br>
+<br>
+/* Page aligned &quot;dma bounce buffer&quot; of size GRUB_NVME_PAGE_SIZE =
*/<br>
+static void *nvme_dma_buffer;<br>
+<br>
+static void *<br>
+zalloc_page_aligned (grub_uint32_t size)<br>
+{<br>
+=C2=A0 void *res =3D grub_memalign (GRUB_NVME_PAGE_SIZE, size);<br>
+=C2=A0 if (res)<br>
+=C2=A0 =C2=A0 grub_memset (res, 0, size);<br>
+=C2=A0 return res;<br>
+}<br>
+<br>
+static void<br>
+nvme_init_queue_common (struct grub_nvme_ctrl *ctrl,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0struct grub_nvme_queue *q, grub_uint16_t q_idx,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_uint16_t length)<br>
+{<br>
+=C2=A0 grub_memset (q, 0, sizeof (*q));<br>
+=C2=A0 q-&gt;dbl =3D<br>
+=C2=A0 =C2=A0 (grub_uint32_t *) ((char *) ctrl-&gt;reg + 0x1000 +<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 q_idx * ctrl-&gt;doorbell_stride);<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot; q %p q_idx %u dbl %p\n&quot;=
, q, q_idx, q-&gt;dbl);<br>
+=C2=A0 q-&gt;mask =3D length - 1;<br>
+}<br>
+<br>
+static int<br>
+nvme_init_sq (struct grub_nvme_ctrl *ctrl, struct grub_nvme_sq *sq,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t q_idx, grub_=
uint16_t length,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_nvme_cq *cq)<b=
r>
+{<br>
+=C2=A0 nvme_init_queue_common (ctrl, &amp;sq-&gt;common, q_idx, length);<b=
r>
+=C2=A0 sq-&gt;sqe =3D zalloc_page_aligned (sizeof (*sq-&gt;sqe) * length);=
<br>
+<br>
+=C2=A0 if (!sq-&gt;sqe)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;sq %p q_idx %u sqe %p\n&quot;=
, sq, q_idx, sq-&gt;sqe);<br>
+=C2=A0 sq-&gt;cq =3D cq;<br>
+=C2=A0 sq-&gt;head =3D 0;<br>
+=C2=A0 sq-&gt;tail =3D 0;<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static int<br>
+nvme_init_cq (struct grub_nvme_ctrl *ctrl, struct grub_nvme_cq *cq,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t q_idx, grub_=
uint16_t length)<br>
+{<br>
+=C2=A0 nvme_init_queue_common (ctrl, &amp;cq-&gt;common, q_idx, length);<b=
r>
+=C2=A0 cq-&gt;cqe =3D zalloc_page_aligned (sizeof (*cq-&gt;cqe) * length);=
<br>
+=C2=A0 if (!cq-&gt;cqe)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 cq-&gt;head =3D 0;<br>
+<br>
+=C2=A0 /* All CQE phase bits are initialized to zero. This means initially=
 we wait<br>
+=C2=A0 =C2=A0 =C2=A0for the host controller to set these to 1. */<br>
+=C2=A0 cq-&gt;phase =3D 1;<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static int<br>
+nvme_poll_cq (struct grub_nvme_cq *cq)<br>
+{<br>
+=C2=A0 grub_uint32_t dw3 =3D *(volatile grub_uint32_t *) &amp;cq-&gt;cqe[c=
q-&gt;head].dword[3];<br>
+=C2=A0 return (!!(dw3 &amp; GRUB_NVME_CQE_DW3_P) =3D=3D cq-&gt;phase);<br>
+}<br>
+<br>
+static int<br>
+nvme_is_cqe_success (const struct grub_nvme_cqe *cqe)<br>
+{<br>
+=C2=A0 return ((cqe-&gt;status &gt;&gt; 1) &amp; 0xFF) =3D=3D 0;<br>
+}<br>
+<br>
+static struct grub_nvme_cqe<br>
+nvme_error_cqe (void)<br>
+{<br>
+=C2=A0 struct grub_nvme_cqe r;<br>
+<br>
+=C2=A0 /* 0xFF is a vendor specific status code !=3D success. Should be ok=
ay for<br>
+=C2=A0 =C2=A0 =C2=A0indicating failure. */<br>
+=C2=A0 grub_memset (&amp;r, 0xFF, sizeof (r));<br>
+=C2=A0 return r;<br>
+}<br>
+<br>
+static struct grub_nvme_cqe<br>
+nvme_consume_cqe (struct grub_nvme_sq *sq)<br>
+{<br>
+=C2=A0 struct grub_nvme_cq *cq =3D sq-&gt;cq;<br>
+<br>
+=C2=A0 if (!nvme_poll_cq (cq))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* Cannot consume a completion queue entry, if there =
is none ready. */<br>
+=C2=A0 =C2=A0 =C2=A0 return nvme_error_cqe ();<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 struct grub_nvme_cqe *cqe =3D &amp;cq-&gt;cqe[cq-&gt;head];<br>
+=C2=A0 grub_uint16_t cq_next_head =3D (cq-&gt;head + 1) &amp; cq-&gt;commo=
n.mask;<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;cq %p head %u -&gt; %u\n&quot=
;, cq, cq-&gt;head, cq_next_head);<br>
+=C2=A0 if (cq_next_head &lt; cq-&gt;head)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;cq %p wrap\n&qu=
ot;, cq);<br>
+=C2=A0 =C2=A0 =C2=A0 cq-&gt;phase =3D ~cq-&gt;phase;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 cq-&gt;head =3D cq_next_head;<br>
+<br>
+=C2=A0 /* Update the submission queue head. */<br>
+=C2=A0 if (cqe-&gt;sq_head !=3D sq-&gt;head)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 sq-&gt;head =3D cqe-&gt;sq_head;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;sq %p advanced =
to %u\n&quot;, sq, cqe-&gt;sq_head);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Tell the controller that we consumed the completion. */<br>
+=C2=A0 *(volatile grub_uint32_t *) cq-&gt;common.dbl =3D cq-&gt;head;<br>
+<br>
+=C2=A0 return *cqe;<br>
+}<br>
+<br>
+static struct grub_nvme_cqe<br>
+nvme_wait (struct grub_nvme_sq *sq)<br>
+{<br>
+=C2=A0 const grub_uint64_t limit_ms =3D grub_get_time_ms () + 5000;<br>
+<br>
+=C2=A0 while (!nvme_poll_cq (sq-&gt;cq))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (limit_ms &lt; grub_get_time_ms ())<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;nvme&quot;, &quot;NV=
ME SQ wait timeout\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return nvme_error_cqe ();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return nvme_consume_cqe (sq);<br>
+}<br>
+<br>
+/* Returns the next submission queue entry (or NULL if the queue is full).=
 It<br>
+=C2=A0 =C2=A0also fills out Command Dword 0 and clears the rest. */<br>
+static struct grub_nvme_sqe *<br>
+nvme_get_next_sqe (struct grub_nvme_sq *sq, grub_uint8_t opc, void *metada=
ta,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 void *data,=
 void *data2)<br>
+{<br>
+=C2=A0 if (((sq-&gt;head + 1) &amp; sq-&gt;common.mask) =3D=3D sq-&gt;tail=
)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;submission queu=
e is full\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 struct grub_nvme_sqe *sqe =3D &amp;sq-&gt;sqe[sq-&gt;tail];<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;sq %p next_sqe %u\n&quot;, sq=
, sq-&gt;tail);<br>
+<br>
+=C2=A0 grub_memset (sqe, 0, sizeof (*sqe));<br>
+=C2=A0 sqe-&gt;cdw0 =3D opc | (sq-&gt;tail &lt;&lt; 16 /* CID */ );<br>
+=C2=A0 sqe-&gt;mptr =3D (grub_uint32_t) metadata;<br>
+=C2=A0 sqe-&gt;dptr_prp1 =3D (grub_uint32_t) data;<br>
+=C2=A0 sqe-&gt;dptr_prp2 =3D (grub_uint32_t) data2;<br>
+<br>
+=C2=A0 return sqe;<br>
+}<br>
+<br>
+/* Call this after you&#39;ve filled out an sqe that you&#39;ve got from n=
vme_get_next_sqe. */<br>
+static void<br>
+nvme_commit_sqe (struct grub_nvme_sq *sq)<br>
+{<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;sq %p commit_sqe %u\n&quot;, =
sq, sq-&gt;tail);<br>
+=C2=A0 sq-&gt;tail =3D (sq-&gt;tail + 1) &amp; sq-&gt;common.mask;<br>
+=C2=A0 *(volatile grub_uint32_t *) sq-&gt;common.dbl =3D sq-&gt;tail;<br>
+}<br>
+<br>
+/* Perform an identify command on the admin queue and return the resulting=
<br>
+=C2=A0 =C2=A0buffer. This may be a NULL pointer, if something failed. This=
 function<br>
+=C2=A0 =C2=A0cannot be used after initialization, because it uses buffers =
in tmp zone. */<br>
+static union nvme_identify *<br>
+nvme_admin_identify (struct grub_nvme_ctrl *ctrl, grub_uint8_t cns,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub=
_uint32_t nsid)<br>
+{<br>
+=C2=A0 union nvme_identify *identify_buf =3D zalloc_page_aligned (4096);<b=
r>
+=C2=A0 if (!identify_buf)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 struct grub_nvme_sqe *cmd_identify;<br>
+=C2=A0 cmd_identify =3D nvme_get_next_sqe (&amp;ctrl-&gt;admin_sq,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_NVME_SQE_OPC_ADMIN=
_IDENTIFY, NULL,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0identify_buf, NULL);<br=
>
+=C2=A0 if (!cmd_identify)<br>
+=C2=A0 =C2=A0 goto error;<br>
+<br>
+=C2=A0 cmd_identify-&gt;nsid =3D nsid;<br>
+=C2=A0 cmd_identify-&gt;dword[10] =3D cns;<br>
+<br>
+=C2=A0 nvme_commit_sqe (&amp;ctrl-&gt;admin_sq);<br>
+<br>
+=C2=A0 struct grub_nvme_cqe cqe =3D nvme_wait (&amp;ctrl-&gt;admin_sq);<br=
>
+<br>
+=C2=A0 if (!nvme_is_cqe_success (&amp;cqe))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 goto error;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return identify_buf;<br>
+error:<br>
+=C2=A0 grub_free (identify_buf);<br>
+=C2=A0 return NULL;<br>
+}<br>
+<br>
+static struct grub_nvme_identify_ctrl *<br>
+nvme_admin_identify_ctrl (struct grub_nvme_ctrl *ctrl)<br>
+{<br>
+=C2=A0 return &amp;nvme_admin_identify (ctrl, GRUB_NVME_ADMIN_IDENTIFY_CNS=
_ID_CTRL,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0)-&gt;ctrl;<br>
+}<br>
+<br>
+static struct grub_nvme_identify_ns *<br>
+nvme_admin_identify_ns (struct grub_nvme_ctrl *ctrl, grub_uint32_t ns_id)<=
br>
+{<br>
+=C2=A0 return &amp;nvme_admin_identify (ctrl, GRUB_NVME_ADMIN_IDENTIFY_CNS=
_ID_NS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ns_id)-&gt;ns;<br>
+}<br>
+<br>
+static void<br>
+nvme_probe_ns (struct grub_nvme_ctrl *ctrl, grub_uint32_t ns_idx,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint8_t mdts)<br>
+{<br>
+=C2=A0 grub_uint32_t ns_id =3D ns_idx + 1;<br>
+<br>
+=C2=A0 struct grub_nvme_identify_ns *id =3D nvme_admin_identify_ns (ctrl, =
ns_id);<br>
+=C2=A0 if (!id)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;NVMe couldn&#39=
;t identify namespace %u.\n&quot;, ns_id);<br>
+=C2=A0 =C2=A0 =C2=A0 goto free_buffer;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_uint8_t current_lba_format =3D id-&gt;flbas &amp; 0xF;<br>
+=C2=A0 if (current_lba_format &gt; id-&gt;nlbaf)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot=
;NVMe NS %u: current LBA format %u is beyond what the &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot=
; namespace supports (%u)?\n&quot;, ns_id, current_lba_format,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0id-&g=
t;nlbaf + 1);<br>
+=C2=A0 =C2=A0 =C2=A0 goto free_buffer;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (!id-&gt;nsze)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;NVMe NS %u is i=
nactive.\n&quot;, ns_id);<br>
+=C2=A0 =C2=A0 =C2=A0 goto free_buffer;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (!nvme_dma_buffer)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 nvme_dma_buffer =3D zalloc_page_aligned (GRUB_NVME_PA=
GE_SIZE);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!nvme_dma_buffer)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto free_buffer;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 struct grub_nvme_namespace *ns =3D grub_malloc (sizeof (*ns));<br>
+=C2=A0 if (!ns)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 goto free_buffer;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 grub_memset (ns, 0, sizeof (*ns));<br>
+=C2=A0 ns-&gt;ctrl =3D ctrl;<br>
+=C2=A0 ns-&gt;ns_id =3D ns_id;<br>
+=C2=A0 ns-&gt;lba_count =3D id-&gt;nsze;<br>
+<br>
+=C2=A0 struct grub_nvme_lba_format *fmt =3D &amp;id-&gt;lbaf[current_lba_f=
ormat];<br>
+<br>
+=C2=A0 ns-&gt;block_size =3D 1U &lt;&lt; fmt-&gt;lbads;<br>
+=C2=A0 ns-&gt;metadata_size =3D fmt-&gt;ms;<br>
+<br>
+=C2=A0 if (ns-&gt;block_size &gt; GRUB_NVME_PAGE_SIZE)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* If we see devices that trigger this path, we need =
to increase our<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0buffer size. */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (ns);<br>
+=C2=A0 =C2=A0 =C2=A0 goto free_buffer;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (mdts)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 ns-&gt;max_req_size =3D<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0((1U &lt;&lt; mdts) * GRUB_NVME_PAGE_SIZE) / ns=
-&gt;block_size;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;NVME NS %u max =
request size: %d sectors\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ns_id=
, ns-&gt;max_req_size);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 ns-&gt;max_req_size =3D -1U;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 ns-&gt;devname =3D grub_xasprintf (&quot;nvme%un%u&quot;, ctrl-&gt;=
ctrlnum, ns_id);<br>
+=C2=A0 ns-&gt;nsnum =3D grub_nvme_nscnt++;<br>
+<br>
+=C2=A0 grub_list_push (GRUB_AS_LIST_P (&amp;grub_nvme_namespaces), GRUB_AS=
_LIST (ns));<br>
+<br>
+free_buffer:<br>
+=C2=A0 grub_free (id);<br>
+}<br>
+<br>
+<br>
+/* Release memory allocated for a completion queue */<br>
+static void<br>
+nvme_destroy_cq (struct grub_nvme_cq *cq)<br>
+{<br>
+=C2=A0 grub_free (cq-&gt;cqe);<br>
+=C2=A0 cq-&gt;cqe =3D NULL;<br>
+}<br>
+<br>
+/* Release memory allocated for a submission queue */<br>
+static void<br>
+nvme_destroy_sq (struct grub_nvme_sq *sq)<br>
+{<br>
+=C2=A0 grub_free (sq-&gt;sqe);<br>
+=C2=A0 sq-&gt;sqe =3D NULL;<br>
+}<br>
+<br>
+/* Returns 0 on success. */<br>
+static int<br>
+nvme_create_io_cq (struct grub_nvme_ctrl *ctrl, struct grub_nvme_cq *cq,<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint16=
_t q_idx)<br>
+{<br>
+=C2=A0 int rc;<br>
+=C2=A0 struct grub_nvme_sqe *cmd_create_cq;<br>
+=C2=A0 grub_uint32_t length =3D 1 + (ctrl-&gt;reg-&gt;cap &amp; 0xffff);<b=
r>
+=C2=A0 if (length &gt; GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cqe)=
)<br>
+=C2=A0 =C2=A0 length =3D GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cq=
e);<br>
+<br>
+=C2=A0 rc =3D nvme_init_cq (ctrl, cq, q_idx, length);<br>
+=C2=A0 if (rc)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 goto err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 cmd_create_cq =3D nvme_get_next_sqe (&amp;ctrl-&gt;admin_sq,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_NVME_SQE_OPC_ADMI=
N_CREATE_IO_CQ,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL, cq-&gt;cqe, NULL=
);<br>
+=C2=A0 if (!cmd_create_cq)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_destroy_cq;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 cmd_create_cq-&gt;dword[10] =3D (cq-&gt;common.mask &lt;&lt; 16) | =
(q_idx &gt;&gt; 1);<br>
+=C2=A0 cmd_create_cq-&gt;dword[11] =3D 1 /* physically contiguous */ ;<br>
+<br>
+=C2=A0 nvme_commit_sqe (&amp;ctrl-&gt;admin_sq);<br>
+<br>
+=C2=A0 struct grub_nvme_cqe cqe =3D nvme_wait (&amp;ctrl-&gt;admin_sq);<br=
>
+<br>
+=C2=A0 if (!nvme_is_cqe_success (&amp;cqe))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;create io cq fa=
iled: %08x %08x %08x %08x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cqe.d=
word[0], cqe.dword[1], cqe.dword[2], cqe.dword[3]);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_destroy_cq;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return 0;<br>
+<br>
+err_destroy_cq:<br>
+=C2=A0 nvme_destroy_cq (cq);<br>
+err:<br>
+=C2=A0 return -1;<br>
+}<br>
+<br>
+/* Returns 0 on success. */<br>
+static int<br>
+nvme_create_io_sq (struct grub_nvme_ctrl *ctrl, struct grub_nvme_sq *sq,<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint16=
_t q_idx, struct grub_nvme_cq *cq)<br>
+{<br>
+=C2=A0 int rc;<br>
+=C2=A0 struct grub_nvme_sqe *cmd_create_sq;<br>
+=C2=A0 grub_uint32_t length =3D 1 + (ctrl-&gt;reg-&gt;cap &amp; 0xffff);<b=
r>
+=C2=A0 if (length &gt; GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cqe)=
)<br>
+=C2=A0 =C2=A0 length =3D GRUB_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cq=
e);<br>
+<br>
+=C2=A0 rc =3D nvme_init_sq (ctrl, sq, q_idx, length, cq);<br>
+=C2=A0 if (rc)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 goto err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 cmd_create_sq =3D nvme_get_next_sqe (&amp;ctrl-&gt;admin_sq,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_NVME_SQE_OPC_ADMI=
N_CREATE_IO_SQ,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL, sq-&gt;sqe, NULL=
);<br>
+=C2=A0 if (!cmd_create_sq)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_destroy_sq;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 cmd_create_sq-&gt;dword[10] =3D (sq-&gt;common.mask &lt;&lt; 16) | =
(q_idx &gt;&gt; 1);<br>
+=C2=A0 cmd_create_sq-&gt;dword[11] =3D (q_idx &gt;&gt; 1) &lt;&lt; 16 | 1 =
/* contiguous */ ;<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;sq %p create dword10 %08x dwo=
rd11 %08x\n&quot;, sq,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cmd_create_sq-&gt;d=
word[10], cmd_create_sq-&gt;dword[11]);<br>
+<br>
+=C2=A0 nvme_commit_sqe (&amp;ctrl-&gt;admin_sq);<br>
+<br>
+=C2=A0 struct grub_nvme_cqe cqe =3D nvme_wait (&amp;ctrl-&gt;admin_sq);<br=
>
+<br>
+=C2=A0 if (!nvme_is_cqe_success (&amp;cqe))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;create io sq fa=
iled: %08x %08x %08x %08x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cqe.d=
word[0], cqe.dword[1], cqe.dword[2], cqe.dword[3]);<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_destroy_sq;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return 0;<br>
+<br>
+err_destroy_sq:<br>
+=C2=A0 nvme_destroy_sq (sq);<br>
+err:<br>
+=C2=A0 return -1;<br>
+}<br>
+<br>
+/* Reads count sectors into buf. The buffer cannot cross page boundaries. =
*/<br>
+static int<br>
+nvme_io_xfer (struct grub_nvme_namespace *ns, grub_uint64_t lba, void *prp=
1,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0void *prp2, grub_uint16_t =
count, int write)<br>
+{<br>
+=C2=A0 if (((grub_uint32_t) prp1 &amp; 0x3) || ((grub_uint32_t) prp2 &amp;=
 0x3))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* Buffer is misaligned */<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 struct grub_nvme_sqe *io_read =3D nvme_get_next_sqe (&amp;ns-&gt;ct=
rl-&gt;io_sq,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 write ?<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_NVME_SQE_OPC_IO_WRITE<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 :<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_NVME_SQE_OPC_IO_READ,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 NULL, prp1, prp2);<br>
+=C2=A0 io_read-&gt;nsid =3D ns-&gt;ns_id;<br>
+=C2=A0 io_read-&gt;dword[10] =3D (grub_uint32_t) lba;<br>
+=C2=A0 io_read-&gt;dword[11] =3D (grub_uint32_t) (lba &gt;&gt; 32);<br>
+=C2=A0 io_read-&gt;dword[12] =3D (1U &lt;&lt; 31 /* limited retry */ ) | (=
count - 1);<br>
+<br>
+=C2=A0 nvme_commit_sqe (&amp;ns-&gt;ctrl-&gt;io_sq);<br>
+<br>
+=C2=A0 struct grub_nvme_cqe cqe =3D nvme_wait (&amp;ns-&gt;ctrl-&gt;io_sq)=
;<br>
+<br>
+=C2=A0 if (!nvme_is_cqe_success (&amp;cqe))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;read io: %08x %=
08x %08x %08x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cqe.d=
word[0], cqe.dword[1], cqe.dword[2], cqe.dword[3]);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;ns %u %s lba %llu+%u\n&quot;,=
 ns-&gt;ns_id,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0write ? &quot;write=
&quot; : &quot;read&quot;, lba, count);<br>
+=C2=A0 return count;<br>
+}<br>
+<br>
+/* Transfer up to one page of data using the internal dma bounce buffer */=
<br>
+static int<br>
+nvme_bounce_xfer (struct grub_nvme_namespace *ns, grub_uint64_t lba,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0void *buf, g=
rub_uint16_t count, int write)<br>
+{<br>
+=C2=A0 grub_uint16_t const max_blocks =3D GRUB_NVME_PAGE_SIZE / ns-&gt;blo=
ck_size;<br>
+=C2=A0 grub_uint16_t blocks =3D count &lt; max_blocks ? count : max_blocks=
;<br>
+<br>
+=C2=A0 if (write)<br>
+=C2=A0 =C2=A0 grub_memcpy (nvme_dma_buffer, buf, blocks * ns-&gt;block_siz=
e);<br>
+<br>
+=C2=A0 int res =3D nvme_io_xfer (ns, lba, nvme_dma_buffer, NULL, blocks, w=
rite);<br>
+<br>
+=C2=A0 if (!write &amp;&amp; res &gt;=3D 0)<br>
+=C2=A0 =C2=A0 grub_memcpy (buf, nvme_dma_buffer, res * ns-&gt;block_size);=
<br>
+<br>
+=C2=A0 return res;<br>
+}<br>
+<br>
+#define GRUB_NVME_MAX_PRPL_ENTRIES 15=C2=A0 /* Allows requests up to 64kb =
*/<br>
+<br>
+/* Transfer data using page list (if applicable) */<br>
+static int<br>
+nvme_prpl_xfer (struct grub_nvme_namespace *ns, grub_uint64_t lba, void *b=
uf,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint16_t count=
, int write)<br>
+{<br>
+=C2=A0 grub_uint32_t base =3D (long) buf;<br>
+=C2=A0 grub_int32_t size;<br>
+<br>
+=C2=A0 if (count &gt; ns-&gt;max_req_size)<br>
+=C2=A0 =C2=A0 count =3D ns-&gt;max_req_size;<br>
+<br>
+=C2=A0 size =3D count * ns-&gt;block_size;<br>
+=C2=A0 /* Special case for transfers that fit into PRP1, but are unaligned=
 */<br>
+=C2=A0 if (((size + (base &amp; ~GRUB_NVME_PAGE_MASK)) &lt;=3D GRUB_NVME_P=
AGE_SIZE))<br>
+=C2=A0 =C2=A0 goto single;<br>
+<br>
+=C2=A0 /* Every request has to be page aligned */<br>
+=C2=A0 if (base &amp; ~GRUB_NVME_PAGE_MASK)<br>
+=C2=A0 =C2=A0 goto bounce;<br>
+<br>
+=C2=A0 /* Make sure a full block fits into the last chunk */<br>
+=C2=A0 if (size &amp; (ns-&gt;block_size - 1ULL))<br>
+=C2=A0 =C2=A0 goto bounce;<br>
+<br>
+=C2=A0 /* Build PRP list if we need to describe more than 2 pages */<br>
+=C2=A0 if ((ns-&gt;block_size * count) &gt; (GRUB_NVME_PAGE_SIZE * 2))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t prpl_len =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t *prpl =3D nvme_dma_buffer;<br>
+=C2=A0 =C2=A0 =C2=A0 int first_page =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 for (; size &gt; 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 base +=3D GRUB_NVME_PAGE_SIZE, size -=
=3D GRUB_NVME_PAGE_SIZE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (first_page)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* First page is special *=
/<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0first_page =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (prpl_len &gt;=3D GRUB_NVME_MAX_PRPL_=
ENTRIES)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto bounce;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0prpl[prpl_len++] =3D base;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 return nvme_io_xfer (ns, lba, buf, prpl, count, write=
);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Directly embed the 2nd page if we only need 2 pages */<br>
+=C2=A0 if ((ns-&gt;block_size * count) &gt; GRUB_NVME_PAGE_SIZE)<br>
+=C2=A0 =C2=A0 return nvme_io_xfer (ns, lba, buf, (char *) buf + GRUB_NVME_=
PAGE_SIZE,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 count, write);<br>
+<br>
+single:<br>
+=C2=A0 /* One page is enough, don&#39;t expose anything else */<br>
+=C2=A0 return nvme_io_xfer (ns, lba, buf, NULL, count, write);<br>
+<br>
+bounce:<br>
+=C2=A0 /* Use bounce buffer to make transfer */<br>
+=C2=A0 return nvme_bounce_xfer (ns, lba, buf, count, write);<br>
+}<br>
+<br>
+static int<br>
+nvme_create_io_queues (struct grub_nvme_ctrl *ctrl)<br>
+{<br>
+=C2=A0 if (nvme_create_io_cq (ctrl, &amp;ctrl-&gt;io_cq, 3))<br>
+=C2=A0 =C2=A0 goto err;<br>
+<br>
+=C2=A0 if (nvme_create_io_sq (ctrl, &amp;ctrl-&gt;io_sq, 2, &amp;ctrl-&gt;=
io_cq))<br>
+=C2=A0 =C2=A0 goto err_free_cq;<br>
+<br>
+=C2=A0 return 0;<br>
+<br>
+err_free_cq:<br>
+=C2=A0 nvme_destroy_cq (&amp;ctrl-&gt;io_cq);<br>
+err:<br>
+=C2=A0 return -1;<br>
+}<br>
+<br>
+/* Waits for CSTS.RDY to match rdy. Returns 0 on success. */<br>
+static int<br>
+nvme_wait_csts_rdy (struct grub_nvme_ctrl *ctrl, unsigned rdy)<br>
+{<br>
+=C2=A0 const grub_uint64_t limit_ms =3D<br>
+=C2=A0 =C2=A0 grub_get_time_ms () + 500 /* ms */=C2=A0 * ((ctrl-&gt;reg-&g=
t;cap &gt;&gt; 24) &amp; 0xFFU);<br>
+=C2=A0 grub_uint32_t csts;<br>
+<br>
+=C2=A0 while (rdy !=3D ((csts =3D ctrl-&gt;reg-&gt;csts) &amp; GRUB_NVME_C=
STS_RDY))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (csts &amp; GRUB_NVME_CSTS_FATAL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;nvme&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;NVMe fatal error during controller shutdown\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (limit_ms &lt; grub_get_time_ms ())<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;nvme&quot;, &quot;NV=
Me timeout waiting for CSTS.RDY\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static int<br>
+grub_nvme_controller_enable (struct grub_nvme_ctrl *ctrl)<br>
+{<br>
+=C2=A0 grub_pci_address_t addr;<br>
+=C2=A0 int rc;<br>
+<br>
+=C2=A0 addr =3D grub_pci_make_address (ctrl-&gt;pci, GRUB_PCI_REG_COMMAND)=
;<br>
+=C2=A0 grub_pci_write_word (addr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_pci_read_word (addr) |<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 GRUB_PCI_COMMAND_BUS_MASTER);<br>
+<br>
+=C2=A0 /* Turn the controller off. */<br>
+=C2=A0 ctrl-&gt;reg-&gt;cc =3D 0;<br>
+=C2=A0 if (nvme_wait_csts_rdy (ctrl, 0))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;NVMe fatal erro=
r during controller shutdown\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 ctrl-&gt;doorbell_stride =3D 4U &lt;&lt; ((ctrl-&gt;reg-&gt;cap &gt=
;&gt; 32) &amp; 0xF);<br>
+<br>
+=C2=A0 rc =3D nvme_init_cq (ctrl, &amp;ctrl-&gt;admin_cq, 1,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB=
_NVME_PAGE_SIZE / sizeof (struct grub_nvme_cqe));<br>
+=C2=A0 if (rc)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 rc =3D nvme_init_sq (ctrl, &amp;ctrl-&gt;admin_sq, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB=
_NVME_PAGE_SIZE / sizeof (struct grub_nvme_sqe),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp=
;ctrl-&gt;admin_cq);<br>
+=C2=A0 if (rc)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_destroy_admin_cq;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 ctrl-&gt;reg-&gt;aqa =3D ctrl-&gt;admin_cq.common.mask &lt;&lt; 16<=
br>
+=C2=A0 =C2=A0 | ctrl-&gt;admin_sq.common.mask;<br>
+<br>
+=C2=A0 ctrl-&gt;reg-&gt;asq =3D (grub_uint32_t) ctrl-&gt;admin_sq.sqe;<br>
+=C2=A0 ctrl-&gt;reg-&gt;acq =3D (grub_uint32_t) ctrl-&gt;admin_cq.cqe;<br>
+<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;=C2=A0 admin submission queue=
: %p\n&quot;, ctrl-&gt;admin_sq.sqe);<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;=C2=A0 admin completion queue=
: %p\n&quot;, ctrl-&gt;admin_cq.cqe);<br>
+<br>
+=C2=A0 ctrl-&gt;reg-&gt;cc =3D GRUB_NVME_CC_EN | (GRUB_NVME_CQE_SIZE_LOG &=
lt;&lt; 20)<br>
+=C2=A0 =C2=A0 | (GRUB_NVME_SQE_SIZE_LOG &lt;&lt; 16 /* IOSQES */ );<br>
+<br>
+=C2=A0 if (nvme_wait_csts_rdy (ctrl, 1))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;NVMe fatal erro=
r while enabling controller\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_destroy_admin_sq;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* The admin queue is set up and the controller is ready. Let&#39;s=
 figure out<br>
+=C2=A0 =C2=A0 =C2=A0what namespaces we have. */<br>
+<br>
+=C2=A0 struct grub_nvme_identify_ctrl *identify =3D nvme_admin_identify_ct=
rl (ctrl);<br>
+<br>
+=C2=A0 if (!identify)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;NVMe couldn&#39=
;t identify controller.\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_destroy_admin_sq;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;NVMe has %u namespace%s.\n&qu=
ot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0identify-&gt;nn, (i=
dentify-&gt;nn =3D=3D 1) ? &quot;&quot; : &quot;s&quot;);<br>
+<br>
+=C2=A0 ctrl-&gt;ns_count =3D identify-&gt;nn;<br>
+=C2=A0 grub_uint8_t mdts =3D identify-&gt;mdts;<br>
+=C2=A0 grub_free (identify);<br>
+<br>
+=C2=A0 if ((ctrl-&gt;ns_count =3D=3D 0) || nvme_create_io_queues (ctrl))<b=
r>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* No point to continue, if the controller says it do=
esn&#39;t have<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0namespaces or we couldn&#39;t create I/O=
 queues. */<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_destroy_admin_sq;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Give the controller a global number */<br>
+=C2=A0 ctrl-&gt;ctrlnum =3D grub_nvme_ctrlcnt++;<br>
+<br>
+=C2=A0 /* Populate namespace IDs */<br>
+=C2=A0 for (grub_uint32_t ns_idx =3D 0; ns_idx &lt; ctrl-&gt;ns_count; ns_=
idx++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 nvme_probe_ns (ctrl, ns_idx, mdts);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;NVMe initialization complete!=
\n&quot;);<br>
+=C2=A0 return 0;<br>
+<br>
+err_destroy_admin_sq:<br>
+=C2=A0 nvme_destroy_sq (&amp;ctrl-&gt;admin_sq);<br>
+err_destroy_admin_cq:<br>
+=C2=A0 nvme_destroy_cq (&amp;ctrl-&gt;admin_cq);<br>
+=C2=A0 return -1;<br>
+}<br>
+<br>
+static int<br>
+grub_nvme_pci_probe (grub_pci_device_t dev, grub_pci_id_t pciid<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 __at=
tribute__((unused)), void *data<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 __at=
tribute__((unused)))<br>
+{<br>
+=C2=A0 grub_pci_address_t addr;<br>
+=C2=A0 grub_uint32_t class, bar, version;<br>
+=C2=A0 struct grub_nvme_reg volatile *reg;<br>
+<br>
+=C2=A0 class =3D grub_pci_read (grub_pci_make_address (dev, GRUB_PCI_REG_C=
LASS));<br>
+=C2=A0 if (class &gt;&gt; 16 !=3D 0x0108)<br>
+=C2=A0 =C2=A0 return 0;<br>
+=C2=A0 if ((class &gt;&gt; 8 &amp; 0xff) !=3D 2)<br>
+=C2=A0 =C2=A0 {=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* as of NVM 1.0e */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;Found incompatb=
le NVMe: prog-if=3D%02x\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0class=
 &gt;&gt; 8 &amp; 0xff);<br>
+=C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 bar =3D<br>
+=C2=A0 =C2=A0 grub_pci_read (grub_pci_make_address (dev, GRUB_PCI_REG_ADDR=
ESS_REG0));<br>
+=C2=A0 reg =3D<br>
+=C2=A0 =C2=A0 grub_pci_device_map_range (dev, bar &amp; GRUB_PCI_ADDR_MEM_=
MASK,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (*reg));<br>
+<br>
+=C2=A0 addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);<br>
+=C2=A0 grub_pci_write_word (addr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_pci_read_word (addr) |<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 GRUB_PCI_COMMAND_MEM_ENABLED);<br>
+<br>
+=C2=A0 version =3D reg-&gt;vs;<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;Found NVMe controller with ve=
rsion %u.%u.%u.\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0version &gt;&gt; 16=
, (version &gt;&gt; 8) &amp; 0xFF, version &amp; 0xFF);<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;=C2=A0 Capabilities %016llx\n=
&quot;, reg-&gt;cap);<br>
+<br>
+=C2=A0 if (~reg-&gt;cap &amp; GRUB_NVME_CAP_CSS_NVME)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;nvme&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot=
;Controller doesn&#39;t speak NVMe command set. Skipping.\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 goto err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 struct grub_nvme_ctrl *ctrl =3D grub_malloc (sizeof (*ctrl));<br>
+=C2=A0 if (!ctrl)<br>
+=C2=A0 =C2=A0 goto err;<br>
+<br>
+=C2=A0 grub_memset (ctrl, 0, sizeof (*ctrl));<br>
+<br>
+=C2=A0 ctrl-&gt;reg =3D reg;<br>
+=C2=A0 ctrl-&gt;pci =3D dev;<br>
+<br>
+=C2=A0 if (grub_nvme_controller_enable (ctrl))<br>
+=C2=A0 =C2=A0 goto err_free_ctrl;<br>
+<br>
+=C2=A0 return 0;<br>
+<br>
+err_free_ctrl:<br>
+=C2=A0 grub_free (ctrl);<br>
+err:<br>
+=C2=A0 grub_dprintf (&quot;nvme&quot;, &quot;Failed to enable NVMe control=
ler.\n&quot;);<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static int<br>
+grub_nvme_iterate (grub_disk_dev_iterate_hook_t hook, void *hook_data,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_p=
ull_t pull)<br>
+{<br>
+=C2=A0 struct grub_nvme_namespace *ns;<br>
+<br>
+=C2=A0 if (pull !=3D GRUB_DISK_PULL_NONE)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 FOR_LIST_ELEMENTS (ns, grub_nvme_namespaces)<br>
+=C2=A0 =C2=A0 if (hook (ns-&gt;devname, hook_data))<br>
+=C2=A0 =C2=A0 return 1;<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_nvme_open (const char *name __attribute ((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_t disk __=
attribute ((unused)))<br>
+{<br>
+=C2=A0 struct grub_nvme_namespace *ns;<br>
+<br>
+=C2=A0 FOR_LIST_ELEMENTS (ns, grub_nvme_namespaces)<br>
+=C2=A0 =C2=A0 if (grub_strcmp (ns-&gt;devname, name) =3D=3D 0)<br>
+=C2=A0 =C2=A0 break;<br>
+<br>
+=C2=A0 if (!ns)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_DEVICE, &quot;can&#39;t =
open device&quot;);<br>
+<br>
+=C2=A0 disk-&gt;total_sectors =3D ns-&gt;lba_count;<br>
+=C2=A0 disk-&gt;max_agglomerate =3D ns-&gt;max_req_size;<br>
+<br>
+=C2=A0 disk-&gt;id =3D ns-&gt;nsnum;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* global id of the namespace */<br>
+<br>
+=C2=A0 disk-&gt;data =3D ns;<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static grub_err_t<br>
+nvme_readwrite (struct grub_nvme_namespace *ns, grub_disk_addr_t sector,<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t num_sec=
tors, char *buf, int write)<br>
+{<br>
+=C2=A0 for (grub_size_t i =3D 0; i &lt; num_sectors;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint16_t blocks_remaining =3D num_sectors - i;<b=
r>
+=C2=A0 =C2=A0 =C2=A0 char *op_buf =3D buf + i * ns-&gt;block_size;<br>
+=C2=A0 =C2=A0 =C2=A0 int blocks =3D<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0nvme_prpl_xfer (ns, sector + i, op_buf, blocks_=
remaining, write);<br>
+=C2=A0 =C2=A0 =C2=A0 if (blocks &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_IO;<br>
+=C2=A0 =C2=A0 =C2=A0 i +=3D blocks;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_nvme_read (grub_disk_t disk, grub_disk_addr_t sector,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t num_sec=
tors, char *buf)<br>
+{<br>
+=C2=A0 return nvme_readwrite ((struct grub_nvme_namespace *) disk-&gt;data=
, sector,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 num_sectors, buf, 0);<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_nvme_write (grub_disk_t disk, grub_disk_addr_t sector,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t num_se=
ctors, const char *buf)<br>
+{<br>
+=C2=A0 return nvme_readwrite ((struct grub_nvme_namespace *) disk-&gt;data=
, sector,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 num_sectors, (char *) buf, 1);<br>
+}<br>
+<br>
+static struct grub_disk_dev grub_nvme_dev =3D {<br>
+=C2=A0 .name =3D &quot;nvme&quot;,<br>
+=C2=A0 .id =3D GRUB_DISK_DEVICE_NVME_ID,<br>
+=C2=A0 .disk_iterate =3D grub_nvme_iterate,<br>
+=C2=A0 .disk_open =3D grub_nvme_open,<br>
+=C2=A0 .disk_read =3D grub_nvme_read,<br>
+=C2=A0 .disk_write =3D grub_nvme_write,<br>
+=C2=A0 .next =3D 0<br>
+};<br>
+<br>
+GRUB_MOD_INIT (nvme)<br>
+{<br>
+=C2=A0 grub_stop_disk_firmware ();<br>
+=C2=A0 grub_pci_iterate (grub_nvme_pci_probe, NULL);<br>
+=C2=A0 grub_disk_dev_register (&amp;grub_nvme_dev);<br>
+}<br>
+<br>
+GRUB_MOD_FINI (nvme)<br>
+{<br>
+=C2=A0 grub_disk_dev_unregister (&amp;grub_nvme_dev);<br>
+}<br>
diff --git a/include/grub/disk.h b/include/grub/disk.h<br>
index fbf23df7f..186e76f0b 100644<br>
--- a/include/grub/disk.h<br>
+++ b/include/grub/disk.h<br>
@@ -52,6 +52,7 @@ enum grub_disk_dev_id<br>
=C2=A0 =C2=A0 =C2=A0GRUB_DISK_DEVICE_UBOOTDISK_ID,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_DISK_DEVICE_XEN,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_DISK_DEVICE_OBDISK_ID,<br>
+=C2=A0 =C2=A0 GRUB_DISK_DEVICE_NVME_ID<br>
=C2=A0 =C2=A0};<br>
<br>
=C2=A0struct grub_disk;<br>
diff --git a/include/grub/nvme.h b/include/grub/nvme.h<br>
new file mode 100644<br>
index 000000000..5f66aa232<br>
--- /dev/null<br>
+++ b/include/grub/nvme.h<br>
@@ -0,0 +1,225 @@<br>
+/* nvme.h - NVMe datastructures and constants */<br>
+/*<br>
+ * Copyright 2017 Amazon.com, Inc. or its affiliates.<br>
+ *<br>
+ * This file may be distributed under the terms of the GNU LGPLv3 license.=
<br>
+ */<br>
+<br>
+#ifndef GRUB_NVME_HEADER<br>
+#define GRUB_NVME_HEADER=C2=A0 1<br>
+<br>
+#include &lt;grub/pci.h&gt;<br>
+#include &lt;grub/types.h&gt;<br>
+<br>
+/* The register file of a NVMe host controller. This struct follows the na=
ming<br>
+=C2=A0 =C2=A0scheme in the NVMe specification. */<br>
+struct grub_nvme_reg<br>
+{<br>
+=C2=A0 grub_uint64_t cap;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* contr=
oller capabilities */<br>
+=C2=A0 grub_uint32_t vs;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* versi=
on */<br>
+=C2=A0 grub_uint32_t intms;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* interrupt =
mask set */<br>
+=C2=A0 grub_uint32_t intmc;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* interrupt =
mask clear */<br>
+=C2=A0 grub_uint32_t cc;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* contr=
oller configuration */<br>
+=C2=A0 grub_uint32_t _res0;<br>
+=C2=A0 grub_uint32_t csts;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* controller=
 status */<br>
+=C2=A0 grub_uint32_t _res1;<br>
+=C2=A0 grub_uint32_t aqa;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* admin=
 queue attributes */<br>
+=C2=A0 grub_uint64_t asq;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* admin=
 submission queue base address */<br>
+=C2=A0 grub_uint64_t acq;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* admin=
 completion queue base address */<br>
+};<br>
+<br>
+/* Submission queue entry */<br>
+struct grub_nvme_sqe<br>
+{<br>
+=C2=A0 union<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 grub_uint32_t dword[16];<br>
+=C2=A0 =C2=A0 struct<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t cdw0;=C2=A0 =C2=A0 =C2=A0 /* Command DW=
ORD 0 */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t nsid;=C2=A0 =C2=A0 =C2=A0 /* Namespace =
ID */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t _res0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t mptr;=C2=A0 =C2=A0 =C2=A0 /* metadata p=
tr */<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t dptr_prp1;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t dptr_prp2;<br>
+=C2=A0 =C2=A0 };<br>
+=C2=A0 };<br>
+};<br>
+<br>
+/* Completion queue entry */<br>
+struct grub_nvme_cqe<br>
+{<br>
+=C2=A0 union<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 grub_uint32_t dword[4];<br>
+=C2=A0 =C2=A0 struct<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t cdw0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t _res0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint16_t sq_head;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint16_t sq_id;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint16_t cid;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint16_t status;<br>
+=C2=A0 =C2=A0 };<br>
+=C2=A0 };<br>
+};<br>
+<br>
+/* The common part of every submission or completion queue. */<br>
+struct grub_nvme_queue<br>
+{<br>
+=C2=A0 grub_uint32_t *dbl;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* doorbell *=
/<br>
+=C2=A0 grub_uint16_t mask;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* length - 1=
 */<br>
+};<br>
+<br>
+struct grub_nvme_cq<br>
+{<br>
+=C2=A0 struct grub_nvme_queue common;<br>
+=C2=A0 struct grub_nvme_cqe *cqe;<br>
+<br>
+=C2=A0 /* We have read upto (but not including) this entry in the queue. *=
/<br>
+=C2=A0 grub_uint16_t head;<br>
+<br>
+=C2=A0 /* The current phase bit the controller uses to indicate that it ha=
s written<br>
+=C2=A0 =C2=A0 =C2=A0a new entry. This is inverted after each wrap. */<br>
+=C2=A0 unsigned phase:1;<br>
+};<br>
+<br>
+struct grub_nvme_sq<br>
+{<br>
+=C2=A0 struct grub_nvme_queue common;<br>
+=C2=A0 struct grub_nvme_sqe *sqe;<br>
+<br>
+=C2=A0 /* Corresponding completion queue. We only support a single SQ per =
CQ. */<br>
+=C2=A0 struct grub_nvme_cq *cq;<br>
+<br>
+=C2=A0 /* The last entry the controller has fetched. */<br>
+=C2=A0 grub_uint16_t head;<br>
+<br>
+=C2=A0 /* The last value we have written to the tail doorbell. */<br>
+=C2=A0 grub_uint16_t tail;<br>
+};<br>
+<br>
+struct grub_nvme_ctrl<br>
+{<br>
+=C2=A0 grub_pci_device_t pci;<br>
+=C2=A0 struct grub_nvme_reg volatile *reg;<br>
+<br>
+=C2=A0 grub_uint32_t ctrlnum;<br>
+<br>
+=C2=A0 grub_uint32_t doorbell_stride;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* in byte=
s */<br>
+<br>
+=C2=A0 struct grub_nvme_sq admin_sq;<br>
+=C2=A0 struct grub_nvme_cq admin_cq;<br>
+<br>
+=C2=A0 grub_uint32_t ns_count;<br>
+<br>
+=C2=A0 struct grub_nvme_sq io_sq;<br>
+=C2=A0 struct grub_nvme_cq io_cq;<br>
+};<br>
+<br>
+struct grub_nvme_namespace<br>
+{<br>
+=C2=A0 struct grub_nvme_namespace *next;<br>
+=C2=A0 struct grub_nvme_namespace **prev;<br>
+<br>
+=C2=A0 char *devname;<br>
+<br>
+=C2=A0 grub_uint32_t nsnum;<br>
+<br>
+=C2=A0 struct grub_nvme_ctrl *ctrl;<br>
+<br>
+=C2=A0 grub_uint32_t ns_id;<br>
+<br>
+=C2=A0 grub_uint64_t lba_count;=C2=A0 =C2=A0 =C2=A0/* The total amount of =
sectors. */<br>
+<br>
+=C2=A0 grub_uint32_t block_size;<br>
+=C2=A0 grub_uint32_t metadata_size;<br>
+=C2=A0 grub_uint32_t max_req_size;<br>
+};<br>
+<br>
+/* Data structures for NVMe admin identify commands */<br>
+<br>
+struct grub_nvme_identify_ctrl<br>
+{<br>
+=C2=A0 grub_uint16_t vid;<br>
+=C2=A0 grub_uint16_t ssvid;<br>
+=C2=A0 char sn[20];<br>
+=C2=A0 char mn[40];<br>
+=C2=A0 char fr[8];<br>
+<br>
+=C2=A0 grub_uint8_t rab;<br>
+=C2=A0 grub_uint8_t ieee[3];<br>
+=C2=A0 grub_uint8_t cmic;<br>
+=C2=A0 grub_uint8_t mdts;<br>
+<br>
+=C2=A0 char _boring[516 - 78];<br>
+<br>
+=C2=A0 grub_uint32_t nn;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* numbe=
r of namespaces */<br>
+};<br>
+<br>
+struct grub_nvme_identify_ns_list<br>
+{<br>
+=C2=A0 grub_uint32_t ns_id[1024];<br>
+};<br>
+<br>
+struct grub_nvme_lba_format<br>
+{<br>
+=C2=A0 grub_uint16_t ms;<br>
+=C2=A0 grub_uint8_t lbads;<br>
+=C2=A0 grub_uint8_t rp;<br>
+};<br>
+<br>
+struct grub_nvme_identify_ns<br>
+{<br>
+=C2=A0 grub_uint64_t nsze;<br>
+=C2=A0 grub_uint64_t ncap;<br>
+=C2=A0 grub_uint64_t nuse;<br>
+=C2=A0 grub_uint8_t nsfeat;<br>
+=C2=A0 grub_uint8_t nlbaf;<br>
+=C2=A0 grub_uint8_t flbas;<br>
+<br>
+=C2=A0 char _boring[128 - 27];<br>
+<br>
+=C2=A0 struct grub_nvme_lba_format lbaf[16];<br>
+};<br>
+<br>
+union nvme_identify<br>
+{<br>
+=C2=A0 struct grub_nvme_identify_ns ns;<br>
+=C2=A0 struct grub_nvme_identify_ctrl ctrl;<br>
+=C2=A0 struct grub_nvme_identify_ns_list ns_list;<br>
+};<br>
+<br>
+/* NVMe constants */<br>
+<br>
+#define GRUB_NVME_CAP_CSS_NVME (1ULL &lt;&lt; 37)<br>
+<br>
+#define GRUB_NVME_CSTS_FATAL=C2=A0 =C2=A0(1U &lt;&lt;=C2=A0 1)<br>
+#define GRUB_NVME_CSTS_RDY=C2=A0 =C2=A0 =C2=A0(1U &lt;&lt;=C2=A0 0)<br>
+<br>
+#define GRUB_NVME_CC_EN=C2=A0 =C2=A0 =C2=A0 =C2=A0 (1U &lt;&lt;=C2=A0 0)<b=
r>
+<br>
+#define GRUB_NVME_SQE_OPC_ADMIN_CREATE_IO_SQ 1U<br>
+#define GRUB_NVME_SQE_OPC_ADMIN_CREATE_IO_CQ 5U<br>
+#define GRUB_NVME_SQE_OPC_ADMIN_IDENTIFY=C2=A0 =C2=A0 =C2=A06U<br>
+<br>
+#define GRUB_NVME_SQE_OPC_IO_WRITE 1U<br>
+#define GRUB_NVME_SQE_OPC_IO_READ=C2=A0 2U<br>
+<br>
+#define GRUB_NVME_ADMIN_IDENTIFY_CNS_ID_NS=C2=A0 =C2=A0 =C2=A0 =C2=A00U<br=
>
+#define GRUB_NVME_ADMIN_IDENTIFY_CNS_ID_CTRL=C2=A0 =C2=A0 =C2=A01U<br>
+#define GRUB_NVME_ADMIN_IDENTIFY_CNS_GET_NS_LIST 2U<br>
+<br>
+#define GRUB_NVME_CQE_DW3_P (1U &lt;&lt; 16)<br>
+<br>
+#define GRUB_NVME_PAGE_SIZE 4096<br>
+#define GRUB_NVME_PAGE_MASK ~(GRUB_NVME_PAGE_SIZE - 1)<br>
+<br>
+/* Length for the queue entries. */<br>
+#define GRUB_NVME_SQE_SIZE_LOG 6<br>
+#define GRUB_NVME_CQE_SIZE_LOG 4<br>
+<br>
+#endif<br>
+<br>
+/* EOF */<br>
-- <br>
2.39.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000db0ddf062460e590--


--===============0424039219295348979==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0424039219295348979==--

