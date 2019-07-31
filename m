Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hsv3N-0004sg-N2
	for mharc-grub-devel@gnu.org; Wed, 31 Jul 2019 16:18:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56030)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1hsv3L-0004pr-1m
 for grub-devel@gnu.org; Wed, 31 Jul 2019 16:18:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1hsv3K-0006Eu-62
 for grub-devel@gnu.org; Wed, 31 Jul 2019 16:18:27 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536]:38450)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hsv3K-0006EH-0b
 for grub-devel@gnu.org; Wed, 31 Jul 2019 16:18:26 -0400
Received: by mail-ed1-x536.google.com with SMTP id r12so32150745edo.5
 for <grub-devel@gnu.org>; Wed, 31 Jul 2019 13:18:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=afH3JMumPBKoGXKiS6Q5VjE2w2J7qVrwSXsO1ZgSf8c=;
 b=osvGavJng76W+tkOlpR+XSxwneFOUwFRq7BO8vC9O17HVUcSjSFqK9pGtWeQsII8M0
 B+17xSTOsQ817Fc0ruz9PZl/mTWxX8T8PrYk4W/AGtMuxrVeFhfWzTLaRCdPd2G4uleS
 YNSiqst90BbyRae3hfR/w7huemYDzpfkQWUKSb2mMjgPch1qZmCWDl1rEKjHNCna37It
 vS/+UOgaylITIzcFwgCk6KB65yyGMA3y1BhDjH/lzQgAd6T4Eft098hhKV7GC8X6j64H
 AskgTlzlBX9k3TFq0lNdfMY7xW/xchtHtZQ88RYoBSz6B/Y0tftrZ/wi7YCbYOhzxIi6
 9/lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=afH3JMumPBKoGXKiS6Q5VjE2w2J7qVrwSXsO1ZgSf8c=;
 b=JIwgF38/KNNs+wyJmSkdoWNW2GwxHj9yznla7GAWrzBtjLY6JtBN2uujipdPfjUifO
 XEk+QJ8gcSM4J6Oo6Fm6aEhDlMYpYhB7BqY2ITvPeDBdvTNq5nnmk9fv4QuJ0cPBohH8
 pHNzodZgByegOl2Q+BEMt5xVcpQLLbmI1xMfWg04lK5BNm1af4Jl+cPFjwJuoIf/Zyt4
 zPB69fN/rs1w9Lt5mSnZ1Nyuqtm6SIsQlFHzYkWaEAS5tD/nzXf2zpp1STzKf2kO8bOr
 6QhuvCyvW/uQbJUMDp9l+fNEZZcUm/U96IjB57H/TZSLavjLF4ZHkRgsVwkFhqIa2Ebo
 Pgnw==
X-Gm-Message-State: APjAAAUEF9q0aGIriZg00Hfb7bJiOz1wJ6mCTZeKnKmJ7SJ/DoJNqTHm
 PkyiB9iByFjWNdYc1A5FJuVnBFfGDkB34Rm5ZgAslwMwAo4=
X-Google-Smtp-Source: APXvYqxcmyT0JDfWG7p/O34oxDBqMfjtQzSWdKtMl7aZorBKhsIcO8AYbESG0hV2Z0g4nMzQQl6KioNfItBsapYyieI=
X-Received: by 2002:a17:906:1292:: with SMTP id
 k18mr97548797ejb.146.1564604303710; 
 Wed, 31 Jul 2019 13:18:23 -0700 (PDT)
MIME-Version: 1.0
References: <4cad5943.5a92.16c40c9326f.Coremail.zhang_uestc1@163.com>
 <20190731145939.ppxoyjlu7kk6jfhv@csclub.uwaterloo.ca>
In-Reply-To: <20190731145939.ppxoyjlu7kk6jfhv@csclub.uwaterloo.ca>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 31 Jul 2019 22:18:11 +0200
Message-ID: <CAEaD8JP7GVordB-QE9TfpZYv=2TZCHAMCdwq5WRJcy3ZWAP=qw@mail.gmail.com>
Subject: Re: Can the grub2.02 improve the limit of initrd size in 64-bit
 system?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::536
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
X-List-Received-Date: Wed, 31 Jul 2019 20:18:28 -0000

> So 32 bit arm requires kernel + initrd less than 512MB, 64 bit
> arm requires kernel + inirrd less than 32GB.  If I read the code
> correctly, booting x86 in efi mode the max initrd file allocation is 1GB
> (0x3fffffff).  Seems the code is shared for 32 and 64 bit EFI and doesn't
> allow anything more on 64 bit than 32 bit.  Of course no normal system
> would ever need more so no point implementing it.
>
> A 1GB ramdisk would be plenty to start a system that could then load more
> ramdisks if it really wanted to.  Could any sensible use case exist for
> loading an initrd that large?

I agree. I don't think that implementing support of > 1GiB ramdisk
makes sense unless we have a usecase in mind.

Original reporter: can you please ellaborate why you need such a large
ramdisk and why you can't let kernel mount additional images?

