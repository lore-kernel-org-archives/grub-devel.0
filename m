Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oynA0-0000Z8-QZ
	for mharc-grub-devel@gnu.org; Fri, 25 Nov 2022 23:51:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oyn9z-0000Yy-H6
 for grub-devel@gnu.org; Fri, 25 Nov 2022 23:51:27 -0500
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oyn9w-0008B9-49
 for grub-devel@gnu.org; Fri, 25 Nov 2022 23:51:26 -0500
Received: by mail-lj1-x231.google.com with SMTP id l8so7150512ljh.13
 for <grub-devel@gnu.org>; Fri, 25 Nov 2022 20:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wABrmVEjfJxqwBIx/UljyG88X/p3TMaC7esHsEiOmts=;
 b=Pku39StZGVad0ZABQxpfY7aDd6N82iAAFa3XOwzIxgRbaO42hI1xwwxoXF2QZ10HMc
 vG1hUzRSwpQA6jCWYVQD1TY778wdYXnZgdlAKTfwJbv+be1fVxQgU7ZqkEEeJsKq8n8h
 bCBS32fWOWptGImpkbO16bKPYCE2jzOkeyfImH2Wunodufvmy2Ac5R0vz9PjNb6wwyXc
 xvtHu1eY+dIQmLsV+N73VH80CR1RdP9Yt6qckYOxyT/Fa7s34fKEV+fsBRcSfXLy2j49
 fvyc9SgMETqt46SNf1vpa8fmdnix0wU6uTJ2PYsVOVWqzIqZK128r8A8ebnvi88Ypudn
 FA4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=wABrmVEjfJxqwBIx/UljyG88X/p3TMaC7esHsEiOmts=;
 b=rpMmhOidbH+1fO8P8dnUssTx6xKwuNmP2Cmz0nizLQYxTyusyiE4iiuqY4TpzBNE0k
 M7Su8mJNrg4qiimxwjwcYBbjd5OugqXIQJkhp1tThxXoE7+bEEGNfxTTXPuxwFWgjKr6
 zOU5xAisorzZsBtcRpAlR243KlfA0eS1TiuWUDIN8jqxBv9FLZmyZnXeKQgxvE8v4nH5
 sxYZip/68YNh4APB9jK7kHTe1bMsWGYRU6tI5fj5lQDij5xypUHGmMbSGE9zNLf1d6iF
 ICt8Y2gUsCpZTnrqpILYRa1nsvf7peMR5rUrRzUd0wEB+H6kQiD1ZP6ToOvVSeeqdHS5
 EUfQ==
X-Gm-Message-State: ANoB5plTrMewHtK0BFd5zItdFIfd40eW9wbme9g5sijmE+lidBimQSTJ
 InwQmVrzjggVUP0DvB4pOrzbP0885zmeTfJhpV+X2DF+vLy23ZwK
X-Google-Smtp-Source: AA0mqf62rwivXc5k8SRqCNhbuPPnA1n4FwCKhU2WCxTJ5LNz87wMYeB8h5o2kyt1AGUvez0LsyDueThuNTvBpnR6pgs=
X-Received: by 2002:a2e:9941:0:b0:26d:fe34:6dc0 with SMTP id
 r1-20020a2e9941000000b0026dfe346dc0mr8385810ljj.477.1669438280532; Fri, 25
 Nov 2022 20:51:20 -0800 (PST)
MIME-Version: 1.0
References: <CA+NG-u489OmWGOfjt8gJs+v4KnV2-8i7JPfAK_ZfPjoesj_vrQ@mail.gmail.com>
 <CAEaD8JM+F4BivGOShb-ujCv0W2ZvLo-hN_HOsWnoKcxoFA6U_Q@mail.gmail.com>
 <CA+NG-u64wQY4c97NKgpS+sXGcs8Gv1uOeF9V4C5iyoASt5k=Gg@mail.gmail.com>
 <CAEaD8JNpfGTcHFHArjWTWsybpXsXJ7GKcB2R0V+VzQNHTBENaw@mail.gmail.com>
 <CA+NG-u5066=eCLRgbZXvQNX2rp4+h9W+uBVa3z8LqTiFct9jog@mail.gmail.com>
In-Reply-To: <CA+NG-u5066=eCLRgbZXvQNX2rp4+h9W+uBVa3z8LqTiFct9jog@mail.gmail.com>
From: Project Development <development@efficientek.com>
Date: Fri, 25 Nov 2022 22:51:09 -0600
Message-ID: <CA+nQ+YHcOfpWmyLV1XTR3fTXaXHWj=W1JJXjXiCZO91jrKgARw@mail.gmail.com>
Subject: Re: Grub saved my Laptop, and made it usable. so i wanted to say
 thanks to everybody that worked on it.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=development@efficientek.com; helo=mail-lj1-x231.google.com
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
X-List-Received-Date: Sat, 26 Nov 2022 04:51:27 -0000

On Mon, Nov 7, 2022 at 9:50 AM James Wabi <imitomx1978@gmail.com> wrote:
>
> Thanks vladimir, sadly it did not work. What i did was to include the memmap line like this on boot/grub/grub.cfg
>
>
> # This Menu entry brought to you courtesy of https://www.pendrivelinux.com/install-grub2-on-usb-from-ubuntu-linux/
> set timeout=10
> set default=0
>
> menuentry "Run Ubuntu Live ISO" {
>  loopback loop /ubuntu.iso
>  linux (loop)/casper/vmlinuz boot=casper iso-scan/filename=/ubuntu.iso splash -- memmap=16K\\\$0x0000000B4018000,16K\\\$0x0000000B2018000,4K\\\$0x0000000B401C000,4K\\\$0x0000000B201C000

I bet your problem here is one too many levels of escaping being done. Try:

  linux (loop)/casper/vmlinuz boot=casper
iso-scan/filename=/ubuntu.iso splash --
memmap=16K\$0x0000000B4018000,16K\$0x0000000B2018000,4K\$0x0000000B401C000,4K\$0x0000000B201C000

A little more generic, and not linux specific way would be to use
GRUB's cutmem command[1]. Based on the documentation, I think you
could have the following lines at the top of the grub config:

 cutmem 2949216K 2949232K
 cutmem 2916448K 2916464K
 cutmem 2949232K 2949236K
 cutmem 2916464K 2916468K

Glenn

[1] https://www.gnu.org/software/grub/manual/grub/html_node/cutmem.html

>
>  initrd (loop)/casper/initrd
> }
>
> Then i booted ubuntu from live usb, and i wanted to double check if those areas in the memory were reserved. So i opened terminal, and executed :  dmesg
> A long list of reserved things were displayed but nothing related to those specific memory addresses.
>
> regards!

