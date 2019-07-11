Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlbIb-0000v7-HM
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 11:47:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58453)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1hlbIZ-0000sp-QM
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:47:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1hlbIY-0006tO-14
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:47:55 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:42778)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hlbIX-0006pB-Qr
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:47:53 -0400
Received: by mail-ed1-x543.google.com with SMTP id v15so6283847eds.9
 for <grub-devel@gnu.org>; Thu, 11 Jul 2019 08:47:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=AuinfpkO2wWczaxchtqMuh/eusk4dggl9UwzRXALe7o=;
 b=GPEXcRhqUoT1HkYIoulSUEzRm9/ccivZDPJbw3TbOoHQruAfccGUm/RiV3boXEJwSb
 FlNqdI/+wF8LTazGhLkgzVmm30viwSrUiLVeiqcgu8ecCsNWEWy+SeVZ3ELIQI2sKSPc
 Q+vScB1E4OapjdVAMoTzJ4JiolPCq6HUiQ8m3iqwD4Fj+AzDmGRPsfP7W5WlFO0+b7eb
 b9HuC9z0RsS8h63fCp4xDro01CUy7lt3HVDrpeG65VZWAl7VVVE7mBUX7Fus+r0xIrQv
 h3ubwn25Xym+6amC3L2jwdPgpnREAc8kDL//PuRS2BjT8zMT1zoS2e+YSGkZmMnOXvlA
 4XjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=AuinfpkO2wWczaxchtqMuh/eusk4dggl9UwzRXALe7o=;
 b=dmPNr1NqTBey/tMQEkGfil+BZJu3N/hkzDxWoKIOttWybSYE4tA2yDMSFxO7k25Nkq
 IeS62NKjfbKL816aDkv0MGtRaYpzeGls0kPet2kp9N6DE99Lw1xIGxoc2C1jLDqWpVfP
 h2zgWjlUbi6cPOAliKyJZd+INFsT3Yhb2ullTv5n4ukodofQzsos0kcSmfSLshQXmTRY
 ZEKouF4ytDJ6AYpKFhVY0565bS58cRKW4zUTJeiVi9F5MCwReU4xz72r2DNi1//FPBQh
 M7GAsLZvKOZUhAsR0kvZqE5zekzrVOCjXWlHYlMb/oRvuRjlsLI+QVxBBtFuAC5wgtHL
 p0RA==
X-Gm-Message-State: APjAAAVWd5x9kAtA9rXUc7p13ie9V8CusWawKycjnLEkJJmYgQpqe2Br
 c4gtybd5Pi/bU1sDP89I9LpZfSfRYvun0zh7T38=
X-Google-Smtp-Source: APXvYqxZY7k1KrjjoE3dpuINEaUlD+8NdGWoMZvkVFY4NQxj6hSQMTtqhAm6kZAMmjyzW+UkEI0Ou29aM+/yYwrD/J0=
X-Received: by 2002:a17:906:eb93:: with SMTP id
 mh19mr3816661ejb.42.1562860066053; 
 Thu, 11 Jul 2019 08:47:46 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JNFYADo-gxoEbE0XuhPTnJ=T6N-WxZKGp2XLOTDc4b5kA@mail.gmail.com>
 <20190711103211.xrltiw5oaeajprqq@tomti.i.net-space.pl>
In-Reply-To: <20190711103211.xrltiw5oaeajprqq@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 11 Jul 2019 17:47:34 +0200
Message-ID: <CAEaD8JPJa0QnyEaU_fBNYx-LNbf9wxn4haWPFk_X-p7b9XhLnQ@mail.gmail.com>
Subject: Re: [PATCH] configure: Add -fno-ident when available
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Thu, 11 Jul 2019 15:47:56 -0000

On Thu, Jul 11, 2019 at 12:32 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Tue, Jul 09, 2019 at 05:52:58PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> > On mingw i386-pc without this option mingw generates a
> > rdata$zzz symbol that is page-aligned and hence lzma_decompress no
> > longer fits in its allocated space.
>
> Out of curiosity, why is the size of lzma_decompress limited to an
> value? I thought that the total size of core.img is limited not
> lzma_decompress module.
>
It's not a module but a part of GRUB kernel, just compiled separately
because it's the only part of kernel that is not compressed. On
runtime it's loaded at 0x8200 and main GRUB kernel resides at 0x9000,
so decompressor can't be more that 0xe00. So far this was never a
problem except this case which turned out to be alignment issue and
it's good that we catched it since it wasted a lot of place in core
since this part is not compressed

