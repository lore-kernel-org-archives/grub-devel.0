Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOLam-00046U-PE
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53450)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLak-0003rd-B8
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLS5-0002LA-Lt
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:22 -0500
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:37213)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gOLS4-0002Hv-1I
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:20 -0500
Received: by mail-ed1-x543.google.com with SMTP id h15so18284797edb.4
	for <grub-devel@gnu.org>; Sun, 18 Nov 2018 03:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=RffDeaml2zNEqrhwmWh/b7zuhQ93mDBEjvQ123oWNsM=;
	b=KBed5yHFdD6D1iu64lwQoKhshWYFZdJyS0XIzXKhWFjXEMBM78JNxL1SGdv+5U5G8S
	N3JgeSRycpw+c4ESQdfeLNVMLHcu9G8sx83BmMr5wQi2RvTYPqlCJ5XJe3PE+V+QMdGo
	V6ddyLri4fN8Q9hUbF+cxIFcjEFrCNr1bpmOAPsHOyL4LH0nnfsJCMrKsdUOMbJAYPl5
	CXvpqFfKG2Ak6/mjHkDP8tDBIK/pc0rszsFjBehLI4t3an2K72Gxjo6GrTBvOyh9PB7G
	B/8RtIjPKejcv4HT8wYEmUAvfgSKjYzdVPEmYJlB463nVLiwI/R4/V/y0pX92P+MnkGC
	Oi1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=RffDeaml2zNEqrhwmWh/b7zuhQ93mDBEjvQ123oWNsM=;
	b=N/Ym26slBMZgkp5KXkCK8a+z+xKUhOiLZjcIhUC3yFrixupAgXMug8rtRUi4s4GA+m
	NYA0l3cdxxZkCpA6iyZp3asRK4DIXmfAHOw4x78IJZPb/p0H9jg/wCpJ7oPvmn+5OgV+
	Ifu7gzfete1TOqiXpd6h54LThHY+pp9h2Aqg5yJkWs6p453cSmGuGTBOKAl/sUYY15NV
	M/PSyULvE0OqTy2Wkwa3HYob47quaIfbG7mrW2xuCWkomc+oAULrqgyUU+tgpIeF4g98
	R7lo6XA88osT2W31Y5jqZuaF+jyaueZakWJPfOnLcrZuBVUPH/8yJx9NQf4RDbh933cH
	lwoA==
X-Gm-Message-State: AGRZ1gLXO+9kkqlsJY1G6jhS8s3ndjs5eSpPrxHHZlPDabJ2feYreW88
	PzULqbNcBjY05pZyf7OXgRBlJnoZcgMXUcALGoo=
X-Google-Smtp-Source: AJdET5d2DU5vV3rkBpxniUtGeOgoAJLunpXo/VVjixWX+1m0xXgF/7JIavuh6D3P9ziieCNrtRp2jSswy7l0PXMpFuI=
X-Received: by 2002:a50:de47:: with SMTP id
	a7-v6mr16063055edl.245.1542541278171; 
	Sun, 18 Nov 2018 03:41:18 -0800 (PST)
MIME-Version: 1.0
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-2-agraf@suse.de>
In-Reply-To: <20181114172739.51640-2-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Sun, 18 Nov 2018 19:41:06 +0800
Message-ID: <CAEUhbmUnkgLGCpCU=j0X5zst8StWoQvQ_HzykiVyCV_-Pv4-LQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/10] efi: Rename armxx to arch
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	pjones@redhat.com, paul.walmsley@sifive.com,
	David Abdurachmanov <david.abdurachmanov@gmail.com>, 
	atish.patra@wdc.com, schwab@suse.de, mchang@suse.com, 
	Alistair.Francis@wdc.com, Lukas Auer <lukas.auer@aisec.fraunhofer.de>, 
	greentime@andestech.com, rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::543
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 18 Nov 2018 11:50:19 -0000

On Thu, Nov 15, 2018 at 1:27 AM Alexander Graf <agraf@suse.de> wrote:
>
> Some architectures want to boot Linux as plain UEFI binary. Today that
> really only encompasses ARM and AArch64, but going forward more
> architectures may adopt that model.
>
> So rename our internal API accordingly.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Acked-by: Leif Lindholm <leif.lindholm@linaro.org>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  grub-core/loader/arm64/linux.c    | 10 +++++-----
>  grub-core/loader/arm64/xen_boot.c |  6 +++---
>  include/grub/arm/linux.h          |  2 +-
>  include/grub/arm64/linux.h        |  2 +-
>  include/grub/efi/efi.h            |  4 ++--
>  5 files changed, 12 insertions(+), 12 deletions(-)
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested-by: Bin Meng <bmeng.cn@gmail.com>

