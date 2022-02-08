Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHYOe-0000Fg-KA
	for mharc-grub-devel@gnu.org; Tue, 08 Feb 2022 16:51:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34604)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHYOS-00009S-4O
 for grub-devel@gnu.org; Tue, 08 Feb 2022 16:51:34 -0500
Received: from [2607:f8b0:4864:20::f2c] (port=43739
 helo=mail-qv1-xf2c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHYOM-00060S-Vs
 for grub-devel@gnu.org; Tue, 08 Feb 2022 16:51:22 -0500
Received: by mail-qv1-xf2c.google.com with SMTP id a28so310567qvb.10
 for <grub-devel@gnu.org>; Tue, 08 Feb 2022 13:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=lWdumk2WYYSGdb433JSZksNeJXrjz3ilBth3s3rRbtY=;
 b=oE6FnejYDp2k4QCOyKNa4fY1/9OLOsukNO3q0xEus5QQ/oSAYh2StIPR7SCGbxaB8O
 adyZ/UcG3DBXlm91u1uMkF8uuKfdex4LlF3s5m2IN0A7tvxfGnWZle4bzFQ+XWzo6KWK
 GrLaWGEfbLGD/54MG03Dvb1NvObxRMw9zW/Jjw6fWp42L2Amz2fBgCBUCX/z6PDSYTrH
 SXIyqWemdznuK27QdwyBz4jV/y6iWLbLIybKEaQiMVeakCRauElY1vhVw9m26PB5tOV9
 F+wLHZ+HLc2jzUCOsdN9aiaK6jEuLo/eOWuYMzvoeW7oex71KDtSn0apHO7qWovP8zyF
 RtYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=lWdumk2WYYSGdb433JSZksNeJXrjz3ilBth3s3rRbtY=;
 b=XW44qr5sw8qZkSCwnHxXX/edSthVTJuU4QrDX3OVwjRE6tXe2lLCJ3J6hiZeweaHh0
 Hy09L3uzaBqJuECcr5cKMb5jm+GY8BPNDqQspvaGXd6c46B0AqU1vLGHdfnsNcfLvLY6
 tkERkCYjxZUq4A5awPYMgJGlI55tqfU159OQ4aBSF6NUDxPEoz3C43fcUkbsY2gSy9cM
 We98T5CncV9go4wCgHsbr9UiEn1BNJ1rPR8caLPXkA32vUGdPuQ3fdoDHDNw9YfnAHZM
 /djMByq6Lo9iMXM8p6e2SCLngAZZIV9ry4yMCasrIj3sI0W7QTEnQeXuQEul7uqvR9nt
 8g4Q==
X-Gm-Message-State: AOAM532XRt1fLueDSilGlGMb4oJkS23hXZGcWmc3ElVJvYlhPjLLZCpo
 5MiOH6SWrYe110dHzZ43J4Vlcw==
X-Google-Smtp-Source: ABdhPJwevn5fHUIm6Ip7Xia8qRQhRM6Ie5PIuI16WbFbikmw+aLiB9J/bIQomagBsqGbxxTHgYcdhQ==
X-Received: by 2002:a05:6214:d4c:: with SMTP id
 12mr4681438qvr.93.1644357048609; 
 Tue, 08 Feb 2022 13:50:48 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id w14sm6912992qkp.57.2022.02.08.13.50.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Feb 2022 13:50:48 -0800 (PST)
Date: Tue, 8 Feb 2022 15:50:21 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
Subject: Re: [PATCH 2/2] tests: Add check-native and check-nonnative make
 targets
Message-ID: <20220208155021.1336f132@crass-HP-ZBook-15-G2>
In-Reply-To: <20220208161032.a64aq2xil6ovt7u3@tomti.i.net-space.pl>
References: <cover.1642038982.git.development@efficientek.com>
 <d334efa2c0aa0b2a30c67459c522947ceffc6ff3.1642038982.git.development@efficientek.com>
 <20220208161032.a64aq2xil6ovt7u3@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2c
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Tue, 08 Feb 2022 21:51:35 -0000

On Tue, 8 Feb 2022 17:10:32 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Wed, Jan 12, 2022 at 08:19:04PM -0600, Glenn Washburn wrote:
> > This allows for testing only tests that run directly on the build machine or
> > only tests that run in a virtualized environment. When testing multiple
> > targets on the same build machine the native tests only need to be run once
> > for all targets. Whereas, the nonnative tests must be run for each target
> > because the test is potentially compiled differently for each target.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> This patch makes bootstrap unhappy:
>   Makefile.am:27: warning: check_SCRIPTS multiply defined in condition TRUE ...
>   conf/Makefile.common:107: ... 'check_SCRIPTS' previously defined here
>   Makefile.am:10:   'conf/Makefile.common' included from here
>   Makefile.am:28: warning: check_PROGRAMS multiply defined in condition TRUE ...
>   conf/Makefile.common:110: ... 'check_PROGRAMS' previously defined here
>   Makefile.am:10:   'conf/Makefile.common' included from here
>   Makefile.am:29: warning: TESTS multiply defined in condition TRUE ...
>   conf/Makefile.common:128: ... 'TESTS' previously defined here
>   Makefile.am:10:   'conf/Makefile.common' included from here
> 
> I have just taken patch #1.

I didn't notice this as it seems to have no effect on building or
testing. I'll send an updated patch removing these warnings.

Glenn

