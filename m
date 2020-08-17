Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k7c3V-00083O-QH
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2020 06:07:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35160)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k7c3T-0007zH-Hf
 for grub-devel@gnu.org; Mon, 17 Aug 2020 06:07:51 -0400
Received: from mail-qv1-xf41.google.com ([2607:f8b0:4864:20::f41]:36310)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k7c3R-0006Ba-9u
 for grub-devel@gnu.org; Mon, 17 Aug 2020 06:07:51 -0400
Received: by mail-qv1-xf41.google.com with SMTP id v1so5631307qvn.3
 for <grub-devel@gnu.org>; Mon, 17 Aug 2020 03:07:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=DPjSgYPoTgJgHKmOpSB++cIn5jpC9KPxiMGQYMevyyo=;
 b=glRmMtHW+E6IMpuC/az9XvDdpq5kfnsrN+NKkg/Gh+FAp9cNVOkImSTeMoQqB1mVOh
 qu7YW8VT675HyYtLke1D3UaVadoZJqe6i2Ao4UhdAZ6yXVYE8I3MpBbTCcIKFu/qpmY2
 IJuEIA/sRUIdThohnA03fdIktIwb7UkmmELpNCgr88ZCiFb/DZVRaKq5guZ6FBhbTH6s
 z+sr0dTo1lO9epReUkkutC4EgXQIxDuxQX2Hg31mvVSY81AwNPHy8449a2AGUZJtMYec
 8TA2LnSh8iys1wJV93KgAfZoi3dDZuCyPb84/4093mMlMAvvxN3QVXptHB4GItCwM7sH
 FlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=DPjSgYPoTgJgHKmOpSB++cIn5jpC9KPxiMGQYMevyyo=;
 b=EQ3HfjGZ4iTM2yjbG7CW5kwiW9VBx4JRGYFyOsiAWGArB9vc1nw91ckNK4tQqkeHek
 rYtZL6jA2CTuanWmB+7a+qa5z1BfH7VnPEa88lTZokGsCCh2Ux0IEIJAongJ9HmuQkg2
 PwrQOvHNcfUC6W8QD5zHuOh/KOOcc5YnutgWeHu5dqB6FMtlSXuSRs4zZQm5OkshxVdS
 D+IHbTRQUKAnIHphmQdwpcJfcbPb7rqEqf8/vrdRlLTR1etdy2WIuyvhiaNtal8rdSsG
 afxWpZ6tucLY9qnOZbtl5o4kVLnKAYj30jQUXRs8cNptz158UTIejJuP2dVWFUkFiEP0
 jxKQ==
X-Gm-Message-State: AOAM533ryePZhEfGptVZiVG/xCm8VrQIN/6VygPFuYEpsotJa6fGv30i
 oyY1fYALNN+2EtQQds8IbSanfDYRvrGV4A==
X-Google-Smtp-Source: ABdhPJwV3P2DZ3WRmCiWS89eZPsPIYLY4NrfgUDbsnQ9GNMO33ly2dW7vG4WIgumT8RmadCaSFBhqQ==
X-Received: by 2002:ad4:560f:: with SMTP id
 ca15mr13955037qvb.144.1597658867840; 
 Mon, 17 Aug 2020 03:07:47 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id f4sm18703798qtp.38.2020.08.17.03.07.47
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Aug 2020 03:07:47 -0700 (PDT)
Date: Mon, 17 Aug 2020 05:07:45 -0500
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: Re: [CRYPTOMOUNT-TEST 0/7] Add LUKS1/2 tests for cryptomount
Message-ID: <20200817050745.1ad67fc7@crass-HP-ZBook-15-G2>
In-Reply-To: <20200817000518.4006518-1-development@efficientek.com>
References: <20200817000518.4006518-1-development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f41;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf41.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 17 Aug 2020 10:07:51 -0000

Ugh, I accidentally send this patch series unthreaded.  Also, the v2
patches for patches 6 and 7 supersede the original ones. There is a bug
fix for grub-shell-luks-tester when using --debug and a the changes in
grub_cmd_cryptomount are essentially functionally equivalent to the
original (mostly to mirror the LUKS1 tests).  In the future, is it
better to send out the full patchset again, even if most of the patches
are unchanged?  What's the best practice here?

On Sun, 16 Aug 2020 19:05:11 -0500
Glenn Washburn <development@efficientek.com> wrote:

> Grub maintainers,
> 
> Here is a patch set that adds functional testing for cryptomount with
> LUKS1/2 volumes.  Also added is a required patch to add a new -p
> option to cryptomount for specifying passwords on the command line and
> importantly by-passing user input from the terminal.  Currently, I
> rely heavily on the keyfile code added in the v5 patchset by Denis
> Carikli. It appears as though this code has been accepted for
> inclusion into master, but has not yet made it there.
> 
> As I see it, it makes some sense to have testing code go in before
> code that it would be testing so that it might catch any issues with
> that code.  However, because it leverages the keyfile code, it
> wouldn't be testing that much anyway, though it would for the
> detached header code. And from a git history perspective, it seems
> best to have testing come first.
> 
> However, my concern is that that is not an option due to the timing of
> things.  Also, its easier for me to not have to rework history to
> include my cryptodisk testing patchset and then update the v5
> patchset. So my question, mainly for those who would ultimately
> decide on the inclusion of my patchset, is what is the route I should
> take to most easily get my testing patchset accepted?  Should I base
> my patchset on current master (e7b8856f8be) (which would entail
> updating the Carikli's patchset) or base it on Carikli's patchset?
> 
> As can be see from the current tests, LUKS1 detached header support
> from the v5 patchset is expected to fail.  I have a patch for that,
> which I mentioned in a reply to the offending patch of the v5
> patchset.  Also, I plan on breaking up my CRYPTO-LUKS patchset into
> several smaller patchsets and change the current expected failure
> cases to expecting success as necessary, and basing those future
> patchsets on this one.
> 
> Guidance would be much appreciated,
> Glenn
> 
> Glenn Washburn (7):
>   cryptodisk: Improve cryptomount short help string.
>   cryptodisk: Allow cryptomount password to be specified as argument.
>   grub-shell: Allow specifying non-default trim line contents.
>   grub-shell: Trim line should always be matched from the beginning of
>     the line.
>   grub-shell: Only show grub-mkrescue output if it returns an error.
>   tests: Add grub-shell-luks-tester to facilitate functional LUKS1/2
>     testing.
>   test: Add cryptomount test.
> 
>  Makefile.util.def                    |  12 +
>  grub-core/disk/cryptodisk.c          |  29 ++-
>  tests/grub_cmd_cryptomount.in        | 156 +++++++++++++
>  tests/util/grub-shell-luks-tester.in | 319
> +++++++++++++++++++++++++++ tests/util/grub-shell.in             |
> 33 ++- 5 files changed, 530 insertions(+), 19 deletions(-)
>  create mode 100644 tests/grub_cmd_cryptomount.in
>  create mode 100644 tests/util/grub-shell-luks-tester.in
> 

