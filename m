Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qChEU-0003tX-1J
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 09:53:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1qChER-0003rL-KZ
 for grub-devel@gnu.org; Fri, 23 Jun 2023 09:53:47 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1qChEP-00089i-Bg
 for grub-devel@gnu.org; Fri, 23 Jun 2023 09:53:47 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id E4A013F17F
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 13:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1687528420;
 bh=WOV8zbvuh6Yz00DPqTEHIE+8w/j8qh3r3CdHzQuCV/s=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=qp03mAAEC0mQtAWhvulfY/MfWVso8yEVxVdEyqhnJCbhP8MHoKd2N7TKJhu+aA8gy
 VWnAZNKNz4eLXwgHXSozY1YB1pQeIxdPiCN//hefTCR63zrfRoM419wsiOYWfS/9hi
 r2dZBNR6MWwEGSokONmLiUSnq7mCUtuqiFkp0LkxdRlYaXua5Qz3QRGE5T5mLLy2Mp
 J0aEH2CcgBUNsgZtwTkobnI9bnt94PuC5v+OPfCx/DOirsYxLDAT3W6AgN7tVxLw0w
 o2hOyNE5GLh0fZYRtaAKTGhqEJSlWX40SC7piZMVILeVVFtVtgxBW/zbZ4HuSOIvB2
 pb54Cesa7CJIg==
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-31275e9fbdaso385405f8f.3
 for <grub-devel@gnu.org>; Fri, 23 Jun 2023 06:53:40 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687528420; x=1690120420;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=WOV8zbvuh6Yz00DPqTEHIE+8w/j8qh3r3CdHzQuCV/s=;
 b=BlOqyjbmMp5Yop8IBHBH60oTkyyRwMw1TAVRNjb1vamy96wg972/twJm5m3XKfU9Ci
 D/hTfeBfEWZOHSM5FQ9OZx35D98EgjCMEkNfHrKYaJYHTCc35i2Iu+JCOty9ZDNWg81G
 /GdDoPgDDqmbwyPNY8yGkSV6ykP2gYgZl+w2LInM4L7Upk67AE11gi6nrk8c129dlz32
 gdZt0l3wBXsJyPs7vNlN+OgoSeqSelNSX86T2npOQ/saLRzGW8Ep67/RtpZEbBC0OAU3
 hCg0WBsr65FZBjyU8QCPWyd5//eeYVSrziJByh8O6kRI+8ikT7iPxGBc+5M3XYW8xpU7
 iOVQ==
X-Gm-Message-State: AC+VfDwAy7Uw1tMSJgKeS9bEYab7IGcxG3LcVvCaxMey8tEaDjfN+cci
 LrJPJOfupCT4NEk3rfYQ/9weevaac5kT8lUYn2o/vlVH9xIyDN06nKS5EpliMEd25entSLrSgn/
 uZscaysgoIIvd1HqSnSsibWyjaS9ZaQRnyT5YeKiqB3HY1Cr1DHDW
X-Received: by 2002:adf:ea90:0:b0:30f:c5b1:23ef with SMTP id
 s16-20020adfea90000000b0030fc5b123efmr16319017wrm.41.1687528419945; 
 Fri, 23 Jun 2023 06:53:39 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ6ctu1Nqzf4WAyDiQC0/UCECtQL6KNuLZZ4O91+kZ9GPwb5NYdImj4v0GgLGxZK3SI9xsVCitePejSjAyKTr2I=
X-Received: by 2002:adf:ea90:0:b0:30f:c5b1:23ef with SMTP id
 s16-20020adfea90000000b0030fc5b123efmr16319005wrm.41.1687528419545; Fri, 23
 Jun 2023 06:53:39 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
 <CAMj1kXGy70WSX3ZMbNAq2gsKGmPEOESOVYONQ=EyU1nwoQNK2w@mail.gmail.com>
 <CAHfPjO8VARZrHfsizmWk_jJnRE8hZENhaxSxL26P4Y=T=rgzjA@mail.gmail.com>
In-Reply-To: <CAHfPjO8VARZrHfsizmWk_jJnRE8hZENhaxSxL26P4Y=T=rgzjA@mail.gmail.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Fri, 23 Jun 2023 14:53:02 +0100
Message-ID: <CADWks+acHf-XAEd3xBTXMi5ZA9d9QByUjQX66gdSZqeZFr7NNQ@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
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
X-List-Received-Date: Fri, 23 Jun 2023 13:53:47 -0000

Hi,

On Fri, 23 Jun 2023 at 14:46, Tobias Powalowski via Grub-devel
<grub-devel@gnu.org> wrote:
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
> greetings
> tpowa

Is the kernel image padded? is it unsigned? is it signed?

If it is not signed, are you able to add any secureboot signature to
it (i.e. sbsign it with a snakeoil cert), then compute the
authenticode hash of it & enroll that hash into MOK and then does it
become bootable?

Note that authenticode of unpadded/unsigned EFI applications is
unfortunately under defined and often buggy.

-- 
okurrr,

Dimitri

