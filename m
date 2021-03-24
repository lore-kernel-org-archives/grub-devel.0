Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOv47-0006jd-Rw
	for mharc-grub-devel@gnu.org; Wed, 24 Mar 2021 00:24:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43590)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOv43-0006i9-Me
 for grub-devel@gnu.org; Wed, 24 Mar 2021 00:24:16 -0400
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331]:42577)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOv3z-0001cE-Vu
 for grub-devel@gnu.org; Wed, 24 Mar 2021 00:24:13 -0400
Received: by mail-ot1-x331.google.com with SMTP id
 31-20020a9d00220000b02901b64b9b50b1so21760902ota.9
 for <grub-devel@gnu.org>; Tue, 23 Mar 2021 21:24:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=bRqGnBmQnZ8oLhP/1POcAhltExq4QSfn0CgNp4FfxLE=;
 b=TQeOZ/7FAJlh7AeuiCg5WbVkne1SEGzpQFwQW0qTKKvn3+2WFM5mXpU2Xxi+GJa4aw
 EgemFZ64YCjWYLyj1Ud66/vluuK9itbhMEufMtlIiaojYc9HABUslj1i9WVQ2+hD6AHu
 9P/YAgDjG28kaeix3GSbdK3T9rB4JBk4nSkln7D5qh2vrhCd5yxWGLBBdO9+eNOrBqEQ
 V/1YaHLGYBOoe5PQ3WmINDn0J06QbhrWyI4Jx7tXkiQqqSmCM2UOhjjE6T8h8mU5wmjK
 lRQUZ1s7lNQ1l/Kgjf9AS5+q2/lU+A+rhfGGaBKW2NLtAKcC4HZpSXKKTlzrvm+cmFzg
 CWKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=bRqGnBmQnZ8oLhP/1POcAhltExq4QSfn0CgNp4FfxLE=;
 b=jQ9yR+Q7jI9VZdp6Na5p5j34Dgma6x1yXlvrZWswnfjiVcY7ap1b+Prx/UQJlfGFpi
 2DEBK3Ue+LltWiT4hcAhYRAoeeAiKWgYuhlzd4YSTYMXmJ/9rNyoP/ZgN4Ksccj+FAW/
 Dlc6HgrBZPbhsxvNHpFhr+jAwXg3gksryIIx5hvuxINJuxJzvSuE0RL423PutfxTWe7K
 sHNYyInVC4QDUqZmLbwADAmo4XvQ/PQqV7QiUjDNl7i7Oc5iSYR7IGB3gDkSVBdy5jez
 c1Htk+Mv/wsAxJRMkJXVWNhlmoEd9+qXNPJP0cCFxYwUp0CB3mHPQOshyNbGqSC+Kw6p
 PvhQ==
X-Gm-Message-State: AOAM533MAJSX0YVUImvyJDbxw0GayJiszw8383ajt9TmMDH+Hpx/x7Zh
 BFyTUpS7/iHg5bpGB0TSoyKgvS/X4nwnGw==
X-Google-Smtp-Source: ABdhPJxiP2bUzkOeu/1fgXY3ydB/7/wfy5QnVGcQpIk38l+pwkUK27Gh2HUgHx3iHnp6l9aekAU2mA==
X-Received: by 2002:a05:6830:118c:: with SMTP id
 u12mr1453533otq.86.1616559850497; 
 Tue, 23 Mar 2021 21:24:10 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:ab16:db00:d839:8624:68ad:69fe])
 by smtp.gmail.com with ESMTPSA id g18sm257822otl.16.2021.03.23.21.24.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 23 Mar 2021 21:24:10 -0700 (PDT)
Date: Tue, 23 Mar 2021 23:24:06 -0500
From: Glenn Washburn <development@efficientek.com>
To: Mihai Moldovan <ionic@ionic.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 0/2] cryptodisk: Allows UUIDs to be compared in a
 dash-insensitive manner
Message-ID: <20210323232406.7c93d7f0@crass-HP-ZBook-15-G2>
In-Reply-To: <aec796d4-2d30-7701-ef49-d26de4bd778f@ionic.de>
References: <cover.1616356604.git.development@efficientek.com>
 <aec796d4-2d30-7701-ef49-d26de4bd778f@ionic.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::331;
 envelope-from=development@efficientek.com; helo=mail-ot1-x331.google.com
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
X-List-Received-Date: Wed, 24 Mar 2021 04:24:17 -0000

On Mon, 22 Mar 2021 23:53:16 +0100
Mihai Moldovan <ionic@ionic.de> wrote:

> * On 3/21/21 9:06 PM, Glenn Washburn wrote:
> > I have another version of grub_uuidcasecmp which is more efficient
> > by not copying the UUID bytes to another buffer to strip out the
> > dashes. [...]
> 
> At first, I didn't understand why you would need to copy the original
> UUIDs in the first place, but then ...
> 
> 
> > However, I'm not sure we're so memory constrained that the added
> > complexity (its not trivial to verify correctness) is worth it
> > here, so I've chosen to submit this simpler version.
> 
> I don't think that memory is so scarce that allocating two tiny
> string buffers on the stack would be problematic, but ...
> 
> 
> > If that assumption isn't valid, I can submit
> > the more complex version. This current version uses an extra buffer
> > copy in grub_uuidcasecmp to strip out dashes so that
> > grub_strncasecmp can be called.
> 
> Do you do all of that just to be able to use grub_strncasecmp()?
> 
> 
> Wouldn't it make more sense to just duplicate a bit of code in this
> case and do away with all additional buffers and complexities?
> 
> 
> Untested, written from the top of my head without any syntax check or
> the like:
> 
> 
> static inline int
> grub_uuidcasecmp (const char *uuid1, const char *uuid2, grub_size_t n)
> {
>   const char *s1 = uuid1,
>              *s2 = uuid2;
> 
>   /*
>    * Assume that n is the number of valid non-dash characters in a
> UUID
>    * and that both UUIDs are sized the same.
>    */
>   for (grub_size_t i = 0; i < n; ++i)
>   {
>     /* Skip forward to non-dash on both UUIDs. */
>     while ('-' == *s1)
>     {
>       ++s1;
>     }
> 
>     while ('-' == *s2)
>     {
>       ++s2;
>     }
> 
>     if (grub_tolower (*s1) != grub_tolower (*s2))
>     {
>       break;
>     }
> 
>     ++s1;
>     ++s2;
>   }
> 
>   return (int) grub_tolower ((grub_uint8_t) *s1)
>     - (int) grub_tolower ((grub_uint8_t) *s2);
> }

Aside from the fact that this doesn't handle negative values of n, this
would be fine. 

> That is, admittedly, copying the actual part of grub_strncasecmp(),
> but we're doing away with all copies and additional buffers and it's
> different enough to warrant being a different function, I figure.

I don't think its as big a deal as it sounds. There are just two extra
arrays on the stack, so not memory management issues. Partly I chose to
implement it the way I did by using grub_strncasecmp because its pretty
trivial to see just by looking at the patches that I'm not changing any
core logic. But I'm not wedded to my implementation, I just want this
functionality. If I get time, I'll make a new version taking this in to
account.

Glenn

