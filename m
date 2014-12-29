Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Y5YBH-0006B6-Ji
	for mharc-grub-devel@gnu.org; Mon, 29 Dec 2014 06:08:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55465)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1Y5YBE-0006Ac-R4
	for grub-devel@gnu.org; Mon, 29 Dec 2014 06:08:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1Y5YBE-0007gO-0J
	for grub-devel@gnu.org; Mon, 29 Dec 2014 06:08:08 -0500
Received: from mail-ob0-x236.google.com ([2607:f8b0:4003:c01::236]:33346)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1Y5YBD-0007gC-RH
	for grub-devel@gnu.org; Mon, 29 Dec 2014 06:08:07 -0500
Received: by mail-ob0-f182.google.com with SMTP id wo20so40666716obc.13
	for <grub-devel@gnu.org>; Mon, 29 Dec 2014 03:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=o4MVh04oRnXt01Hc6+ZuHbC7MAk+dwgx1PD++pB5MBQ=;
	b=IpwajVyxBC3CNJQB3LE/15Z39/9WrxJI0f2rNk8B5gctT47J1NvT9rjg3qRSYNlk3V
	S+LIg7H5Y/GelJ0qhrwFRueeTlkX8x5ew9M7QHxGgFOvuwqZ8mxajZETl98drrCSmH4C
	Ltp6qu8DqGC8/o2taBBJ5HHvwI/8j7TYJAmsZHhkw4r4CpzZ3MEV/MPdpOKXkXxaRRAr
	zKxND82ouDv75p2/Nte+uDCe7BXu16Xc70AqZkkmyKm+3/SXi1V0FkpPW3sPqzshjmss
	BqvXTSoew6V2aHS8Y5hW4ka2iFDtN4LrGu/nPAdg5NUmGLLyamSUQgroSYHZgjw0G+nE
	VJKw==
MIME-Version: 1.0
X-Received: by 10.202.216.9 with SMTP id p9mr4772143oig.94.1419851287121; Mon,
	29 Dec 2014 03:08:07 -0800 (PST)
Received: by 10.202.231.19 with HTTP; Mon, 29 Dec 2014 03:08:07 -0800 (PST)
In-Reply-To: <CADtfRCWfOPbuFv69Dmj=G86Tauaa3z6CwhO+J3oLm8HpyXuVkg@mail.gmail.com>
References: <CAAXZBWL+MekO+4VoFHiDDseKGxefpwdPd=Wdyn=Ath6peNbBsg@mail.gmail.com>
	<CADtfRCWfOPbuFv69Dmj=G86Tauaa3z6CwhO+J3oLm8HpyXuVkg@mail.gmail.com>
Date: Mon, 29 Dec 2014 11:08:07 +0000
Message-ID: <CAAXZBWJTjoh7iQD-7AgNAxSMxLbzeMhposW9A5Dup2nZKy1nQw@mail.gmail.com>
Subject: Re: Deterministic grub-mkimage
From: Andrew Clausen <andrew.p.clausen@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Dec 2014 11:08:09 -0000

Hi Jonathan,

On 29 December 2014 at 06:29, Jonathan McCune <jonmccune@google.com> wrote:
>> One solution would be to:
>>  * build deterministically by default by using a constant timestamp, and
>
> I think doing this by default would be a poor choice, as most of the time
> during development it is very useful to easily identify which version /
> build / experiment / etc is in use.

I agree that during development, timestamps might be useful.  Although
I've never found them particularly helpful myself -- they aren't as
easy as, say, having a text file sitting in the same directory saying
which git commit it is.  In fact, including the git commit somewhere
in the binary would be both more helpful and deterministic.  (I am
happy to supply a patch for this.)  Have you ever used time stamps?

>>  * add a --with-timestamps option (disabled by default), which would
>> enable honest timestamps.
>>
>> What do you think?  Are you accepting patches?
>
> The availability of a flag to explicitly set a specific timestamp for the
> purpose of reproducing a build, seems sane to me. I don't think I would
> enable it by default.

Sorry to be stubborn on this point, but I think it's quite important.
If most people are using deterministic builds, then it becomes much
easier for people to audit against each other's computers.  At the
moment, when I do audits with Grub, I have to ask my
colleagues/friends to zero out the timestamp.  It makes the
conversation longer, which makes me feel reluctant to inconvenience
them.  So I end up doing a less thorough audit.  This kind of audit
scenario arises frequently (or at least, it ought to) in work with
NGOs, journalists, law firms, etc.

Bottom line: I think there is an important social benefit to dropping
timestamps by default.  I'm not convinced timestamps are used much by
developers, and there are better alternatives such as git-commits.

Cheers,
Andrew

