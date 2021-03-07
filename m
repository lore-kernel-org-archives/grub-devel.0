Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lJ0WK-0004gI-0j
	for mharc-grub-devel@gnu.org; Sun, 07 Mar 2021 16:01:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34222)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lJ0WI-0004e5-Ko
 for grub-devel@gnu.org; Sun, 07 Mar 2021 16:00:58 -0500
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f]:34658)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lJ0WF-0007wn-Ho
 for grub-devel@gnu.org; Sun, 07 Mar 2021 16:00:58 -0500
Received: by mail-lj1-x22f.google.com with SMTP id i26so817656ljn.1
 for <grub-devel@gnu.org>; Sun, 07 Mar 2021 13:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=K+JlP3nl5ORwAjXxzdGCd4y/yXEeqxT1cX2BMqYUZlU=;
 b=D9UWDTYBJogeO6jTo2zCLyZ0/tYRxvYJtXTt5c2zRgjffmcs3FrYLwA2+CvEXxV2vu
 WRliALef9uiOot+Yj3cFrOrPH/8Euym2FTdIaUUWrm32KBVuo1NLSO4ZU0DpENHRvZeC
 PgtQ4w3b1FNtIGf78GhS2p1Ffz7oic7STa2gj++qFp4xodymv8mlR5Td7fppK18hbJG3
 0TgRxWSZgOG2Y46kJ/ThqC9rHlV8f9FB7cU1Nf+jO12JMdzlja8nA6prjcOMuknFRLGn
 1tUQubhBDeqFHjs3+hQ/jsjZa+DeC0z1Qt2ilFDHR5DgryJBiZPL0lKV2e9dXLjZT01n
 pUNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=K+JlP3nl5ORwAjXxzdGCd4y/yXEeqxT1cX2BMqYUZlU=;
 b=q9/RW9le1PaW/zq70P23Y4PJdDBwj5A9d7K5FwW6JRaa6WkGjmy8GMhZdCNuHSGpxY
 M7ENevSDqE3uA4Hp5d/Mh/PRJ5BBnwBL1HoQUdK5IzgQunhxZADdvXWc7uXiHiLoSLMH
 hDVtseduwrsVqr3b9/zyBYR7dpxXJv+/Gz+iflPbdhFwG9fw116wGQgY/NPWbwdNUydT
 y328yaBdYK+VYren+Ge+jlD35PGkxyHcav1r6CBM1nyayxqb0EL7+PEmDBfGXKSnPX6/
 UXzedj79DTEX5Z3QGzTQjVwZTmHcFKAMdzoxid0j1NJpTffTh/X0Xg34Of9Cokatp9fN
 ry7w==
X-Gm-Message-State: AOAM5334w/sTPQfvLriV/599P+5x+2q3vKGDrE0SRWgtaQ+09hPa4Zqa
 eASDMHxp3ekYCUzL/SNrKJmteQ==
X-Google-Smtp-Source: ABdhPJw9zxuu6qpfgJXLSDLPE67sCttr4WG6Oz9roD8pUKDJ019ecHKWOc4O3yR1Z+45u5ysNldlyQ==
X-Received: by 2002:a2e:8283:: with SMTP id y3mr6883566ljg.422.1615150852132; 
 Sun, 07 Mar 2021 13:00:52 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:9829:475:2c67:ab54])
 by smtp.gmail.com with ESMTPSA id
 b25sm1118398lfo.72.2021.03.07.13.00.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 07 Mar 2021 13:00:51 -0800 (PST)
Date: Sun, 7 Mar 2021 15:00:43 -0600
From: Glenn Washburn <development@efficientek.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: Threading of patch series (was: [PATCH v6 00/14] error: Do
 compile-time format string checking on grub>)
Message-ID: <20210307150043.00fa893c@crass-HP-ZBook-15-G2>
In-Reply-To: <aea0b571-c38a-0cbf-6773-40928117155e@molgen.mpg.de>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
 <20210305162701.4cdquaj4wiwndvd3@tomti.i.net-space.pl>
 <20210305171558.2c485f55@crass-HP-ZBook-15-G2>
 <aea0b571-c38a-0cbf-6773-40928117155e@molgen.mpg.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=development@efficientek.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 07 Mar 2021 21:00:58 -0000

Hi Paul,

On Sat, 6 Mar 2021 07:59:18 +0100
Paul Menzel <pmenzel@molgen.mpg.de> wrote:

> Dear Glenn,
>=20
>=20
> Am 06.03.21 um 00:15 schrieb Glenn Washburn:
> > On Fri, 5 Mar 2021 17:27:01 +0100 Daniel Kiper wrote:
>=20
> [=E2=80=A6]
>=20
> >> By the way, my I ask you once again to send each patch series as
> >> separate thread. Now you are attaching all patch sets to one cover
> >> letter which is confusing. Please stop doing that.
> >=20
> > How do you pull patch series from the mailing list? I'm curious if
> > this is messing with that. Also what email client do you use?
> >=20
> > You are correct that I'm attaching all new versions of the patch
> > series to one cover letter, but each patch series also has its own
> > cover letter. So I don't consider the cover letter that is the root
> > of the thread to be the cover letter for the new patch series.
> >=20
> > I can't find our prior correspondence. I recall saying that the
> > patchset series in question had been not done in a less than ideal
> > way because I had start by replying to the cover letter of the prior
> > patchset and then switched to replying to a particular patchset
> > cover letter. This was because with experience I determined that
> > attaching to the thread of the next version of a patchset to the
> > cover letter of the first version of the patchset looked much nicer
> > in my browser. I also recall saying that I'd do this in the future
> > to see if it worked well doing it properly from the start.
> >=20
> > My goal is to keep all versions of a patchset together in a client
> > with tree view of threads (eg. my mail client claws-mail). This
> > makes it easy to go back to a prior patchset to look at comments. I
> > also wanted to meet this goal in an aesthetically pleasing way. The
> > first attempt which attached a new version of a patchset to its
> > priors cover letter did not meet this because it created a deep
> > tree for patchsets with lots of revisions. However, attaching each
> > new patchset to the cover letter of the first patchset, keeps
> > thread tree to a minimum.  It also makes it to collapse only
> > certain patchset versions (aside from the first). Also, since I
> > have threads sorted by thread date, I see patchsets ordered from
> > most recent to least recent, which it how I like to order all my
> > emails.
> >=20
> > The current case does not strictly adhere to these rules because I'm
> > taking v4 as the initial patchset, which perhaps may be the source
> > of some confusion. Other than that I think its worked out nicely.
> >=20
> > So I'm curious if this is causing some issue with tooling. And I'm
> > curious what exactly is causing confusion? In my browser its fairly
> > obvious that the root of the thread is the cover letter for v4 of
> > the patch series and that the cover letters of attached patch
> > series are different, noted by a different version number.
>=20
> At least here, Mozilla Thunderbird 78.8.0 is only able to collapse
> the top thread and not sub threads.

Thanks for the feedback. I don't suppose that's a big loss of
functionality with respect the way I'm sending new patchset versions.
If the thread is super long, just collapse the whole thread. Perhaps
I'm failing to see the issue.

What could be annoying is if you want to go back several patch
revisions and compare with the current one. But that would still be
easier this way than the current practice because the previous version
is likely to be between a lot of other threads.

Now it definitely would be more problematic for clients that can not
collapse threads (perhaps text-based ones?). Does anyone have this
issue?

> The mailing list archive does not seem to care [1], though that might
> be because the v4 patch set cover letter is in a different month.

Yes, I believe that the mailing list only threads on a per month basis.
I've actually been annoyed by this in the past with other list using
the same setup when trying to read multi-month threads.

> Anyway, as *displaying* of threading is not defined and different=20
> between user agents, maybe it=E2=80=99s better to not rely on that.

I'm confused by this. I accept the premise, but I don't understand
"rely" in this context, which I interpret as "to assume". I _am_
relying on the behavior of my email client for my personal usage. I
understand your comment to be analogous to saying that I am relying on
the display capabilities of others email clients when I send a patch
with --thread in git send-email because there may be someone on the
list who chooses to use an email client that does not support a
threaded view.

I'm less concerned with the capabilities of other clients than I am for
how this negatively impacts the current workflow of people on this
list, which is what I'm trying to figure out. How does doing this
making things more difficult for people here? And specifically Daniel.

If this causes tools to break, then that's certainly a good reason to
avoid changing things. If it makes Daniel's workflow more burdensome
because he has a client that can not collapse threads at all, then
that's a valid concern too. I'm currently failing to see as valid
concerns: "because traditionally we've never done it that way" or "I
don't like seeing patchset revisions together".

=46rom a structuring data point of view, it makes more sense (to me) to
link patchset revisions together. Now it might also be true that
looking at previous patchsets is very uncommon and so its not a huge
benefit to link them together. But that's not a reason why it shouldn't
be done.

Perhaps with a better understanding of the harm, I could come to a
different opinion. And sincerely, thank you for the feedback.

Glenn

> Kind regards,
>=20
> Paul
>=20
>=20
> [1]:
> https://lists.gnu.org/archive/html/grub-devel/2021-03/threads.html

