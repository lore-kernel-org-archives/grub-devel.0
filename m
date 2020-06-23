Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jnYUo-0003vk-KH
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2020 22:17:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39926)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1jnYUm-0003vZ-SD
 for grub-devel@gnu.org; Mon, 22 Jun 2020 22:17:08 -0400
Received: from dev.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]:60409
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1jnYUk-0001G1-8F
 for grub-devel@gnu.org; Mon, 22 Jun 2020 22:17:07 -0400
Received: by mail-il1-f175.google.com with SMTP id z2so17876426ilq.0
 for <grub-devel@gnu.org>; Mon, 22 Jun 2020 19:17:02 -0700 (PDT)
X-Gm-Message-State: AOAM532LcfQT6T2W1GlkSOkZkUtN9R7DbxXjd9gq8wIIwY0toNjSdyT5
 kkwZmmEph8t22wcS+iB6crR/foW0KSy2KNlxuUs=
X-Google-Smtp-Source: ABdhPJxQvfQNSa6m/De7HEHEuH0dAG0bLI+7CnV24x/sb813x+pWJJi5b3FLXc10mXkvaL3IpRAQhk/uNJt9zC+tkuc=
X-Received: by 2002:a92:cd49:: with SMTP id v9mr20037656ilq.272.1592878620281; 
 Mon, 22 Jun 2020 19:17:00 -0700 (PDT)
MIME-Version: 1.0
References: <20191105091949.29559-1-mchang@suse.com>
 <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
 <20191107045504.GA4084@mazu>
 <CAEaD8JMMXS34MejD0QotKqUB98fzgODmn+Gs7xP5pc7NP+5EeA@mail.gmail.com>
 <fd0473e6-c0be-d927-10b0-1f1bfa7b1b82@archlinux.org>
 <CAJ0EP40iRcS2sL2yROYY8SHww3i7GJupao9Bh6qJc1uYNjSTtA@mail.gmail.com>
 <6f2be4c8-e90a-d16a-1604-dacb1571cf8a@archlinux.org>
In-Reply-To: <6f2be4c8-e90a-d16a-1604-dacb1571cf8a@archlinux.org>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 22 Jun 2020 22:16:49 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41cw1U-hZHR96oKuoG8gwQgGRyOfH=9ENihQZws-F_0ew@mail.gmail.com>
Message-ID: <CAJ0EP41cw1U-hZHR96oKuoG8gwQgGRyOfH=9ENihQZws-F_0ew@mail.gmail.com>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/22 22:17:02
X-ACL-Warn: Detected OS   = ???
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Tue, 23 Jun 2020 02:17:09 -0000

On Sun, Jun 21, 2020 at 2:56 PM Eli Schwartz <eschwartz@archlinux.org> wrote:
> But anyway this isn't true. There are valid reasons to reinstall grub on
> old systems, in which case you are most likely not benefiting from zstd
> support one way or another, but in this case, rerunning grub-install
> destroys the working bootloader code and fails to replace.

This sounds like a bug/defect in grub-install. Ideally, it would look
at the size of the embedding area, and abort early if it is too small.
This should happen before files are copied to /boot/grub, but
currently it is done afterward.

