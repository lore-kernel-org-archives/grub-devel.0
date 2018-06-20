Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVb5n-0007VU-3i
	for mharc-grub-devel@gnu.org; Wed, 20 Jun 2018 07:16:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50859)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <thompson@endlessm.com>) id 1fVb5k-0007TA-4j
	for grub-devel@gnu.org; Wed, 20 Jun 2018 07:16:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <thompson@endlessm.com>) id 1fVb5j-000562-55
	for grub-devel@gnu.org; Wed, 20 Jun 2018 07:16:00 -0400
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:34986)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <thompson@endlessm.com>)
	id 1fVb5i-00053b-SE
	for grub-devel@gnu.org; Wed, 20 Jun 2018 07:15:59 -0400
Received: by mail-wm0-x242.google.com with SMTP id j15-v6so6192707wme.0
	for <grub-devel@gnu.org>; Wed, 20 Jun 2018 04:15:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=N/33iMxN01R1Cd4+MoGsSoQeZFaCcBlfPxXIhck34jQ=;
	b=SP/iST0fWK8wnRC76JPxBoz0EGKvH2wBAcKuYc2mMoDAEai9jKX9hvw9AtUyIIlcMd
	MJhcEPA42j2h3500pGDey0NWMMLhigthsJb+6++KUey1Cpq22XZtpwcbFzmEP2LxeUvx
	Vo4Ie/yFlk6rVe/QIuI4jQPUzWXna9PEMDtnkAK8KV7QWxC1zONE8Lq0b3TdZxcixcVj
	D0GAgYAxC06Px8U+S1ElHTnW9vF6ep8oszxjXVUksmyy02LS97xawZqWncM5NVkUSqgt
	iIgOfVTIEDf/7No+0xMsg8LeHpBxcWDEBF+awylNh89u2nd6fR3/hvWUKdChxcB5O8l5
	VrZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=N/33iMxN01R1Cd4+MoGsSoQeZFaCcBlfPxXIhck34jQ=;
	b=ipSXmLovLUJ/JaPpUH1pcwSnGRb6tkdBDqcwRenJLxjdfsXYBSmX9qW6o4hCHV46Lh
	wU1jcsJhpTGkd+7Ys0gqOMwyWhy+DrG8SrxWM8EKTicuGvngQ+EJVR7u2B9ptWxLkwuD
	QO90PgH5bP6LFX2GRWRqvyDrl1EUcby3C/LsGKKqjDZcsdtgcmIRsNo05VphIL+zKhxY
	2mYco/ji8hNOqAZc5rNNmvXnju2YUs8f+XbbJTZyA3sKTVfveU1RYsEbWlxS4DSIzq4H
	iEs6/X5/4+oIXd0+IidqCiZdbnhXRvxHcfthhkoUq99/tBWj34cPRwpzWCafr/VsrRZS
	OIqg==
X-Gm-Message-State: APt69E0ntkYpXdfhZcxfvf0uPOePT5MPGMuPkHOrKygEBIDG3YNn+zVJ
	adTZdjr8xIZ0iT4raLIn/cJ9UrpHKcg+K+0YxZbdVtME
X-Google-Smtp-Source: ADUXVKJInlcwwvcbsLbAPeTLCVw99wlSEVpg8Y3vPHbhx3QgXOn+BZfbnBYoFHpbgxDlaDNofuwPyO9VwH0CN3GtiVI=
X-Received: by 2002:a1c:eacd:: with SMTP id
	g74-v6mr1286391wmi.103.1529493357258; 
	Wed, 20 Jun 2018 04:15:57 -0700 (PDT)
MIME-Version: 1.0
References: <20180615173404.8994-1-wjt@endlessm.com>
	<20180615173404.8994-2-wjt@endlessm.com>
	<20180620093356.GA4455@router-fw-old.local.net-space.pl>
In-Reply-To: <20180620093356.GA4455@router-fw-old.local.net-space.pl>
From: Will Thompson <wjt@endlessm.com>
Date: Wed, 20 Jun 2018 12:15:46 +0100
Message-ID: <CA+CRSwMHRPWexzafSQQBvuXcCgd-mL-nJ8Nbf=Uh5zHsZ-fD1w@mail.gmail.com>
Subject: Re: [PATCH 1/1] grub-fs-tester: fix losetup race
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000003efb96056f10ec0c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::242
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
X-List-Received-Date: Wed, 20 Jun 2018 11:16:01 -0000

--0000000000003efb96056f10ec0c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 20 Jun 2018 at 10:33 Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Jun 15, 2018 at 06:34:04PM +0100, Will Thompson wrote:
> > If something else on the system is using loopback devices, then the
> > device that's free at the call to `losetup -f` may not be free in the
> > following call to try to use it. Instead, find and use the first free
> > loopback device in a single call to losetup.
>
> In general LGTM except lack of SOB. I can add it (Signed-off-by: Will
> Thompson <wjt@endlessm.com>) before committing if you are OK with that.
> Next time please do not forget about that.
>

That's fine by me =E2=80=93 I'll include it in the submitted patch in futur=
e.
Thanks!

--0000000000003efb96056f10ec0c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, 20 Jun=
 2018 at 10:33 Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkip=
er@net-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On F=
ri, Jun 15, 2018 at 06:34:04PM +0100, Will Thompson wrote:<br>
&gt; If something else on the system is using loopback devices, then the<br=
>
&gt; device that&#39;s free at the call to `losetup -f` may not be free in =
the<br>
&gt; following call to try to use it. Instead, find and use the first free<=
br>
&gt; loopback device in a single call to losetup.<br>
<br>
In general LGTM except lack of SOB. I can add it (Signed-off-by: Will<br>
Thompson &lt;<a href=3D"mailto:wjt@endlessm.com" target=3D"_blank">wjt@endl=
essm.com</a>&gt;) before committing if you are OK with that.<br>
Next time please do not forget about that.<br></blockquote><div><br></div><=
div>That&#39;s fine by me =E2=80=93 I&#39;ll include it in the submitted pa=
tch in future. Thanks!</div></div></div>

--0000000000003efb96056f10ec0c--

