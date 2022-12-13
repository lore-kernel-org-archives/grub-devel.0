Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p57qj-0006xg-QF
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 11:09:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1p57qb-0006wq-Kp
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:09:39 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1p57qa-0008CJ-8O
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:09:37 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 h8-20020a1c2108000000b003d1efd60b65so8305224wmh.0
 for <grub-devel@gnu.org>; Tue, 13 Dec 2022 08:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=9PCn1ujaVWrNxE/RClHl/VjKIDlHIqicpIPHiD/wyxQ=;
 b=fh84q37tSJ75lNwGmMvHTncDyZLVbqB83wbQIZtkX774UL/ptKkQRl+M51yxIuxnS2
 ByLsVOb05QCEx6blTltgIocLPJ99axvZt2H4uCHJ3Zg+G8TNIsBIHCmgjWXfb6/60YO3
 5OJMWseBaCv6rrIB20Bmc/r2kyfBTGYwEeyZBRvXwJOxWtkjonIAwf9p2+5dvUTu7Z3u
 E/DNqNrvCeYvZH0jZ/AXT1eMCyla1dyldm+JYFoS2bGktnsfmbc5jV0wNda51fOgrG3m
 w8Whtg22z+jD/V9lWhXMpO34EMwrZ5z7EzhoBWftS8XmpNX2QjsJ3Fg159aAc+pxKeHj
 o/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=9PCn1ujaVWrNxE/RClHl/VjKIDlHIqicpIPHiD/wyxQ=;
 b=3V+mQv5IouRffmfoydZit5rj/gj6bs+MfG8ifyUNDgt+kH6SXZyVv++jc31aK3DDeL
 r3pE2/48L83cJrCWRD3loWv8jjkxw2I87JPjHgqUbeadlEgASXAwcMAotveUO79CqIq8
 4x+gHPxJMXWOi+e4l62d6AzMjtMYCS/GNoboUF7yFa3YxKAhdt7XvX+wOiWb6m47u4mu
 v3lZQHIPL14NgXxznzW11OYgVUP0WwmKbhvrqCqU+XCh6RPvcI1UBW6MknyHDbVA6jrA
 uwMj9Pmz6qu2PvKXs7f+ToDRQubFYg0d4MkBDFwq8J43qfofAJgLNpUgQRPMas2wfm1V
 JDdQ==
X-Gm-Message-State: ANoB5plnUcei93a0rGUrtJyrviVaxMubb2RMvOaUbCQ0VClb/gEemjUr
 CT0Q6eVJBdAMcoezjWCgm82qv2ia2AcYxMNDQt6C2oVYckM=
X-Google-Smtp-Source: AA0mqf5NysXqN+b5Yif+6Z0vpveRR0m34PzfliQL4D3LyVSbZWSI0Rrdo6acnQPNbKMhCV7mW30O+dkZf89Kfk2SjEI=
X-Received: by 2002:a1c:4b0a:0:b0:3cf:6c05:b4d5 with SMTP id
 y10-20020a1c4b0a000000b003cf6c05b4d5mr174949wma.120.1670947773814; Tue, 13
 Dec 2022 08:09:33 -0800 (PST)
MIME-Version: 1.0
References: <20221201211201.2915206-1-stefanb@linux.ibm.com>
 <20221201211201.2915206-2-stefanb@linux.ibm.com>
In-Reply-To: <20221201211201.2915206-2-stefanb@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 13 Dec 2022 17:09:22 +0100
Message-ID: <CAEaD8JPG+yBh=+8uUqunPczYTP_MNKJLz5QV2e+iqWw7BC19sw@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] ieee1275: request memory with ibm,
 client-architecture-support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 13 Dec 2022 16:09:42 -0000

> +
> +      if (grub_strncmp (tmp, "IBM,", 4) == 0)
> +       grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_CAN_TRY_CAS_FOR_MORE_MEMORY);
>      }

Does it work on all IBM? IBM has a long history of PPC machines. What
happens when it doesn't?

