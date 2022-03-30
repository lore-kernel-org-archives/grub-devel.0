Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nZSVY-0006pi-8o
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2022 03:12:46 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57148)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1nZSVT-0006oH-DS
 for grub-devel@gnu.org; Wed, 30 Mar 2022 03:12:39 -0400
Received: from ams.source.kernel.org ([145.40.68.75]:37000)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1nZSVQ-0000wJ-IH
 for grub-devel@gnu.org; Wed, 30 Mar 2022 03:12:38 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id C07E7B81B6D
 for <grub-devel@gnu.org>; Wed, 30 Mar 2022 07:12:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82E85C340F3
 for <grub-devel@gnu.org>; Wed, 30 Mar 2022 07:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1648624351;
 bh=uJ8fGWafwTAlv9l0mlHzIkRAfu4fTlLcAJxukJfW5Rs=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=pgvUDWE9UXji6tVNbju1EZUgfKHoVHnkibIlMTHQncldluAvnLmS+7VbjoxPH/+8O
 J6bgcoogOQVhw/uDL54psXULio0507TAKJ9bM7sm/y+vmBd0PVBz5JgCrgHEg/weG8
 JwGG/nF8lD5f8MdZAYKLgglOQgPMe8QhzTXwPEI1dV6+wT2qJkPDKy7xXfvNKw19TA
 99hvMjinK3OZVfRfSw+OhgCh0bJaG/vNLbO1sYZ/ILgp2v7sGeCTe8rwT51Xr17uCY
 fEMLHw5HFCiV84a9v6nghikBs9CPoVoAa2q/C0C/OXFyM7OcrPOHRU92dW5QlQAt38
 YSNFWJce+kRvw==
Received: by mail-oa1-f53.google.com with SMTP id
 586e51a60fabf-de3eda6b5dso21280417fac.0
 for <grub-devel@gnu.org>; Wed, 30 Mar 2022 00:12:31 -0700 (PDT)
X-Gm-Message-State: AOAM531CZgzbNRXaJA+fj6tGi9nHz2Pf6Ty635ruxvQBs44AWkFa0zmN
 UC6u+8mG6e9hkPPw4ZU7ukr9IBPs8HIzX9JukUc=
X-Google-Smtp-Source: ABdhPJxUvOo3MLyXaPjpIEoqV4i5winXVegOaRAvp1e7xbRtwJg6iAXeFC7gAfpAF8Sq86Di9+bzf3vjCz2xm9LO2Sk=
X-Received: by 2002:a05:6870:b027:b0:de:7fcd:fabf with SMTP id
 y39-20020a056870b02700b000de7fcdfabfmr1592279oae.126.1648624350700; Wed, 30
 Mar 2022 00:12:30 -0700 (PDT)
MIME-Version: 1.0
References: <20220329174057.GA17778@srcf.ucam.org>
 <CAMj1kXE-7yPTBgQQKXRnQbdvLMv6D7=CowtQ38PdpPVa3SW-Ag@mail.gmail.com>
 <20220330071103.GA809@srcf.ucam.org>
In-Reply-To: <20220330071103.GA809@srcf.ucam.org>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 30 Mar 2022 09:12:19 +0200
X-Gmail-Original-Message-ID: <CAMj1kXE9WrBOUG6MRQ90cMH_NvvCw_jVCar5Dsj+gkZr1AA0MQ@mail.gmail.com>
Message-ID: <CAMj1kXE9WrBOUG6MRQ90cMH_NvvCw_jVCar5Dsj+gkZr1AA0MQ@mail.gmail.com>
Subject: Re: Linux DRTM on UEFI platforms
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Alec Brown <alec.r.brown@oracle.com>, 
 Kanth Ghatraju <kanth.ghatraju@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 "dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>, 
 "piotr.krol@3mdeb.com" <piotr.krol@3mdeb.com>, 
 "krystian.hebel@3mdeb.com" <krystian.hebel@3mdeb.com>,
 "persaur@gmail.com" <persaur@gmail.com>, 
 "Yoder, Stuart" <stuart.yoder@arm.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 "michal.zygowski@3mdeb.com" <michal.zygowski@3mdeb.com>, 
 James Bottomley <James.Bottomley@hansenpartnership.com>, 
 "lukasz@hawrylko.pl" <lukasz@hawrylko.pl>,
 linux-efi <linux-efi@vger.kernel.org>, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Kees Cook <keescook@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=145.40.68.75; envelope-from=ardb@kernel.org;
 helo=ams.source.kernel.org
X-Spam_score_int: -71
X-Spam_score: -7.2
X-Spam_bar: -------
X-Spam_report: (-7.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 30 Mar 2022 07:12:39 -0000

On Wed, 30 Mar 2022 at 09:11, Matthew Garrett <mjg59@srcf.ucam.org> wrote:
>
> On Wed, Mar 30, 2022 at 09:02:18AM +0200, Ard Biesheuvel wrote:
>
> > Wouldn't it be better for the secure launch kernel to boot the EFI
> > entrypoint directly? As it happens, I just completed a PoC last week
> > for a minimal implementation of EFI (in Rust) that only carries the
> > pieces that the EFI stub needs to boot Linux. It is currently just a
> > proof of concept that only works on QEMU/arm64, but it should not be
> > too hard to adapt it for x86 and for booting a kernel that has already
> > been loaded to memory.
>
> The EFI stub carries out a bunch of actions that have meaningful
> security impact, and that's material that should be measured. Having the
> secure launch kernel execute the stub without awareness of what it does
> means it would need to measure the code without measuring the state,
> while the goal of DRTM solutions is to measure state rather than the
> code.

But how is that any different from the early kernel code?

