Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvDwl-0002WY-Dp
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 17:25:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39323)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1VvDwe-0002TE-2l
	for grub-devel@gnu.org; Mon, 23 Dec 2013 17:25:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1VvDwU-0004mj-9N
	for grub-devel@gnu.org; Mon, 23 Dec 2013 17:25:52 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:36835)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1VvDwT-0004lU-Nh
	for grub-devel@gnu.org; Mon, 23 Dec 2013 17:25:41 -0500
Received: from mail-ie0-f179.google.com (mail-ie0-f179.google.com
	[209.85.223.179])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id DE7C733F564
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 22:25:39 +0000 (UTC)
Received: by mail-ie0-f179.google.com with SMTP id x13so6241129ief.24
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 14:25:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Rb3dMIXyoGAXdY0Uuvk0PYDbZTtsUQy0FNtp0/H41rg=;
	b=Y3payItEPdeP+WPy/cS7z6cplvfXium2Cg0xSi5NmJlsHgQpSoSwt5aktHk41sIwoO
	eJL4o8CssvLXyIFuEE+Lhe3hd7z3MUU3yqEREh7mLg8p8UbTFn7Gt9q+vHuEatr4XbME
	SQqX3QMMcVDN801UPvvuWnuqrsmFfACxtGtndg9V80kk4HZAyrbaYYXhTagBAos3+cB3
	t9+JS4gb36CqweSxL0MsAGngxSI+gCbJjdiBHpEPrI1L9yaMx1snCuO/n+7SeIyeBzq3
	avqP8Tja2I4JNSJ/O0yRLUIPtN8voH/ZIcVa/1DJ7jh0UUd1B0bNoYSiQMDCAlckvt7v
	8hOQ==
MIME-Version: 1.0
X-Received: by 10.50.161.132 with SMTP id xs4mr23109219igb.38.1387837538149;
	Mon, 23 Dec 2013 14:25:38 -0800 (PST)
Received: by 10.64.86.167 with HTTP; Mon, 23 Dec 2013 14:25:38 -0800 (PST)
In-Reply-To: <52B2E8F0.2080402@gmail.com>
References: <52B2513C.7070104@gmail.com> <52B28781.2030503@gmail.com>
	<52B2E8F0.2080402@gmail.com>
Date: Mon, 23 Dec 2013 17:25:38 -0500
Message-ID: <CAJ0EP40T0GzM-GCzZ6ZHDOAuAi10vtty+2cP-Yhypd6C62Zbkg@mail.gmail.com>
Subject: Re: rijndael.c warning (was Re: grub-2.02~beta1 happened)
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Mon, 23 Dec 2013 22:25:58 -0000

On Thu, Dec 19, 2013 at 7:39 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 19.12.2013 06:43, Bruce Dubbs wrote:
>> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>> Hello, all. I've just uploaded 2.02~beta1. This also means that we're
>>> now in freeze. I'm willing to consider exceptions on case-by-case basis
>>> but it would be exceptions. The major points to do before release:
>>> - ARM64 loader.
>>> - Yeeloong 3A support needs some love.
>>> - XEN would probably need config adjustments.
>>> - XNU loader needs fixes.
>>> - NEWS needs contents.
>>> - Documentation.
>>> - Loads and loads of testing and some bugfixes.
>>
>> There are a few warnings for rijndael.c with gcc 4.8.2.  A couple of
>> them are pretty trivial.  Others probably should be turned off with
>> -Wno-strict-aliasing.  Do you want a patch?
>>
> This file is managed by libgcrypt. Could you take issue with them? I'm
> fine with backporting patches from libgcrypt but it's better not to have
> own patches for libgcrypt (Debian fiasco, remember?)

This has already been fixed upstream, and the change applies to grub's
copy of libgcrypt without any issues.

http://git.gnupg.org/cgi-bin/gitweb.cgi?p=3Dlibgcrypt.git;a=3Dcommit;h=3Ddf=
b4673da8ee52d95e0a62c9f49ca8599943f22e

