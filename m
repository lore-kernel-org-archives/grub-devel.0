Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gOLah-00043W-HQ
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53465)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLad-0003rg-ET
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:50:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gOLSC-00032f-QI
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:29 -0500
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:34136)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gOLSC-0002xq-KS
	for grub-devel@gnu.org; Sun, 18 Nov 2018 06:41:28 -0500
Received: by mail-ed1-x543.google.com with SMTP id b3so365587ede.1
	for <grub-devel@gnu.org>; Sun, 18 Nov 2018 03:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=DdfQXSzuLY5G6aKxCsSBpv2apmJP+WubXKzjiCsFpIE=;
	b=gMe0GXOcjNfXriCuYB7Bwhn2r1/kwB1kZNoI31m1TCHJV8S59xnL6o1mColOfBLSbc
	4tOCXVWwAYCS/Vitg05YscgpQnmID/tuu+9TUPMF3lMrsoupAiNG/CjQrfsu/4jEJ+uI
	1dNBq/8/cEt6EQIomCRN4qy2LHSbrKV1W3c5uBpNPPAx8aV4BmFwftHJFC52lq6XfrhC
	ixOqUHch7tim7tVeSmitcYS4ozfPXsqjZxFTOryDDdITefBe6t+qw4Vo7uNo+pMupEO0
	tmlno7SCkbjhReyqKjYZNza2g3scUlM83D+nvBLDhYRQfwxXVPT1L5vx7X3uVeRcDcfw
	46Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=DdfQXSzuLY5G6aKxCsSBpv2apmJP+WubXKzjiCsFpIE=;
	b=mtd7/Q0/vIBHuQlMxuN842ZeIqE9E/9nsAQ8FXcERsIfOTO54cpeySR+IW+2+3qN9p
	zYC9Xmxc7osAaP/Zx458MFXt+bBoXfG3YLuNVgURzxnb72L5hFNFdmWJwaRMzHvAlX0Q
	9AzQzF7QHk4E46is1/6wT+A9GCwe3fZkxn2hb27YYf/fkqCfY1WKdP3/GsbrGv+ObVKw
	safkrz+7lulIaxoQ/MKtd0+ClglqBHYMAgMhlchnwre21qGEX6fr//RV+z3in5XANKml
	fJ8zOQWHgLBvqNgi2v5SRCF5bqbxJbYVqBPzD8MRCcX0hOX6j4zwuHyJyBFU4lBBDpgl
	GbiA==
X-Gm-Message-State: AGRZ1gK4kM0ycnm0qAAVI8z6pID9LK59ArHiriiYmCdrQGsJLidfuO3f
	+N/TGda3tbL2NY2vSOWq+jlxYV8ZdKkon0ry+Dc=
X-Google-Smtp-Source: AJdET5eXXpNz+hdTy9oq5ZR9ijCKcpK7MsFr/74/SGt4nIcnj+3r1njBYKgsJtrPXh1duO3Ec0sYMq+kJw0XgNitgh0=
X-Received: by 2002:a05:6402:1347:: with SMTP id
	y7mr16435981edw.114.1542541287376; 
	Sun, 18 Nov 2018 03:41:27 -0800 (PST)
MIME-Version: 1.0
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-5-agraf@suse.de>
In-Reply-To: <20181114172739.51640-5-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Sun, 18 Nov 2018 19:41:15 +0800
Message-ID: <CAEUhbmWuT9C3o7qTg4MUtMO1UxF7o1yTb98P+OPzK343_Vhsww@mail.gmail.com>
Subject: Re: [PATCH v3 04/10] RISC-V: Add setjmp implementation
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
X-List-Received-Date: Sun, 18 Nov 2018 11:50:14 -0000

On Thu, Nov 15, 2018 at 1:27 AM Alexander Graf <agraf@suse.de> wrote:
>
> This patch adds a 32/64 capable setjmp implementation for RISC-V.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  grub-core/lib/riscv/setjmp.S  | 82 +++++++++++++++++++++++++++++++++++++++++++
>  include/grub/riscv32/setjmp.h | 27 ++++++++++++++
>  include/grub/riscv64/setjmp.h | 27 ++++++++++++++
>  3 files changed, 136 insertions(+)
>  create mode 100644 grub-core/lib/riscv/setjmp.S
>  create mode 100644 include/grub/riscv32/setjmp.h
>  create mode 100644 include/grub/riscv64/setjmp.h
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested-by: Bin Meng <bmeng.cn@gmail.com>

