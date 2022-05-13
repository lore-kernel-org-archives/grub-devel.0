Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npZ8z-00076C-VK
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 13:32:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49272)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npZ8y-00075t-Qg
 for grub-devel@gnu.org; Fri, 13 May 2022 13:32:00 -0400
Received: from mail-vs1-xe35.google.com ([2607:f8b0:4864:20::e35]:42501)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npZ8w-0001gh-Jh
 for grub-devel@gnu.org; Fri, 13 May 2022 13:32:00 -0400
Received: by mail-vs1-xe35.google.com with SMTP id i186so9084287vsc.9
 for <grub-devel@gnu.org>; Fri, 13 May 2022 10:31:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=woRuoTmUHOIu7B2PYa07910QKNRyJoooPoNBjat/28g=;
 b=QtONyWnzqKFUIuF+/8cvaNWPncrfZZNH7B5M+Qm8jN3bhJCJt7E1UKfJ9omIBYJwEt
 33NJ+25dHSWoXsWUkFrgK8+MeWzAtNG7sqFdy1pUivEu+OhI1JVYxxz7xZgxRrCSl+RT
 swUMnlbhkoT8yGt+8PyYiU4mKLqMwjSsYvWkpE4r5/1nEy73SARDB6oE+LoPnk/BNoRH
 ylCWjDLNbe9K601y0f+woiHvt2/tQkuQLfuav4EggupwXvlQ0/sq3TX+gzawDXKyLA8l
 0QK5T1c+ut6SBoXmGScoZ0XUTPcBC1XQfUj/5Y0xEUp5jQIojgqbC91oQg/ANWLzUqYS
 mDpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=woRuoTmUHOIu7B2PYa07910QKNRyJoooPoNBjat/28g=;
 b=vB2XP/F+1deWeVFDuwMhqasGE19o2QNA5epj80GB80alAIfSB4EVBMr/lGEycU/Wsm
 kRdGZ1bt3MoDJD5ywzCXNmLjmJfRdIkg3sUeNGhetc8gEZrbNBYn1MYE9v2slZHKaA9r
 M9aafPI+54TCV/0cMbH4aJHGZVEcpNLokGq1WQELk/VVOmT1YKPcPNtb/ldxH3+4266G
 4RpH8kqDtrTj3AVgL2GFwAccdC8TsgNUr1k4QnulAhoEPi5ZnbVOBkFWLoYhguQFHte/
 fOvc0Sv4WAyAIIEKjHHn3S08gWQ6nD1fZCxgn69e3NOaLn5HCZSkklt4cZY+xPrYCcZ8
 Nh9g==
X-Gm-Message-State: AOAM530JojqDWzv7b90+yE1k4grT+M4fbVsfKbY3jk2m7WKmxEKmINs8
 /Sz5128LP6AK7xYIwm1gPktAzQ==
X-Google-Smtp-Source: ABdhPJy2KXvr2HpjxsWab9KM2+icmgn7ysegi+warsuAyjRybnFtKJGg++14xl3cC0Nnam2FdlLVFw==
X-Received: by 2002:a05:6102:32c7:b0:335:7d41:23e4 with SMTP id
 o7-20020a05610232c700b003357d4123e4mr1733613vss.67.1652463117235; 
 Fri, 13 May 2022 10:31:57 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 b16-20020ab01410000000b003626f894deesm410346uae.28.2022.05.13.10.31.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 10:31:56 -0700 (PDT)
Date: Fri, 13 May 2022 12:31:48 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH 0/3] Cryptomount detached headers
Message-ID: <20220513123148.4375dc1e@crass-HP-ZBook-15-G2>
In-Reply-To: <20220513112412.5y2mhhmt3mmjpj57@tomti.i.net-space.pl>
References: <cover.1652242759.git.development@efficientek.com>
 <20220513112412.5y2mhhmt3mmjpj57@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e35;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe35.google.com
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
X-List-Received-Date: Fri, 13 May 2022 17:32:01 -0000

On Fri, 13 May 2022 13:24:12 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, May 10, 2022 at 11:53:06PM -0500, Glenn Washburn wrote:
> > This patch series is, I believe, a better approach to supporting detached
> > headers for cryptomount and backends. This series will probably not apply
> > cleanly without the changes from the recent series entitled "[PATCH 0/4]
> > Cryptomount keyfile support". But its only because they touch code in the
> > same vicinity, not because there's any real dependency.
> >
> > Conceptually the approach is different than the previous detach header
> > series because this one uses the disk objects read hook to hook reads to
> > the disk in scan() and recover_key() such that if there is an associated
> > header file, the hook will cause the read to return data from the header
> > file instead of from the source disk.
> >
> > For this the read hook implementation needed to be upgaded because prior
> > it didn't get the read buffer sent from the read caller and so could not
> > modify its contents. Patch #1 updates the hook accordingly and all instances
> > of its use, but doesn't functionally change how GRUB operates.
> >
> > The second patch adds the header option to cryptomount and the read hook
> > to the source disk during the scan() and recover_key() stages. It takes
> > care of the case where there is already a previous read hook on the source
> > device and will call that read hook after modifying the read buffer. I don't
> > believe this is strictly necessary currently because I don't think there
> > ever is a read hook already set since the disk was just created with a
> > grub_disk_open(). I'm not opposed to getting rid of this code. The one
> > benefit I see if a bit of future proofing.
> 
> I would get rid of this code. The first question which comes to my mind
> is: which hook has to process the data first? If we do not know potential
> users of that "multi-hook" feature I would not introduce it to not
> create a feeling the hook interface is well defined. So, at this point
> I would suggest to stick with one hook only.

Agreed. The problem that I was trying to solve was not about future
hook users, but current ones. I was not 100% sure that there wouldn't
be a state where the source disk might currently have a hook on it. No
current hooks can modify the read buffer because this patch series is
what allows for hooks that can modify the read buffer. And I believe
that none have any side effects that are consequential for the
functioning of GRUB (eg. only used for informational purposes). And
since none even look at the read buffer, because they couldn't before
this series) it doesn't matter whether they go before or after. But it
also probably doesn't matter if they get called at all (a tiny less
accurate progress indicator isn't a big deal). I wanted to call
previous hooks just for completeness.

> > The benefit of this approach is its simpler/less code and does not require
> > the modification of backends, except to potentially cause a failure in
> > scan() if the backend doesn't support the current implementation of detached
> > headers, as with the GELI backend. This implementation requires that the
> > crypto volume header reside at the beginning of the volume. GELI has its
> > header at the end, which is why it can not currently be supported. In
> > theory, GELI could be supported if extra assumptions about its source
> > access pattern during scan() and recovery_key() were made. I don't use GELI,
> > no one seems to be asking for GELI detached headers, and I don't think that
> > GELI even support detached headers with the official tools. So for me, not
> > supporting crypto volumes with headers at the end of the disk is not a big
> > deal.
> 
> I am OK with the idea though I would like to hear Patrick's opinion here.

A couple ideas are coming to me. With GELI the last 512 bytes of the
device are the header. So I could have the backends specify header
offset in the grub_cryptodisk_dev and by default have the value 0. This
would allow for GELI using the hook mechanism. Instead of or in
addition to this, there could be a flag field in the
grub_cryptodisk_dev which has a flag indicating not to use the read
hook. The backend gets the header file in the cargs struct, so it can
then decide how it wants to implement detached headers itself.

What do you think about having either of these ideas in the next
version of the series? Or just wait until need arises?

Glenn

