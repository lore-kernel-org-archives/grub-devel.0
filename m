Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmUwI-00019e-2e
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 23:49:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53356)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmUwG-00019H-NI
 for grub-devel@gnu.org; Mon, 07 Dec 2020 23:49:25 -0500
Received: from mail-ot1-x343.google.com ([2607:f8b0:4864:20::343]:39819)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmUwE-0007lm-No
 for grub-devel@gnu.org; Mon, 07 Dec 2020 23:49:24 -0500
Received: by mail-ot1-x343.google.com with SMTP id d8so6868953otq.6
 for <grub-devel@gnu.org>; Mon, 07 Dec 2020 20:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=mSO+s2j0w0XocpsCqYuf00rDJwUl4T/RQ0TdNbAT8Nk=;
 b=GIIsulUa9su9FVAOJZ3EvBvmDbHrwxicCVQiwWQtZGaAOue8KV9/5jfgis/UMGs6yC
 N5XWFMpk5lZS8whck8rh8O3luaKuE/U0Vafqie9SEVnh6XILxwn+l0i3WOX0d+EXSO1D
 015a9/Ubm+HlS2AgqnfQNx9faXSwkgtMCZeOOHTTogG9siVpJlaAHqJChTJB6lMyzsuv
 Zoh0LejNBtIfRNhaD+e6WrTbBv7WoL17dQZIAT4jN4smXxvwcpKQi3dWI2/eNIGun1c1
 NaWRD7tmccBpy1tKIPGPwezJYgk476LEl8cnGdDnE6jm2v5n66h/lH6ZMsqHXl0N8nQC
 Fu6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=mSO+s2j0w0XocpsCqYuf00rDJwUl4T/RQ0TdNbAT8Nk=;
 b=JpYp4yooLlL18YZEOWpMBb42RFRXH/1mJBZMy1UIVgufzhYWWuPF7pDmzqNRZiRuXe
 d+9Fey7rJ4NTQtYtqCoQZOIvZW6IDQ3dLV9iCW39y6CXg6FrTSC7U8YZ1tkWYT6Y+FVl
 T+5X3O1RYijUWaeXTpxiCP0r+zTkiu3C47oS12JOuMJVrFYF/czyxmZyKc7LWMYdGjjZ
 X7O5J7ubMdQEmS4uYfeDzqmS0ht/P08I65KZBEOd0hVGYzX8+rbQFrT7koWBtlKb5eFI
 UEyV2mDy+xnooI8b4yJigzM0hA0hRaJXuR7EwSKNiVzncXlvVrZRjzdbyOMn+LezLEjP
 64sQ==
X-Gm-Message-State: AOAM532lz4ZrUGj3C8N9OpFynIYLryBweBudnjzhNZGlBuCnFT7Mxw8j
 73+60k5FSTXRPnQ76PDFSbr/HA==
X-Google-Smtp-Source: ABdhPJzQf7htSwteBuLB1GHJ+Kg+5oWhue8+VBtm820Mt2FV/+8h6KXr+KpXITZcxdFB0lWPXLzCZw==
X-Received: by 2002:a9d:2664:: with SMTP id a91mr14629600otb.291.1607402960678; 
 Mon, 07 Dec 2020 20:49:20 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id q129sm3449931oif.43.2020.12.07.20.49.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2020 20:49:20 -0800 (PST)
Date: Mon, 7 Dec 2020 22:49:18 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, The development of
 GNU GRUB <grub-devel@gnu.org>
Subject: Re: Mips-arc tests ever work?
Message-ID: <20201207224918.0bd39fb1@crass-HP-ZBook-15-G2>
In-Reply-To: <061902ac-b834-a3d0-d9c7-5355cb942cf4@physik.fu-berlin.de>
References: <20201205063355.3e8b9ce5@crass-HP-ZBook-15-G2>
 <86030c7e-ab2e-a26b-da80-b51222ee6a98@physik.fu-berlin.de>
 <20201205131007.59a76b65@crass-HP-ZBook-15-G2>
 <061902ac-b834-a3d0-d9c7-5355cb942cf4@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::343;
 envelope-from=development@efficientek.com; helo=mail-ot1-x343.google.com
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
X-List-Received-Date: Tue, 08 Dec 2020 04:49:25 -0000

On Sat, 5 Dec 2020 21:28:05 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> On 12/5/20 8:10 PM, Glenn Washburn wrote:
> >> I'm running manual tests for all architectures before each release.
> > 
> > What exactly are manual tests?  Is that running manually the tests
> > for that target? (ie "make check" for that target)
> 
> Yes. I'm test-compiling GRUB natively, run "make check" and also
> perform test installations in some cases.

Ok so I'm clear, since you're running "make check", your qemu tests for
mips-arc are failing due to indy not being a machine type, correct?

> > Also what version of qemu are you running to do the tests?
> 
> I'm performing all tests on real hardware. I have access to all
> architectures supported by GRUB either through my personal hardware
> zoo, the Debian project of which I am member of or the GCC compile
> farm for which I am also providing hardware.
> 
> You are free to register for the GCC compile farm and use it yourself
> [1].

Cool project, thanks for the tip.

> >> I could not find any reference to "indy" in the qemu git log. Are
> >> you sure it was ever officially supported? I assume the tests here
> >> were run on real hardware.
> > 
> > Take a look in "tests/util/grub-shell.in" and you'll find the
> > offending test code in grub.  I have no clue either way whether it
> > was ever supported, but someone obviously did because its in the
> > test code.  And that someone might be Vladimir (phcoder) who
> > committed the code.  This is why I'm wondering if it ever worked.
> 
> Maybe he used a fork of qemu for these tests.
> 
> >>> According to wikipedia the SGI Indy originally used R4k
> >>> processors. So would machine type mips be the one to use since
> >>> its description says "mips r4k platform"?
> >>
> >> No, that was a different, generic machine type, see [1].
> > 
> > I'm confused by this response.  My qemu doesn't list a "r4k" machine
> > type and its version 4.2.1.  The machine type "mips" says its the
> > r4k platform, but that doesn't look like what's being removed in
> > that commit.  Reviewing the hw/mips/Kconfig, it looks like the
> > machine types have changed a lot since 4.2.1, so maybe it was
> > renamed to "r4k" (haven't checked yet).  However if it was renamed
> > and is being removed, that's going to cause further problems
> > (when/if we use qemu 5.2 for testing) because grub-shell is using
> > the "mips" machine type for "mips-qemu_mips" and "mipsel-qemu_mips".
> 
> Well, either way, the r4k machine no longer exists in QEMU 5.2.
> 
> >>> So can anyone familiar with this tell me an appropriate machine
> >>> type of the above listed to use instead of indy?  Perhaps Vladimir
> >>> who committed that code can chime in?
> > 
> > Ultimately, I just want to know what machine should I use if not
> > indy for the "mips-arc" target?  I know very little about mips and
> > what an appropriate machine type would be for emulating this target.
> 
> I guess "malta" would work, too.

Ok, see if that works.

> Adrian
> 
> > [1] https://gcc.gnu.org/wiki/CompileFarm
> 

