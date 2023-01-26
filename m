Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pKuGS-0007ti-FQ
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2023 23:53:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pKuGQ-0007tT-KT
 for grub-devel@gnu.org; Wed, 25 Jan 2023 23:53:30 -0500
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pKuGO-00020g-Tw
 for grub-devel@gnu.org; Wed, 25 Jan 2023 23:53:30 -0500
Received: by mail-qt1-x836.google.com with SMTP id d3so505406qte.8
 for <grub-devel@gnu.org>; Wed, 25 Jan 2023 20:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=sl2T8ks1izv0VbqWapMZkNkrzPExVd0dHDSU8e8oykw=;
 b=efNuCoq2Oql6dnwGLLCjdFKmjM15efqninG999RMz5B5LLiTt/N1SGoQCMXix0SZt3
 pvuJ7KejmAEkORxg1EZVSJl/PJLi2vU29w1/QJfTJw4uJkpcMpVoQs5+JndNim/ZuV2e
 mir8bYhYYY0pis4Mi237F3HA3O+lDjuBibt4Bguo5ipEQTDVBNqUi0qm43sud+zeNj7B
 7UgitHdC8lamjDdCP8F0M+znrasbFqlj2b7iSK7MQyDQBGN8AS7Uoog0zYAmUgv7Q2Ur
 9uT7YKmNhwQAytDiTq4ie0LUpEZYSRflsF7ltNdyWGCKuWjyK/dQPHB0u1v41/BhVzI9
 cNwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=sl2T8ks1izv0VbqWapMZkNkrzPExVd0dHDSU8e8oykw=;
 b=FMEXAlFyVrpS7slFqtGWhQkZZA/yrv6/qY/2dhKEoSKzPQyCmW39+HXpNi7HPDrUDM
 s77661IExwsZ/5ysliSzzLzR7U+LYjLPZOAqHJ9T87XNzdqXM0nIaHUy/OEyu00HIOBa
 6hduBu0YZjkDVTchRYKs3c3hsuPSbxtR5NfnQbZ7VKrgvB90vVXLxpCr6SmNNBsztSNU
 0J6KbAKAY7+57W+d7svYEtlKvhDObwqBrEJsXPcJEAb4CGko05ZyrkVxBO/Zn1zadwaZ
 xRT20BuCKgWQCNq7qe/wQjKqVzY5C0Yw5a2lZbMif5J/Y4QLTuFIG6ewklAMAUnDk4JB
 LTbg==
X-Gm-Message-State: AFqh2krqDq1LL9AIGA3+7yMnDf+zAaWLY6LNP1mYp1Mu4dkrTU/X8F2z
 lmVo20uZv7D7NzspqqK8FGA6Og==
X-Google-Smtp-Source: AMrXdXsez7tf2uVU36uyDwsnXHKKLdVEEFdRKCciAlhgp/IYTsnKYInUa+ib8hZY+Np42aqe/RQiqQ==
X-Received: by 2002:ac8:6f09:0:b0:3b6:3468:8417 with SMTP id
 bs9-20020ac86f09000000b003b634688417mr54203923qtb.17.1674708805657; 
 Wed, 25 Jan 2023 20:53:25 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 c23-20020a05620a165700b006ec62032d3dsm330624qko.30.2023.01.25.20.53.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Jan 2023 20:53:25 -0800 (PST)
Date: Wed, 25 Jan 2023 22:53:08 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: Gerd Hoffmann <kraxel@redhat.com>, The development of GNU GRUB
 <grub-devel@gnu.org>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] grub-shell: Add flexibility in QEMU firmware handling
Message-ID: <20230125225308.779eb5d5@crass-HP-ZBook-15-G2>
In-Reply-To: <jlgr0vjtyqp.fsf@redhat.com>
References: <20230121061520.1619840-1-development@efficientek.com>
 <20230123092809.sycmpu4iu5hn6b6n@sirius.home.kraxel.org>
 <20230123140947.7998a115@crass-HP-ZBook-15-G2>
 <jlgr0vjtyqp.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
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
X-List-Received-Date: Thu, 26 Jan 2023 04:53:31 -0000

On Tue, 24 Jan 2023 16:21:34 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> 
> > On Mon, 23 Jan 2023 10:28:09 +0100
> > Gerd Hoffmann <kraxel@redhat.com> wrote:
> >
> >> On Sat, Jan 21, 2023 at 12:15:20AM -0600, Glenn Washburn wrote:
> >> > The current qemu firmware paths for arm-efi and arm64-efi are not
> >> > available on Ubuntu/Debian but are hardcoded. Switch to first
> >> > looking for firmware files in the source directory and if not
> >> > found, look for them in locations where Debian installs them.
> >> 
> >> I'd suggest to inspect the *.json files in
> >> /usr/share/qemu/firmware/ to find distro-installed firmware files.
> >
> > Yes, I know about this, but decided against it so as not to do real
> > or hacked up json parsing and add another dependency (eg. jq). I
> > think right now the unstated GRUB policy is that these tests are
> > only officially supported to run on (newer) debian systems, so I
> > felt that hard coding was reasonable. It occurs to me that its
> > possible (though I suspect very improbable), that Redhat based
> > distros run the tests when building the official RPM. Is there a
> > reason that redhat would be very interested in the change you're
> > suggesting?
> 
> We don't run the tests during builds.  That has more to do with
> buildtimes and historical considerations than the tests themselves.

I don't understand the last sentence, but I'm gathering that you guys
don't ever run these tests.

> Personally, I would write this in such a way that we could, e.g.,
> check the debian locations, and fallback to the fedora locations if
> they don't exist, and so forth for other distros.  That said, grub
> has not been in favor of handling compatibility in this way in the
> past and seems to prefer pushing that burden onto the distros and
> their users.

Yeah, I guess I don't personally care enough, even if its trivial. Is
the point that it would make it easier for someone (not me) to send a
patch adding Redhat support? If so, then they could add what your
proposing in that patch. If other distros want to patch their source so
that users getting the source ball can run the tests without having to
manually change the paths, this current implementation makes that easy,
just change the paths in a patch. I'm not completely opposed to the
idea if someone else wants to do it, but I'm not personally interested
in making it uglier and more complex than it already is. Despite this,
I appreciate your input.

Glenn

