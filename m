Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kA37k-00053Z-DE
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2020 23:26:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55042)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kA37i-00053R-L0
 for grub-devel@gnu.org; Sun, 23 Aug 2020 23:26:18 -0400
Received: from mail-qk1-x742.google.com ([2607:f8b0:4864:20::742]:33297)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kA37g-0003Z4-K9
 for grub-devel@gnu.org; Sun, 23 Aug 2020 23:26:18 -0400
Received: by mail-qk1-x742.google.com with SMTP id p4so6291466qkf.0
 for <grub-devel@gnu.org>; Sun, 23 Aug 2020 20:26:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=tZhwIX2e0Ct6arBigX/74ANc2Sx6AelrmZnfxvsOKhc=;
 b=rFF2pdtKD0ZmarWOyo7hWQ6v5b+DiH+nEK73e9C3BVBnlgRZkiKmDEH7VAas2V+gyY
 dqN/6K/q6OnljfPr0WL8/DMs6CIo7KCHULN3suQHEg0K7jBAwp6ENOrtxA6la39hgPYc
 uBbbcx5eCsdMNI8aYHumQYS2Xwf2QStx5tB35ZHxh/DcxnRGZJjCcjHKN/5bL9zoykjC
 wj8zWGqlejtlLY+QPijStFQoxWeyBtXUwtXH2pxNRooaX+a9D0uZQgyFCMYs4k3fYbad
 VEx4RZHdVSsgkRy2cvvEO9VXHXwC5Xl2Z8PmzLO8YNvtDKbstm03mL52S/Pi4pAtiGWl
 D3mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=tZhwIX2e0Ct6arBigX/74ANc2Sx6AelrmZnfxvsOKhc=;
 b=CtsqNfL65bPf8cGyaWxrGq3Zk91Qs5+GWNgeZOxem5n6Y5pK+90hgSVE2c8cXbtXVQ
 sOusrnhxwoQqW+Vel2qPJYDbeq7urm91LJ3gZQlOGwYk4kb7jG592TSJhzw7hYgBfwvZ
 uyYvIbxaaqHPtc5YBdayv4bxgWiFKa9+E9vTSVow/Hj6Wjlu3nkXtkRL75RQ5wE2DgpE
 B8vvwT2ccSwWG17oB6v/xrNI79pnayKSHNTT//TmsVeJc/ZFJ+4kb55v1hIbwU8EudUP
 rb/XNSRiMbin4hkZWQQvFhFMLm6ww1S6MVMkL0iIS60ezHOb3+l6C2e/UxmXsxsDdu0k
 hVsA==
X-Gm-Message-State: AOAM5327Y5sVLvPOjYFIUb1X2mLZ4BSEfmF8hBSJrTa5vWxxwUwTQ47P
 xlo3CUQ+3knUHDWLLfeByDzxgg==
X-Google-Smtp-Source: ABdhPJyMclzNYdJDpsAzYkbBg6UvG8hwq3sjPmIDFnwo6gqpnwWy19d2t/nTduTIgDeOtp3KV+1CTw==
X-Received: by 2002:a37:6255:: with SMTP id w82mr3070072qkb.392.1598239575001; 
 Sun, 23 Aug 2020 20:26:15 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id z14sm9743550qtn.92.2020.08.23.20.26.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 23 Aug 2020 20:26:14 -0700 (PDT)
Date: Sun, 23 Aug 2020 22:26:09 -0500
From: Glenn Washburn <development@efficientek.com>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] v6 for detached headers and key files
Message-ID: <20200823222609.7903f531@crass-HP-ZBook-15-G2>
In-Reply-To: <20200822002518.522553fc@primarylaptop.localdomain>
References: <20200819150914.13673-1-GNUtoo@cyberdimension.org>
 <20200819135957.7d1583cc@crass-HP-ZBook-15-G2>
 <20200822002518.522553fc@primarylaptop.localdomain>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::742;
 envelope-from=development@efficientek.com; helo=mail-qk1-x742.google.com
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
X-List-Received-Date: Mon, 24 Aug 2020 03:26:18 -0000

On Sat, 22 Aug 2020 00:25:18 +0200
Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org> wrote:

> On Wed, 19 Aug 2020 13:59:57 -0500
> Glenn Washburn <development@efficientek.com> wrote:
> 
> > I'm curious, are you using a virtual machine to test grub? If I
> > understand correctly the above, you're using physical machines to
> > test. I'm using qemu and generally testing with x86_64-efi.
> 
> I don't have a good vm setup for testing yet. I tried to create a self
> contained test setup with qemu+coreboot+grub as a payload but it ended
> up being too slow (probably due to my key sizes) and messy as I needed
> to specify all the modules and I always missed some.

I also had issues with things being too slow, like 15min to unlock a
luks device.  I realized that it was because when cryptosetup adds a
key to a luks device it sets the pbkdf iteration count such that it
takes '--iter-time' (default 2 seconds) to unlock the master key. The
problem was that I was creating the LUKS device outside the VM, but
unlocking with the same iteration count inside the VM.  And obviously
the code running inside the VM is a lot slower.  When I created LUKS
keys with --pbkdf-force-iterations set to 1000, the minimum, the keys
unlocked a lot faster in the VM.

> For the v6 I ended up installed grub in /usr/local and then with
> grub-install + grub-mkconfig on an x86_64 machine running Coreboot and
> SeaBIOS.
> 
> I then created two LVM partitions: one encrypted with the key and the
> header inside, and another without a header to be opened, and I tested
> by opening the later and accessing a file inside that I read with cat.

You may find my grub-shell-luks-tester script in my CRYPTOMOUNT-TEST
patch set useful in doing tests in a virtual machine as it does a lot
of the setup work. Its fairly flexible in that you can pass a
cryptsetup script to control what the luks device looks like and a grub
script to interact with the luks device.  Unfortunately, I'm not sure
how to make it interactive yet in the VM (its real intention purpose is
headless automated testing).

> So it was more manual but I could reuse the distribution installation
> and configuration I already had.
> 
> Denis.



