Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mRLdU-0000xD-9U
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2021 17:43:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46648)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRLdS-0000wp-0i
 for grub-devel@gnu.org; Fri, 17 Sep 2021 17:43:06 -0400
Received: from mail-il1-x12f.google.com ([2607:f8b0:4864:20::12f]:38708)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRLdO-0003Rm-Mu
 for grub-devel@gnu.org; Fri, 17 Sep 2021 17:43:05 -0400
Received: by mail-il1-x12f.google.com with SMTP id q14so11791696ils.5
 for <grub-devel@gnu.org>; Fri, 17 Sep 2021 14:43:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=i2JzapCb9Mszd8MjyLcCxn/k12IC8DUR2/5L5JriQV4=;
 b=mr76svyaLn7ijnwTSx/6WmpcfWji59TwUa8pHKdIrQAsad0+GeKlDY5skDppLXzOXG
 DA/KbxNlxkEnWdpSEAdQh4yGZff1s5S3npypKQvlzfLT49jPA3bbpZKznK83q7T8evd8
 2PYPGS/IL73xHNNiThrVvqbgdZftciVGl77i03nQii2O/zoOvRt3xv+AZsXyBAuzcQwf
 ExWKfROiki9Qwo2A6FucT25Fzp4iY6SIxM/ujDRxX61Rs8A8cO5NAyOERm3vus8h7jOv
 d0nA7D2nq8TD4yO6qcCHDyBf5vwjS5QlQdGoEq5AoQm+y6i0mQ7SedccbnBIDdosEOms
 aavQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=i2JzapCb9Mszd8MjyLcCxn/k12IC8DUR2/5L5JriQV4=;
 b=Tnx9tuKCwCuMVAsEyWVHQO8lnEsON1rL/S06Sik0Mmvn59Fwf5Gcb7UvFDbOC7szpq
 O/uY6SDsT2h+Sykpe5Cgooyfu2082QIzwl6ZZTn3i8ruEksiINYa6iXtZvtU5tbeZBcv
 MZt+FpBpLnMKDB3c0xWy/QVpn6Seqsb/OGZ7H0xntGzXL2aEgShSALGahASIe8mB1f6H
 xNvKundZ+dDjQCcRpjvasM6++dGLr5SbGBv6tnaDl2UCbACrWZZBxG3B9vpcv9Sgm6uE
 xD2owjNdgHUprB56vlryj6Ica6AV/4gRl4mJ8jPDI4A1WvASA0HcwZYpwvMjJ4Z76OLr
 1hgg==
X-Gm-Message-State: AOAM532UH5rSqIK/80DZsqe57e0FcFzzO5hZLUaZSDq26S0IKsRrHe4m
 Qw1FBjjcUOj7a1gOQdEMRMV0P+ijhlPC6edk
X-Google-Smtp-Source: ABdhPJyAakq/JTqel+3OLafjtD+fJRj7u3UXJxFxKe+DYxuc6NToK2pkDMUFgU4krjAL/yDUK1V2zw==
X-Received: by 2002:a05:6e02:2167:: with SMTP id
 s7mr9370652ilv.314.1631914980932; 
 Fri, 17 Sep 2021 14:43:00 -0700 (PDT)
Received: from ubuntu ([2806:103e:1d:2421:9e05:7c55:51:e84b])
 by smtp.gmail.com with ESMTPSA id e6sm4357984ilc.15.2021.09.17.14.43.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Sep 2021 14:43:00 -0700 (PDT)
Date: Fri, 17 Sep 2021 21:42:49 +0000
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 7/8] tests: Exit with skipped exit code when test not
 performed
Message-ID: <20210917214249.0bf788fd@ubuntu>
In-Reply-To: <47afc3569a32b3890c3b80028ee1c67d29aaf2cc.1629874373.git.development@efficientek.com>
References: <cover.1629874373.git.development@efficientek.com>
 <47afc3569a32b3890c3b80028ee1c67d29aaf2cc.1629874373.git.development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::12f;
 envelope-from=development@efficientek.com; helo=mail-il1-x12f.google.com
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
X-List-Received-Date: Fri, 17 Sep 2021 21:43:06 -0000

On Wed, 25 Aug 2021 02:04:01 -0500
Glenn Washburn <development@efficientek.com> wrote:

> These tests were not performed and therefore did not pass, nor fail.
> This fixes misleading test exit code where, for instance, the
> pseries_test will pass on i386-pc, which is not a pseries
> architecture.
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  tests/ahci_test.in          |  8 ++++----
>  tests/cdboot_test.in        |  8 ++++----
>  tests/core_compress_test.in |  2 +-
>  tests/ehci_test.in          |  8 ++++----
>  tests/fddboot_test.in       | 16 ++++++++--------
>  tests/grub_cmd_date.in      |  2 +-
>  tests/grub_cmd_set_date.in  |  6 +++---
>  tests/hddboot_test.in       |  6 +++---
>  tests/netboot_test.in       | 12 ++++++------
>  tests/ohci_test.in          |  8 ++++----
>  tests/partmap_test.in       |  8 ++++----
>  tests/pata_test.in          |  6 +++---
>  tests/pseries_test.in       |  2 +-
>  tests/uhci_test.in          |  8 ++++----
>  14 files changed, 50 insertions(+), 50 deletions(-)

I missed that the test for grub_cmd_sleep.in on sparc64-ieee1275 should
be skipped as well. Its a trivial change and will add it on the next
revision of this series after review.

Glenn

