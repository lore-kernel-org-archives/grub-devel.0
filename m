Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qLs7e-00052v-7j
	for mharc-grub-devel@gnu.org; Tue, 18 Jul 2023 17:20:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qLs7a-00050N-Pt
 for grub-devel@gnu.org; Tue, 18 Jul 2023 17:20:40 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qLs7X-0007ec-W0
 for grub-devel@gnu.org; Tue, 18 Jul 2023 17:20:38 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-4fb9ae4cef6so10182096e87.3
 for <grub-devel@gnu.org>; Tue, 18 Jul 2023 14:20:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689715230;
 x=1692307230; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=lX02y2H+J8Q/LWHeLj12J3pBY9fYvxlBvma8JaVuzwI=;
 b=OTxYqUI30+b+nbjwPagdb7xF3dD0CHXqQNC9bJ0FedY37U35sGBGN43WQ4hYVKIhal
 Zuk86QVsTAxnVj2COQ0COMB4ni5oqugQkfjcNoMTbl3iGWbMvCz20GYPJXbpnratsz6l
 KDMSVgwMWHl9jxQKE82LyHljqhSu47BcM+RNfH7zn6S2ybu4wFFDQgIpLHX6HnHEKzCL
 DiyOjsMUMrFpWX8u2J+KfvtbGLbt4TJyUvtYNuRRgfJlgXetgltCU3yF+ejBJ7Sd1aUD
 CcX63QtvDY6YPXMA1/+1ZkDyM3qT5hrNsnhS2ftZrq/FM10ZBtzrSADZRcAG1PaOh6sM
 b8ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689715230; x=1692307230;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=lX02y2H+J8Q/LWHeLj12J3pBY9fYvxlBvma8JaVuzwI=;
 b=enwAhQIT4epUZN3Oz4SQD1tFY9SV4GCiWT4NfUs8cjpAfrgYM8k7xgvLvpbl/CMAqc
 L/N/E7pE7e8X6bW2N1t4lFWlE/WAzpyemmoMGLagQzwjQALK1CHA4g1Vw+PLkI6ulFqX
 xRfdnId7mldNFSPCYP6+HlJF48TJlF+mPvOTRm/aDvvcnGHyfTI2AJwC7oUYVzElHOQD
 Y91B2d7QWd4tanI4k3DCAPcUeTvlkAtexqN7DHuGRVcLizglIbRKZSrClA3fXVAWhyG+
 cwngNIUoAP4lNIEuxIsrmBKbcm6n8biEJFQN8blmOjUAkze+oSfrJl5qROpJzhWE10B/
 vS6w==
X-Gm-Message-State: ABy/qLadOjeXU7deRGH70ajCfFCwiCq1/GmxvxLt/WUsz1vZU8LI5KGn
 1Mv76/ylzJmikRhIMS0Y1LBq1o40wRqleqmfX1A=
X-Google-Smtp-Source: APBJJlEiCLr9m8UGNOfagMFaxw1bWBX/D7Fp8RoaYq1B+5DCHSzP76Zovr73H3V7dwkN65Baquxa1Q==
X-Received: by 2002:a05:6512:1093:b0:4fb:cc99:4e90 with SMTP id
 j19-20020a056512109300b004fbcc994e90mr12061035lfg.37.1689715229611; 
 Tue, 18 Jul 2023 14:20:29 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 j19-20020ac253b3000000b004fb964d48e6sm613118lfh.95.2023.07.18.14.20.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Jul 2023 14:20:29 -0700 (PDT)
Date: Tue, 18 Jul 2023 16:20:12 -0500
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Cc: Ard Biesheuvel <ardb@kernel.org>, Chris Coulson
 <chris.coulson@canonical.com>, Peter Jones <pjones@redhat.com>
Subject: Re: [RFC PATCH] efi: Disable stack smashing protection on
 grub_efi_init()
Message-ID: <20230718162012.1b619ed8@crass-HP-ZBook-15-G2>
In-Reply-To: <20230718054714.3090126-1-development@efficientek.com>
References: <20230718054714.3090126-1-development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=development@efficientek.com; helo=mail-lf1-x136.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 18 Jul 2023 21:20:41 -0000

On Tue, 18 Jul 2023 00:47:14 -0500
Glenn Washburn <development@efficientek.com> wrote:

> GCC is electing to instrument grub_efi_init() to give it stack smashing
> protection when configuring with --enable-stack-protector on the x86_64-efi
> target. In the function prologue, the canary at the top of the stack frame
> is set to the value of the stack guard. And in the epilogue, the canary is
> checked to verify if it is equal to the guard and if not to call the stack
> check fail function. The issue is that grub_efi_init() sets up the guard
> by initializing it with random bytes, if the firmware supports the RNG
> protocol. So in its prologue the canary will be set with the value of the
> uninitialized guard, likely NULL bytes. Then the guard is initialized, and
> finally the epilogue checks the canary against the guard, which will almost
> certainly be different. This causes the code path for a smashed stack to be
> taken, causing the machine to print out a message that stack smashing was
> detected, wait 5 seconds, and then reboot. Disable grub_efi_init()
> instrumentation so there is no stack smashing false positive generated.
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
> I recently discovered that my OVMF (debian version 2020.11-2+deb11u1) was
> not initializing the stack guard because the firmware was did enable support
> for the RNG protocol. It turns out that the RNG protocol is not enabled
> unless a source of randomness is found, which can be added with the QEMU
> arguments "-device virtio-rng-pci". This issue did not occur when the
> guard was not initialized in grub_efi_init() because the uninitialized
> value of the guard would be used for the canary, and sinice nothing changed,
> the canary and guard would be the same at the end of grub_efi_init().
> 
> Initially to solve this, I tried to set the canary in grub_efi_init() after
> the guard gets initialized. The problem I ran into is that gcc outputs
> instructions that use the base pointer register as a general purpose
> register. I couldn't come up with another method of generically figuring
> out where the start of the frame was so that I could set the canary. The
> rsp register is offset by the functions local variables which are variable
> as code is inlined or otherwise changes. Knowing the offset of the stack
> pointer to the frame start, I could properly set the canary. But again,

I was limiting my thinking to having the frame detection be solely
within grub_efi_init(). I can think of a couple other options, but they
are kludges, and may not be as applicable to non-x86.

 1. From the caller of grub_efi_init(), pass in the value of %esp as an
    argument via an asm statement. This requires changing the
    declaration to "void grub_efi_init (grub_addr_t *frame_base). Then
    add frame_base-2 should be the canary.
    * I mainly don't like this because changing the declaration is ugly.

 2. Similar to (1), but store in unused register and then use asm in
    grub_efi_init() to get at the value.
    * This seems hacky, since this is effectively passing an extra
       argument that is invisible C function declaration.

 3. Similar to (1), but in caller store %esp to a global variable and
    then read global from grub_efi_init().
    * Less hacky, but still kinda hacky and requires an unnecessary
      memory write.

 4. Statically initialize guard to unique value. Then in
    stack_protector_init() search stack memory for value with
    statically initialized guard value and assume if found that its a
    canary. Once found the canary, overwrite it with the new random
    guard value. The stack is short at this point, so we can limit the
    search to say 8 pointer sizes.
    * I have changes that implementing this and it works. This is fairly
      clean, in that no asm calls are needed, but its still kinda hacky
      in that it only checks up to a certain depth, which might not be
      enough if the code (radically) changes. My working implementation
      assumes that the canary has pointer size alignment, which may not
      be true on some platforms(?).

Of these, I like (4) the best, as it involves no inline assembly and
feels minimally intrusive.

Glenn

> if local variables are added or subtracted, including in inlined functions
> called, that offset will need to be regenerated. And its fragile because
> different verions of GCC or optimization levels may change this offset also.
> 
> If there was a robust way to set the canary, I think that would be preferable
> so that we can get stack smashing support on the function. Any one have ideas?
> 
> Another thing that has troubled me is why has no one else seen this behavior
> in the last several years that this code has been active? Do distros already
> have a patch for this? Is the RNG protocol supported by virtual no bare
> metal firmwares? I don't hit this issue on test machine, so I'm lead to
> believe that it must not support the RNG protocol (but I've yet to check).
> Are there other explanations for this that I'm missing?
> 
> Glenn
> ---
>  grub-core/kern/efi/init.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
> index 6fe1ff8c868e..e759cc315b85 100644
> --- a/grub-core/kern/efi/init.c
> +++ b/grub-core/kern/efi/init.c
> @@ -102,7 +102,7 @@ stack_protector_init (void)
>  
>  grub_addr_t grub_modbase;
>  
> -void
> +__attribute__ ((__optimize__ ("-fno-stack-protector"))) void
>  grub_efi_init (void)
>  {
>    grub_modbase = grub_efi_section_addr ("mods");

