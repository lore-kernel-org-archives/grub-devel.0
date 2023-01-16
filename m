Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pHWYm-0005KY-QA
	for mharc-grub-devel@gnu.org; Mon, 16 Jan 2023 15:58:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pHWYl-0005KM-0p
 for grub-devel@gnu.org; Mon, 16 Jan 2023 15:58:27 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pHWYi-0008MM-Rf
 for grub-devel@gnu.org; Mon, 16 Jan 2023 15:58:26 -0500
Received: by mail-qt1-x82b.google.com with SMTP id x7so15527278qtv.13
 for <grub-devel@gnu.org>; Mon, 16 Jan 2023 12:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=05ZOVbeZn+LssoodnsBKyX07uYt3s/Lo3ByWFEC1f1g=;
 b=hSwfoOLnJFPcgKi6SKNxmd6Vr+ETQ9XaN13kGakCpoSTN7h1Pt2JDYl6bTryowo3mx
 LJdqpdqsrCOVXuXVIssP+yaMxpXQ0ATuV4o6tYdyOrTUXYtULKNToGFVPhiHwgQr0Aqf
 Hv5ZAdKyhpkXM0iVwMVEDn0JFKv+r2ZR6LEsmtOFPXDAfYnV3tAKGHrJlineDX1fU/7W
 46cRi0sJDijJOl1TXiRW3J05Fh8VqckCzvi3IWQGSvz68cuChFxcX6WRVxJo3hc/oylx
 ha0MiKk/lT7zfZeVlUU4Lc1OFtZt+J+E9ah2MqvYAhXz5gi7bchYXql35YI6S6dt0qET
 F1Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=05ZOVbeZn+LssoodnsBKyX07uYt3s/Lo3ByWFEC1f1g=;
 b=NMqBh7G+Nbenbd8bgJjfZpQ0rKlB45Gufeho6vpFG8ZSgfkMHBqUIyNhpz6smw2k97
 Ov2K/bZtCU2B65bfvT6rGDl+6mYrFxh6ErgKASAnb89YEiHTDdzZPB+FrcrSjcY4iKAC
 zp67njFC3nRF6o4GbYcHGpVHcK+zuZtzzqH5a6LiRNQKZXs31l2vjiEw6Xyxjy4VRE6A
 sUmW4OlF2QOTDawytfqvZ0gm76lZsUhFgztY5BE166VFEhPPf82hg45VJvzlfljuBpPr
 CHcGOXGf5bMMKeULzoBnuiQnXSvCLQv9BI/9jDxmz7TqCmF4D5+kQshNFyYfSqIgmPy5
 oBkw==
X-Gm-Message-State: AFqh2kpvZZIuZGpXtyD/vWz/haPdctN2bkdfnztTr7+lfJMlAMr8+8+N
 OkxVUI+mWZGck6/icmGJE16p1w==
X-Google-Smtp-Source: AMrXdXu1iaKwqFZNpp8kK/MKlWmGUPyNSdAnc/Tptnou7a20WF9oJ4Ygp1noPoEWFHJgr+zEHpA7Ww==
X-Received: by 2002:a05:622a:5da4:b0:3b5:bd73:12bc with SMTP id
 fu36-20020a05622a5da400b003b5bd7312bcmr549212qtb.42.1673902703443; 
 Mon, 16 Jan 2023 12:58:23 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 u8-20020a37ab08000000b00702311aea78sm18637146qke.82.2023.01.16.12.58.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 Jan 2023 12:58:22 -0800 (PST)
Date: Mon, 16 Jan 2023 14:58:07 -0600
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, Pierre-Louis
 Bonicoli <pierre-louis.bonicoli@libregerbil.fr>, Josselin Poiret
 <dev@jpoiret.xyz>, Fabian Vogt <fvogt@suse.de>
Subject: Re: [PATCH 0/4] LUKS1/2 testing in fs-tester and LUKS2 support in
 grub-probe
Message-ID: <20230116145807.278b06ee@crass-HP-ZBook-15-G2>
In-Reply-To: <Y8EW78advUmG8en+@xps>
References: <20230112230510.1319896-1-development@efficientek.com>
 <Y8EW78advUmG8en+@xps>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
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
X-List-Received-Date: Mon, 16 Jan 2023 20:58:27 -0000

On Fri, 13 Jan 2023 09:31:43 +0100
Patrick Steinhardt <ps@pks.im> wrote:

> On Thu, Jan 12, 2023 at 05:05:06PM -0600, Glenn Washburn wrote:
> > This series adds the testing of LUKS 1 and 2 encrypted container to
> > the user-space fs tester. While this does replicate some of the
> > testing done by grub_cmd_cryptomount, and is less flexible, it is
> > run natively (that is without need for virtualization). It also
> > tests the added LUKS2 support in grub-probe, unlike
> > grub_cmd_cryptomount which does not test any user-space grub
> > components.
> > 
> > All of these patches have previously been sent to the list. Only
> > patch 4 has been slightly modified to fix some issues. Since
> > utility of any one is greatly enhanced, and in the case of patch 4
> > required, by the others, I think it makes sense to evaluate them
> > together.
> 
> Yeah, makes sense to have them all in one place.
> 
> > Fabian has noted a memory leak with error handling when using LUKS2
> > with a null_cipher[1]. Since this isn't something that I expect to
> > happen in the wild (why would you use an unencrypted LUKS
> > container?) and even if it does occur grub-probe is exiting, so the
> > leak would be very short lived, I don't think this is something
> > that we need to worry about. It wouldn't be that hard to fix
> > though, just annoying and add a little more complexity to the
> > source.
> > 
> > The corresponding patches can be found in the order of this series
> > here: 1: [PATCH v3] disk/cryptodisk: When cheatmounting, use the
> > sector info of the cheat device
> > https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00106.html
> > 2: [PATCH v6 1/2] devmapper/getroot: Have devmapper recognize LUKS2
> > https://lists.gnu.org/archive/html/grub-devel/2022-07/msg00036.html
> > 3: [PATCH v6 2/2] devmapper/getroot: Set up cheated LUKS2
> > cryptodisk mount from DM parameters
> > https://lists.gnu.org/archive/html/grub-devel/2022-07/msg00038.html
> > 4: [PATCH v4] grub-fs-tester: Add luks1 and luks2 support
> > https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00127.html
> 
> For all patches:
> 
>     Reviewed-by: Patrick Steinhardt <ps@pks.im>
> 
> Thanks a bunch!

And thanks Patrick for taking a look at these again and the other
cryptomount test patches.

Glenn


