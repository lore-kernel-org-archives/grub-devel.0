Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l9v3y-0007Xp-7A
	for mharc-grub-devel@gnu.org; Wed, 10 Feb 2021 14:22:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51078)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1l9v3w-0007Um-Hs
 for grub-devel@gnu.org; Wed, 10 Feb 2021 14:22:08 -0500
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c]:44947)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1l9v3t-0002iB-V9
 for grub-devel@gnu.org; Wed, 10 Feb 2021 14:22:08 -0500
Received: by mail-oi1-x22c.google.com with SMTP id r75so3276315oie.11
 for <grub-devel@gnu.org>; Wed, 10 Feb 2021 11:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=FE4opE2g8kJzSm0YaPWlRkiU4jK+i7CorObHVMpqvOg=;
 b=oT0ikGkBKlr+8JdgVETPpzPBattMcYchwGCOFNmOp7RF/skn513bTHOOKa867i1Lxy
 3zAFL0JmEj8SBr6zIZCVBipUXRWj915C3ZByoDDUbXiGewSfquenZRHGgRlIBIKVJ8BB
 HUm8EmAr6ut4s6npwyklupRtRN/5AKN7sLZmPL/pdjdkJjgOJdfT8rXYFcHBuKuQn05c
 WWu55/Hvvng3mcpxOzJvmmEJXOl6vQm+Do7DI7fmRSTqQQmc33zyu2zzdhEQdt2VENdt
 PGmjL8AZBI8U+cLaAd+WaJuBIhphTIjxBgTUbn2D2pNs1Ot3KHa/WrYbo7qfa41+qZqu
 wWhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=FE4opE2g8kJzSm0YaPWlRkiU4jK+i7CorObHVMpqvOg=;
 b=fNW+X7ThCb8XKexVHqM88pj+k2qvJg9pxZw6Drpu+KBDSORSe6TI+ZslEPFZ6Azx5r
 TABi6T+aBSg6eplCtkgkwC2Y3X5zLHlO99seoJQTHfvAK7XZZbCAh0L786rh9RPXlQKc
 RTSkYCNQVQBEPf6aTFWWwd0r/JEnScWXxt+HLepWugW9bXD3O4sPWUFWxE2pXSYikEY1
 cwIUHV1nWIYgf/pCjqjBP3sp9AztTWYb6Yjpf+h3J7MV3/j7uc0A4DXT38z9e4sQWUye
 qn1O8yjg8lhQ5EuVlmMFtMFFCjsSMtNged9hpKRsVu4SUVtj6k8jn4v/jFJqq+AdoKl3
 75Sg==
X-Gm-Message-State: AOAM530G5BU0uX2pLH2Wv2fMd+ptE2ZZAFco+uMrZ+UPJODfAgALIbTC
 sv/Ti8FCBF8RKhkrKFrwxUowdCU8MTnuoA==
X-Google-Smtp-Source: ABdhPJw0aiwNcEm2KuKnlxWxMLNTg6kifRQIOx0ksAVA4kyZ8zUjEXtQHbUuZ87pe9JlgWSVfmAoCA==
X-Received: by 2002:aca:ef84:: with SMTP id n126mr346838oih.109.1612984924050; 
 Wed, 10 Feb 2021 11:22:04 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id g66sm556289otg.54.2021.02.10.11.22.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 10 Feb 2021 11:22:03 -0800 (PST)
Date: Wed, 10 Feb 2021 13:21:59 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Collecting GRUB 2.06 test results
Message-ID: <20210210132159.0d75a82a@crass-HP-ZBook-15-G2>
In-Reply-To: <50631906-0e1a-7651-59db-f1c3c5b00cb2@physik.fu-berlin.de>
References: <8e104d39-daca-9e8f-a47a-124ed7e47085@physik.fu-berlin.de>
 <50631906-0e1a-7651-59db-f1c3c5b00cb2@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::22c;
 envelope-from=development@efficientek.com; helo=mail-oi1-x22c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 10 Feb 2021 19:22:08 -0000

Hi John,

On Sat, 16 Jan 2021 19:26:26 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hello!
> 
> On 1/4/21 4:24 PM, John Paul Adrian Glaubitz wrote:
> > I have started to collect test results for GRUB 2.06 here:
> > 
> >> https://people.debian.org/~glaubitz/grub2.06-test-results/
> 
> Just as a heads-up: I have collected test results for all
> architectures supported by GRUB. I have also verified GRUB works
> correctly on sparc64, I might perform full tests on other
> architectures later.

Thanks for this these tests. Are you running these tests on the
same architecture that you're testing? Or, for instance, running the
tests for all architectures on say x86_64?

I'd like to note that it appears that these tests do not perform most
of the various filesystem tests.

Also, I believe mips arch is not being tested here. And it appears that
none of the qemu tests for mipsle are being run due to not having qemu
for that arch installed.

None of the qemu tests are being run for most of the architectures (I
also haven't figured out how to get them to run on most architectures).
But I have gotten the qemu tests to run for arm and arm64, which they
are not running in your tests. What is especially odd, is that for
armhf grub-shell is looking for 'qemu-system-i386' and not finding it.
But it should be looking for the arm qemu variant.

For completeness, The risc architecture is not being tested either. Yes,
I know most tests fail because of a bug. Are we considering it an
unsupported platform because its unusable, even though it can be built?

Where is the list of architectures "supported" by GRUB? Or is it all
the ones allowed to be built by master?

Glenn

