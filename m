Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5w3E-0006Wc-9g
	for mharc-grub-devel@gnu.org; Thu, 15 Dec 2022 16:46:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p5w3C-0006Ut-2X
 for grub-devel@gnu.org; Thu, 15 Dec 2022 16:45:58 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p5w39-0006Qy-EJ
 for grub-devel@gnu.org; Thu, 15 Dec 2022 16:45:57 -0500
Received: by mail-qt1-x82b.google.com with SMTP id h16so1070749qtu.2
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 13:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=suQv/v5RhqDRyT39kEUS3hQXRkByUe3XxnD6u219gcU=;
 b=ebmh0Z5e9D+T8MoadloDegzDH8imNSI1D5ONgH76fQcOEQpvtkLTVfkkqdCF0L9YaX
 s5NO9tZA6Hoxvre2iytCyCDIkKehNPjVSUS0DusDu/wEIC2aXR4/mhDMGFWKBS73BlhU
 ZqmjrOjRPdA7aspAbF4G8/Mn8/OAx1nX9vLUGRkX7SFLIhy3JIw32ZDh7/iKrl4W5ABN
 rx2Fb1YScR7zIoGOSrJtcdoYbLfNZCNn7xKlv/JNaYinbFlrXlgnIlePfRoi6KxDWU3U
 W3Jikvnpjy7lYHjmKdTjQBZRUK9SPShep/vNkFBUaRiwyol7/RPwE/3GlGfBm9pRy6AX
 TR1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=suQv/v5RhqDRyT39kEUS3hQXRkByUe3XxnD6u219gcU=;
 b=YCkdP+rdDhr+5T/Uc3PowPABSnIVyK1wCK0SChz3FxC0HOSyVelsb6oJywAoAIp6nv
 scCr89VXAF0wEkzhBkqvHvTbYdm3WY823H9eO6BHGpbNuDNqvM8Nj4u35/Gs0k0Loara
 Yv77NnkqpPkNRGLXgao+BDoDxnbYZpyHZsNIi8l2JNbYbR/58/PkTWYpDGl0onrdR05J
 B6HLxUnIKV+OoLz4vYVfpD4/0JmuLSG6cVsbCkpmpeUFiTu1bn3CWWV3hNnbLzPYajsY
 eFnNO8xXnZwiiCay+TQXM9rXkxKLXTUN+Lw7MMHNaRFrSqDaERbrZh/XvH7pGOcBluyj
 ECWg==
X-Gm-Message-State: ANoB5pnWyYZcLSt7Y+lMXw1C5rTSIQUgGTFoPysGruVZ3BOOUEtZO4XD
 MhtSJR21r0/f3mrXbbWLsWzkX2jAHTIQQB3m
X-Google-Smtp-Source: AA0mqf72Lf7jTVoSt/9S4u6ERTNQ20xZkmhABqhI2lnu9CYHawqs3Xj74csVpJR2hlYb16bHN2luQg==
X-Received: by 2002:ac8:6b42:0:b0:3a7:f3e7:5149 with SMTP id
 x2-20020ac86b42000000b003a7f3e75149mr39065139qts.61.1671140753133; 
 Thu, 15 Dec 2022 13:45:53 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 ca18-20020a05622a1f1200b003a7ee9613a6sm110338qtb.25.2022.12.15.13.45.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Dec 2022 13:45:52 -0800 (PST)
Date: Thu, 15 Dec 2022 15:45:37 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Cc: Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH 0/2] EFI chainloader improvement
Message-ID: <20221215154537.5bd6b7db@crass-HP-ZBook-15-G2>
In-Reply-To: <cover.1661487848.git.development@efficientek.com>
References: <cover.1661487848.git.development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 15 Dec 2022 21:45:58 -0000

On Thu, 25 Aug 2022 23:32:01 -0500
Glenn Washburn <development@efficientek.com> wrote:

> This series improves the EFI chainloader. I've noticed for a while
> now that chainloading would fail when root=memdisk. It didn't really
> make sense because I was specifying the image to chainload as
> device+path, so why would it care about what my root was. But I
> noticed that if I changed the root to the device the image file was
> located on, then chainloading worked. The second patch fixes this by
> removing some previous assumptions that I don't believe are valid
> (eg. that LoadImage needs a valid device path).

In a previous response to Dimitri Ledkov, I got confused as to what the
DevicePath parameter to BootService.LoadImage was supposed to be. I
was thinking it could be a kind of equivalent to the shell's current
working directory. According to the spec 2.10 7.4.1, it is "the
DeviceHandle specific file path from which the image is loaded." So
really $root should have nothing to do with it, unless the chainloaded
file is not specified with a leading device component. My conclusion is
that the current implementation violates the spec.

The right thing to do is to try to make a device path from the path of
the chainloaded file. If a device path can not be made (eg. the file
can not be accessed from the firmware) then the DevicePath parameter
should be NULL, which is valid because the parameter is marked optional.

So, Daniel, actually I think this patch does the right thing and is
ready for review.

Glenn

> Glenn Washburn (2):
>   efi/chainloader: Do not require a valid $root when chainloading
>   docs: Document that extra arguments to chainloader on EFI
> 
>  docs/grub.texi                     |  7 +++++--
>  grub-core/loader/efi/chainloader.c | 31
> +++++++++++------------------- 2 files changed, 16 insertions(+), 22
> deletions(-)
> 

