Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFkFU-0002UL-AO
	for mharc-grub-devel@gnu.org; Wed, 11 Jan 2023 18:11:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFkFS-0002UC-Vk
 for grub-devel@gnu.org; Wed, 11 Jan 2023 18:11:11 -0500
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFkFN-0004QW-HU
 for grub-devel@gnu.org; Wed, 11 Jan 2023 18:11:10 -0500
Received: by mail-vk1-xa2f.google.com with SMTP id l129so7123481vkh.6
 for <grub-devel@gnu.org>; Wed, 11 Jan 2023 15:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=tgFMP8TU2Jt1QPInqcjS8WmxRZ+E+CleY93D5RP4xM0=;
 b=yYNqTSmcYNuJ3hSsAm1poXDjTSidzvh3lOn09FiX0/fzYDQ/lwbCaqajgJ7vvUnfjs
 7yCBwuS0ue3Mp3SPOAJaew80Wb/6xMj3b1a9ajQq5KP9yMEwom15ecS6ZTKOhbjyUvaY
 ts02SlqcW3+A3XZQ40QQrA10SnK0wBHSBLoPA6BGaihNiS8Asq7hd8xcjKtXuGSm9woM
 3MR80QzMPbO0knGf/9k6CFM2yjOuUtHUAlxsY3b8pPf2bbz5v2LQc6K+nyF9vKxYNUkH
 le8G536y8MZP3NmvhDr0EZqT3Eg9ibFfyC7TCTBwKTcnUBJUEF/BPwvzYnF2oJSwJUol
 9B9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=tgFMP8TU2Jt1QPInqcjS8WmxRZ+E+CleY93D5RP4xM0=;
 b=1oB88RZe15NLRk8hWSOqpgHKgj5OusMLeme00AESZufkINFxKyi+qlm39PZNbKD9c9
 7Owq2iXQAAOQ1aKglc7sf304QMA2GV8SPza7OX8VqU2ef+/Z5gcwdfPI1VCEg/Atk/s5
 wRrsNe8QoGOhg4E+qd34SYA/hofzkHSAhiBeglsZccqKCNW14LiVFOT0+OKHoVNnmsXD
 axSR7ZpRbHv3NX3dRoNrl4ShlZQsknqWGXuuekkZACsIEegf68xqhBLyiAd/EokVR5EZ
 YYqSCW2mrr2iDSaPvk7jDKX+CZV48PZS193KBkyMBfHYmUW+OI9Cwc92ZdPzIxBoXm/f
 AqYw==
X-Gm-Message-State: AFqh2kp6kd22So8Az9aKpb0CvmMdnqlNPH7vqHB0V5LHuWf6dl20tsfJ
 VNE/qsDhuH6dV3P64J/jP7QspsoBkkQUoS/o
X-Google-Smtp-Source: AMrXdXvICSuLVXf7dGBq+DsMNQy4npMxbgMVHPQrmDcLOa26wABD4HiwXoX9CjV6XkhJO95N1W7+tg==
X-Received: by 2002:a1f:abd2:0:b0:3d5:b3df:4ef9 with SMTP id
 u201-20020a1fabd2000000b003d5b3df4ef9mr20917004vke.9.1673478663439; 
 Wed, 11 Jan 2023 15:11:03 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 y10-20020a05620a25ca00b006fa4cac54a5sm9773448qko.72.2023.01.11.15.11.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Jan 2023 15:11:02 -0800 (PST)
Date: Wed, 11 Jan 2023 17:10:55 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests: Fix help test to reflect updated help output
Message-ID: <20230111171055.27507f92@crass-HP-ZBook-15-G2>
In-Reply-To: <20230111184806.ayagpdiblwevlsip@tomti.i.net-space.pl>
References: <20230110210215.1245916-1-development@efficientek.com>
 <20230111184806.ayagpdiblwevlsip@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2f;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2f.google.com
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
X-List-Received-Date: Wed, 11 Jan 2023 23:11:11 -0000

On Wed, 11 Jan 2023 19:48:06 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Jan 10, 2023 at 03:02:15PM -0600, Glenn Washburn wrote:
> > Commit f5759a878 (normal/help: Add paging instructions to normal
> > and help prompts) changed the output of the help command, which
> > broke the help test. This change allows the test to pass.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> ... but...
> 
> > ---
> >  tests/help_test.in | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/tests/help_test.in b/tests/help_test.in
> > index b08cf20138..630e9860ae 100644
> > --- a/tests/help_test.in
> > +++ b/tests/help_test.in
> > @@ -8,6 +8,9 @@ Show a help message.
> >
> >  -h, --help              Display this help and exit.
> >  -u, --usage             Display the usage of this command and exit.
> > +
> > +
> > +To enable less(1)-like paging, \"set pager=1\".
> >  Hello World"
> >  outpu="$(echo 'help help; hello' | @builddir@/grub-shell)"
> 
> We could do s/outpu/output/ on the occasion. I can do it before the
> push...

Sure thing, go ahead.

Glenn

