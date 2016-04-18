Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asBAc-0008GO-Il
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2016 11:33:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47481)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1asBAZ-0008Bt-TG
	for grub-devel@gnu.org; Mon, 18 Apr 2016 11:33:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1asBAU-00064j-UQ
	for grub-devel@gnu.org; Mon, 18 Apr 2016 11:32:59 -0400
Received: from woodpecker.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]:41474
	helo=smtp.gentoo.org) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1asBAU-00064X-Dk
	for grub-devel@gnu.org; Mon, 18 Apr 2016 11:32:54 -0400
Received: from mail-io0-f178.google.com (mail-io0-f178.google.com
	[209.85.223.178])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 8566B34097F
	for <grub-devel@gnu.org>; Mon, 18 Apr 2016 15:32:51 +0000 (UTC)
Received: by mail-io0-f178.google.com with SMTP id g185so198201611ioa.2
	for <grub-devel@gnu.org>; Mon, 18 Apr 2016 08:32:51 -0700 (PDT)
X-Gm-Message-State: AOPr4FWRr8ER6zGfoBSJpPMV0Z/X4/O98x6f4NYcbMId6tHyGvjDvFgCZstbPTcGeqmHFMMldYBJ7b+wfGxxeQ==
X-Received: by 10.107.18.227 with SMTP id 96mr35631754ios.174.1460993569365;
	Mon, 18 Apr 2016 08:32:49 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.8.196 with HTTP; Mon, 18 Apr 2016 08:32:29 -0700 (PDT)
In-Reply-To: <1460917662-31103-1-git-send-email-floppym@gentoo.org>
References: <5713C900.8070007@gmail.com>
	<1460917662-31103-1-git-send-email-floppym@gentoo.org>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 18 Apr 2016 11:32:29 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41wO5nDp8BWoyfz-qVVCugcnk-h5SeMykiWHLVtGKPZew@mail.gmail.com>
Message-ID: <CAJ0EP41wO5nDp8BWoyfz-qVVCugcnk-h5SeMykiWHLVtGKPZew@mail.gmail.com>
Subject: Re: [PATCH v2] build: Use AC_HEADER_MAJOR to find device macros
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:470:ea4a:1:5054:ff:fec7:86e4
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
X-List-Received-Date: Mon, 18 Apr 2016 15:33:00 -0000

On Sun, Apr 17, 2016 at 2:27 PM, Mike Gilbert <floppym@gentoo.org> wrote:
> Depending on the OS/libc, device macros are defined in different
> headers.
>
> sys/mkdev.h - BSD, Sun
> sys/sysmacros.h - glibc (Linux)

It seems I was wrong about BSD; it is defined directly in sys/types.h
on FreeBSD at least.

https://svnweb.freebsd.org/base/stable/10/sys/sys/types.h?revision=289107&view=markup#l360

Would you like me to revise the commit message again?

