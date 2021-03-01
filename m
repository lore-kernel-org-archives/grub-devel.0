Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lGnPL-0007x4-I3
	for mharc-grub-devel@gnu.org; Mon, 01 Mar 2021 13:36:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60916)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lGnPJ-0007wp-SD
 for grub-devel@gnu.org; Mon, 01 Mar 2021 13:36:37 -0500
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a]:46244)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lGnPG-0002GA-Rn
 for grub-devel@gnu.org; Mon, 01 Mar 2021 13:36:37 -0500
Received: by mail-qt1-x82a.google.com with SMTP id o1so8365728qta.13
 for <grub-devel@gnu.org>; Mon, 01 Mar 2021 10:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=U1gY3ydTB/diIKtlkLZK9liv6DDIxbsqNoEwf/9gUSM=;
 b=AtdVT1PiQdfv3Vq4JkPU0SEwBgTD7vT6dHDUZsUH4k1+T5HtHKLyFaUCbLQRM28DDp
 I2Vu+B10o5I3zEU6h7ajr3qTzkgOy/MBMbFytgVZnINM69Fa+dpuJ/rebpQOln8jsrm+
 1pPeMi89ca3mM25AXYwSwsH89Mk3HrCn5EWE7AxpMvaRH1X4SwxR9o332fHFnf0C6+fQ
 5ZeS1BxWCpQfMPE+vsPGAQyXgnb9yFAOIAT7rBmRccYzG5DRe5m99J6FWF3iVe8FBtES
 LvAYs3tloKRLdeeb5B5I7yKlqf9nBuAXJiGM8inNhgW7fpikCGGk5Nzop6AZeTcwXOGz
 ifVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=U1gY3ydTB/diIKtlkLZK9liv6DDIxbsqNoEwf/9gUSM=;
 b=IlIgNKHuyP907bFZbAbiu0aADSfIaHKcMJxHoU65XCkz8+c2Bw3NvFgM5f3/nW4oqo
 hK5URQSCe1qxsexKAWunfC8FcOFL+iaY1G+gr87UjdbUPtHP1w3VNdslZ/qnSxsDCQdK
 UYTdwYJu3yiR8fTOOt7K37OMc59wkcDFguJWfwI9ZynxTwvdkh617l8gwuN7wonowIzf
 runVyiGr2st15LBFhP9Kzvrxna+dxczWVIwC9ZEH8/fNmwI0oulZCQg++IjrUlUkOElI
 B1lTRXccb6V4mojNMzWohrRpViX5W4Mt8xY9djTKFwXP61ua0gR/HO73u1KY+R3YS5kX
 AN1A==
X-Gm-Message-State: AOAM533OEoqKv1B0b7/E7qNcbj4KuHTgLHI64EGb2EYQlKgF09bGBDRH
 6IJ2Zc2ePSHcSo2Onfo9tZ32Ug==
X-Google-Smtp-Source: ABdhPJzWFrkiePmIs0HjbDns9EIVHgD8GYxTMDyfJ0wAOTXh+BX0p++ZUQPX4k/S3Pk71i161Rasww==
X-Received: by 2002:ac8:6a13:: with SMTP id t19mr14292470qtr.364.1614623793490; 
 Mon, 01 Mar 2021 10:36:33 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:57c7:ea1a:8e56:b1ea])
 by smtp.gmail.com with ESMTPSA id u1sm11413844qkd.13.2021.03.01.10.36.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Mar 2021 10:36:33 -0800 (PST)
Date: Mon, 1 Mar 2021 12:36:26 -0600
From: Glenn Washburn <development@efficientek.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH] disk/pata: Prepend log message with PATA
Message-ID: <20210301123626.29012846@crass-HP-ZBook-15-G2>
In-Reply-To: <20210301124306.145862-1-pmenzel@molgen.mpg.de>
References: <20210301124306.145862-1-pmenzel@molgen.mpg.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 01 Mar 2021 18:36:38 -0000

On Mon,  1 Mar 2021 13:43:06 +0100
Paul Menzel <pmenzel@molgen.mpg.de> wrote:

> Seeing
>=20
>     no device connected
>=20
> it=E2=80=99s not clear, what component this belongs to. So prepend it to =
log:
>=20
>     PATA: no device connected

I ran in to this just several days ago in the ehci_test, which may be
unrelated to how its showing up for you. The ehci_test runs the
"nativedisk" command to pull in the ehci module, but this also loads
the pata module and others. Without looking much further, I'm thinking
the pata module is printing that message when no pata disks are found.
There's only a usb mass storage disk and ATAPI(?) cdrom configured in
qemu.

So in addition to this patch, it would be nice to not have the pata
module print that message when no devices are found. Perhaps a
grub_dprintf would be better.

Glenn

Reviewed-by: Glenn Washburn <development@efficientek.com>

> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>  grub-core/disk/pata.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/grub-core/disk/pata.c b/grub-core/disk/pata.c
> index 23eef2be1..f9a3d3132 100644
> --- a/grub-core/disk/pata.c
> +++ b/grub-core/disk/pata.c
> @@ -294,7 +294,7 @@ check_device (struct grub_pata_device *dev)
>    grub_uint8_t sec =3D grub_pata_regget (dev, GRUB_ATA_REG_SECTORS);
>    grub_dprintf ("ata", "sectors=3D0x%x\n", sec);
>    if (sec !=3D 0x5A)
> -    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "no device
> connected");
> +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "PATA: no device
> connected");=20
>    /* The above test may detect a second (slave) device
>       connected to a SATA controller which supports only one

