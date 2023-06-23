Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCh2P-0006hA-UK
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 09:41:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qCh2J-0006de-Mj
 for grub-devel@gnu.org; Fri, 23 Jun 2023 09:41:16 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qCh2G-0001o9-Iz
 for grub-devel@gnu.org; Fri, 23 Jun 2023 09:41:15 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 5DE9861A2A
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 13:41:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B11C433CA
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 13:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1687527668;
 bh=xU6tzXl3jAaDCdFvoe8njfcmRkK/Go7niAtpWjkm7k8=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=Akm+yTDzdUwK+ZzwKCvVobymOpixIc0IqT2mz/OWoL/nSawAkuxmcXgZDtLKZmUZj
 bpkwvKkVl9RImVNeGzeFAQtevuk1kq1eGsEhsrIAUFOhWVHOmkUfCyuE5/YEzwgsOf
 hEkchyEnhS8HnIeXgGolmGql4LpptJR03nFViR9ZZPQLh7MphBkZxxX2kMpvO4Vrz3
 oR/L3RFlUSYobdE2PduJsycApHIZhC1tcOAuhMLO8AqcOtIb6RWQsVtPUwa4rhieU0
 2EWzC3uANnEa5uyPERFTZ/UvDWoma0m8l+Vd1n3a74bRUoaGFRO90w7DzlECX+AMZr
 xVZXdyNlMolhw==
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-4f875b267d9so849792e87.1
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 06:41:08 -0700 (PDT)
X-Gm-Message-State: AC+VfDyiIddybfbYJX+u8kPH/1JJa1AE5Ziq3BicLqL5rfduL1c3+yO1
 Z9LQ9aXE6XWSEjFlkRYyt9G+0IoecwNJpDn6U3g=
X-Google-Smtp-Source: ACHHUZ517Zj+K1SEfU1aLZ5dsnUnRyaCJLbodiF0Okrb+NskVjN1CmsDi7dNHquEfYdfWD+lmbCWoEEBfl3a7XMhq+0=
X-Received: by 2002:a19:e011:0:b0:4f8:5886:186d with SMTP id
 x17-20020a19e011000000b004f85886186dmr12321854lfg.9.1687527666724; Fri, 23
 Jun 2023 06:41:06 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
In-Reply-To: <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 23 Jun 2023 15:40:55 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGy70WSX3ZMbNAq2gsKGmPEOESOVYONQ=EyU1nwoQNK2w@mail.gmail.com>
Message-ID: <CAMj1kXGy70WSX3ZMbNAq2gsKGmPEOESOVYONQ=EyU1nwoQNK2w@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-List-Received-Date: Fri, 23 Jun 2023 13:41:17 -0000

On Thu, 22 Jun 2023 at 11:41, Tobias Powalowski
<tobias.powalowski@googlemail.com> wrote:
>
> Hi tackled it down to this commit:
> https://git.savannah.gnu.org/cgit/grub.git/commit/?id=6a080b9cde0be5d08b71daf17a806067e32fc13f
> starting with this commit shim verification fails for kernel hash with bad shim verification and makes Secure Boot impossible.

Could you elaborate on your setup? How are you signing and
authenticating the kernel image?

GRUB calls LoadImage/StartImage, and these calls will be intercepted
by shim to implement its own authentication. The expectation here is
that the kernel's PE image is signed with a MOK key.

