Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZQEfr-0001iI-8k
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2015 09:05:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43435)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZQEfl-0001go-Pk
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:05:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZQEfk-0002dR-Ml
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:05:25 -0400
Received: from mail-ob0-x235.google.com ([2607:f8b0:4003:c01::235]:36252)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZQEfk-0002dM-Hx
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:05:24 -0400
Received: by obnw1 with SMTP id w1so60529075obn.3
	for <grub-devel@gnu.org>; Fri, 14 Aug 2015 06:05:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=0gUks9qTpUm9pXuB3tXJRdJXQJvFnidihfYRkUKmPwI=;
	b=gBNU2d4G3bDuTOPTX98xRyh6tf4bgFpm6JKayr4AOazDV2rOfNBvktzlrRaCRjwVPM
	BqMmxIxdgyUhPxA40CLQ3LtNz/5IKVTLtPI//7rko1f6WpcMoRqNpjgtYsJCwQgLHThy
	h3OPVsT8Tb36l92BUxodckIiPaNUfYEmvRp3T3nk9ra1KD2iirGSSKCdsLg1EoRLGkEJ
	6JsnH2QUTljKwsHXYWEw3GK6oZN4Q4PQsekWNPJLFVEjIpOrvNVYGfMqFmwcmlf6ZUTR
	nlfhUpubYDn153UlFDgdP3QjrB5gjYMzJs0NRTMqxwdO19/wdlq4B8NesFBEcujhLivy
	lqQQ==
MIME-Version: 1.0
X-Received: by 10.60.175.72 with SMTP id by8mr41600484oec.35.1439557523521;
	Fri, 14 Aug 2015 06:05:23 -0700 (PDT)
Received: by 10.202.214.12 with HTTP; Fri, 14 Aug 2015 06:05:23 -0700 (PDT)
In-Reply-To: <20150814123230.GA6991@aepfle.de>
References: <20150814122923.GA14446@aepfle.de>
	<20150814123230.GA6991@aepfle.de>
Date: Fri, 14 Aug 2015 16:05:23 +0300
Message-ID: <CAA91j0V5S+O9jDy8uFw8G_VqJ5EMkwOer=6JFsG4xvAeeE0WPw@mail.gmail.com>
Subject: Re: i386-pc target and no block lists
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::235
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
X-List-Received-Date: Fri, 14 Aug 2015 13:05:29 -0000

And the question is?

On Fri, Aug 14, 2015 at 3:32 PM, Olaf Hering <olaf@aepfle.de> wrote:
> On Fri, Aug 14, Olaf Hering wrote:
>
>> /usr/lib64/grub2-chainloader/sbin/grub-install: error: will not proceed with blocklists.
>
> Forgot to post also remaining output with --do-it-anyway:
>
> /usr/lib64/grub2-chainloader/sbin/grub-install: info: will leave the core image on the filesystem.
> /usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the core image `/chainloader/grub2-chainloader/grub/i386-pc/core.img'.
> /usr/lib64/grub2-chainloader/sbin/grub-install: info: saving <3545872,0,4096>.
> /usr/lib64/grub2-chainloader/sbin/grub-install: info: saving <3545896,0,24576>.
> /usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the core image `/chainloader/grub2-chainloader/grub/i386-pc/core.img'.
> Installation finished. No error reported.
>
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

