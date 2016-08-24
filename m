Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcaoT-0007rd-Gw
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 12:14:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33507)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1bcaoQ-0007rA-Oe
	for grub-devel@gnu.org; Wed, 24 Aug 2016 12:13:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1bcaoM-0001s5-F8
	for grub-devel@gnu.org; Wed, 24 Aug 2016 12:13:57 -0400
Received: from mail-ua0-f169.google.com ([209.85.217.169]:33707)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1bcaoM-0001rT-A8
	for grub-devel@gnu.org; Wed, 24 Aug 2016 12:13:54 -0400
Received: by mail-ua0-f169.google.com with SMTP id 74so36898699uau.0
	for <grub-devel@gnu.org>; Wed, 24 Aug 2016 09:13:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=xirjTsYV3kjAp4dib69hHpsNOYwBIMkUcW3mRFHReME=;
	b=jUExotWez7DMZbGg9j8b7/dJbHAhzHbn1Jl/XYKLUSQSmNDW2Ww6tWRCOhqMSeUVVu
	jhY/PVbkEDR9SK4IaYYq5ic2wQbhljs9GIL8b70phX2m1lHGYaafIqdp0FWELSEJ2MMD
	/eOVrmNuRgsdqzEc5EWybPJYcVGdnFUmP8Ss5gqlfchETH5y9tJfZvC/xXbL3fwPtedC
	DQQ5f8wVaR4CNJlF/l+b1fJCcO+63Zg2uIHZCFcJ6YTanHkttB3+JYOUS8Fuzi5dkU9N
	Iw8ZORPJnvkHql4nCHxbJZZMGllwLj+LwseyZ2yd+80djDxucUgriIE04MbLwi6bdnCY
	EfUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=xirjTsYV3kjAp4dib69hHpsNOYwBIMkUcW3mRFHReME=;
	b=H0K0CdNTNSvjueGqtb4cvAuOCOS2xiFxhJtypNM9C1r/cdNgjss6ssUkAA9cMMSzqC
	tuHKuK20DOB/ifjMadf2t6znGtfKDpVy7YwKH5vGeYQseJQJzAHmeOs/VkE3kCIGhRni
	jDyyHFw9D+kgWuwiB6MHLcBzyEV7nXcDsGX8WwNiQp/gd/lHow0sUvDAjlErtxuPUDB1
	naheSJin1LPjV6mS1qvn1dVrLyMtkL8ptvg+qbWUU24jIVA+Z+upWgJF8tgrKzgBJo2L
	rucEohnWlqVDHXr5O0sn49t2XNUTJ355qlvGqQmzz8m5wATdNgGALvFbWlNGc5yJcQdi
	GTBQ==
X-Gm-Message-State: AEkoouv6flOHNdgmDGh/brJohGJ0uZ3ybxHPgG53RqLPUHU68S7vAr8DMogRrBUU0NhC155/kK81bBYgJD4uuZeX
X-Received: by 10.31.6.202 with SMTP id 193mr2151454vkg.53.1472055173782; Wed,
	24 Aug 2016 09:12:53 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.103.31.210 with HTTP; Wed, 24 Aug 2016 09:12:53 -0700 (PDT)
In-Reply-To: <CAEaD8JOOR0_+9o+Euj4yKGHog_O-dcubaGk9Uia58WMCy5AgSA@mail.gmail.com>
References: <1472045782-11346-1-git-send-email-carlo@caione.org>
	<1472045782-11346-2-git-send-email-carlo@caione.org>
	<CAEaD8JOOR0_+9o+Euj4yKGHog_O-dcubaGk9Uia58WMCy5AgSA@mail.gmail.com>
From: Carlo Caione <carlo@endlessm.com>
Date: Wed, 24 Aug 2016 18:12:53 +0200
Message-ID: <CAL9uMOHXZxPzbXodg0h8PjYr6spD8Fr+aNbK8DcFwB5irt=Ufw@mail.gmail.com>
Subject: Re: [PATCH] FAT/exFAT: Fix wrong size detection for files > 4GB
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Linux Upstreaming Team <linux@endlessm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.169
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
X-List-Received-Date: Wed, 24 Aug 2016 16:13:59 -0000

On Wed, Aug 24, 2016 at 6:08 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> This makes it unsigned from signed. Did you check that no code relies on
> signedness in fat.c?

AFAICT there is no use for the signedness in fat.c

Also, if it were the case this code would be broken in fat.c

data->file_size = ctxt.dir.file_size

since ctxt.dir.file_size is grub_uint64_t for MODE_EXFAT and
grub_uint32_t for !MODE_EXFAT


-- 
Carlo Caione  |  +39.340.80.30.096  |  Endless

