Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klcwr-0003PT-Ae
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2020 14:10:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47208)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1klcwp-0003PJ-4U
 for grub-devel@gnu.org; Sat, 05 Dec 2020 14:10:23 -0500
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35]:39820)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1klcwm-0007fz-UN
 for grub-devel@gnu.org; Sat, 05 Dec 2020 14:10:22 -0500
Received: by mail-qv1-xf35.google.com with SMTP id ek7so4531814qvb.6
 for <grub-devel@gnu.org>; Sat, 05 Dec 2020 11:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=bjS/Cmujwpubum7KV4uPZ4uxZ58DImw69jtsV2ixDIc=;
 b=qUCtNLAK6FsEN0+mdnuj360zcFUV94OVGfavQKMy+kW4Ry2N6QEkP6/ZFgvx6lIweH
 xvqkfaEdhboV1zz8vlEH/MIFSHskvhUTZ2mmnvw0myE8yMnzcVH34/lZ546jKCxUnOFa
 xqEQu7IRNGlsmdrU3niJQRPGE1oYh2ZspSfyPyxM0lDA2xemPVI/qGlxDK/n5d/CfndY
 tNUOlrxC7KYyARrrW4jF2Zd8C3IPnoC2g2jYyVULTm4Fvz+gRv8PFoR5hDB6r6kjL8bL
 2LvSvCExyVglmplksano0cyvfZfdswDW7ly35SQwThtl776l+zBA6jBeMkk83lcv2a/L
 THsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=bjS/Cmujwpubum7KV4uPZ4uxZ58DImw69jtsV2ixDIc=;
 b=rsC29JeA51UaC3LQvyDkqMWfbqq7Ss+yg2ra1J5gQQWF1TXcG7Kj+yS5JU09EDwFEh
 1JaWYiiBXfy7vNXgC68C6bzrdZXKta5SCtWmltmjaZdbxNd7hs52o3I10vTEnDYMiP8U
 4GN2hjtoEeCjaWXxevjN5Ea/o1rokyii2N0PPlZ7/xBk1wDQ+A91PO3gyBf+8yjL7sGS
 8CrKzP2cTLeCCobwLvBvghOCPgDNNbhfAHYPlHKSi+/W6bSaOJrGMkng/I5c0b6cQ8Rv
 3P/PowiDb11DQzhF0DbOwV0TslZzojRCrxGD60RMEYSESN/jMTVh8ZnTU4F80wspBI6U
 rQig==
X-Gm-Message-State: AOAM530D6RkGGIQ9mRWOXe2q0o+y9D9IgIRfLr1DvaNEC98oR5BwPRrS
 4yvnHpgi9PFn0wDlciWB2UhNag==
X-Google-Smtp-Source: ABdhPJzE9dinKtFkePL8UTStsj7pSEPapHscEsCa8TSA4FRLzalmAUwLa9DGWDQ9s6IKlcQFpPjynQ==
X-Received: by 2002:a05:6214:a69:: with SMTP id
 ef9mr12975566qvb.50.1607195419446; 
 Sat, 05 Dec 2020 11:10:19 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id 100sm8696744qta.20.2020.12.05.11.10.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2020 11:10:19 -0800 (PST)
Date: Sat, 5 Dec 2020 13:10:07 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, "Vladimir
 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Mips-arc tests ever work?
Message-ID: <20201205131007.59a76b65@crass-HP-ZBook-15-G2>
In-Reply-To: <86030c7e-ab2e-a26b-da80-b51222ee6a98@physik.fu-berlin.de>
References: <20201205063355.3e8b9ce5@crass-HP-ZBook-15-G2>
 <86030c7e-ab2e-a26b-da80-b51222ee6a98@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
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
X-List-Received-Date: Sat, 05 Dec 2020 19:10:23 -0000

On Sat, 5 Dec 2020 14:47:40 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hello!
> 
> On 12/5/20 1:33 PM, Glenn Washburn wrote:
> > I'm looking into getting grub qemu testing working for the "mis-arc"
> > target. Is anyone running these tests successfully?
> 
> I'm running manual tests for all architectures before each release.

What exactly are manual tests?  Is that running manually the tests for
that target? (ie "make check" for that target)

Also what version of qemu are you running to do the tests?

> > In grub-shell that target passed the -M indy arguments to qemu.
> > qemu-system-mips64 is saying that that is an invalid machine type.
> > The available machine types are magnum, malta, mips, mipssim, none,
> > and pica61. The indy machine type appears to not be available since
> > at least qemu 2.5, perhaps it was dropped some time ago?
> 
> I could not find any reference to "indy" in the qemu git log. Are you
> sure it was ever officially supported? I assume the tests here were
> run on real hardware.

Take a look in "tests/util/grub-shell.in" and you'll find the offending
test code in grub.  I have no clue either way whether it was ever
supported, but someone obviously did because its in the test code.  And
that someone might be Vladimir (phcoder) who committed the code.  This
is why I'm wondering if it ever worked.

> > According to wikipedia the SGI Indy originally used R4k processors.
> > So would machine type mips be the one to use since its description
> > says "mips r4k platform"?
> 
> No, that was a different, generic machine type, see [1].

I'm confused by this response.  My qemu doesn't list a "r4k" machine
type and its version 4.2.1.  The machine type "mips" says its the r4k
platform, but that doesn't look like what's being removed in that
commit.  Reviewing the hw/mips/Kconfig, it looks like the machine types
have changed a lot since 4.2.1, so maybe it was renamed to "r4k"
(haven't checked yet).  However if it was renamed and is being removed,
that's going to cause further problems (when/if we use qemu 5.2 for
testing) because grub-shell is using the "mips" machine type for
"mips-qemu_mips" and "mipsel-qemu_mips".

> > But then why wouldn't it already use that machine type like the
> > target "mips-qemu_mips"?
> 
> It's possible the author of this change assumed that qemu supports
> the indy target which apparently it does not.

Vladimir?

> > So can anyone familiar with this tell me an appropriate machine
> > type of the above listed to use instead of indy?  Perhaps Vladimir
> > who committed that code can chime in?

Ultimately, I just want to know what machine should I use if not indy
for the "mips-arc" target?  I know very little about mips and what an
appropriate machine type would be for emulating this target.

Glenn

> 
> Adrian
> 
> > [1]
> > https://git.qemu.org/?p=qemu.git;a=commit;h=f169413c27130ac9ebf96a1212100bba92f348ba
> 

