Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klWlQ-0003f2-Gs
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2020 07:34:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59890)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1klWlP-0003er-3w
 for grub-devel@gnu.org; Sat, 05 Dec 2020 07:34:11 -0500
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c]:46436)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1klWlM-0001Ub-Um
 for grub-devel@gnu.org; Sat, 05 Dec 2020 07:34:10 -0500
Received: by mail-qv1-xf2c.google.com with SMTP id p12so4163790qvj.13
 for <grub-devel@gnu.org>; Sat, 05 Dec 2020 04:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:subject:message-id:reply-to:mime-version
 :content-transfer-encoding;
 bh=3s9mq4It1uepAdx2IR/i9DXvCNqM0zjfkbURkLcPNyY=;
 b=RJDBiwUNFpBwSw1jSPgkzeVVp+IfdAfBKv9jFny5JJN2mIbZ4pR6WLg7e1ZcDN4OI9
 DsS3WFZ0R7kqrtiDBwjF+SDnj6wAicdeqTRlvn7RlhNehOHkCmRLvha784S8vQxBcbbQ
 qLKguuR3cvinPVp/VQakjm9jJaZIqWxmSz2rfbEPG9U8nLCM7uN4dN4d1od/onc5HLA2
 H8T+B/BqrjXCOFCYUFQQzgaoAoIcsb4EthAT+bJpy0qiMRsX3CLw/vzf8ynmqefoFDhN
 KgsNuiwnUM4h9fIoqAb2K/Dd5I8AN6EQ3+pr9wH2/nueSqjKOEWmsSDLnSCtsDpyjSFf
 8jLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:reply-to
 :mime-version:content-transfer-encoding;
 bh=3s9mq4It1uepAdx2IR/i9DXvCNqM0zjfkbURkLcPNyY=;
 b=rjebWHcOdgXF78EbN5uifdmfpyY02hpY+uCH7jpcQjLNaQ2naIhzCxYy0t+mUHKeQk
 OOWsE+Jm93VhERNo9aGXvK0LxrtPyo+tJ/glAgzAUYoKjyLJeh4FnZbIRfDTqb/f/1BJ
 KanAhL5K2RQ9LtNjuuMfjcFwSIoIXR8aC7B/5jGF+f6dKaSqnqGxS3Cmf6vckLFzUJQm
 0uKnxG/8oG1ZZobk4ZQJKitPOGVphynLkH/IrmU/LAGjEYOwN5Q4UhcMFlcF7zgDNfs3
 mnHNBuEuxDFKAFDFReG5irjRYvX8HuVGSMQaU9lc5dUb+k0xjbueDwnxp/dHNV1cpOmT
 +QJw==
X-Gm-Message-State: AOAM533pTT+uj864nhUvs2/+/lVJPk5Q8DrpQJZuXWCYYpMZe9+szbMm
 CrPPAJh1gVBfiiIOYlyX/nAs4u1/h65SEg==
X-Google-Smtp-Source: ABdhPJyKy7ye3itQgQM+tTXNkVslwHYUweMlt9JTI9VoFHPi6yurOjRZJClTkVY3RHobPzfW++tkWw==
X-Received: by 2002:a0c:e6c6:: with SMTP id l6mr6452302qvn.2.1607171647135;
 Sat, 05 Dec 2020 04:34:07 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id a35sm3291534qtk.82.2020.12.05.04.34.06
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2020 04:34:07 -0800 (PST)
Date: Sat, 5 Dec 2020 06:33:55 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: Mips-arc tests ever work?
Message-ID: <20201205063355.3e8b9ce5@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2c.google.com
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
X-List-Received-Date: Sat, 05 Dec 2020 12:34:11 -0000

Hi,

I'm looking into getting grub qemu testing working for the "mis-arc"
target. Is anyone running these tests successfully?  In grub-shell that
target passed the -M indy arguments to qemu.  qemu-system-mips64 is
saying that that is an invalid machine type.  The available machine
types are magnum, malta, mips, mipssim, none, and pica61.  The indy
machine type appears to not be available since at least qemu 2.5,
perhaps it was dropped some time ago?  According to wikipedia the SGI
Indy originally used R4k processors.  So would machine type mips be the
one to use since its description says "mips r4k platform"?  But then
why wouldn't it already use that machine type like the target
"mips-qemu_mips"?

So can anyone familiar with this tell me an appropriate machine type of
the above listed to use instead of indy?  Perhaps Vladimir who
committed that code can chime in?

Thanks,
Glenn

