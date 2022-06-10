Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nzlqL-0008WP-6u
	for mharc-grub-devel@gnu.org; Fri, 10 Jun 2022 17:06:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54798)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jandryuk@gmail.com>)
 id 1nzkoG-0006Qz-Rw
 for grub-devel@gnu.org; Fri, 10 Jun 2022 16:00:44 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b]:40746)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jandryuk@gmail.com>)
 id 1nzkoD-0001c3-8D
 for grub-devel@gnu.org; Fri, 10 Jun 2022 16:00:43 -0400
Received: by mail-lj1-x22b.google.com with SMTP id y29so243360ljd.7
 for <grub-devel@gnu.org>; Fri, 10 Jun 2022 13:00:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=ujDhRtw1GqfaFOiy5pTKfU1xZmqAMfX+H4865dSGPY8=;
 b=ltEWxWvQ76Z/Dzx7En5hEUnJGimFZUBC5s9Ypm9tybGMYOLaBSniFfytEh39DdHoQG
 vDpqC7RnudNBDoqFCJ9Cl1TlLhfrkLEHY6fMYf41Spp175HYS5unGJ6JvFy/GHFo2bHt
 s2CLbTakEIlv1HtDe8YiNV+IzLRxZt5xrj24JwRDI9t8GexF4V2dwGtzMfSi/6/4kDuN
 IDfzFxYvVtwVdQN5do5Hf28HQVPN2NVTP5uiXro6CLu8e6p4xJz4udOA9MXGAZdHpN1q
 0tjcZBN4/ANmbrfcfJrzhnP9f3CAiYy6CBJMCm3glz/nN9B3VJfV6WO8pFgj0OkMc+Yc
 dhag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=ujDhRtw1GqfaFOiy5pTKfU1xZmqAMfX+H4865dSGPY8=;
 b=CBGHYKPGAQ9wFgOP+QHgpX7HVQfKrYaruWAsS5/n67jfrPSYvPrIZVAq6P8KGEbBPf
 Au0d6UdM4TlEE8AgBpRMHdsOhhOEEi+AMjFXB/BdWkpOXilgGYeI55JE1/j2PK+vz5Cg
 62qi4o89FVT6U2HQuhQHeGDgCM8aL6ZSrFnXHxz7MrZ42Cy8op/vPhOKGG4YwzE/NsE+
 J9Tspx1IZwuD1ySp6GvmaDQuah1pzqh6TAGdAnCE0a9CwKbtbJ3AkL+ywJ9hXp1ZBmyh
 ZpaAjY5z+PWR4fMQUj3RSO1nxVJf7/BBi6Iznb9x82IryRq7MTMNagYOse0Ec7tsubk2
 ++Kg==
X-Gm-Message-State: AOAM5333ZewSFjRminwg3PyMv7TpxMQdcVpiNJ+6FjY6P4eNGcu3KCQR
 gjc3vUDnR2hVP5yOa8RgvGZ3Yw674olxhv5TWT6+FbMZ
X-Google-Smtp-Source: ABdhPJyt8BzadCeh3ZrTJo8xv/NZrEx4+QfjHpzhm6AsGAVJ2HZDL0B/RgKQtDVn9mixT2hWRo/NShjw69wmGQoYzd4=
X-Received: by 2002:a2e:9f52:0:b0:255:7897:58be with SMTP id
 v18-20020a2e9f52000000b00255789758bemr22117827ljk.15.1654891217926; Fri, 10
 Jun 2022 13:00:17 -0700 (PDT)
MIME-Version: 1.0
References: <20220609185024.447922-1-mathieu.desnoyers@efficios.com>
 <20220609185024.447922-3-mathieu.desnoyers@efficios.com>
In-Reply-To: <20220609185024.447922-3-mathieu.desnoyers@efficios.com>
From: Jason Andryuk <jandryuk@gmail.com>
Date: Fri, 10 Jun 2022 16:00:06 -0400
Message-ID: <CAKf6xpv3aBrzB=ds5jSd2MbFr=VePOMfJygos6E4cLegaizU0w@mail.gmail.com>
Subject: Re: [PATCH v5 2/5] grub-mkconfig linux_xen: Fix quadratic algorithm
 for sorting menu items
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, 
 xen-devel <xen-devel@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=jandryuk@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 10 Jun 2022 17:06:51 -0400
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
X-List-Received-Date: Fri, 10 Jun 2022 20:00:50 -0000

On Thu, Jun 9, 2022 at 2:50 PM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> The current implementation of the 20_linux_xen script implements its
> menu items sorting in bash with a quadratic algorithm, calling "sed",
> "sort", "head", and "grep" to compare versions between individual lines,
> which is annoyingly slow for kernel developers who can easily end up
> with 50-100 kernels in their boot partition.
>
> This fix is ported from the 10_linux script, which has a similar
> quadratic code pattern.
>
> [ Note: this is untested. I would be grateful if anyone with a Xen
>   environment could test it before it is merged. ]

Hi, Mathieu,

I tested by manually applying patch 2/5 on top of Fedora 36's
installed /etc/grub.d/20_linux_xen, and manually applying patch 1/5 to
/usr/share/grub/grub-mkconfig_lib.  It seems to generate grub.cfg
menuentry-ies in the correct order.

Note for patch 1/5, it's best practice to use "$@" with the double
quotes to prevent word splitting of arguments.  Doesn't really matter
for that function at this time though.

Regards,
Jason

