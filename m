Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUX69-0004mk-9X
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2023 13:10:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUX65-0004kO-Hd
 for grub-devel@gnu.org; Tue, 21 Feb 2023 13:10:37 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUX63-0000y0-Ma
 for grub-devel@gnu.org; Tue, 21 Feb 2023 13:10:37 -0500
Received: by mail-qt1-x82b.google.com with SMTP id s12so5244892qtq.11
 for <grub-devel@gnu.org>; Tue, 21 Feb 2023 10:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=cn7z97zD0beobswr/l4Z15VM83MIxZ0J85mrC2a3cqY=;
 b=fxzLjXDtBVxpxzUG5d1waKz4vqOf3ibj/npsXndKGfylURM6M6rQJL+x5mCBhM5nOs
 tPlswfxAgEn873nqOre3yYmEQfNA0YWKbuIu2A9m+tpej9kLn2ydm+CuBJNTxp2kXh/j
 gseWroLamEynbwxPNtHtV9laVSsIUXJlk0Z4kfRPgXuniV50NBku5nWFhIrZ1hQFKQb2
 nzSLjT2A8lgksvHVL4Ml6Ga+UH3VhgvYQyA8+5HKg5zJ9oB1EESn3XfOCSASFFUnEcxX
 EBKxZgYDSk4bJOfBschPTBpjBXrRoAmliwFpDe3XZWJo2qES1h9kUZ6zq5dXYDTU2E5W
 Js5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=cn7z97zD0beobswr/l4Z15VM83MIxZ0J85mrC2a3cqY=;
 b=RHTBlHeKoxQEeHBHXc/uZTezsP6WWpPYlx4nAieeFy/hWs/1XmWmioW/Nr/VbYwCz8
 Gh3WNd9PuqelqG0KdWLbQArfZUMP/gJam4qCwt3OU9Fir9ikXC5n0uYTnFCye+cHj8cn
 Z0r/JBMqc3p7kfc8dmS/NEoaOrzq8WMlO4EZSltgkbRoR+uaJHtwWDQYfHcEJaa1J1wh
 YGrPEFNo54fX50JJZPNMIC0aCOoz2HU3+wah82l3kBSy5bYJeAcDGecxscaXmToNgUe7
 TL0/p9+Ze6CWPhQFflx7Lrck3CMvPMuBvYsxWhkeQGo+RQBlLM+UHZKRkVdQ4twT98wW
 7DYg==
X-Gm-Message-State: AO0yUKVske00KOQ0YgGuKtwnoWytySoXTBn3CxIwfMBP/lRp1Le3gIcg
 njfiZJvpZ0V9lUXoJuLbqph6kQ==
X-Google-Smtp-Source: AK7set9QsrCA48Yk/r1JIPv4J7igDxt7mzYyggzntGMfpsT7QlVHPq6O1MOxqKdV8cb+wYd0uxeeAw==
X-Received: by 2002:a05:622a:8c:b0:3ba:151a:d300 with SMTP id
 o12-20020a05622a008c00b003ba151ad300mr26480407qtw.60.1677003033828; 
 Tue, 21 Feb 2023 10:10:33 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 b8-20020ac812c8000000b003bd21323c80sm7797803qtj.11.2023.02.21.10.10.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Feb 2023 10:10:33 -0800 (PST)
Date: Tue, 21 Feb 2023 12:10:28 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Running bootstrap script fails on Debian unstable
Message-ID: <20230221121028.4eb7942e@crass-HP-ZBook-15-G2>
In-Reply-To: <c52c969fa626219e35bc5c3a76f31ff174aab736.camel@physik.fu-berlin.de>
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
 <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
 <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
 <20230220113453.622a1347@crass-HP-ZBook-15-G2>
 <fac2829e44f223253138fe515aa7f04a6fa696b2.camel@physik.fu-berlin.de>
 <20230220212948.62907269@crass-HP-ZBook-15-G2>
 <5f32a88d7994c228c2b024f41426a2b74be8c74e.camel@physik.fu-berlin.de>
 <c52c969fa626219e35bc5c3a76f31ff174aab736.camel@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 21 Feb 2023 18:10:39 -0000

On Tue, 21 Feb 2023 14:56:18 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hi Glenn!
> 
> On Tue, 2023-02-21 at 10:58 +0100, John Paul Adrian Glaubitz wrote:
> > > Do you have installed all the packages that are installed in that
> > > build log? Are you applying all the patches or just building from
> > > 2.06 git?
> > 
> > Building from git, no patches applied. Will try openSUSE Tumbelweed
> > later today.
> 
> Installing the pkg-config package fixes the problem. Will be testing
> now.

So sounds like the debian schroot doesn't add pkg-config by default.
I've checked and pkg-config is mentioned as required in the build
documentation. Is there something more you think we can do to avoid
this type of problem for others in the future?

Looking at bootstrap.conf it looks like it might be good to add a line
to the $buildreq variable with "pkg-config -". Would you recreate your
schroot which causes the failure (ie no pkg-config), then modify
bootstrap.conf and see if it fails with the messages "Error:
'pkg-config' not found" and "Please install the prerequisite programs"?
And then install pkg-config and verify that the bulid works as expected?

If all that works, could you send a patch to the list? (I can do it
also if you wish and add you as tested-by). I think this should prevent
this confusion in the future.

Glenn

