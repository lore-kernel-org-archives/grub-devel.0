Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pK38y-0008Du-U5
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2023 15:10:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pK38x-0008Cc-Co
 for grub-devel@gnu.org; Mon, 23 Jan 2023 15:10:15 -0500
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pK38v-0006jW-Iu
 for grub-devel@gnu.org; Mon, 23 Jan 2023 15:10:15 -0500
Received: by mail-qv1-xf33.google.com with SMTP id g10so9995691qvo.6
 for <grub-devel@gnu.org>; Mon, 23 Jan 2023 12:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Y0hnKV6mVSz2obidT6cPCZR7G9esVOIn8UlQQ2HawB8=;
 b=30b9AmL2l7QecWk7oy+l9WGywTq3VxbWC2rAnM7uY/PaGamVM4rtFmf5WEDB3L1OKY
 GB4rIjmL87AIfyGdYAl3g+40qzFjXjOy5tXom/xkSEHP/NhgvFpFI1YHA/04eOhKzOwK
 giHFvQ9TFbtf0NBAeBoQD5rkKXLThnSsOrlMAwvzR3wji8J8loI4mrALZpfVrH7zaGJF
 vRMbWpRXpQXqKM60FOlMRZyObYn5ugBkRhRZtXV1XOHWPVdfememvfvvrRKS5E4LiRFn
 Vydfv9W6xg3gj42oYrGStcg12OmaOogI4nQeAyPsVhjz/hKPmrO/z8WaYLLSZIOUEVc+
 yNyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Y0hnKV6mVSz2obidT6cPCZR7G9esVOIn8UlQQ2HawB8=;
 b=S1824bkC9bNDAe2pHRctna8ki2AAZy40H8p8N0tDpHLLe5XefeoWd2ZVhEDCtxu3TE
 xWqKiuofCo9QNIrw0kYqf3YewyzyHoUzP15AhUM2eqPskdaWmqxYQhhcm8EAxpFrlaAy
 vPzEeg2X5a4uM5jwKRzudpvHOpxPEF2onTBEP8Lg17Oo2V42QgYluE29O7fmRo2giC0Q
 4WnBOCccuKxYnHZMyWEreSn0bvBKJkrKUIbpdbYDh2D+ZLS2IITjDwtK4aHYbsQult3V
 f0S1IDIX2FUaX8eKXHnQA5hyI/kEKmHsMDxWyPR7YTphvH2oUz9Gv7frA5qeVXDJIAnL
 AHlg==
X-Gm-Message-State: AFqh2koVm7Nl6YRiNx2Wu0BrPqsQC1epgEJfkZrethN2AJvV6Tn9NAfV
 3fWu2+ERvUDeWUANk2cnzMfmX9UTQzoIY8w4
X-Google-Smtp-Source: AMrXdXsv1rJOvbak6mIA1fdTmrwfi70E6r7GrVwFnN208yt6Z4Y8s7eQmTpkuNRa1HRyTTgOywDm4Q==
X-Received: by 2002:a05:6214:5442:b0:532:263e:907c with SMTP id
 kz2-20020a056214544200b00532263e907cmr39746757qvb.32.1674504611430; 
 Mon, 23 Jan 2023 12:10:11 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 b5-20020a37b205000000b006e8f8ca8287sm55698qkf.120.2023.01.23.12.10.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 23 Jan 2023 12:10:10 -0800 (PST)
Date: Mon, 23 Jan 2023 14:09:47 -0600
From: Glenn Washburn <development@efficientek.com>
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] grub-shell: Add flexibility in QEMU firmware handling
Message-ID: <20230123140947.7998a115@crass-HP-ZBook-15-G2>
In-Reply-To: <20230123092809.sycmpu4iu5hn6b6n@sirius.home.kraxel.org>
References: <20230121061520.1619840-1-development@efficientek.com>
 <20230123092809.sycmpu4iu5hn6b6n@sirius.home.kraxel.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf33.google.com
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
X-List-Received-Date: Mon, 23 Jan 2023 20:10:15 -0000

On Mon, 23 Jan 2023 10:28:09 +0100
Gerd Hoffmann <kraxel@redhat.com> wrote:

> On Sat, Jan 21, 2023 at 12:15:20AM -0600, Glenn Washburn wrote:
> > The current qemu firmware paths for arm-efi and arm64-efi are not
> > available on Ubuntu/Debian but are hardcoded. Switch to first
> > looking for firmware files in the source directory and if not
> > found, look for them in locations where Debian installs them.
> 
> I'd suggest to inspect the *.json files in /usr/share/qemu/firmware/
> to find distro-installed firmware files.

Yes, I know about this, but decided against it so as not to do real or
hacked up json parsing and add another dependency (eg. jq). I think
right now the unstated GRUB policy is that these tests are only
officially supported to run on (newer) debian systems, so I felt that
hard coding was reasonable. It occurs to me that its possible (though I
suspect very improbable), that Redhat based distros run the tests when
building the official RPM. Is there a reason that redhat would be very
interested in the change you're suggesting?

Since building GRUB already has a dependency on Python, a tiny script
could be used to extract needed info from the json file. But I still
find that kinda ugly cause the grub-shell script is a shell script. I'm
inclined to say this is good enough as is for now, and if anyone
wants to submit a patch to change it I'm open to endorsing it.

> > Do not load the system 32-bit ARM firmware VARS file because it
> > must be writable to prevent a data exception and boot failure. So
> > in order to use the VARS file, it must be copied to a writable
> > location, but its quite large at 64M and is not needed to boot
> > successfully.
> 
> You can load the VARS file with snapshot=on (and drop readonly=on) to
> make things work without copying the file.

Good to know. Do you know of any benefit to doing this (ie. using the
installed VARS file)?

Thanks for the feedback,
Glenn

