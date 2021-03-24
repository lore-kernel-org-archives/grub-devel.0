Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lP5S5-0000AL-5G
	for mharc-grub-devel@gnu.org; Wed, 24 Mar 2021 11:29:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41378)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lP5S3-000098-MS
 for grub-devel@gnu.org; Wed, 24 Mar 2021 11:29:43 -0400
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b]:41963)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lP5Rz-0008Od-KB
 for grub-devel@gnu.org; Wed, 24 Mar 2021 11:29:43 -0400
Received: by mail-ot1-x32b.google.com with SMTP id
 l12-20020a9d6a8c0000b0290238e0f9f0d8so1668720otq.8
 for <grub-devel@gnu.org>; Wed, 24 Mar 2021 08:29:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=rWTKXUUXyC9Mv9PkETawrYZqOJfXJ/OaLVXBrjfq7yk=;
 b=wCqSuuxJ5VH/F/YuRXK+ZCPl/bWO8lVzNGIKp94ZkqeSBxbfbQv0qNMunU2EPmzKiB
 SGscODk3JqhP2zMJlz3wk5bXs0wajeHGTqLiSJYq3tCZH1F0fX3WtiWAJWoysaZkIkxq
 lBfsDju+OR5AucyqRfXLpvf8nm455PqDaYJ4zl5Tqd/A9Niunj7mCpW4+MTgdfOJmPeh
 SJ3JnNd4FGfs0ICL2ipIEShyu1OyJCH3SGQworoMxNoLbbJQJ0fE8H1IjgIjbX5hkGyf
 6iVvPQeYbzpdB93Sy6a58Wyq4fM2lbxqiJtOWetlmC3Sj8bnxKW0T0BoYXo5EXWLR1IE
 5BTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=rWTKXUUXyC9Mv9PkETawrYZqOJfXJ/OaLVXBrjfq7yk=;
 b=GxK4GhbBDnfIucAaIDqyd+Eq41n2Yl1Xnd0SpO8buDc/utE436IGA4HpMI2vLmpRqs
 cM9sAOP02XYGGW3Bwa8cx/lJ08e2YmIoG90nYixvmlu9VobbL5FaV6G0bgkrheZ7abde
 6aipYsLMoit2PcKwf/8fz+SKQuy4s+Dj2V1I4N/YPuRp2rWJHWTPuJhzMfDXbZ1vJUSG
 Tlb3lkoIVivarGRMPWRuy46rGR2hyPvafAW+58hqXWKQ5ZtCRtI2K0gm41yOP8zGq3VY
 MnNerT4RT99OzKhBkFfMbEmF+Zix7/cR6CPMm0aodMMIkkPs7FLph5eajDaiMLFv5Q9l
 DyNw==
X-Gm-Message-State: AOAM530xWbquKOYEaxeAeRCT3BAwCBwNVihrRGT9LtRjXQl7+GSTSJvk
 dYjxpHtHBGuDo9tu6C1U139LlWdUOfjYYw==
X-Google-Smtp-Source: ABdhPJz3idlEbdtfJtIgR5/i0B4Smd/9Mjp6AoW82HCI3x34TxSMBIDfyhv1LcvLrsC25n3/Nf5vXg==
X-Received: by 2002:a9d:2628:: with SMTP id a37mr3747795otb.366.1616599776071; 
 Wed, 24 Mar 2021 08:29:36 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:ab16:db00:d861:c73a:6a99:5c86])
 by smtp.gmail.com with ESMTPSA id y11sm577382ots.80.2021.03.24.08.29.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 24 Mar 2021 08:29:35 -0700 (PDT)
Date: Wed, 24 Mar 2021 10:29:33 -0500
From: Glenn Washburn <development@efficientek.com>
To: Mihai Moldovan <ionic@ionic.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 0/2] cryptodisk: Allows UUIDs to be compared in a
 dash-insensitive manner
Message-ID: <20210324102933.0583df8d@crass-HP-ZBook-15-G2>
In-Reply-To: <8e9f6d32-5d2c-3f1f-1286-5e402011f611@ionic.de>
References: <cover.1616356604.git.development@efficientek.com>
 <aec796d4-2d30-7701-ef49-d26de4bd778f@ionic.de>
 <20210323232406.7c93d7f0@crass-HP-ZBook-15-G2>
 <8e9f6d32-5d2c-3f1f-1286-5e402011f611@ionic.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::32b;
 envelope-from=development@efficientek.com; helo=mail-ot1-x32b.google.com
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
X-List-Received-Date: Wed, 24 Mar 2021 15:29:43 -0000

On Wed, 24 Mar 2021 06:43:34 +0100
Mihai Moldovan <ionic@ionic.de> wrote:

> * On 3/24/21 5:24 AM, Glenn Washburn wrote:
> > Aside from the fact that this doesn't handle negative values of n,
> > this would be fine.
> 
> Neither do the original version or grub_strncasecmp()... and if you
> *can* get n to be negative, I'd be highly impressed!
> 
> Jokes aside, it's unsigned, so there's no way for it to become
> negative. It should probably handle 0 == n in a different way like
> grub_strncasecmp() does, but that's easily added.

Hah, calling with n < 0 has the same effect whether n is signed or not,
so I hadn't noticed it.

> > I don't think its as big a deal as it sounds. There are just two
> > extra arrays on the stack, so not memory management issues.
> 
> Agree.
> 
> 
> > Partly I chose to implement it the way I did by using
> > grub_strncasecmp because its pretty trivial to see just by looking
> > at the patches that I'm not changing any core logic.
> 
> Yeah, that's pretty obvious by it using grub_strncasecmp() in the
> end, but my arguments would be that we don't need two passes over the
> input strings instead of just one and could avoid the copies
> entirely. (Yes, these arguments are clearly over-optimizations.)
> 
> Also, semantically, UUID parsing *is* different from simple string
> parsing, which is also better reflected there.

I agree with this wrt to UUID parsing, but not with regard to UUID
comparison (at least as we use UUID which has no semantic awareness).
It really is just a case insensitive string compare with a limited
character set.

> > But I'm not wedded to my implementation, I just want this
> > functionality. If I get time, I'll make a new version taking this
> > in to account.
> 
> I'm not in any way authoritative, just adding my thoughts. :)
> 
> I don't really care which version gets in, but I figured that since
> it might be a while until this lands in grub proper, I could still
> offer some insights.

Yep, appreciate the feedback. And I think your suggestion makes sense.

Glenn

