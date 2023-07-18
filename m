Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qLsHd-0006O1-OT
	for mharc-grub-devel@gnu.org; Tue, 18 Jul 2023 17:31:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qLsHc-0006Nr-OF
 for grub-devel@gnu.org; Tue, 18 Jul 2023 17:31:00 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qLsHa-0001Xv-3d
 for grub-devel@gnu.org; Tue, 18 Jul 2023 17:31:00 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-4f9fdb0ef35so10491639e87.0
 for <grub-devel@gnu.org>; Tue, 18 Jul 2023 14:30:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689715852;
 x=1692307852; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=bVjmZBXqtYConndWT8bE7R+Fj2buiPiVxAz+7dm5Nys=;
 b=0Ta6qNrC6kM8Twfl27pl0uCgeRCQ/R/yaoN9E7F+aEPXvgLBDd3KWXqD2+vZng6aKk
 hDvxxi/fQkiABecKRXOuu9AVimAPbfrSysdOUXmZnMInbiNIYXIMH7I4ceqKSJscTt0T
 xR7++9Z8TQr3nOGV5bPdE1+PaFBtpuwbHSGs+dCmWcwl1whvYUq6O1UOhJruA7qIVf0o
 KoM6b7LI1TXQZaX08PMPyrAAzAT8Uo3UydNuPDylkQpLzBU5PdixlEbwbwG3EcjkdOtO
 dEnfUFZrNqsFQJUTkH/hVtqCn8UCWqjo4gFLeB8kliKcIpKAQa9dctwHrhgz7WVQS80O
 HXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689715852; x=1692307852;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=bVjmZBXqtYConndWT8bE7R+Fj2buiPiVxAz+7dm5Nys=;
 b=fAJIFvHFO4Q1vQ4z5Qs5sUTUXy1v9UGgktmQ0Ilsb4DiaGkZEr0c9itmX1V4Rdc2Rb
 uIwdMoJ5kR5gFQRadwZMZsb0pngSM0jxcHfDoa+GJkLdipMqNrkF9Pq4IvDWQ0hwO/ZN
 FDC0WatCd/nWFiY5qMqkYoIe+GAS0ucrhkDDX5AXRiUFvZSdCeghcKsFP3ZGKi2jEZGX
 DNnqB9811XCr57owf3wgy3Iw7ytw1XDnom02mZSsLB1Cr2drmNiCrE4T6okG2gRiqKCr
 W1OViW09ZUqwhFWPgNBzBa4F+bTUFxWoch5SsGxO0+JggId5fb3OpUFFfzZgRqBDvAgp
 Sf1Q==
X-Gm-Message-State: ABy/qLYD4ttekvTRjiG2xtR+bJZv1x0Pjbij78S/AbqvYDS/tsABCSVw
 afgrIDXE2yhoU9jshyCsRoEQEA==
X-Google-Smtp-Source: APBJJlGj3+SQfROFXaJHkP5lygikyPh9P/DJd+iOmSiX1sEsU9Nj8XkWkhBlsEYEqA+imaEYCsUtWQ==
X-Received: by 2002:a05:6512:158d:b0:4f8:742f:3bed with SMTP id
 bp13-20020a056512158d00b004f8742f3bedmr13810372lfb.37.1689715851578; 
 Tue, 18 Jul 2023 14:30:51 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 y12-20020ac255ac000000b004fbb424c362sm614101lfg.150.2023.07.18.14.30.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Jul 2023 14:30:51 -0700 (PDT)
Date: Tue, 18 Jul 2023 16:30:44 -0500
From: Glenn Washburn <development@efficientek.com>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: backtrace command broken on x86_64-efi in QEMU
Message-ID: <20230718163044.50cf52af@crass-HP-ZBook-15-G2>
In-Reply-To: <ZLYSy-wm6qhKFgCy@dj3ntoo>
References: <20230717160709.768f2396@crass-HP-ZBook-15-G2>
 <ZLYSy-wm6qhKFgCy@dj3ntoo>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=development@efficientek.com; helo=mail-lf1-x134.google.com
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
X-List-Received-Date: Tue, 18 Jul 2023 21:31:00 -0000

On Mon, 17 Jul 2023 23:19:23 -0500
Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:

> On Mon, Jul 17, 2023 at 16:07:09 -0500, Glenn Washburn wrote:
> > I haven't run this on real hardware, but I would guess it would exhibit
> > the same behavior. Here's the output I get:
> > 
> > grub> insmod backtrace
> > grub> backtrace
> > 0x41: 0x0 (0x0,0x0,0x0)
> > Invalid stack frame at 0x41 (0xc00002)
> > 
> 
> I rebooted into the GRUB console on my machine and ran the same set of
> commands. It seems to just hang. I left it for about 10 minutes before I
> force rebooted.

Thanks for verifying this on real hardware. To be clear, you get no
output and it just hangs, or you get the output above and then it
hangs?

It doesn't hang in QEMU (maybe just by chance). I initially thought this
was partially related to this code not taking stack smashing
instrumentation into account. But it doesn't look like GCC is
instrumenting any of those module functions, and I got similar behavior
when built without stack smashing support. I think the root issue as
I'm seeing it is that %rbp is being used by GCC as a general register,
not as the base pointer for a frame, but this code assumes it does.

I'm guessing that for you grub_backtrace_pointer() was called with a
NULL argument (%rbp was 0) or something else random that caused a
read fault which is not handled by GRUB.

> 
> Running 2.12~rc1 on x86_64-efi installed through Gentoo.

Out of curiosity, what configure options is Gentoo building GRUB with?

Glenn


