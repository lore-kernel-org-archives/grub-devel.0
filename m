Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOF6K-0001FR-GU
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 03:35:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36998)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1lOF6J-0001EN-8f
 for grub-devel@gnu.org; Mon, 22 Mar 2021 03:35:47 -0400
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f]:46707)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1lOF6H-0006u6-N1
 for grub-devel@gnu.org; Mon, 22 Mar 2021 03:35:47 -0400
Received: by mail-lf1-x12f.google.com with SMTP id w37so19650074lfu.13
 for <grub-devel@gnu.org>; Mon, 22 Mar 2021 00:35:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=mOplGFv6Nr9lO+WZVtlUdDYRmEXc2K7Pnzqs6qBNGk8=;
 b=ke1+q8RLW5+ePNHaywLkx0ULLRSqDhVVXCIHUU4HWd6jBxeBc8znPucsvc0/L5c7dF
 7jqSK6qswLf3O+ENAJOksdPJ0NIkO3fzml8/6kil0VJhFV0QJlzwpujL3kviJsU6ks5q
 j2ATtvinHhPhjZ3/awMElL1S9GVPH8qLU+Yh2CqACSBRPs+X9YkRHXfiv01CjSqZhvmg
 qzhLbw1mkuFgDMFUp8xmZYmFy+WPko7H3CbAZiUMGSv6YIYZuZu5FI/6JjGpLmZXwaZh
 posCd/I7NuWihXoZaZcdH77tMftCGgCA25MsqvXtMl56Ae8k16Upl9BBqigywxtUSk+e
 YsfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=mOplGFv6Nr9lO+WZVtlUdDYRmEXc2K7Pnzqs6qBNGk8=;
 b=th9ihxR/Nrm4QNvnNr4AAqqwBB9EJkqpzK9t/oqHyeJSZPIhHrlJHct2SsH6voeosH
 mpSTjG1jsqBmKk6/91deLHeWt4fMtR0fy1TyRaj6h77IE+1Z9brIQAOlYNBS6SYMC9ZY
 SSBuemaF8NSypxl9FaZb3PjneXqN/VFGvncQUr4dAa84PDs3If7OKbVF++gzlyKaGAG2
 Ypf9k9lbQkap3HjfHjxxfVVevs++q/aHcgTK2vvlhyb1Fuj75044pq8MIzVx0K3IwZrv
 aNz/bTRCQyIICZ0YmD3LNJCoD3nvk22Eq5a50X1FgISKCSDAhwmniWqyQUOgZ2rij2tl
 WUwA==
X-Gm-Message-State: AOAM533ul6V4YuW9YffRqAyhi47ei4GV4iFaKX9acTyfXKXTwuEX6Bze
 nZWb7XI7vrYsRK/mgWXNoBH2V/YS3q060IWWGYBxrmMv
X-Google-Smtp-Source: ABdhPJwZPFyFxpDuiC4GFS/qiZDy7+tG5cfgKWptwGeV8yInYhWhtjqg1+m/2e8h8+jtWHNdr+uGChQX4OswYUzFhFo=
X-Received: by 2002:ac2:55ad:: with SMTP id y13mr8612247lfg.246.1616398543248; 
 Mon, 22 Mar 2021 00:35:43 -0700 (PDT)
MIME-Version: 1.0
References: <20210320002023.GB14754@riva.ucam.org>
In-Reply-To: <20210320002023.GB14754@riva.ucam.org>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Mon, 22 Mar 2021 08:35:32 +0100
Message-ID: <CAChj19Pc4kJCCLfeH3oMiVKtNseMKaDyKJdNuwVPwpmCKr1V7w@mail.gmail.com>
Subject: Re: [PATCH] kern/misc: Move grub_printf_fmt_check to gfxmenu
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=thomas.frauendorfer@gmail.com; helo=mail-lf1-x12f.google.com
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
X-List-Received-Date: Mon, 22 Mar 2021 07:35:47 -0000

On Sat, Mar 20, 2021 at 1:22 AM Colin Watson <cjwatson@debian.org> wrote:
>
> This function is only used by gfxmenu.  Moving it there is unfortunately
> a bit messy, but it frees up a fairly substantial amount (in relative
> terms) of precious core image space on i386-pc.
>
>   DOWN: obj/i386-pc/grub-core/kernel.img (31740 > 31528) - change: -212
>   UP:   obj/i386-pc/grub-core/gfxmenu.mod (39816 < 40216) - change: 400
>   DOWN: i386-pc core image (biosdisk ext2 part_msdos) (27453 > 27351) - change: -102
>   DOWN: i386-pc core image (biosdisk ext2 part_msdos diskfilter mdraid09) (32367 > 32259) - change: -108

Thank you for the size analysis. Size constraints on i386-pc was
something I had not considered when I wrote the original patch.

