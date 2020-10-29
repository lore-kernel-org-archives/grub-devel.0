Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kYFr1-0001Ir-KG
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2020 17:53:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40654)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kYFr0-0001IL-GS
 for grub-devel@gnu.org; Thu, 29 Oct 2020 17:53:06 -0400
Received: from mail-pg1-x542.google.com ([2607:f8b0:4864:20::542]:37199)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kYFqy-0005Fa-Ro
 for grub-devel@gnu.org; Thu, 29 Oct 2020 17:53:06 -0400
Received: by mail-pg1-x542.google.com with SMTP id h6so3461977pgk.4
 for <grub-devel@gnu.org>; Thu, 29 Oct 2020 14:53:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=zTkl5uu11gJ87lohT3EEYNeInpSpMEiSkgJqyGlo2LI=;
 b=kIfMhKJM6oDTH6Vctlr6b5TAcWqG2IfZ89QlWdfHrHajGf7eQL7ck70k+CYJrpMpn5
 wHSWB9b3I9QSqlQfK6xh66Xxcc7VsjPSK9A7iE9l6sCtKdZrx1lo1x7Cwh6ztIC6d6tN
 L3LLdFUSkhM7rAQCKxqZ9z+IEYKU3DQEfFYUfxt1PtD/zscljO8TGhSMR9S5na0knPHS
 zBvVkkKNbE2lBB9NXsDOBlPFAikEo5//sPJ0IErdJkopXCrIKV+R+86rQVsp2ubjsfRl
 nyDr9WsHcTDbvmpwUkCSOY7idpi83aa/RDqKFjzajhjR+BsupypkP2bIy2GJhmCQSMTX
 4hQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=zTkl5uu11gJ87lohT3EEYNeInpSpMEiSkgJqyGlo2LI=;
 b=IqZRWQPmq6HYd6bQlvP0ee8bWpsOO/ANI+iB/8JliUuGJojW4ivZLgt1Tc1L6dQ4pc
 XlOfHFD4FnWsQ35XbniPdzVl5G1sz7h7EB+f1xZ2Mouqsxa58xvMz5DL30LWIWwapME2
 FccOWXz9NG+zlSEEA0m8AZVnk2qSybqo+kxIlzC8sLP4pwfGuUaqazC55nVWFbFSTpdE
 9eaDyoeVGGtT+6y/yBh4IXVfYfw8Sog8QcxRd6SXp4hyx8KKRySTmcXjj4SfLGF4tkVC
 TLuKnxd9oIZaXqZMxndN2V+tgpz0cTHBYnFZMJUYSrMEYFzs6Eai3t+XP+sG/H0q1b/q
 rK+Q==
X-Gm-Message-State: AOAM532QGX0KZ4Nqiy9O+PUzDo/1mfh5uVkH2KU/Na9dDyyfPhgxbCIv
 CkS0jhmwg6X5luU+75a7SHSrkA==
X-Google-Smtp-Source: ABdhPJx3ltYIV1ZVivwAxOuQllzBYAE69dw+Y3aXPGUyH18SBXxH+0s75GSlt5gFojem777Ua30+IQ==
X-Received: by 2002:a63:4d1b:: with SMTP id a27mr6013260pgb.134.1604008383136; 
 Thu, 29 Oct 2020 14:53:03 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aaec:9b00:a660:23be:a82a:dcf2])
 by smtp.gmail.com with ESMTPSA id l13sm3277351pgp.25.2020.10.29.14.53.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Oct 2020 14:53:02 -0700 (PDT)
Date: Thu, 29 Oct 2020 16:52:55 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v3 02/10] luks2: Improve readability in luks2_get_keyslot.
Message-ID: <20201029165255.0165073d@crass-HP-ZBook-15-G2>
In-Reply-To: <20201023121452.pncn6i7i3yjkjnw2@tomti.i.net-space.pl>
References: <20201009100122.GH2088@tanuki>
 <cover.1603148098.git.development@efficientek.com>
 <e4cf8ab409420e9612fa434dabf848958d74a46b.1603148099.git.development@efficientek.com>
 <20201023121452.pncn6i7i3yjkjnw2@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::542;
 envelope-from=development@efficientek.com; helo=mail-pg1-x542.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Thu, 29 Oct 2020 21:53:06 -0000

On Fri, 23 Oct 2020 14:14:52 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Oct 19, 2020 at 06:09:50PM -0500, Glenn Washburn wrote:
> > Introduce new variables keyslot_key, digest_key, and segment_key
> > which represent the integer key of the item in the respective
> > associative array when looping over the array items. This replaces
> > using a generically named variable named "idx" used for all three
> > values. The parameter "i" is renamed to "keyslot_idx" and the loop
> > variable "j" is renamed to "i". Error messages now distinguish
> > between indexes and keys.  The former include "index" in the error
> > string, and the later are surrounded in quotes.
> 
> I think this patch does too many things in one step. Please do one
> rename per patch if possible. Additionally, I think this patch, or
> series of the patches, should be before current patch #1.
> 
> Daniel

Okay, I've split these two patches into 5 patches:
5: luks2: Improve error messages in luks2_get_keyslot.
4: luks2: Split idx into three variables: keyslot_key, digest_key,
   segment_key. 
3: luks2: Rename index variable j to i.
2: luks2: Rename variable i to keyslot_idx in luks2_get_keyslot.
1: luks2: Use correct index variable when looping in luks2_get_keyslot.

I'm traveling the next few days and thinking that it would be best to
send these with the next iteration of the patch series which includes
some of the changes suggested for other patches.

Glenn

