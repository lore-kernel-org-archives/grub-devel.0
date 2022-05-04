Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmN0N-0004XU-P4
	for mharc-grub-devel@gnu.org; Wed, 04 May 2022 17:57:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41140)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmN0L-0004XC-Ir
 for grub-devel@gnu.org; Wed, 04 May 2022 17:57:53 -0400
Received: from mail-vs1-xe2c.google.com ([2607:f8b0:4864:20::e2c]:44880)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmN0J-0007a9-Tr
 for grub-devel@gnu.org; Wed, 04 May 2022 17:57:53 -0400
Received: by mail-vs1-xe2c.google.com with SMTP id x8so2514061vsg.11
 for <grub-devel@gnu.org>; Wed, 04 May 2022 14:57:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=BTlVxKRGmny7+ieFoR3VrxY98yAg6I2qg9PxWsjidIo=;
 b=HCz8FiVa3E61phD5EL3GTuVmE8cCj2lGZDvAOZXGp6YDLYCJFMQ56/lpMkuACcxusu
 Gs6J+xqPTU0zd4NCh2hsYTOhRCw76EuQouhjhvulJ0AwjnXMPgZriIpwf3qvRwft6+IV
 JtkXOLm6TKolntJAjqQWb3S0q4lbz2Uhqoov4ZqQ5kNDExgaO7uCUXOYYKY0UqPu5ngO
 fVQUVCvtetLvk/nyTOjCywICKNHifRPfOSO496fHaivxWQvduEA828bCbZ4usmNqJviH
 C91vuxjGFPgu+2olBuc7iZl/8xwY1N3z2YoSnem7zbxwoqoj5BiRh+1R9oD6/Qzsx6G1
 n4jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=BTlVxKRGmny7+ieFoR3VrxY98yAg6I2qg9PxWsjidIo=;
 b=jUkVE3gj6XX1FK2QrTFpQNGhfAkGBnOjs/pHxuu3aGWJHP21RgaQ6HnvXpGOmEF4Zk
 KQQSUJczp/rqEdwgNTXB2UxvhXiUCIg/288r1pLke9AApej8nyUX+oFVgvNBfvjMr7Qm
 G7M5R9bKLZ5U0+NEkxGLBAqNhC11CmHbba48n+9H9Jl6PGOt9/x/safck4H7YZa+xkLC
 uD9tM7xage4dG7iBI8vt1Xc+aHtzqQ9JvPfGCof2Sv4ImeMhEyqWCMak0mY/rQkoOLTU
 dpAOMKaY+J27YTt+d4MJR0FBxeZmUclGpvU/Kb1ftwdw5ZHdMuc14Zl13v4DPquxH55D
 0tIQ==
X-Gm-Message-State: AOAM533WAoHhXdFnVAZYIzF48bGj3f7S+ptVk2UgpGwT563RuPMnyptK
 YzuJqkalPQkEvHwVb8e1iHfeuC+Tp+dxuOZL
X-Google-Smtp-Source: ABdhPJzFEJ+LxE2xJK+mBtGgD9MHR7IKiWMHRgJmsAQsQ6H9BpBp8lXhpbMTMnytCeLV6uDL/I4Grg==
X-Received: by 2002:a67:e145:0:b0:32d:68ad:7849 with SMTP id
 o5-20020a67e145000000b0032d68ad7849mr1770716vsl.1.1651701470724; 
 Wed, 04 May 2022 14:57:50 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 c19-20020a0561023c9300b0032d275e6910sm9892vsv.16.2022.05.04.14.57.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 May 2022 14:57:50 -0700 (PDT)
Date: Wed, 4 May 2022 16:57:42 -0500
From: Glenn Washburn <development@efficientek.com>
To: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 0/3] grub-probe: improve support of LUKS2
Message-ID: <20220504165742.693648b5@crass-HP-ZBook-15-G2>
In-Reply-To: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
References: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2c;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2c.google.com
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
X-List-Received-Date: Wed, 04 May 2022 21:57:53 -0000

On Tue, 29 Mar 2022 12:31:55 +0200
Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr> wrote:

> v2 updates:
>  * grub-fs-tester: remove extraneous 'sleep' and 'tail'
>  * add LUKS and LUKS2 fs tests
>  * the patches have been rebased on top of the master branch
> 
> 
> On 09/02/2022 07.20, Glenn Washburn wrote:
> > Why do this here instead of leaving this function alone and doing the
> > pipe and -C arg below when calling run_grubfstest?
> 
> I kept the changes within the run_it bash function because the
> run_grubfstest function is called many times and each call should have
> been updated. Do you prefer it changed everywhere?

No, it shouldn't be changed everywhere. I've addressed this further in
my comment on the grub-fs-tester patch.

Glenn

> 
> 
> Tested with:
> 
>   $ ./bootstrap && ./configure && make
>   $ make luks_test luks2_test
>   $ sudo ./luks_test
>   $ sudo ./luks2_test
> 
> Pierre-Louis Bonicoli (3):
>   grub-fs-tester: add luks1 and luks2 support
>   commands/probe: improve support of LUKS2 devices
>   grub-core/kern/disk.c: handle LUKS2 devices
> 
>  .gitignore                          |  2 ++
>  Makefile.util.def                   | 12 ++++++++
>  grub-core/kern/disk.c               |  4 ++-
>  grub-core/osdep/devmapper/getroot.c |  6 ++--
>  tests/luks2_test.in                 | 23 +++++++++++++++
>  tests/luks_test.in                  | 23 +++++++++++++++
>  tests/util/grub-fs-tester.in        | 46 +++++++++++++++++++++++++++--
>  7 files changed, 111 insertions(+), 5 deletions(-)
>  create mode 100644 tests/luks2_test.in
>  create mode 100644 tests/luks_test.in
> 

