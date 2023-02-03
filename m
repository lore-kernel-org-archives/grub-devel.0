Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pO1I5-0003k8-Cq
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2023 14:00:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bob@bob131.so>) id 1pO1I3-0003jv-Nr
 for grub-devel@gnu.org; Fri, 03 Feb 2023 14:00:03 -0500
Received: from server2.bob131.so ([128.199.153.143] helo=mail.bob131.so)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bob@bob131.so>) id 1pO1Hz-0005A3-MY
 for grub-devel@gnu.org; Fri, 03 Feb 2023 14:00:02 -0500
Received: from internal.mail.bob131.so (localhost [127.0.0.1])
 by mail.bob131.so (Postfix) with ESMTP id 873CB3E804;
 Fri,  3 Feb 2023 18:59:25 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.bob131.so 873CB3E804
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bob131.so;
 s=default; t=1675450765;
 bh=f73zEwXQblG3VRlHv6UfaCRBDyirKWYk/A0h53e+bz4=;
 h=References:From:To:Cc:Subject:Date:In-reply-to:From;
 b=ECCoP+TplDJ7npi7zfTYlhQsVg+uhPlDYYoo7aOFQvmLqvRfMxmTWqldbjFeomNnA
 cJYlKoTMAeDlF/fsPI6594dJPYpcG8+C/lQWvzyhvvOjanPkQycrXSatIO9h9n4HK6
 ixQgNeeh4m/SUoWjxib89XmSbQw2gMXiDw5barHDaMIdH6seBYAl6JyPA3RwZev24l
 MvQMRK+KJk95c0JYwzkKTnrYP6XPvR2MAvCVDGdR/v3/PtSpzE7KD8TJXA9B59aF+Z
 f5o+puXZa83yOHwztJoqJuXxdHhI4sjDvU5AynwCZ5qz1WZubCugCwNyEP9703zhjg
 yxhVxdnRuymzg==
References: <-zojt/j-yt&0z68c5/phrphz9ia26t/4wk.588flsn360g41m01h@mail.bob131.so>
 <jlg5yciehr6.fsf@redhat.com>
From: George Barrett <bob@bob131.so>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: Question re correctness of module license check
Date: Sat, 04 Feb 2023 05:56:15 +1100
In-reply-to: <jlg5yciehr6.fsf@redhat.com>
Message-ID: <0y6cje&bzr99&bl2rzxx_l_vnmmf.1yicobq6c3x5badgqgffq/g@mail.bob131.so>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=128.199.153.143; envelope-from=bob@bob131.so;
 helo=mail.bob131.so
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Feb 2023 19:00:04 -0000

On Fri, Feb 03, 2023 at 13:17:01 -0500, Robbie Harwood wrote:
> We're not aware of anyone trying to use external modules, and as
> discussed previously on the list that's fraught anyhow, but suppose they
> were.  Even if the license on their module were maximally incompatible
> with grub's, all that does is render them non-redistributable.

I was thinking something like this myself, but I accepted the premise of
the doc comment for the purposes of discussion since I'm not confident
in my vague understanding of those matters.

> But even then, suppose there were.  As your post points out, the process
> of deciding what's "compatible" is much more complicated than strcmp.
> We would need a list of acceptable licenses, which we keep updated
> somehow - and if we're being intellectually honest, the capability to
> parse and understand full SPDX expressions (or similar).  I doubt any of
> us seriously want that in the bootloader.

I'd be fine with having the check dropped, but I was actually thinking
of a more conservative approach: instead of checking for a specific
license, check for a declaration of license compatibility.  Something
like a flag (signalled with, say, GRUB_MOD_LICENSE_GPLv3_COMPATIBLE)
that was checked for instead.  This would shift the policy mechanism
mostly out of the code to the humans instead.

(Of course, there'd be a lot of code churn updating all the module
sources to use the new macro instead of the current GRUB_MOD_LICENSE.
It might be simpler to check for a license string like "GPLv3
compatible"; it seems like this is how the "GPLv3" string is used in
practice anyway.[1][2])

But, as you say, the benefit of the check seems specious at best.

> So to return to the start, if it's not generally going to do much as-is,
> then why do I care?

What motivated the question for me was looking into using something like
mbedtls for X.509 support.  In checking whether the module loader
recognised the Apache license, I saw not only that it didn't but that
the comment seemed to explicitly forbid the use of differently-licensed
modules due to some unspecified policy.

I figure it'd be nice if I were the last to embark on that particular
wild goose chase :)

> Unfortunately, the module license checks is pretty much the first
> thing that handles a module.  If either the module or its containing
> signed image is malformed, truncated, etc., then we can get errors in
> the license check.  They're not helpful and an end-user certainly
> can't act on them properly.

> Be well,
> --Robbie

Thanks

[1]: https://lists.gnu.org/archive/html/grub-devel/2020-03/msg00109.html
[2]: https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00058.html

