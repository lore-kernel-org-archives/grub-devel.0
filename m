Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eRDgf-0000DQ-6w
	for mharc-grub-devel@gnu.org; Tue, 19 Dec 2017 03:55:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43071)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1eRDgd-0000BQ-72
	for grub-devel@gnu.org; Tue, 19 Dec 2017 03:55:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1eRDgc-0007aZ-9a
	for grub-devel@gnu.org; Tue, 19 Dec 2017 03:55:43 -0500
Received: from mail-ua0-x234.google.com ([2607:f8b0:400c:c08::234]:35246)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <carlo@endlessm.com>) id 1eRDgc-0007a3-5h
	for grub-devel@gnu.org; Tue, 19 Dec 2017 03:55:42 -0500
Received: by mail-ua0-x234.google.com with SMTP id l2so12486383uak.2
	for <grub-devel@gnu.org>; Tue, 19 Dec 2017 00:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=w/dEm5OJbpsLhsEttYTsqyycZMTD6RWsC+0aCy821wc=;
	b=STR5DU/veAWsPKlYFHrB5MeO3yGP3CCvcw07JKTv4rp8GuKyBfRC7DlEf1yQiOMzYv
	xhEC7dGdYdoCgP6ATRDwQq2D5quzMLpT+AHSks4n/slN64TIlxOeXlM5U+NNNEUW07ZL
	fBOSbKAvbqK3kt0AQHe3wekY1mSqbcR7JwOnMpAMfByqJRejoJjFABQ4tX+VRUOBQYLP
	gYjvW16TD4GkTI90RdZVE+NX2uD8xBbzdq0lIy6sVmypc/x/UIJKodqJ5xMc/U6SytGa
	wmYFwb3cQT65dTZGX9jLFMpd6yRzZQdYIZqhdkg+b/G6impmujLJdw96sUoeUIS6J5T6
	jUAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=w/dEm5OJbpsLhsEttYTsqyycZMTD6RWsC+0aCy821wc=;
	b=AGeg49udPr32SNVtQgtnzbGU+EhQIGTR+Jo1GlcjYmncwAX/VGAqOrUaftwQs3HOz+
	VFXJyRro8V2NcmfcYs36edNvr1m3Dt/HYcGrN11gdTeB6ch4RLRyQ07Ew2x4HgxtQlYW
	fCDMuNoR15QjVdJLx7CI4yKkj6AOWwyvWwd9RJUd40cqMumDtYBsi1lQy85s60jFZNVA
	9n7p+7qQ8CFQTswmmsHyyYvR9ysXTSjJSq1Ds8cGceVXqwqyTphs85rOMxxnIrDpXCVc
	Pt6f/vBqijy9hsZcYLC3WJweFqARnMuW02at3r6QFaqBTYLvfeIPhx7+KpKkG19k+xlH
	goUQ==
X-Gm-Message-State: AKGB3mJp46rUSSSB/44SyhKWtuVvcU6uodajpsGGYK0UXSnwhLwL5Jxs
	X1vVHsUJV4V8FFOtN0PDpQCGUNAG43hPLRg0257euQ==
X-Google-Smtp-Source: ACJfBovRvQU+516S+wlJo0nkH0fpWe327AtJ4DKAqAKTHPP1pWy3Z8uTiVqmIC0xp/Hbb2m40yllbZIsHzWtStJa67Q=
X-Received: by 10.159.41.166 with SMTP id s35mr2806456uas.86.1513673741462;
	Tue, 19 Dec 2017 00:55:41 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.82.195 with HTTP; Tue, 19 Dec 2017 00:55:41 -0800 (PST)
In-Reply-To: <CAEaD8JNSACyw=7i0KAWST7Uv21dcV2F2cUan=sEJg43-GJ1Hxw@mail.gmail.com>
References: <20171214115908.11207-1-carlo@caione.org>
	<CAEaD8JNSACyw=7i0KAWST7Uv21dcV2F2cUan=sEJg43-GJ1Hxw@mail.gmail.com>
From: Carlo Caione <carlo@endlessm.com>
Date: Tue, 19 Dec 2017 08:55:41 +0000
Message-ID: <CAL9uMOG9-UwOUJCae=r=Od_RQG3LgFGXrgJZYja=nxfC7DQvWg@mail.gmail.com>
Subject: Re: [PATCH] hexdump: Add parameter to save output to variable
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Linux Upstreaming Team <linux@endlessm.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::234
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
X-List-Received-Date: Tue, 19 Dec 2017 08:55:44 -0000

On Mon, Dec 18, 2017 at 10:42 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> On Thu, Dec 14, 2017, 07:00 Carlo Caione <carlo@caione.org> wrote:
>>
>> From: Carlo Caione <carlo@endlessm.com>
>>
>> In endless we are using hexdump to read into the hiberfil.sys windows
>> file to detect if windows is hybernated or not.
>>
>> With this patch we introduce a new parameter to hexdump to enable the
>> possibility to save the output to a variable.
>
> Why not use the hibercheck command for this?

You mean grub-file --is-hibernated-hiberfil ? Well, simply because I
didn't know that even existed.
I'll use that instead.

Thanks,

-- 
Carlo Caione  |  +44.7384.69.16.04  |  Endless

