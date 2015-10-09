Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZkZSY-00025W-6H
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2015 11:19:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54495)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1ZkPUa-0004gT-9W
	for grub-devel@gnu.org; Fri, 09 Oct 2015 00:41:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1ZkPUX-0005hf-34
	for grub-devel@gnu.org; Fri, 09 Oct 2015 00:41:16 -0400
Received: from mail-io0-f174.google.com ([209.85.223.174]:34957)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1ZkPUW-0005h3-V0
	for grub-devel@gnu.org; Fri, 09 Oct 2015 00:41:13 -0400
Received: by ioiz6 with SMTP id z6so79963333ioi.2
	for <grub-devel@gnu.org>; Thu, 08 Oct 2015 21:41:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=0a7lCIlSq26HSILum6aXkXbgXXVvuezrEZHFS3tbxL8=;
	b=VYRVHOLdqKKV7jE8WNsh/bUGFJTWrON/s+OZtV4rceAuChRtAlnrgyhaTKNBEbiWjU
	6bs1NjEq6YDAczQBzRfLd3JtlJZQ1ZI0BAxFBM2vtIlaEGbvWUriTfTM8ngdzvHa2t2B
	VOA1oPkYVoeXUIiIv1UFcJKwP1Cm88rUrdHa1K+r6oPu0YDSnE3CfhFaeDX3ALmu3w1t
	3Igx60SxUK1LOVwGpjyK9KDVygul+UiQWV2Istyw7lWxpOEHawJ2gr0IrfWKqVZvOcP/
	kxZnEFrrRMHrwv4zjROtv6B8+6nUCqp0tDg7kczaZ9O4EInXE91wP/G09+ZaG1S18t2g
	tliA==
X-Gm-Message-State: ALoCoQkNsG3gqSpFdPSb3IPB2TMGmSCeOwBsKU8WKcUHHMlnr7xvoRuPOTNeTiNuObKo4OX9aC4h
MIME-Version: 1.0
X-Received: by 10.107.135.17 with SMTP id j17mr12185317iod.101.1444365672237; 
	Thu, 08 Oct 2015 21:41:12 -0700 (PDT)
Received: by 10.36.37.67 with HTTP; Thu, 8 Oct 2015 21:41:12 -0700 (PDT)
In-Reply-To: <CAA91j0Uh1tyTG=D6amv=306MQGKDbKuwBz2Zvc99hMioTyj09w@mail.gmail.com>
References: <56158B2B.6040205@gmail.com>
	<CAA91j0Uh1tyTG=D6amv=306MQGKDbKuwBz2Zvc99hMioTyj09w@mail.gmail.com>
Date: Fri, 9 Oct 2015 11:41:12 +0700
Message-ID: <CAG1y0sdh0wbb_gkppMRycOioMs8Z5Vu6hQcPY_1MUaM2+4TgvA@mail.gmail.com>
Subject: Re: GNU GRUB maintenance
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.174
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
X-List-Received-Date: Fri, 09 Oct 2015 04:41:17 -0000

On Thu, Oct 8, 2015 at 9:52 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> One problem is that none of them apparently allows reviewing by
> E-Mail.

Github partially support that. If you're watching a repo or has commit
access to it, you should get notification emails for every issue. And
you can review by replying to it

https://github.com/blog/811-reply-to-comments-from-email

Of course it DOESN'T support email-review from users with
non-github-registered email.

> Also merged requests are
> removed, which means history and past discussions are no more present.

What do you mean removed? I believe it's preserved, just not the
default view on issue page.
Here's a link to merged request from another project on github:
https://github.com/FreeRADIUS/freeradius-server/pull/1270

... and here's a link to list of closed pull requests, both merged
(marked with a tick mark) and rejected (marked with an x):
https://github.com/FreeRADIUS/freeradius-server/pulls?page=2&q=is%3Apr+is%3Aclosed

-- 
Fajar

