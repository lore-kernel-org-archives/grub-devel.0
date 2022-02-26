Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNmEh-0007cJ-W5
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 20:51:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nNmEf-0007bc-Fs
 for grub-devel@gnu.org; Fri, 25 Feb 2022 20:51:01 -0500
Received: from [2607:f8b0:4864:20::431] (port=34688
 helo=mail-pf1-x431.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nNmEc-0002x8-VA
 for grub-devel@gnu.org; Fri, 25 Feb 2022 20:51:01 -0500
Received: by mail-pf1-x431.google.com with SMTP id g1so6214137pfv.1
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 17:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:reply-to:mime-version
 :content-transfer-encoding;
 bh=OfW61yG3xNYvbuWPQ4r6KAzHxVAyEjjrCYdYEUUf3Bc=;
 b=vtZRcYxbQAq1nz1PCAfWzsZxCJaRYf71aEq94T0JoHLkr99/2H7ArUVDvV0LN+eWp+
 fq7A54nsmGfUoD2CaLlL0DtQADZX1YaIgvQnsdo4YWu6Dtf5/JH1lc83VD8SSMJksSI3
 mEvWmo00qqm201mdx9Mvd4y9MgwLPIgn6Ba/HmyCzGcRLC929DCI2BdVEAeB3n5xrYNw
 U4h4y95DGuzKKc2nef37hCV2QrBbcMzsGhPV1AcaMp7ki98mjHeLvKUZ/We5bJhjatUz
 kxBoL9SH2K0Zy2o3AsSYGdlkySzg4zjsiV2D45GBjyH46mM9oKTBRmsckSxogJJFTUq8
 1JhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:reply-to
 :mime-version:content-transfer-encoding;
 bh=OfW61yG3xNYvbuWPQ4r6KAzHxVAyEjjrCYdYEUUf3Bc=;
 b=MvTNNkPg0IqeYr6BpEB0Xa2Akrs5FMbgM4X6GFL7Cm2ijgCA1gQqyuhX23zIG14zht
 Mz4tpR58g/WCliJZ9ZUJwfS61U62TWAYtGbz3f1x20SxETghdzyzJPiWW3QHUM0PnNXw
 TumCD8UjLlu7Nm/M6XzafjffRb1bWOfw/s1KaqZKOW6mCNnm+ieJzvLD4ASGRhHEiOfP
 2kR8gCxcHyX4+7JKQR7kSIJyOSeJ7vUrbcto6hB7AMcj0EBffHiCH/MC3FUthXbn2JQ9
 DWJjRkhH0D/hf5DaDFmUGEV+oW39lORMWHzCEknArqSHUHI0OdOBsLa09rxvz/5XCLcc
 bX4A==
X-Gm-Message-State: AOAM531V24hEqRnoSEQzfg+EcsMHzjVGCYOdqpxiq1ueaB1SbMy+Tx31
 4SRe+mo68pmYs/38FkPK5vbTjQ==
X-Google-Smtp-Source: ABdhPJwyRN7iwf+IJYGyv89dYbA73gbAz1AgFQCN8QMNQx0+7k8AN+VleDfzWmSUs+0ozSAuHu1k1Q==
X-Received: by 2002:a63:c13:0:b0:375:5941:1fea with SMTP id
 b19-20020a630c13000000b0037559411feamr8301427pgl.33.1645840257503; 
 Fri, 25 Feb 2022 17:50:57 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 e14-20020a056a001a8e00b004e136d54a15sm4847661pfv.105.2022.02.25.17.50.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Feb 2022 17:50:57 -0800 (PST)
Date: Fri, 25 Feb 2022 19:50:46 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Robbie Harwood <rharwood@redhat.com>, grub-devel@gnu.org
Subject: Minimum compiler version (was: Re: [PATCH v5 0/4] Update gnulib and
 drop some patches)
Message-ID: <20220225195046.62895cec@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::431
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=development@efficientek.com; helo=mail-pf1-x431.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sat, 26 Feb 2022 01:51:01 -0000

On Tue, 22 Feb 2022 18:17:51 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:
> The GRUB INSTALL file says:
> 
>   The Requirements
>   ================
> 
>   GRUB depends on some software packages installed into your system. If
>   you don't have any of them, please obtain and install them before
>   configuring the GRUB.
> 
>   * GCC 5.1.0 or later
> 
> So, even if it is old it is perfectly valid compiler according to the
> GRUB docs.
> 
> Hmmm... What are the latest gnulib minimal compiler, linker, etc. requirements?

In working on the testing system, I noticed that kernel.org provides no
RISC cross compilers for x86_64 for GCC version < 7.3. I'm not sure if
that's because there isn't support in earlier versions. The other
recommended pre-built cross toolchain site toolchains.bootlin.com only
has prebuilts for somewhat recent GCC versions (9.3 is the earliest for
risc32/64). So the documentation above may be misleading for RISC.

I like the idea of really old GCC versions be supported if its not a
burden, but are we actually testing that GRUB does compile with 5.1.0
(at a minimum even for releases)? I think the minimum supported version
of GCC should be a version that is actually tested with.

GCC 5.1.0 looks like it came out on April 22, 2015[1] and 5.2 was used
in Ubuntu Xenial from 2016 (which is no longer supported). At what
point do we bump up the minimum supported version? And doing so
wouldn't mean that GRUB can't be compiled with eariler versions of GCC,
it just means we don't test that. I also think it would be acceptable
to accept patches that fix issues with compiling on GCC versions less
than the stated minimum supported version (with in reason and subject
to discretion).

One idea is to update the minimum supported version every release cycle
to the lowest GCC version that is about 5 years old (that's artitrary
but seems reasonable).

I'm interested in this because it seems to imply that for the testing
system it should do two compilations for every target, one for the
munimum supported GCC and one for a somewhat recent version.

Glenn

[1] https://gcc.gnu.org/releases.html

