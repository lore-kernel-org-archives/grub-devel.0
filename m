Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mUrTQ-0005XS-1f
	for mharc-grub-devel@gnu.org; Mon, 27 Sep 2021 10:19:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37596)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1mUrTK-00058B-3a
 for grub-devel@gnu.org; Mon, 27 Sep 2021 10:19:10 -0400
Received: from smtp.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]:55249)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1mUrTG-0002SZ-6D
 for grub-devel@gnu.org; Mon, 27 Sep 2021 10:19:09 -0400
Received: by mail-yb1-f181.google.com with SMTP id s18so9781290ybc.0
 for <grub-devel@gnu.org>; Mon, 27 Sep 2021 07:19:01 -0700 (PDT)
X-Gm-Message-State: AOAM5321EJreyHJNdnaNtwot2D6TlC12fDYUIyNhv+Do+HIxg5JoTW+x
 FmovxhvQ3L7DfAQicgTP9x513coY6ddQgsLvzP4=
X-Google-Smtp-Source: ABdhPJy4IQf2SycomXkv4VZ0SrVLwCvfMhFQ/H76gRb7t1aLWKLIX03StUalbCk2MxNJdOxqsElgPok/rlW6CSZE8do=
X-Received: by 2002:a25:6705:: with SMTP id b5mr102438ybc.116.1632752339974;
 Mon, 27 Sep 2021 07:18:59 -0700 (PDT)
MIME-Version: 1.0
References: <20210927094121.12646-1-mchang@suse.com>
In-Reply-To: <20210927094121.12646-1-mchang@suse.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 27 Sep 2021 10:18:49 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41O2SA2DBvuXouBGYDuzwpSY9oEmsBPn3smoim9ayaJJQ@mail.gmail.com>
Message-ID: <CAJ0EP41O2SA2DBvuXouBGYDuzwpSY9oEmsBPn3smoim9ayaJJQ@mail.gmail.com>
Subject: Re: [PATCH v2] Fix build error in binutils 2.36
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 27 Sep 2021 14:19:10 -0000

On Mon, Sep 27, 2021 at 5:41 AM Michael Chang via Grub-devel
<grub-devel@gnu.org> wrote:
> It is also worth mentioning that binutils upstream apparently doesn't
> seem to consider this as a bug [2] and proposed to use
> -Wl,-Ttext-segment,0 which's not fruitful as what has been tested by
> gentoo [3].
> ...
> [2] Ref: https://bugs.gentoo.org/787221
> [3] Ref: https://sourceware.org/bugzilla/show_bug.cgi?id=27377

I think these references are reversed.

