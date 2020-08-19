Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k8TJe-0001sy-TD
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2020 15:00:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39808)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k8TJd-0001rr-Px
 for grub-devel@gnu.org; Wed, 19 Aug 2020 15:00:05 -0400
Received: from mail-qk1-x743.google.com ([2607:f8b0:4864:20::743]:42189)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k8TJb-0005oz-1T
 for grub-devel@gnu.org; Wed, 19 Aug 2020 15:00:05 -0400
Received: by mail-qk1-x743.google.com with SMTP id b79so22569903qkg.9
 for <grub-devel@gnu.org>; Wed, 19 Aug 2020 12:00:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=f35v0x5Hm/rang8fooc8H8+ExV0MIBxLLttTS8chDoQ=;
 b=TkGiWshJl9RbuaAoe1zr7u5d1jsfJMVVVUXDXOoXefqS84QaFWdv0EIvnJGrIwL32Z
 sdyy0QtbzahWc905Xfj3xooTcYzSqJM+5dVQeZr3lScO7UVhocp5YIb4FwxiDQTsUfi0
 uLSoHEnT/FxFbRW58HPqYOAOGWEVNkQdhc3d67HtqMDFf/BWFfSF1Dd1WQ29AKPtOqyv
 Ft1BVjzdHYtZGYoB8cdqlcULPoK272VqmdA/TKwJ3gPNm6mujn6lzvhXKGSNWewYmW73
 BYY5oT627n0aeU/+pNlPNCtPAuzYDi65U0jcAiSl1tnyF/fmES73mLnoC9ijdvaCReOr
 y4mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=f35v0x5Hm/rang8fooc8H8+ExV0MIBxLLttTS8chDoQ=;
 b=M9yWXsILfAdMz+0mM9mvdubAHY6BlH+tBlmQQ/y69gepCviMAKDW5gbXqM9dH4YqCB
 7tVgvcj6FBfAwrzhBhiC8SU6sAalmO9CJiBtEEw9IBFxFCZ/+zPdC9FdoZAlgY9xmxOF
 XiByzGtHp7ciURonWIo6VABSIk61k9oKJnUUhqtpNZpFB+okreqEMfFasHYQGK77HJwu
 0ewv6VztRafypooMxFklye13wpCu6VUXjrez0wbseMbi+UeFjERI0OTAlhQlvxtkSK7f
 XXuR1nhzKwCPE67bjN1ub+mUfs8zdlxarALUf0MD/yhAEHeFqVFOHS4g8HATGf7u1Hk8
 fQXQ==
X-Gm-Message-State: AOAM530nbmg7ZrdGLLyd76hE4pQpdK2GKCWxEkbowElyvir05BN3w52R
 uERR7zL+yir4EmvSfc0PArO5LA==
X-Google-Smtp-Source: ABdhPJxWsFDK9dSwWWTNpkP5OcslshMpgrsa1p34ejL3Ne+Z7GkqAetNvwPrPOBuj6ad6yIaJ+mRQA==
X-Received: by 2002:a37:aacb:: with SMTP id
 t194mr23383868qke.317.1597863601588; 
 Wed, 19 Aug 2020 12:00:01 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id d143sm24528206qkc.59.2020.08.19.12.00.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Aug 2020 12:00:01 -0700 (PDT)
Date: Wed, 19 Aug 2020 13:59:57 -0500
From: Glenn Washburn <development@efficientek.com>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] v6 for detached headers and key files
Message-ID: <20200819135957.7d1583cc@crass-HP-ZBook-15-G2>
In-Reply-To: <20200819150914.13673-1-GNUtoo@cyberdimension.org>
References: <20200819150914.13673-1-GNUtoo@cyberdimension.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::743;
 envelope-from=development@efficientek.com; helo=mail-qk1-x743.google.com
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
X-List-Received-Date: Wed, 19 Aug 2020 19:00:06 -0000

On Wed, 19 Aug 2020 17:09:08 +0200
Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org> wrote:

> Hi,
> 
> Here's a new version of this patchset.
> 
> The only change with the v5 is that I fixed the issue that Glenn
> Washburn found (in the 4/6 patch, one of the grub_file_seek return
> code wasn't properly checked). Thanks for finding the issue.
> 
> I also took some time to send it again because I tried to test with
> the chainload with Coreboot in order to minimize the risk of 
> non-booting computer, and as it took too much time (missing modules,
> etc), I ended up dedicating a computer with SeaBIOS for the test.
> 
> Denis.
> 

I'm curious, are you using a virtual machine to test grub? If I
understand correctly the above, you're using physical machines to test.
I'm using qemu and generally testing with x86_64-efi.

