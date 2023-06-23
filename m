Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qChVm-0004lP-SP
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 10:11:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qChVl-0004l9-0y
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:11:41 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qChVj-0002Pd-1w
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:11:40 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 5349E61A53
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 14:11:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE673C433CA
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 14:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1687529495;
 bh=qMV+jLF1K4u9taMLTrN7mP673e2jmEiAVWO8w9NvujI=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=O6W5GGDSEAD6Uqu7N0S/3UXFOqKs/p9tk/AdBVntOPM+HXh4F0BZCq2E6ADjbESzS
 Tii/mwT6WIBCDA2VUXCwWQ5O4+sZj/Xvu+77jnuLlvbzQGEh0u3zjEMxV/rTEpj5w9
 MmVlFBOvxitwtEcRsnr4+uSvgul7yyJF6W2p3joxv0/G/YbOrgq45sPiMQp76hS0ZG
 7m/Yz46wbBkrWTgQjnmCmpQ+aUqj/MrWuq+hzR+y3k+TZqp5qFyGEdJ3sdulQv4n2e
 RLAJrbiliTkW/5qOZqdEmv5MeibTcf34suVpl0ANj5Oqb8TXyPhoEAqIj3PDagDZeB
 s2yJL008frNEw==
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-4f96d680399so848444e87.0
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 07:11:35 -0700 (PDT)
X-Gm-Message-State: AC+VfDw1yg/gSAXGPkfbLLc1nOOabgpH1PUGo79ne2CxqTdBTwN1phJ4
 ldUg5u96Imgc0ZzatIjUAkibLjDreq8WB7MxSM0=
X-Google-Smtp-Source: ACHHUZ5+omtg74MfVxv9JeZjXSWXpJLEAsqWblj6XNIxMXD9PMTmSdGPyONUUELSXp85IErc14YMWvgwzeZES7k6pjA=
X-Received: by 2002:a19:5611:0:b0:4f3:a1db:ad4 with SMTP id
 k17-20020a195611000000b004f3a1db0ad4mr14737139lfb.66.1687529493793; Fri, 23
 Jun 2023 07:11:33 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
 <CAMj1kXGy70WSX3ZMbNAq2gsKGmPEOESOVYONQ=EyU1nwoQNK2w@mail.gmail.com>
 <CAHfPjO8VARZrHfsizmWk_jJnRE8hZENhaxSxL26P4Y=T=rgzjA@mail.gmail.com>
In-Reply-To: <CAHfPjO8VARZrHfsizmWk_jJnRE8hZENhaxSxL26P4Y=T=rgzjA@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 23 Jun 2023 16:11:22 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGRP=RvkjPZFbS69sT2Ety=_DYjUuDXt-9JNdkJd_xWgw@mail.gmail.com>
Message-ID: <CAMj1kXGRP=RvkjPZFbS69sT2Ety=_DYjUuDXt-9JNdkJd_xWgw@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 23 Jun 2023 14:11:41 -0000

On Fri, 23 Jun 2023 at 15:46, Tobias Powalowski
<tobias.powalowski@googlemail.com> wrote:
>
>
>
> Am Fr., 23. Juni 2023 um 15:41 Uhr schrieb Ard Biesheuvel <ardb@kernel.org>:
>>
>> On Thu, 22 Jun 2023 at 11:41, Tobias Powalowski
>> <tobias.powalowski@googlemail.com> wrote:
>> >
>> > Hi tackled it down to this commit:
>> > https://git.savannah.gnu.org/cgit/grub.git/commit/?id=6a080b9cde0be5d08b71daf17a806067e32fc13f
>> > starting with this commit shim verification fails for kernel hash with bad shim verification and makes Secure Boot impossible.
>>
>> Could you elaborate on your setup? How are you signing and
>> authenticating the kernel image?
>>
>> GRUB calls LoadImage/StartImage, and these calls will be intercepted
>> by shim to implement its own authentication. The expectation here is
>> that the kernel's PE image is signed with a MOK key.
>
> Hi,
> here is  how it worked before:
> Add the kernel and grub hashes through MOK manager. After adding those grub was able to boot the hashed kernel.
> On the installation medium I cannot expect someone already has a MOK certificate, though hashes needs to be used in first place.

Apparently, SHIM hooks LoadImage and StartImage, but does not actually
perform any verification against the MOK db in this case.

This probably implies that upstream GRUB in its current state (without
the EFI stub boot patches that the distros are carrying) should
fallback to 'legacy' x86 EFI boot when secure boot is enabled and the
shim lock verifier is active.

