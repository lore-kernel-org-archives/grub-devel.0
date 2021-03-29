Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lQwhy-00059q-IZ
	for mharc-grub-devel@gnu.org; Mon, 29 Mar 2021 14:33:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54510)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <raj.khem@gmail.com>)
 id 1lQwhu-00057s-Kc
 for grub-devel@gnu.org; Mon, 29 Mar 2021 14:33:48 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a]:38779)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <raj.khem@gmail.com>)
 id 1lQwhm-0008Ni-Rm
 for grub-devel@gnu.org; Mon, 29 Mar 2021 14:33:46 -0400
Received: by mail-qt1-x82a.google.com with SMTP id j7so10021392qtx.5
 for <grub-devel@gnu.org>; Mon, 29 Mar 2021 11:33:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=XZMOrx282zfAIHo6C8oP4CaKtze+wNs37GjaJnROgO0=;
 b=U5tjYKjTZHrHtxGwB3wqp7Tu2cpI+ieyLmcu+dbCdFQ2O3Nq0NXmXW410j8XqXkHXK
 XisLPeJ7KVNagZMHcblj+GpCB3pHju2ybJhf6XM5gU6NuuFZWR/dCbj6Juffy7m1Myly
 G9COP8BMZkKFlekQ/lUxX+tzKxMp5inXlRqM1Ub7xNdJXDLG8r1fpk1FRBJvd/fgPmpT
 9wj9OfgD86UK3F6a3AyGJb32ZSxsEhvUCjNpNkD7lY/mAOfRY1sw3bpzqK2eyL9tHiGB
 MF7B7VJx+pq3y+V/ZjzYBKE1y1NnP1FMAQrQF9vCb+VV1TQisB/QILYoShLsMh2GtHpt
 KapQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=XZMOrx282zfAIHo6C8oP4CaKtze+wNs37GjaJnROgO0=;
 b=jRubw206lPlr8nX1V8z6WD75ZjqQfXtVjZBWLVZzJW5rcj/7yt18NzHA67AwlSHgwB
 KOne5lqIPHoE5lPgOZEbURqKshZBAp+XZ7y9AvMO7JIPTxIkoZpan0J1RLygzxVLCRC1
 IEQxNHN9JZB3SujuR9bjmEo2lJitrhHIcq12O7sG/Q1p3ZxfDPZeqzywIz3nrwOeDaUJ
 QjiERzFl6By4gPv2rd0myid6aVPxRQpRngV1uhtchN137spVSIis1Btz52o7E6srmwyu
 All7vOZD0JvLStnhdDGSgv0861zP5J4ZuTFxW1GTqW/QmVbg/SDfTSQdVxNoF9VKXBzn
 88bA==
X-Gm-Message-State: AOAM533L1RQZyUD/5Xr00I1TTx21NYvHFpKkeCC94MfIZTrjvdcysOVu
 QN7MvhAWdRuIwQhAfFkzUD+eSxvIHiE1JvNWjdw=
X-Google-Smtp-Source: ABdhPJwqOYqvsGuzyT+dl+c8Iwn5GgqDgep4itjpxEBlFWsnEa4YevdRFHAwhCb2pJRuptmPFOSlHsaysHlKrlYrnYw=
X-Received: by 2002:ac8:5cc4:: with SMTP id s4mr23747702qta.214.1617042817767; 
 Mon, 29 Mar 2021 11:33:37 -0700 (PDT)
MIME-Version: 1.0
References: <20210328224913.799167-1-raj.khem@gmail.com>
 <mvm5z1a5kbs.fsf@suse.de>
In-Reply-To: <mvm5z1a5kbs.fsf@suse.de>
From: Khem Raj <raj.khem@gmail.com>
Date: Mon, 29 Mar 2021 11:33:11 -0700
Message-ID: <CAMKF1sqPqiehMOHNi26SN7qOFX86A1dfJyQGTDbgONhXEdLhEQ@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: Restore the typcast to 64bit type
To: Andreas Schwab <schwab@suse.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Chester Lin <clin@suse.com>, Nikita Ermakov <arei@altlinux.org>, 
 Alistair Francis <alistair.francis@wdc.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=raj.khem@gmail.com; helo=mail-qt1-x82a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 29 Mar 2021 18:33:48 -0000

On Mon, Mar 29, 2021 at 3:24 AM Andreas Schwab <schwab@suse.de> wrote:
>
> On M=C3=A4r 28 2021, Khem Raj wrote:
>
> > this makes the type promotions clear and explicit
> > It was already typecasted to long but was accidentally dropped in [1]
>
> Note that long is 32-bit on riscv32, so the title is misleading (there
> was no cast to 64-bit type before).  The cast really was a no-op, as it
> didn't change the resulting type.  The issue is that the types of
> sym_addr, target_section_addr and offset are Elf_Addr (aka Elf32_Addr),
> which is an unsigned type (image_target->vaddr_offset is signed, but not
> wider than Elf32_Addr, so it doesn't change the overall type).  Thus
> when the result of the expression is extended to grub_int64_t it is
> always a positive value instead of the desired sign-extended one.
>

This is right I think, I initially typecasted it to long and then
changed to using grub_int64_t
and could have done better on commit message. Do you prefer a new revision =
with
better commit msg.

> > which stated to cause failures on riscv32 as reported in [2]
>
> Most likely the missing addend masked the error.

yes that's likely since addressed where it fails are 0xfffff....

>
> Andreas.
>
> --
> Andreas Schwab, SUSE Labs, schwab@suse.de
> GPG Key fingerprint =3D 0196 BAD8 1CE9 1970 F4BE  1748 E4D4 88E3 0EEA B9D=
7
> "And now for something completely different."

