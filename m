Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHPni-0006mu-Mj
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 10:17:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qHPng-0006mi-Hs
 for grub-devel@gnu.org; Thu, 06 Jul 2023 10:17:40 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qHPne-0007mK-Mo
 for grub-devel@gnu.org; Thu, 06 Jul 2023 10:17:40 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2b58330576fso2281001fa.1
 for <grub-devel@gnu.org>; Thu, 06 Jul 2023 07:17:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1688653057; x=1691245057;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=jevIo5qKYOau0henj6lfOEy1ThfhjLp6z8BnZGCsqGA=;
 b=Gve2UlgMKkl2eBM07P6rfAk+sMae7aZP14n2fDnlNoCGSE8/3yPSA8umZHqbRdFkKT
 c2XUSH5amQbZ9ZomZg0IKZw1O+36uDBjVjmpIJ9hen6heBQgXvXcPOCE0yr71dZYzn1Y
 GhsCzQi2NWwjDUKHk7hS0X+lPQ2ceGdwoLuVQXiC8FLiiG+F4TYKdiyALikjNJVKXxnK
 U/z3Bghtgs+jrii/rxF9Am1PGCCqUlMUkD2NXUlhVqVeATrLEyjPb243ZGJkzh45CN4o
 CxTj+u5k7nPMxO+vKV/yQwxbW3l2HN3C4xJlGQSQg9SBlzsrRYN1k3+D3AnUIUu335hJ
 PULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688653057; x=1691245057;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=jevIo5qKYOau0henj6lfOEy1ThfhjLp6z8BnZGCsqGA=;
 b=BGeSILrzoQWtb8YfMdCgCvinezSl1aN2EGIxCKDSgmoMd4zzbDPFkYOEFrCGX6Uuqd
 SkTQlm97LFdYZIlRdFovyGgameDu0edoXbc1bD7cXcZ6NYHS8SHS4jGkv/gW4rmlopV5
 Xfl3YXgf4HCVAxd3n+QL/n1+g2L4v96zdOSu2nBcAKW2wD7bvA6F/M4FubIyOWdYAigJ
 bdLlMEuLk8bpS5uFWeMMxpoOJNaoLTQcep1C0mVYpJdJpjejIyfjhNKZNIHwibvThcVE
 OX/8IYfIHufsNhsEZsViw4pHIUlG6b6vB5pQ9wpsB+jdw+4QLm9+Q5UAKFCY/NvqPI19
 OtmA==
X-Gm-Message-State: ABy/qLYsUTv7ZOO9mz2hJxgcPVgNa2RPe9lvMTnn5CIiM5GegujO/wum
 JeIGwCankINfOGrPKWJ6mLs=
X-Google-Smtp-Source: APBJJlEeSsvMgTELdKYvvXplFLhkZTXIDCI/aTkeIAY7MNzD88+M1+I+YTiyFB/exbflwo0vGmafjQ==
X-Received: by 2002:a2e:b742:0:b0:2b6:b9ee:a7b1 with SMTP id
 k2-20020a2eb742000000b002b6b9eea7b1mr1266204ljo.5.1688653056533; 
 Thu, 06 Jul 2023 07:17:36 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0f3cd.dip0.t-ipconnect.de. [79.224.243.205])
 by smtp.gmail.com with ESMTPSA id
 ga22-20020a170906b85600b0098884f86e41sm862198ejb.123.2023.07.06.07.17.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 06 Jul 2023 07:17:35 -0700 (PDT)
Message-ID: <a88e69aa-6742-85e3-6596-666a7524bae6@googlemail.com>
Date: Thu, 6 Jul 2023 16:17:34 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.12.0
Subject: Re: Next Arch Linux shim_lock error with latest grub.git
Content-Language: en-US, de-DE
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <9275ee01-b369-82db-0cbb-c76e8d8d7005@googlemail.com>
 <20230706135320.xpp63vlo5msbidaq@tomti.i.net-space.pl>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
In-Reply-To: <20230706135320.xpp63vlo5msbidaq@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-lj1-x22a.google.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.091, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 06 Jul 2023 14:17:40 -0000

Am 06.07.23 um 15:53 schrieb Daniel Kiper:
> This and [1] suggest problems with updating the GRUB modules.
> The grub_is_shim_lock_enabled symbol is provided by the GRUB kernel.
> If for some reason the GRUB kernel is downgraded but modules are not
> then newer version of the linux.mod tries to call the function which
> does not exist. Please double check Arch linux properly updates the GRUB
> including the modules. In this case especially downgrades are prone to
> errors.
>
> Daniel
>
> [1] https://www.reddit.com/r/archlinux/comments/14rlz7x/comment/jqtoio9/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button

Hi Daniel,

thanks for clarification, so the issue is on the user's system and not a 
packaging bug.

greetings

tpowa

-- 
Tobias Powalowski
Arch Linux Developer (tpowa)
https://www.archlinux.org
tpowa@archlinux.org

Archboot Developer
https://archboot.com

St. Martin-Apotheke
Herzog-Georg-Str. 25
89415 Lauingen
https://www.st-martin-apo.de
info@st-martin-apo.de


