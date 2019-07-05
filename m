Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjNoF-0004TM-QJ
	for mharc-grub-devel@gnu.org; Fri, 05 Jul 2019 08:59:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60631)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dimitri.ledkov@surgut.co.uk>) id 1hjNoA-0004Sy-CX
 for grub-devel@gnu.org; Fri, 05 Jul 2019 08:59:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dimitri.ledkov@surgut.co.uk>) id 1hjNo7-0005eE-19
 for grub-devel@gnu.org; Fri, 05 Jul 2019 08:59:20 -0400
Received: from mail-lf1-f65.google.com ([209.85.167.65]:39774)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1hjNo5-0004sO-0R
 for grub-devel@gnu.org; Fri, 05 Jul 2019 08:59:18 -0400
Received: by mail-lf1-f65.google.com with SMTP id v85so3334909lfa.6
 for <grub-devel@gnu.org>; Fri, 05 Jul 2019 05:59:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=++zoOX8AbnWrIG0V8JqK89jWsFpjxS0sNWEy0GwFvoA=;
 b=KpiI+NBub2SC5noSO454aeBGvbj7z2+mqCr4erLM+w5c2ZEkMq7o78aCEiMpVJu95W
 4KaPENjZwu976t2dDEusfoy41OSF8F/3sFFlTR2qOhcGe7ZFnbCxPE6UOh1GV7MS2tKQ
 KOt1t9hXwhO23oC4uE8qeL5oV9zP9p5rCK8wiWPEcMsRv1fnULR/M3tAJXWnl/aYKGyr
 xxSYafXg4ZVEhvJTpK4NWrg/2HK/wzqzflNp4BJNNmtgZdkgSD1H0BmOcz5GOlWoUB5j
 TxOZKbUfRKeJPkI5RdCPhryzr//WfWat/p1R5X+RqhtlRz9MjnMI6A8oSm95mhe3wUdU
 nTdQ==
X-Gm-Message-State: APjAAAXIwVU7EoWJU2F4TMXmRM6mwDNqlsY4ftpqADJ75lhg7SAarHnj
 rWjsPQBELWgDSyHyPVykH2LiV8LBmLqkmBaOQKj3rQbq
X-Google-Smtp-Source: APXvYqzlLcu4FkYyKncmYU3NAgZBYFhdG/DFz1mUzy2Eh+g+w2Y23fYnkfHRhtCkFjLDM4nGnUDFbgk5V6mzn3OL6Go=
X-Received: by 2002:ac2:4152:: with SMTP id c18mr2044617lfi.144.1562331550424; 
 Fri, 05 Jul 2019 05:59:10 -0700 (PDT)
MIME-Version: 1.0
References: <87ef34zm0i.fsf@gmail.com>
In-Reply-To: <87ef34zm0i.fsf@gmail.com>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Fri, 5 Jul 2019 13:58:59 +0100
Message-ID: <CANBHLUjjJNVFXmPnNkTh9_p+J96_eMAtweM4O=eahj768g96HA@mail.gmail.com>
Subject: Re: [PATCH v7 2/2] Add a module for retrieving SMBIOS information
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: paravoid@debian.org, aarch64-laptops@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.85.167.65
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
X-List-Received-Date: Fri, 05 Jul 2019 12:59:23 -0000

On Fri, 5 Jul 2019 at 13:48, David Michael <fedora.dm0@gmail.com> wrote:
>
> The following are two use cases from Rajat Jain <rajatjain@juniper.net>:
>
> 1) We have a board that boots Linux and this board itself can be plugged =
into one of different chassis types. We need to pass different parameters t=
o the kernel based on the "CHASSIS_TYPE" information that is passed by the =
bios in the DMI / SMBIOS tables.
>
> 2) We may have a USB stick that can go into multiple boards, and the exac=
t kernel to be loaded depends on the machine information (PRODUCT_NAME etc)=
 passed via the DMI.
>
> Signed-off-by: David Michael <fedora.dm0@gmail.com>
>

Another use case is aarch64 laptops effort. We have the same kernel,
and the same image bootable and usable across 4 different laptop
models, with the only difference between them being the DTB to load.
I was looking at how I can distinguish between the four models and
automatically pick the right dtb. I did see these patches and was very
sad when I found out that they didn't get merged.

Thank you for rebasing these on top of v2.04. I will try to cherrypick
them on top of Debian's experimental 2.04 grub and try to build an
installer "that just boots" without requiring users to pick a
particular dtb menuentry by hand. There are only dtbs in these images,
and only one right one for each model.

(Post install, we have flash-kernel mechanisms to continuously flash
and use the right dtb, this is needed for the installer's grub to be
able to detect models and thus boot the right dtb)

Whilst these laptops might become dtb-free in the future, I expect new
hardware to come out which would need dtb picker based on SMBIOS info
again.

--=20
Regards,

Dimitri.

