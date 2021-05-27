Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lmP9R-000883-0X
	for mharc-grub-devel@gnu.org; Thu, 27 May 2021 19:10:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38414)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1lmP9P-00087W-IA
 for grub-devel@gnu.org; Thu, 27 May 2021 19:10:51 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330]:54033)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1lmP9N-0004hu-RU
 for grub-devel@gnu.org; Thu, 27 May 2021 19:10:51 -0400
Received: by mail-wm1-x330.google.com with SMTP id h3so1093248wmq.3
 for <grub-devel@gnu.org>; Thu, 27 May 2021 16:10:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=M4n3HSnYpSM9awiNGOLyudgm4ZZlMQtpik57kyXNzPs=;
 b=uspYfnRqP8M49ze9UdXYPy1zoK6Cw8+RWYgVTx10kEm9NW8j5lg/Y4Mz+g2k5mLgkr
 Fy7EqaHjfFp8MqbhHMKQm1k+671QRfkHrxy1vhgBScfn/NLl/xQJoyXq5Xc0eTTl7N5G
 urOBVFhglFyEtXIhNU6vhuwNkcJ36Z1kBpxZLHPZ3DyADbaAd6i1CdCbA4wviqpmd4DY
 Wa0bCEsGQqpUx51hXdZCfSlt5ZJ3tR1HmAXbQ5iJuzaF6ub1Yiyx2/XYqf2ozzA2IDQf
 l+66I+F3GhkkToqTGxU8agaRWhc1cvkFTmImOHQKn980SsRize1G15nhtzbS2BE7ZNra
 Vj1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=M4n3HSnYpSM9awiNGOLyudgm4ZZlMQtpik57kyXNzPs=;
 b=eQKBSGU7MBISA+SPg9IyJEXiJhQHaOj0pjvCh+5o+CuayJL+2KCU4ZzO0yJshpeUuP
 ZCVNn7KaN26jaOmUM/Brx4pHH2mDAbLWv8sEX29EE7AmdZfPQwIZC3z9Ywx+dkoTvo68
 NvMq73XBPx7IJ8z3WO0UQv98JcuFpWIlJZ9+6gPU3kyxM3cFTyDNQSquaBjdR3yjL4yX
 lJkhjS5nWgcPr/WywFuJZR9c3Uap4wN4OjFG5r9cpoOQ//b/A+xxerQHLObtPwYdIsge
 T6J4U/3JjeotyRxc0ahh1HF7031Gm9VGcqwT8rbUdIkS73CLMsC61YZpkgJwmJDBFWGD
 1bQw==
X-Gm-Message-State: AOAM533ZR375TQbOpGBqrCK2s1wDgwVfQcgvaAYOBl1WXfCMPKecZlBN
 vxE0VieyVTLjjmkAERliD54DwDOlcnYSitnxH16e8g==
X-Google-Smtp-Source: ABdhPJwjvYiTqgjIDKz/urjaEnnFO4zKbFgTTJUNATYm/dKE9MPyWCey+SXpua1UzIWMfb7gKaJ1gD4FCr8PxbWbQL0=
X-Received: by 2002:a7b:c30f:: with SMTP id k15mr10703829wmj.128.1622157045477; 
 Thu, 27 May 2021 16:10:45 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
 <20210526091621.GB3985@mercury>
 <CAJCQCtS5yOvX3b232efi2OnmR7Ss4Sz5tjptnCnf=k-0d8pOTw@mail.gmail.com>
 <20210527085942.GA8422@mercury>
 <CAJq09z6zjOgkWiTCrJ+rNa5V_qO2hdf1=MsjUX0uiUmVLM1S1g@mail.gmail.com>
In-Reply-To: <CAJq09z6zjOgkWiTCrJ+rNa5V_qO2hdf1=MsjUX0uiUmVLM1S1g@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Thu, 27 May 2021 17:10:29 -0600
Message-ID: <CAJCQCtT3=F5Y7GQmMfU4nmJtgvK=Fw4KCm_V170NxW++BwDLKQ@mail.gmail.com>
Subject: Re: RFC: A partition for grubenv, etc.
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Chris Murphy <lists@colorremedies.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=chris@colorremedies.com; helo=mail-wm1-x330.google.com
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
X-List-Received-Date: Thu, 27 May 2021 23:10:51 -0000

On Thu, May 27, 2021 at 12:49 PM Luiz Angelo Daros de Luca
<luizluca@gmail.com> wrote:
>
> My proposal would be an additional source for grubenv. SUSE still uses
> the FS /boot/grub2/grubenv to store a
> env_block variable (as well as other variables) that, if present, will
> point to where an additional grubenv should be. My proposal is quite
> the same,
> but not limited to BTRFS.
>
> grub2-mkconfig could be opportunistic, using only /boot/grub2/grubenv
> when it is writable by grub, /boot/EFI when present, btrfs first
> blocks or stage1.5 data when everything
> else fails. Grub and userland tools would only need to check if the
> "normal" grubenv does define a "$grubenv_device", "$grubenv_block" or
> "$grubenv_include".

I think it's better than the original proposal, and better than a file
system mounted at /boot/grubenv only for that purpose. I'd like to see
more consistency, fewer exceptions.

And that also means the old argument about the MBR gap. GRUB should
have its own partition here too.



Chris Murphy

