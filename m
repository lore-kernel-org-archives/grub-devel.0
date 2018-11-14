Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMwrf-0006Hn-HS
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:13:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48609)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwq4-0005WC-7y
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwq2-0006Nc-AE
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:20 -0500
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:33600)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gMwq0-0006K4-Bg
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:16 -0500
Received: by mail-ed1-x541.google.com with SMTP id r27so11007739eda.0
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 07:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=bQLr1ZX4jFE6I0DK5zeA8OtWKQbG/hnPcb2luPHlSw4=;
	b=OIXRvcCC82iRaEtz/RGizRwT6v5HR+EMyCd4/Mpo0KvqAunFVgm115abNxld/FaAOz
	qKXS0Mo6QZ9otnxAjSMvnitpxbpFRhXBIkEmffo7SThhhi8S7NvAVYbG3m78sEl8BEQt
	kA/zFZKI7YV/ClatZ7qgGWVlrxMgEg5Trh6Nlh5Zf3Cdiv8KCNM5DMru1dq2dXnGKTaZ
	KWTKzNs6UOOXH2QrLv68ooIm7S8iem4iXcW0VA9ScBl8qtEteloB2WIm+/43wXFIHMTt
	SUXeQiwYNSA1gdIimFcnTnRJcRVjWUuhbv32PpIeEESZhYlEBg65OH5RI1YKvGPlMiya
	TGTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=bQLr1ZX4jFE6I0DK5zeA8OtWKQbG/hnPcb2luPHlSw4=;
	b=UP64XsrFQFVzWXSz3SIWRu6U1NZ0Pb2KqjZo1gJzIebxyeTXnzntZoxm4tjjStCkjR
	I4PWDx+v+FN7/atd7eIjM5QVnpji9VhVSprAUX9D+3Km8kIPUwcg0QcK2jlMdNjm5vS1
	N7n12jWfri24V54oXAJr3YnE1tuLnq3yb40x1H6JzGSNKcnEBrLwSKPqnCbmTjNvvC08
	+qgmSFwN5y0y4ePfuZv31LxjJPTTweq2pPlvRpmKxRa6zZv1fFWwAvbSFfhxpA0Pvcng
	Nm68zBe5f0H4y0dpoZiWU4S2vcGzXtKJndVVJf9Wmo0MdMQgDXezni0rhN2qkFTAgZG3
	EElw==
X-Gm-Message-State: AGRZ1gKIBXDikhs+lj+6CjbsFhGZ3H+VuRQX2yxX7WGS34S7kz4qQuEi
	7huq+NeqahbOwsZDlmTFTIBLpWHiC9exGnMSu0E=
X-Google-Smtp-Source: AJdET5cSrUrdad6tBmY6ElpQ4V8n6Wi4Wsg6Y//wbLZ1hdzaoc9D1F8VaWdkl5Vty4aP7wwmtQkbMyNLNL4Dcx7bCd8=
X-Received: by 2002:a17:906:7c52:: with SMTP id
	g18-v6mr2271221ejp.77.1542208333670; 
	Wed, 14 Nov 2018 07:12:13 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-2-agraf@suse.de>
In-Reply-To: <20181114131138.43713-2-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Wed, 14 Nov 2018 23:12:01 +0800
Message-ID: <CAEUhbmW_ufCD27se-HM_ScjPzy3u31pbAZp4hZRTb=ApBvzqDg@mail.gmail.com>
Subject: Re: [PATCH v2 01/10] efi: Rename armxx to arch
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org, pjones@redhat.com, 
	paul.walmsley@sifive.com, david.abdurachmanov@gmail.com,
	atish.patra@wdc.com, 
	schwab@suse.de, mchang@suse.com, Alistair.Francis@wdc.com, 
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>, greentime@andestech.com, 
	rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
X-Mailman-Approved-At: Wed, 14 Nov 2018 10:13:56 -0500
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
X-List-Received-Date: Wed, 14 Nov 2018 15:12:21 -0000

On Wed, Nov 14, 2018 at 9:11 PM Alexander Graf <agraf@suse.de> wrote:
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
Tested via 'bootefi' command from U-Boot on QEMU riscv64
Tested-by: Bin Meng <bmeng.cn@gmail.com>

