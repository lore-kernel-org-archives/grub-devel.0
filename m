Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOui4-0006e5-HU
	for mharc-grub-devel@gnu.org; Wed, 24 Mar 2021 00:01:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39148)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOui2-0006do-Ku
 for grub-devel@gnu.org; Wed, 24 Mar 2021 00:01:30 -0400
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35]:38411)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOuhx-0004Yr-Pb
 for grub-devel@gnu.org; Wed, 24 Mar 2021 00:01:30 -0400
Received: by mail-oo1-xc35.google.com with SMTP id
 n12-20020a4ad12c0000b02901b63e7bc1b4so5497500oor.5
 for <grub-devel@gnu.org>; Tue, 23 Mar 2021 21:01:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=PRWZpK3FqS2GMs0V/u9c9wEqwTZWtZ/BmxqJZWEi1XY=;
 b=acI+m8K5X+/LIF2HH0GVG2pIoebxyDEklzV6WBv6JHY1d8kNeDzgr74DZWpg+3OmZm
 1vSXilqv9GfOGd9Vq6M7V9TndkUUKX1F2JvJmHlFZ1Q00IvP/SkBA6/wL1J8SDFp4X1V
 98yNZb0c2IV+0r6NfzkpelUjgJYUbfsMmWcqXnsou5qR3j+fQmTIbuDmWhtobk9OrAS9
 bnResIGQrdnkpSKNmEVg5mfek8Eehyoy8AAPqkBVvGt0vBP+nfa2MU9yY1Z/mC6+AjMW
 k5jmmgoCRq20Nj5AXoMPDlDbSUxXsFcCWY0Ak/gJ8JQDnnXUTLvLEsX9HxIMNTmUDayY
 gFCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=PRWZpK3FqS2GMs0V/u9c9wEqwTZWtZ/BmxqJZWEi1XY=;
 b=Taopf6LdvDDMBl9U5aEteS5K1f+2/kg2IWtMOuSYvjucvx64zR/HyN/UkSIjUGri3d
 aWZP/kCILGzVgGFINSSduintxAHYJCeHwg92PM64v8IDkoGtT9Jo9lUEFkNMNwKukO4g
 ZRHZAVhBHYpMxeJ9w3f7rxqUD6XLqMjP9CwKTO4EATGpmuZmorYK3r3N4Dp/w+dDR6qd
 UZJWize9eqAAB5LbSB9UGtUUxWsR/Z74o327vm6T3ycjPKChtBKuHWZ7NaQulHoPO332
 Xmj82vWUkPxz6lQ2I7Yo4Jm9G5qaatgktc4NyqdfqXSs4QJfcwKN/248zKET1Xlm2Plr
 K85w==
X-Gm-Message-State: AOAM533dWfy8MKPZQJIn4aM7DresRjhQ4z6qw+OjZ/uoSdP+Di+lLp9J
 0VgxPMQSD7RrmkpM3AEpV7TNMA==
X-Google-Smtp-Source: ABdhPJxPUo6QGicYZ41C4NRep0TBAJS8nQAnlc0TjUqPrwP4dAG2RO7ZPKHQfb9ZeT+ySYpxJ7tfCg==
X-Received: by 2002:a4a:ab08:: with SMTP id i8mr1042728oon.40.1616558483318;
 Tue, 23 Mar 2021 21:01:23 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:ab16:db00:d839:8624:68ad:69fe])
 by smtp.gmail.com with ESMTPSA id r10sm269361ots.33.2021.03.23.21.01.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 23 Mar 2021 21:01:22 -0700 (PDT)
Date: Tue, 23 Mar 2021 23:01:20 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 0/4] Various LUKS2 improvements
Message-ID: <20210323230120.3a66ba87@crass-HP-ZBook-15-G2>
In-Reply-To: <20210323174359.uznlj7x5nfha6kwy@tomti.i.net-space.pl>
References: <cover.1616198999.git.development@efficientek.com>
 <20210323174359.uznlj7x5nfha6kwy@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c35;
 envelope-from=development@efficientek.com; helo=mail-oo1-xc35.google.com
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
X-List-Received-Date: Wed, 24 Mar 2021 04:01:31 -0000

On Tue, 23 Mar 2021 18:43:59 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Mar 19, 2021 at 07:14:47PM -0500, Glenn Washburn wrote:
> > Patch #1: Allows GRUB to be more resilient in the fact or
> > unexpected json data, thus allowing access to LUKS2 volumes in
> > cases where currently it would be inaccessible
> > Patch #2-3: Add some text to go along with the error in case it gets
> >   bubbled up to the user
> > Patch #4: Simplifies some error handling and makes the code a
> > little easier to read
> >
> > Glenn
> >
> > Glenn Washburn (4):
> >   luks2: Continue trying all keyslots even if there are some
> > failures luks2: Add error message strings to crypto errors
> >   luks2: Add error message strings to errors in luks2_read_header
> >   luks2: Fix potential grub_free with NULL pointer
> 
> Are there any of these patches critical and should be applied before
> release?

None of these are critical. Considering the length of time between grub
releases, the first one might be worth considering. If there is a
non-standard key slot (eg. Someone adds their own KDF) that is before a
standard key slot, we will currently bail and not even check further
keyslots. This can be mitigated by the user making sure that
non-standard keyslots are after standard ones (but that may not
necessarily mean that the key index is larger depending if the json
writer is not sorting keys).

I'm fine with it not being included too. I would guess this use-case is
very improbable.

Glenn


