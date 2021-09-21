Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mSooE-00024Q-PD
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2021 19:04:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34366)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jwerner@google.com>)
 id 1mSnvT-0004jt-Tk
 for grub-devel@gnu.org; Tue, 21 Sep 2021 18:07:44 -0400
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729]:44734)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jwerner@google.com>)
 id 1mSnvQ-0008TD-Tp
 for grub-devel@gnu.org; Tue, 21 Sep 2021 18:07:43 -0400
Received: by mail-qk1-x729.google.com with SMTP id 194so2296813qkj.11
 for <grub-devel@gnu.org>; Tue, 21 Sep 2021 15:07:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chromium.org; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=dmNoREXEsTQk/U8Gj8hxJgkwpIFQVacQIWPFX9WwIhE=;
 b=BmvKqba0wk3fHOJkzodZkWkwcRiEGryCgimWoPwoR/3fuUIA+dSginnReDiVPyee7m
 d0wKi27PG+BRcSjcBjJGq+L+WHKcqjtrvpWTSmYtPhmc8evGnsfH/85hixjGh0cAWjdh
 GtyZsqwLpWRGBoTJ8GV2gLHI8D56ItDf8ldGs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=dmNoREXEsTQk/U8Gj8hxJgkwpIFQVacQIWPFX9WwIhE=;
 b=hrTN1kvh6xqzuVyWmqXsqjiblNIfa7UGEXm8lNH719foJxpD3YZSJjq/Uwv1K22T8f
 C4LfunQ7jxCoidso12RvDIuBnGQEK3oCFNlbyCkWomNiPjczR5tb2xkZQ5i9/TYYqqyV
 dyuVxvngTmtYgTR+rL/GKA6V3viBJa2elvmaYehmIx9aWSH8MEF8FiSWMxdQx9kn2jaa
 mM9B9wVH+E88L8IDG5heuKUGlS4yHqcBIeOW+tJqsy75NuHT3KsDRa/BwQz0CMFehS1o
 qTFFp1jjym17Nhqz+1tJzNpkro5ggcyrNfpy5WdgfBU4ZuloiG13HxvZo8feC2x51Gr4
 P+WA==
X-Gm-Message-State: AOAM532ckLX2uDtOzdl4fL404NXe1j+Jh4q0rbv8MyUTg2SHo8uzatDO
 629d/d6XcpcBtpRTfxxWj0QRopbtIBzPuW7zJfFnbg==
X-Google-Smtp-Source: ABdhPJyq8q/2GRWoSd9IVWD2qjnKGMJZedg7wb9//OSKY3U1RobmMvJLmjUnkfW/rF/kZo95fKOmy8XVlElLbOkvjc8=
X-Received: by 2002:a25:afcd:: with SMTP id d13mr41652428ybj.504.1632262057588; 
 Tue, 21 Sep 2021 15:07:37 -0700 (PDT)
MIME-Version: 1.0
References: <DM6PR10MB2986A960E859A744FDC3875ABCDE9@DM6PR10MB2986.namprd10.prod.outlook.com>
In-Reply-To: <DM6PR10MB2986A960E859A744FDC3875ABCDE9@DM6PR10MB2986.namprd10.prod.outlook.com>
From: Julius Werner <jwerner@chromium.org>
Date: Tue, 21 Sep 2021 15:07:25 -0700
Message-ID: <CAODwPW-bbHp3Nxbr9VRt0hZMX0xRnwbGb07PS=8uysXEKFs61w@mail.gmail.com>
Subject: Re: [SPECIFICATION RFC v3] The firmware and bootloader log
 specification
To: Alec Brown <alec.r.brown@oracle.com>
Cc: "coreboot@coreboot.org" <coreboot@coreboot.org>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
 "systemd-devel@lists.freedesktop.org" <systemd-devel@lists.freedesktop.org>, 
 "trenchboot-devel@googlegroups.com" <trenchboot-devel@googlegroups.com>, 
 "u-boot@lists.denx.de" <u-boot@lists.denx.de>,
 "x86@kernel.org" <x86@kernel.org>, 
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
 Aleksandr Burmashev <alexander.burmashev@oracle.com>, 
 "allen.cryptic@gmail.com" <allen.cryptic@gmail.com>, 
 "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>, 
 "andy.shevchenko@gmail.com" <andy.shevchenko@gmail.com>,
 "ardb@kernel.org" <ardb@kernel.org>, 
 "btrotter@gmail.com" <btrotter@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 "dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>,
 Eric DeVolder <eric.devolder@oracle.com>, 
 Eric Snowberg <eric.snowberg@oracle.com>, 
 "frowand.list@gmail.com" <frowand.list@gmail.com>,
 "hpa@zytor.com" <hpa@zytor.com>, 
 "hun@n-dimensional.de" <hun@n-dimensional.de>,
 "james.dutton@gmail.com" <james.dutton@gmail.com>, 
 "javierm@redhat.com" <javierm@redhat.com>,
 Joao Martins <joao.m.martins@oracle.com>, 
 "jwerner@chromium.org" <jwerner@chromium.org>,
 Kanth Ghatraju <kanth.ghatraju@oracle.com>, 
 Konrad Wilk <konrad.wilk@oracle.com>, 
 "krystian.hebel@3mdeb.com" <krystian.hebel@3mdeb.com>,
 "leif@nuviainc.com" <leif@nuviainc.com>, 
 "lukasz.hawrylko@intel.com" <lukasz.hawrylko@intel.com>,
 "luto@amacapital.net" <luto@amacapital.net>, 
 "michal.zygowski@3mdeb.com" <michal.zygowski@3mdeb.com>,
 "mjg59@google.com" <mjg59@google.com>, 
 "mtottenh@akamai.com" <mtottenh@akamai.com>, "nico.h@gmx.de" <nico.h@gmx.de>, 
 "phcoder@gmail.com" <phcoder@gmail.com>,
 "piotr.krol@3mdeb.com" <piotr.krol@3mdeb.com>, 
 "pjones@redhat.com" <pjones@redhat.com>,
 "pmenzel@molgen.mpg.de" <pmenzel@molgen.mpg.de>, 
 "rasmus.villemoes@prevas.dk" <rasmus.villemoes@prevas.dk>, 
 "rdunlap@infradead.org" <rdunlap@infradead.org>,
 "roger.pau@citrix.com" <roger.pau@citrix.com>, 
 Ross Philipson <ross.philipson@oracle.com>,
 "sjg@chromium.org" <sjg@chromium.org>, 
 "trini@konsulko.com" <trini@konsulko.com>, 
 "tyhicks@linux.microsoft.com" <tyhicks@linux.microsoft.com>, 
 "ulrich.windl@rz.uni-regensburg.de" <ulrich.windl@rz.uni-regensburg.de>, 
 "wvervoorn@eltan.com" <wvervoorn@eltan.com>,
 "xypron.glpk@gmx.de" <xypron.glpk@gmx.de>, 
 "rharwood@redhat.com" <rharwood@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::729;
 envelope-from=jwerner@google.com; helo=mail-qk1-x729.google.com
X-Spam_score_int: -106
X-Spam_score: -10.7
X-Spam_bar: ----------
X-Spam_report: (-10.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.475,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.25, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 21 Sep 2021 19:04:17 -0400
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
X-List-Received-Date: Tue, 21 Sep 2021 22:07:44 -0000

> Since it doesn't seem possible to have each boot component using the same log
> format, we added a log_format and log_phys_addr fields to give flexibility in
> how logs are stored. An example of a different log format that can be used is
> the cbmem_console log format used by coreboot:

I am not exactly sure how you expect this interoperability you seem to
be suggesting here to work. Are you saying that your bf_log_header can
sometimes point to the bf_log_buffer structure you define, and
sometimes to a coreboot CBMEM console buffer? But that's a completely
different format that requires a different reader implementation, how
is that supposed to work? If this proposal is just "we define a
wrapper structure that points to everyone's custom firmware log
implementation", then I don't really see the point (the only benefit
still left then might be discovery of the log buffer, but that's the
part you leave open in your design while all those other
implementations already have working discovery mechanisms of their own
anyway).

For the other structures you have defined, the same feedback that I
think was already mentioned on the last iteration of this thread still
applies: it seems incredibly bloated for a simple firmware logging
mechanism. You have a whooping 24+n bytes of overhead *per line* which
probably comes out to somewhere between 30-50% of total space wasted
on overhead for the average log buffer. I guess there are just
fundamentally different opinions on how featureful a firmware log
mechanism needs to be so we're probably not gonna find a format that
makes everyone happy here, but at least for the coreboot project I see
little reason for us to implement something like this when we already
have a well-working existing solution with tooling and wideranged
support.

