Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDoRm-0003H2-K8
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2019 06:57:46 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54047)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDoRi-0003G2-FK
	for grub-devel@gnu.org; Tue, 09 Apr 2019 06:57:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDoRh-0005kg-Ch
	for grub-devel@gnu.org; Tue, 09 Apr 2019 06:57:42 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:33013)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hDoRh-0005kI-2F
	for grub-devel@gnu.org; Tue, 09 Apr 2019 06:57:41 -0400
Received: by mail-ed1-x543.google.com with SMTP id b8so1012267edq.0
	for <grub-devel@gnu.org>; Tue, 09 Apr 2019 03:57:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=UMg1iScfzJtls/kg7BKmR4QeqLCccQXEYq95JUByPYc=;
	b=EG430smWVxdk7vqs0cM4N3KxRHFdRg2Hjt0SDP5mGGayuf95M+ji+YTG39A0O1NY3m
	Au45Qij+WZgDjlMmMNkQq9odv3GjY9WPs450q7um0PPhtHXhst4V8B1BFvV4WbVK7mjq
	rgIfRxj4SICTtwAjLTDlrkRaU0G7gNkgn0qohHMhcwlPwlkIZ5xuOycpX72G8aWNN2M0
	svoT/EZ7jbBVMMPHmticBhsKeVbc3S/9is/sNovwFckSST7xC2OaaJJkRZbjKcxeLwuK
	x0QXFkWx0l3Q3VKQsIZKo37BMS1M8GXyOO8qydg/PVOaUai98T0RWUS1G7x/OmEKWL53
	9GKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=UMg1iScfzJtls/kg7BKmR4QeqLCccQXEYq95JUByPYc=;
	b=uh3vG3qu84zTJP6MQgOgMX1bZrbsJQ3IVqjKvCcF+mViMVKFJrbiqz9OmkIqxzYSgo
	EbQlsnYP7ZBxIe/iPIaWzMx8MacZNBf+XHn2vMmDsd61JdoqBd6HRU+6ZmfCSN4jX7Ud
	vXOYjlL+5dIVSGwxlB2gGX84QLn7S+v/D7onv2XnErMs60L/Cqd8itR9eauVFT9rRuMr
	aYKjvH+xSdgMq5DJqGqYxmVVdsno+zb106T6z25/xnscZ+1GwhOXF1CNv2JfiHX1gj4N
	toYXvJnw9vhgfqAi4ZIWiJQ+FuxKn+mH49c2RKA8uT5V3h2pGRHUferLpWSq3XeX0kAV
	h1cQ==
X-Gm-Message-State: APjAAAWReZ5/pmHbBq8AY0jOkfB3KQm0cn0t5jEGdTz0aELFmIeRAr8I
	z9CBaPDpg/m0VVCb2BeDRR/wqQ2sMZB9rBg+++Q10fe8NRv8oA==
X-Google-Smtp-Source: APXvYqxiHX1tJ64YAdq0qBbXg+bvDcC8ryH5WX7m786qCaaMY/xlsyE2e19CcN4YEwfHqcKkO8KVWRlsNKk9ux0J2mM=
X-Received: by 2002:a17:906:4058:: with SMTP id
	y24mr20338732ejj.20.1554807459511; 
	Tue, 09 Apr 2019 03:57:39 -0700 (PDT)
MIME-Version: 1.0
References: <20190409104659.4125-1-mchang@suse.com>
In-Reply-To: <20190409104659.4125-1-mchang@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 9 Apr 2019 20:57:25 +1000
Message-ID: <CAEaD8JO1_=HvYth5MCJdkMrzjVCfD_7UtDnQaQEcSti8j+bSyg@mail.gmail.com>
Subject: Re: [PATCH 0/8] fix gcc9 build with -Werror=address-of-packed-member
To: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 09 Apr 2019 10:57:45 -0000

On Tue, Apr 9, 2019 at 8:48 PM Michael Chang <mchang@suse.com> wrote:
>
> This patch set attempts to resolve the build failure in openSUSE build
> service equipped with new gcc 9 compiler, which has added a new warning
> flag -Waddress-of-packed-member.
>
> The new warning performs the check for taking the address of packed
> member directly to a pointer variable with higher alignment requirement
> and the outcome is risky to memory alignment fault on some architecture
> when deferencing it.
The problem here is that there is no way to tell the compiler to
create a structure without padding but a pointer to which is aligned.
This is very common in GRUB. Consider a struct like following:
grub_uint16_t a;
grub_uint32_t b;
grub_uint16_t c[40];

This needs packed attribute as otherwise compiler will insert a
padding before b. Yet c is guaranteed to be aligned if the pointer to
the structure is aligned.
>
> Please help to review.
>
> Thanks.
>
> Michael Chang (8):
>   cpio: fix gcc9 error address-of-packed-member
>   jfs: fix gcc9 error address-of-packed-member
>   hfs: fix gcc9 error address-of-packed-member
>   hfsplus: fix gcc9 error address-of-packed-member
>   acpi: fix gcc9 error address-of-packed-member
>   usbtest: fix gcc9 error address-of-packed-member
>   chainloader: fix gcc9 error address-of-packed-member
>   efi: fix gcc9 error address-of-packed-member
>
>  grub-core/commands/usbtest.c       | 13 ++++++++-
>  grub-core/fs/cpio.c                |  5 ++--
>  grub-core/fs/cpio_be.c             |  5 ++--
>  grub-core/fs/hfsplus.c             | 57 ++++++++++++++++++++++++++------------
>  grub-core/fs/jfs.c                 |  5 ++--
>  grub-core/kern/efi/efi.c           | 27 ++++++++++++++++--
>  grub-core/loader/efi/chainloader.c | 12 ++++++--
>  include/grub/acpi.h                |  2 +-
>  include/grub/hfs.h                 |  2 +-
>  9 files changed, 96 insertions(+), 32 deletions(-)
>
> --
> 2.16.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

