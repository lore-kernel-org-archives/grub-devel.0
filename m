Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hxKJa-0003BH-HG
	for mharc-grub-devel@gnu.org; Mon, 12 Aug 2019 20:05:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36577)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <chris@colorremedies.com>) id 1hxKJY-0003BB-9f
 for grub-devel@gnu.org; Mon, 12 Aug 2019 20:05:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <chris@colorremedies.com>) id 1hxKJX-0007kF-Bt
 for grub-devel@gnu.org; Mon, 12 Aug 2019 20:05:24 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b]:41965)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <chris@colorremedies.com>)
 id 1hxKJX-0007jf-0C
 for grub-devel@gnu.org; Mon, 12 Aug 2019 20:05:23 -0400
Received: by mail-wr1-x42b.google.com with SMTP id j16so3848034wrr.8
 for <grub-devel@gnu.org>; Mon, 12 Aug 2019 17:05:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=+S7YFz/4C9tEgJYO0K1o8igEk/UkxTs2elKkZ5QKXS0=;
 b=nmSqpexCDVH1NFAAmGyFNVbDfXCS4fHb+Zd5rVewhmSvLbZ3sN/tAzFZtMwZuamdSf
 Fxjri4U+7PevQTmL6gtYX1gBb0YY/XyHP48RW7oqNaxbqt1M1hvrz4dOpXzLaiPI4+5R
 itS+ZkDSOQpSzGso3bvFstLBNdL0Hfu+TFlk8pISMy/psWJPKyLzID9+axKzkUdcoA7Q
 e1H3khvd7f72u3rTtdgUP5P+WOw4X21yrek8+yeKPS+easntWVSM9LTQtbUalt7t32TF
 KwMzmpBZ1DyUDX4H0BHCGQzQCRIeTmIOgfM0oCndQecu+Il8+waCXW/GYwOypuhkWae4
 rTYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=+S7YFz/4C9tEgJYO0K1o8igEk/UkxTs2elKkZ5QKXS0=;
 b=C/yOIuLy3xymmqHFpHHkICa3xKo8bu4Ux2d8yfqAqLCJK+xyp1iOT48IJPnQ3j9kdt
 q8ABxkfhKYdryiO/DEeiCclXtOrJIDbU2rXqhGyfFqd5zpt+2w+JaZ+YhgKTqPdX3kjl
 WGJqejLxVjrqcx/laiB/2S1i6wOfE7nbP5vRunufMawcmZN3GelPob9zSdd6O8++lAwU
 q+xinY0e+GJWATVdc0ICRXz+aNF58BtU+hVABjiFst0FghHqdHgi88CjDGqX/siw7xI1
 cs2lrh4VctytQmZQqLw79oczEgdahP+dq22+W8HkyTkln7DHFiQuYn/sf2g/BpTr32R5
 SBQA==
X-Gm-Message-State: APjAAAWIYPgMxPWOSePx8mERtzIlV/gN8tlrfOWd8eznGRiVbbBvqPIc
 qD7HfAftHxoOiX+Y3juzkohS6YhDkHCZHWwVlncp96P/oUo=
X-Google-Smtp-Source: APXvYqyu4OUuT/t4ax91R98JfPOe0iz2uhp/eW/UKzj4s7QQ4nWWXkcJs2vfMur0v88AdazR4q75SIZLMrPQVJRsM4s=
X-Received: by 2002:a5d:4403:: with SMTP id z3mr44274228wrq.29.1565654720789; 
 Mon, 12 Aug 2019 17:05:20 -0700 (PDT)
MIME-Version: 1.0
References: <4cad5943.5a92.16c40c9326f.Coremail.zhang_uestc1@163.com>
 <20190731145939.ppxoyjlu7kk6jfhv@csclub.uwaterloo.ca>
 <CAEaD8JP7GVordB-QE9TfpZYv=2TZCHAMCdwq5WRJcy3ZWAP=qw@mail.gmail.com>
In-Reply-To: <CAEaD8JP7GVordB-QE9TfpZYv=2TZCHAMCdwq5WRJcy3ZWAP=qw@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Mon, 12 Aug 2019 18:05:09 -0600
Message-ID: <CAJCQCtT1gkkTs=37HzzWU4FKL+US7mwHiRuEA1d-HdvUgqcwhA@mail.gmail.com>
Subject: Re: Can the grub2.02 improve the limit of initrd size in 64-bit
 system?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::42b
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
X-List-Received-Date: Tue, 13 Aug 2019 00:05:25 -0000

On Wed, Jul 31, 2019 at 2:18 PM Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> > So 32 bit arm requires kernel + initrd less than 512MB, 64 bit
> > arm requires kernel + inirrd less than 32GB.  If I read the code
> > correctly, booting x86 in efi mode the max initrd file allocation is 1GB
> > (0x3fffffff).  Seems the code is shared for 32 and 64 bit EFI and doesn't
> > allow anything more on 64 bit than 32 bit.  Of course no normal system
> > would ever need more so no point implementing it.
> >
> > A 1GB ramdisk would be plenty to start a system that could then load more
> > ramdisks if it really wanted to.  Could any sensible use case exist for
> > loading an initrd that large?
>
> I agree. I don't think that implementing support of > 1GiB ramdisk
> makes sense unless we have a usecase in mind.
>
> Original reporter: can you please ellaborate why you need such a large
> ramdisk and why you can't let kernel mount additional images?

And also for such a large file, is there sufficient I/O support for
quickly reading it? I vaguely recall some work had to be done in the
kernel to get it to support faster storage devices such as NVMe.

A possible use case would be resuming from a hibernation image.

-- 
Chris Murphy

