Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMwrf-0006I2-Q4
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:13:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49046)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqr-0005lS-2U
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:13:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqp-0007Xp-Nw
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:13:08 -0500
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:37568)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gMwqp-0007Vi-GE
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:13:07 -0500
Received: by mail-ed1-x544.google.com with SMTP id h15so9173439edb.4
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 07:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=IRBzgNFEv+0xCUiAk68MuHYFd8U+/Vq2SD3z/N6WRPo=;
	b=RVqJwukTRMoRuI7/V6F52IBVyamrD84QRQH0BRCCaPuZkVZBqQcxK5PYYAGink86z7
	h7BwXmRAFd5ETCKUrC8df10cV58vcarSW5ITyQQBbesQ8Wzu2Prtumt2JIeWZoXulS1O
	l2iuZm/o7C09VgDHTdpmOisLhO43dAKkjjnhveYUdTLgyXYnGGF+R9JjKZOfF/uoGBVG
	TD9RUwrL2t8lgZW++/sRNRrcBBgT/8sj7Qnh5/Dbv4ctYnAaV0ETCsRCrHOLXBqbgfM6
	8LBI3haeD4XWwD6eB0X5LyDRitx/HOg4Zj0BuvYKn1cHlbzjwIek11z4Q9eI+371+HFJ
	ZWAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=IRBzgNFEv+0xCUiAk68MuHYFd8U+/Vq2SD3z/N6WRPo=;
	b=eer1VhZQr2Eh4vQ3R6IgkNJt6gdfkIPthCH+Hl9cJeHWFfDqobQwci++xmaZONiSnb
	Npen0iwSjtusPZGcJedplo3imS5wzv6mCv1qUfGQg2iiNznKymG6ZP999K2NEdqW35am
	K3n377M/s5CYh/xY1DD0CpptuvUZPIq929ZwtoTumYD7y5d9WePRHVUJ+DUK1IULKfwh
	FhrhUmUdROtR4Wpftp5dmp6/Xp6LONIPSUe2EBXJOJlR9Y6AJeQ9d2/IOZThBsRqgwmY
	ALRwjX2PUFeO4Vj8299008j1eTfjX1VYEQIek3DDvEQZ1sB+Qz1iTinU/JfKTum3UkDY
	5aXQ==
X-Gm-Message-State: AGRZ1gIgWsAQ6++yP6Q6Xu9I6XOkOqV/2Sq82rMd3ZCgsUous5sDMtaq
	eWtfFPHmtGJ7ZvyZv/xqf2LauVVigftZy80V7hM=
X-Google-Smtp-Source: AJdET5egpFyalc1HsmXxAHmIJnwlPg4zYs2Nf2XzPTLqAWU+27alqUKnsIUlvdWFg/Y4SSOftisx/A/iFd9a+VtKbmQ=
X-Received: by 2002:a05:6402:1347:: with SMTP id
	y7mr2540787edw.114.1542208386245; 
	Wed, 14 Nov 2018 07:13:06 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-10-agraf@suse.de>
In-Reply-To: <20181114131138.43713-10-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Wed, 14 Nov 2018 23:12:54 +0800
Message-ID: <CAEUhbmV6GUGRWthdmC7Cv4V2F0Eo3eODejx82VuSOV0w-dhB6Q@mail.gmail.com>
Subject: Re: [PATCH v2 09/10] RISC-V: Add to build system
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
X-Received-From: 2a00:1450:4864:20::544
X-Mailman-Approved-At: Wed, 14 Nov 2018 10:13:57 -0500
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
X-List-Received-Date: Wed, 14 Nov 2018 15:13:09 -0000

Hi Alex,

On Wed, Nov 14, 2018 at 9:11 PM Alexander Graf <agraf@suse.de> wrote:
>
> This patch adds support for RISC-V to the grub build system. With this
> patch, I can successfully build grub on RISC-V as a UEFI application.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  configure.ac                 | 28 ++++++++++++++++++++++++++--
>  gentpl.py                    |  9 ++++++---
>  grub-core/Makefile.am        | 12 ++++++++++++
>  grub-core/Makefile.core.def  | 29 +++++++++++++++++++++++++++++
>  grub-core/commands/file.c    | 14 +++++++++++++-
>  grub-core/kern/compiler-rt.c |  3 ++-
>  grub-core/kern/efi/mm.c      |  2 +-
>  grub-core/kern/emu/cache.c   |  6 ++++++
>  grub-core/kern/emu/cache_s.S |  1 +
>  grub-core/kern/emu/lite.c    |  2 ++
>  grub-core/lib/efi/halt.c     |  3 ++-
>  grub-core/lib/setjmp.S       |  2 ++
>  include/grub/compiler-rt.h   |  6 ++++--
>  include/grub/efi/api.h       |  3 ++-
>  include/grub/efi/efi.h       |  2 +-
>  include/grub/util/install.h  |  2 ++
>  util/grub-install-common.c   |  2 ++
>  util/grub-install.c          | 28 ++++++++++++++++++++++++++++
>  util/grub-mknetdir.c         |  4 +++-
>  util/grub-mkrescue.c         | 16 +++++++++++++++-
>  util/mkimage.c               | 32 ++++++++++++++++++++++++++++++++
>  21 files changed, 191 insertions(+), 15 deletions(-)
>

This patch currently does not handle the following configuration:

- use riscv32-* toolchain to build riscv64 target (-m64 required)
- use riscv64-* toolchain to build riscv32 target (-m32 required)

Can you please add the missing bits in configure.ac?

Regards,
Bin

