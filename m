Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aQCyp-0001Vb-1r
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2016 06:49:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48981)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aQCym-0001Ts-46
	for grub-devel@gnu.org; Mon, 01 Feb 2016 06:49:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aQCyl-000801-6W
	for grub-devel@gnu.org; Mon, 01 Feb 2016 06:49:12 -0500
Received: from mail-ig0-x22c.google.com ([2607:f8b0:4001:c05::22c]:38257)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aQCyl-0007zT-0r
	for grub-devel@gnu.org; Mon, 01 Feb 2016 06:49:11 -0500
Received: by mail-ig0-x22c.google.com with SMTP id mw1so31044434igb.1
	for <grub-devel@gnu.org>; Mon, 01 Feb 2016 03:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=bPxlNwoxhFO2W0FjpSb+/ek9BiH6wzH1MEcEvfkTVd0=;
	b=bSecrUKqhQOBHXoN63yOrnj53cgtALbi5nwBRvxWWKeaqGVcFNgIWp0Vs0mbcmGN/a
	5DFqXjnTItfLE3cmYdU+C2gaeWzEm8wXVw5KwUL7c9VdrzR6v4cwW98wxpXIKIzJiXq5
	FYLBXdRxA9XaGpICYOglSbnkZ2H9Op8GM0LWJYFJnvLY4Itn9qjTZClAO7jY2Ft1/NBy
	eg0zCmPi6JnEBviM5QoFS3rHuWEYrsIUYUNtShCl5ECapxSMu0VBEDPrghA1N83DlMnL
	sU0oe2wOFzXvR3LtSwd96cExhygfhZO3I9PVPfsgEekb6BbU8NLFXhihUPqP+aBJ+KjV
	pfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=bPxlNwoxhFO2W0FjpSb+/ek9BiH6wzH1MEcEvfkTVd0=;
	b=BeobNKoIjTFs4mc3AUMNhDAC9l0tnON40CoKgGjcLYRgdRSNUliGlRq1mjwE2NNjxv
	BuDn+fZxfJRoYBlZirP5E9FVS84Wo29GowftUnvR2HKcpeBE+wXMB6sGe29scNvZQrTT
	PBVBP+7Z5P/4EM1NTb2RQ8uEHPL0Q2ujOZ87vp0pswwXKppf0A+8niCE8+9fdq6NhxCp
	dL0wbLFSeAMOtFQOLD3PXGVXbajCaetdrDgHOIxPRm60vua8jtnmykdneoADcg+x6Af6
	5DbHfKpQeWKXdR1jTX6rZ9eVhbiaHA0OC+OzdwRTMDauLRDye1vR/zmLMPzqW8dtT6fg
	Ek6A==
X-Gm-Message-State: AG10YOTZwpToEnJGXRttvolUxbea17LutRH/GkOx1gJ3lnJ90YVByHnR3qdFL+AX+sNraG4kMlBb5mIsCgJhPg==
MIME-Version: 1.0
X-Received: by 10.50.20.37 with SMTP id k5mr9709857ige.82.1454327350460; Mon,
	01 Feb 2016 03:49:10 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Mon, 1 Feb 2016 03:49:10 -0800 (PST)
In-Reply-To: <56AF42D3.9000109@redhat.com>
References: <CAA91j0XasGffa+pMcjzgNTU7hUzxjwr6gGRHSxn6vhu=qG8m1g@mail.gmail.com>
	<56AF42D3.9000109@redhat.com>
Date: Mon, 1 Feb 2016 14:49:10 +0300
Message-ID: <CAA91j0WkSgH9FbuFyw7FRSiAbLRObJTosBT1WiyFb6NTf3L9HQ@mail.gmail.com>
Subject: Re: strip --strip-unneeded adds back section symbols
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Nick Clifton <nickc@redhat.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::22c
Cc: The development of GNU GRUB <grub-devel@gnu.org>, binutils@sourceware.org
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
X-List-Received-Date: Mon, 01 Feb 2016 11:49:13 -0000

On Mon, Feb 1, 2016 at 2:34 PM, Nick Clifton <nickc@redhat.com> wrote:
> Hi Andrei,
>
>> It appears that recent binutils (earliest version I have is 2.24)
>> unconditionally add back section symbols when copying sections.
>
>
> Please could you file a bug report about this in the binutils bugzilla
> system:
>
> https://sourceware.org/bugzilla/
>

Done.

https://sourceware.org/bugzilla/show_bug.cgi?id=19547

> The side effect of adding a symbol when actually trying to strip unneeded
> symbols was unintentional, and is a bug.  I have not investigated yet, but I
> suspect that the simplest solution will be to make strip rerun its symbol
> removing pass after having copied all of the sections.
>

OK, so we'll need to support symbol-less modules. Thanks!

