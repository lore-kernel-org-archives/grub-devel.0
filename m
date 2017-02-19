Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cfT6b-0001HB-3d
	for mharc-grub-devel@gnu.org; Sun, 19 Feb 2017 10:08:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1cfO4d-0007pa-B3
	for grub-devel@gnu.org; Sun, 19 Feb 2017 04:46:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1cfO4c-00029Y-J8
	for grub-devel@gnu.org; Sun, 19 Feb 2017 04:46:31 -0500
Received: from mail-vk0-x22b.google.com ([2607:f8b0:400c:c05::22b]:35407)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <carlo@endlessm.com>) id 1cfO4c-000294-Dl
	for grub-devel@gnu.org; Sun, 19 Feb 2017 04:46:30 -0500
Received: by mail-vk0-x22b.google.com with SMTP id x75so48880297vke.2
	for <grub-devel@gnu.org>; Sun, 19 Feb 2017 01:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=Qpn/m67lLRN+L+4gPE3mXUwuvjc7IzK9uJxOD8l7RqU=;
	b=OkMSMJYHkCHIYtHtbUGNcmIe+DYc2uXHfRwWWCXXd19Twct4aYcs+AMpuq/r7Tlrt0
	PLadgdtlu3ua9y0yC1UBZq8g1je31hLTTHWib4cyEwL+ZxE3AoUkXQz3o0/l8D4uBc0C
	qh4QyHAIm040mcM6tFCevDkg1/eoZg4gidYy8YfhxF2NptdZCTHaxomRiqbTaJ4zRrgn
	RsDN8RVYXEt1ufo18R2EAH4SQrI9UZ8gIWZkK0gRdNnaKQcG5P7rPNpVNO/yKKUE7t6/
	ND0+nPo28meqiXC2nawTkZFopZZ/M2TgdGARunFWlmytRrpeSEN0igiZBoeId6Fvmcdd
	B+gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=Qpn/m67lLRN+L+4gPE3mXUwuvjc7IzK9uJxOD8l7RqU=;
	b=CbQqBxJu0HC832kCsXc87qasVCb4qoeVy6lxsfAll4qt6qNmRAHMoC0c8tXs3AOiL4
	6Oft/7iGcIlKGHBqR0xcKd3sJ6mlPR9h2XYsQxteTJ+VR0JGrMKHjKCM05kn0DnFZn/b
	+iU8L12qlKQ9rmFkM0NP+9nqq79l49xEKbpRPG4/bYmm7xSXC8DNx5D6vIKWzGyg6wPr
	bvdrF/nFS4yAoEEOZtjMu+o7aWyaXrKnzB2u0XYwLYtIxmONbWyKX6GGG23hb2C2Jza0
	msvUm9Cdi0cVqdidDzW0Vjfh0E3rZJNfr9DUwnlrDUSsbDjvql5O11Sxg/CQ7lm7AKlL
	0ctA==
X-Gm-Message-State: AMke39ndR2IzyUbSwmCH0SNIyj1udMpvz57EMzxnt/6GtaVjrZUWdyA4kV5eRl6Qb6C35LQ1HbIGKZ04ufI9wKKh
X-Received: by 10.31.74.197 with SMTP id x188mr6849534vka.120.1487497589490;
	Sun, 19 Feb 2017 01:46:29 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.45.209 with HTTP; Sun, 19 Feb 2017 01:46:29 -0800 (PST)
In-Reply-To: <1487405803-2360-1-git-send-email-arvidjaar@gmail.com>
References: <9b1cfa75-4908-a49f-6186-981ea98ed115@gmail.com>
	<1487405803-2360-1-git-send-email-arvidjaar@gmail.com>
From: Carlo Caione <carlo@endlessm.com>
Date: Sun, 19 Feb 2017 10:46:29 +0100
Message-ID: <CAL9uMOHVk4uORV9XUWCS8b=MnCC1gorPRCrvKHLJdtS5FvW6FQ@mail.gmail.com>
Subject: Re: [PATCH] squash4: fix handling of fragments and sparse files
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, bug-grub@gnu.org, 
	Linux Upstreaming Team <linux@endlessm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22b
X-Mailman-Approved-At: Sun, 19 Feb 2017 10:08:50 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 19 Feb 2017 09:46:32 -0000

On Sat, Feb 18, 2017 at 9:16 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 1. Do not assume block list and fragment are mutually exclusive. Squash
> can pack file tail as fragment (unless -no-fragments is specified); so
> check read offset and read either from block list or from fragments as
> appropriate.
>
> 2. Support sparse files with zero blocks.
>
> 3. Fix fragment read - frag.offset is absolute fragment position,
> not offset relative to ino.chunk.
>
> Reported and tested by Carlo Caione <carlo@endlessm.com>
>
> ---
>
> @Vladimir: we need regression tests for both of these cases. We could real small
> files only by accident - block list was zero, so it appeared to work.
>
> @Carlo, please test. I'm surprised it worked for you even without fragments as
> your file is sparse and grub immediately choked on the first zero block.

Just tested. And it works fine for me.

Thanks,


-- 
Carlo Caione  |  +39.340.80.30.096  |  Endless

