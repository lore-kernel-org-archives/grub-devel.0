Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k7kZp-0003VR-MM
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2020 15:13:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55568)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1k7kZo-0003VJ-Kv
 for grub-devel@gnu.org; Mon, 17 Aug 2020 15:13:48 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c]:35402)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1k7kZn-0000xh-2u
 for grub-devel@gnu.org; Mon, 17 Aug 2020 15:13:48 -0400
Received: by mail-lj1-x22c.google.com with SMTP id i10so18728935ljn.2
 for <grub-devel@gnu.org>; Mon, 17 Aug 2020 12:13:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=DYVO3cBpeg713AAxtKAzkRi5bnC2C/o1PcLbuhbhlbo=;
 b=E9F48PsCbVcntt0YAQexWesbfeHKskXBN3OBW8mqmekTz6xgkuoIz8RJ2l3eZ3IHX3
 H1lVSjM9m0rnH8AOEe5ACEBaPQqu+IZ26SfMYFEjaki+ldOOD8VVOu6KNNk/ZXOWXR+M
 kfqpBX1At6PWm63v1igLRRd7xbz0gsLad8qG5iWQ3xalB041f9mR46I0OeOSy9dCPYZY
 PAg/JegmRG8bBp62kAB/mmsCCQlLFrdCDcaGYq5Nc7U/QaTP7lW8jeHYKGKNiSAgK4bj
 6HfBsDZVb0Fxcxy6bbLJsSjRPumU7e5+5qkV7s0nA/3E4EV+VPoysEOcaMl9KyVDSxgl
 vWcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=DYVO3cBpeg713AAxtKAzkRi5bnC2C/o1PcLbuhbhlbo=;
 b=DkeRmDMLQsnYX/CYB++Ner+bgEglJdcbFdx4/XhZaryMmjfriDwPPLWK88igkca7jO
 Bt0ixImtKoF4hZxNyQquJD9GvCiHBOhjOyxgJrmF5rzVxL5pKYPT7vSfLMpBnUtU9umu
 QTU0JUmgfIVFz+YydlBKWvIdrs8+DVufcHZkFixW8Pq2X9NEUWJ7Jnu44sFCYqC3o3Fi
 HdnjbdxSZB1MYEoUawCshdlGli5+oef4rYixr7iraQZmix1Q3ueWC/ttNnpFtLmIcjjs
 q7xVNBpyOm2Aw7oKp6ZOanZwEfpGqhbEmMAM8O2eeg00IXZIGjDFn7Vju0FJrSb0g8V7
 7QIg==
X-Gm-Message-State: AOAM530+8FhiVYWmAmzinqzf0wMlYHbrB7KiAI9SiNZNBZdhmS8SSRus
 FSDgZQzpPi3yfP89WPYIy3E3ymOUoHcPtfzK1IOAVHql
X-Google-Smtp-Source: ABdhPJyLwj4pT6AqbrUQcOoZJvu87hkW9TGc/i9VxnHhP3TIzw6bqu1r7L08VoByXg7CA4UXnK3ZQa+3tgVxy5hw7Og=
X-Received: by 2002:a2e:8245:: with SMTP id j5mr3963078ljh.0.1597691624576;
 Mon, 17 Aug 2020 12:13:44 -0700 (PDT)
MIME-Version: 1.0
References: <bf600c79-7e57-5a57-4e54-8b37751fb81e@nitrokey.com>
In-Reply-To: <bf600c79-7e57-5a57-4e54-8b37751fb81e@nitrokey.com>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Mon, 17 Aug 2020 21:13:33 +0200
Message-ID: <CAChj19ON10tYLPSHAADpXf5XygyC+XX_CUBRjKh4s-va49Z5RQ@mail.gmail.com>
Subject: Re: announcing XHCI support (USB 3.0)
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "Jan Suhr | Nitrokey" <jan@nitrokey.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=thomas.frauendorfer@gmail.com; helo=mail-lj1-x22c.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 17 Aug 2020 19:13:48 -0000

Hi Jan,

I noticed that the code will not handle XHCI controllers with multiple
USB 3 port ranges.
This is no problem with USB 3.0 controllers, but the USB 3.1 and USB
3.2 specs brought additional speeds.
At my workplace we have a Ryzen mainboard with an XHCI controller
where 2 ports support up to Gen2 speed and 2 ports support Gen 1 (USB
3.0) speed.
The code in xhci.c will not handle that correctly, as it only supports
one USB 3 configuration and it does not check if it already found any
USB 3 ports.

The BIOS handoff code also looks sketchy. XHCI handles BIOS handoff
through an extended attribute in the mmio space. The code tries to do
the handoff through the pci space.
That code looks like it has been copied over from EHCI where the BIOS
handoff fields are located in the PCI space.

I also don't see any adjustments to handle USB3 hubs, but I did not
look very hard.
USB3 hubs use different hub descriptors and a different port status
field so they need some special handling.
The USB2 part of the hubs on a XHCI controller should be fine.

If you have any questions feel free to ask.

Greetings,
Thomas

