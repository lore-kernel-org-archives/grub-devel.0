Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMEEy-0003gI-KJ
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 15:53:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40186)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMEEw-0003g8-Vy
 for grub-devel@gnu.org; Thu, 11 Aug 2022 15:53:11 -0400
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f]:37687)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMEEu-00078f-IP
 for grub-devel@gnu.org; Thu, 11 Aug 2022 15:53:10 -0400
Received: by mail-qv1-xf2f.google.com with SMTP id m10so14107605qvu.4
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 12:53:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=iUdV+2v7EW1cGCmG9vltX3AtuA49IH0myMDo8c7FPv0=;
 b=y/P8piZlPKbmMtztQgXENGcWNonAMxqptCjFAbTElWVuqiVoNxoD+riW56DyIYzL1R
 UrvCUsapRF4kLmtlrnKAZBp90337BO2pE/CLTtVofio94j9icU6Ka1zKRIRyaLxVSjut
 ql8WdZAua0rL3S8qZ9ppLKkea9wUb72s2VLXJIZcwKohzsLeN1pZ3zPp5JWekGnW4znZ
 2cY1psVjoXkUootH0Zz0MNe3MB9WJtJ3CesSeqPiCuwgpK9T/WLLcdw1xtHexxBsCiWQ
 5eYGDs2l6Jyvz6DIvyW+YrO8X3f/DqED2moRnlKBJcXcq153YGmI8/YHhXVuW+avkwxM
 AJ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=iUdV+2v7EW1cGCmG9vltX3AtuA49IH0myMDo8c7FPv0=;
 b=5vzG2wShqAr3riFVOJ+ovHkTbWOOxxkxHNYS6EVd+s9OYZ5Xls2LQyX6Ha8KifeGHC
 ML8PtaNO69Ca3sDMoSlbI2dGyM4wfSglzQ6Oo2r6E3ms2jAT4926lzmZKRWduknofx3J
 S3VDOoIcw3W+OYV7q/jtpG4Q7R5y8F0oCX4Pz3PkS1ujddgTnKp8s5WWfMo4BfLj0n5P
 pc7lHNZwe+r0SelVXAxTdiQJ6fOL1MxRrh37IzLpn4W9ZHYYElJpxYoAWKdguJ4ADHMD
 3bCghX4HeqdML2G83n2Uks2xg3SaOwpzlK7351E0LxsuDXFFj+2nDPb3yj8g9MxvEThd
 WMGw==
X-Gm-Message-State: ACgBeo2xPUig2qRfNdD2/5eMnt61qbokBe186EOlj57Rl1Y/2igKgTLf
 xlmiDNrPrtBjMz13f7QpaQ5ZyQ==
X-Google-Smtp-Source: AA6agR678Xup9Gfk26fj3MAbyWpNMSKIgqTG7AX4tm+0PwSRrUzo3g8q2SqVeVOtM+RvjZwooZp+vQ==
X-Received: by 2002:ad4:5de2:0:b0:477:f5e6:e13 with SMTP id
 jn2-20020ad45de2000000b00477f5e60e13mr667857qvb.31.1660247587163; 
 Thu, 11 Aug 2022 12:53:07 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 m6-20020a05620a24c600b006b60d5a7205sm170739qkn.51.2022.08.11.12.53.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Aug 2022 12:53:07 -0700 (PDT)
Date: Thu, 11 Aug 2022 14:53:02 -0500
From: Glenn Washburn <development@efficientek.com>
To: Dmitry <reagentoo@gmail.com>, Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: search: Support searching for partition UUID with --part-uuid
Message-ID: <20220811145302.11cfa636@crass-HP-ZBook-15-G2>
In-Reply-To: <CABqXoScYM+BnN7joFqfkH3frDNPjKnGg4v2AH4MhNfQhyJJcwQ@mail.gmail.com>
References: <CABqXoScYM+BnN7joFqfkH3frDNPjKnGg4v2AH4MhNfQhyJJcwQ@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2f.google.com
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
X-List-Received-Date: Thu, 11 Aug 2022 19:53:11 -0000

On Tue, 3 Nov 2020 20:45:23 +0300
Dmitry <reagentoo@gmail.com> wrote:

> Hello,
> 
> Please review and accept a patch from attachments.

Attaching a patch makes it hard to review, please resubmit inline using
git send-email. Also make sure to have your SOB (Signed-off-by) line at
the end of the commit message.

Glenn

> The changes are similar to the next commits in the upstream (--part-uuid
> for probe cmd):
> https://git.savannah.gnu.org/cgit/grub.git/patch/?id=f2b9083f859c7dbf44a7a8e96ee0cf202f9a4187
> https://git.savannah.gnu.org/cgit/grub.git/patch/?id=c7cb11b2198a07098143ecc67b19497ba25df28f
> 
> Usage:
> search -p "${partuuid}" -s my_dev
> or
> search --part-uuid "${partuuid}" -s my_dev
> 
> 
> Thanks,
> 
> Dmitry

