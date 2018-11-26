Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gR9wQ-0007NO-Ge
	for mharc-grub-devel@gnu.org; Mon, 26 Nov 2018 01:00:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49123)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gR9wO-0007ND-86
	for grub-devel@gnu.org; Mon, 26 Nov 2018 01:00:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gR9wN-00010T-Ei
	for grub-devel@gnu.org; Mon, 26 Nov 2018 01:00:16 -0500
Received: from mail-it1-x142.google.com ([2607:f8b0:4864:20::142]:52213)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gR9wN-0000zV-A4
	for grub-devel@gnu.org; Mon, 26 Nov 2018 01:00:15 -0500
Received: by mail-it1-x142.google.com with SMTP id x19so26449298itl.1
	for <grub-devel@gnu.org>; Sun, 25 Nov 2018 22:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=nuvvoLxzuNqpQ+3vnTJqLmZQ1RdtApjqSK5ybVDTw04=;
	b=nneesG0HTwzLoMbdgE9P43l8d+80ZZU9KfvFoQUJS0qo9oSo1ow3+hWzykRVmcauQ+
	livqX7JB30ZApa/mbsebI5oLMdR7GZC+NdfmWIGzyIlgOPtjiRXMvzrAEa6JCZym6krC
	s+zglQq1hmhFw5mtOZNvb1Ro2PxTL8GHjiHBaz0USqwGEHXvZugGcGu5M1RmkWtNAsRk
	VmOx1Ghyej/5yAd3tpxL9ROV9M1q4mH17dQL9i1PqYBXpgXK/g/NmtQOEmfR134w+n6w
	fq4JPFOuwpxigeCXa0lHhewo4JAakn+LpvlRcHcioiZMANNoQP6eeON97M1JkaoU475L
	YqZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=nuvvoLxzuNqpQ+3vnTJqLmZQ1RdtApjqSK5ybVDTw04=;
	b=i2tnNlFHlpj4z6lZcE5ASEUmF+8hlc0YbypZkG7jaGi/YOO8mg+p3+tCWWmhU3Eisl
	zGy9jMGWl9p2VP4lKH1OksdAniWpPCYG1506tyJaLOGwFp8RYQnU1TR+/D85CSGtZ3bs
	UZV8z5xgTXPrKy1LdMCsDwJZ48gqaNxWNlW152z8YyN/zDw+fCZ6DlCA7ptQnp10J25n
	MwhM7+X5LtF80VprXytrwjxO7ZyH4cPXN3Xafr/SsY+w+dN0yg42oQ9Ms5bVgap0szsT
	maUOEpl/njbT/MBha8OlFIZkrOa4QDfSa97JmvAA07DjVflJ66nUPMwRsDMS4VseOS9j
	kl4A==
X-Gm-Message-State: AGRZ1gI3b2a5C0a1vNrhWQ3dSNt5XVdhNzhBKcRlPK7/QOCHmst03GnT
	2XujHm+GN+z/zM+NSmSrzPkWu0sAOEEJnZTrqET5xA==
X-Google-Smtp-Source: AJdET5eAcKy2/MWYSy50hLrtpnWTgfSuRZ7I6iOSa3UERk8xOR5PbxzO/HLJu4ngReo8Mytl6qF+NSZwT+A5KtgxVIs=
X-Received: by 2002:a02:4958:: with SMTP id z85mr23276567jaa.6.1543212014030; 
	Sun, 25 Nov 2018 22:00:14 -0800 (PST)
MIME-Version: 1.0
References: <20181114232454.45350-1-matthewgarrett@google.com>
	<20181114232454.45350-2-matthewgarrett@google.com>
	<eee82a8a-d680-477e-34ba-6c3b44fff6ff@gmail.com>
	<CACdnJut=1Z=_qXWCLt4o9TDM+FM9VVK62Mi-D_33-HBbQXrH=w@mail.gmail.com>
	<20181121164716.uz6oar4wg367nh4m@tomti.i.net-space.pl>
In-Reply-To: <20181121164716.uz6oar4wg367nh4m@tomti.i.net-space.pl>
From: Matthew Garrett <mjg59@google.com>
Date: Mon, 26 Nov 2018 17:00:03 +1100
Message-ID: <CACdnJuvSpBYe9U5xjRJ5-Gw_7hGrAYgqv98jbmco86jbTTeqLQ@mail.gmail.com>
Subject: Re: [PATCH V2 2/3] verifiers: Core TPM support
To: dkiper@net-space.pl
Cc: dpsmith.dev@gmail.com, dpsmith@apertussolutions.com, 
	The development of GNU GRUB <grub-devel@gnu.org>,
	Philip Tricca <flihp@twobit.us>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::142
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
X-List-Received-Date: Mon, 26 Nov 2018 06:00:17 -0000

On Mon, Nov 26, 2018 at 4:47 PM Daniel Kiper <dkiper@net-space.pl> wrote:

> I have a feeling that both UEFI and TIS TPM implementations can coexists
> together even on UEFI platform. Of course, AIUI, UEFI TPM should be default
> if we play with TPM 2.0. TIS implementation should be used with TPM 1.2
> or if UEFI is buggy and its hooks does not work well with TPM 2.0.
> Does it make sense?

The implementation here should work fine with TPM 1.2, so the only
reason to avoid the UEFI implementation is if it's buggy - but given
current versions of Windows will use the TPM by default if it's
available, I'd be surprised if there's any significant bugs in the
wild. I'm not sure there's a real case where you'd have a TPM on a
UEFI system without having working firmware support, and if you don't
have the firmware support I don't know how you'd discover the TPM in
the first place (eg, if it's on SPI we'd need a full SPI
implementation in grub to talk to it)

