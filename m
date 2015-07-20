Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZHBdT-0004SZ-3n
	for mharc-grub-devel@gnu.org; Mon, 20 Jul 2015 10:01:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45141)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHBdM-0004SD-H5
	for grub-devel@gnu.org; Mon, 20 Jul 2015 10:01:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHBdL-0001tV-EJ
	for grub-devel@gnu.org; Mon, 20 Jul 2015 10:01:32 -0400
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:34094)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHBdL-0001sW-6M
	for grub-devel@gnu.org; Mon, 20 Jul 2015 10:01:31 -0400
Received: by lbbzr7 with SMTP id zr7so95887736lbb.1
	for <grub-devel@gnu.org>; Mon, 20 Jul 2015 07:01:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Ix3DftawsEGU312fhYsIbnRWV4f7NaW8q4SO1iPzUJs=;
	b=qbACJc7RM+x/4JyYieyRiQ+2U5RNnQ6qEvxKqXipbJ24OdcFKskTUMAgteS7LvJtLZ
	5Jna1TW7AlcFB1NpgI6Fl3vGg0cD2RSGF1jh8TKuwClxS2qO99DGutKC3rWRa6sBf76O
	YbyvXNT3P3BKqkGQVc2NxNZhy30fE5wqjA942mZE1QdChvAMVMohloq/YT9uVcxsy+or
	SeAxO4T/f0vUi34g/IRKeqoU9ZSdVqtsRwex6vm2mQhxeoErN7aHhdlk4t/SopQ9tnhw
	QOWY/0U5U7NiTJExWWIjTgNYqlvypaFslzl3+IfClrLVwt+Q48R/waqUJttua8cAq5s/
	8ltg==
MIME-Version: 1.0
X-Received: by 10.152.22.99 with SMTP id c3mr28491925laf.32.1437400890165;
	Mon, 20 Jul 2015 07:01:30 -0700 (PDT)
Received: by 10.112.168.202 with HTTP; Mon, 20 Jul 2015 07:01:30 -0700 (PDT)
In-Reply-To: <CAA91j0UDEVdLv8LZ5pM3jSmY7O3FYosYYhbmLFDqT4eBmnANyw@mail.gmail.com>
References: <55ACEBCF.9060200@vr-web.de>
	<CAA91j0UDEVdLv8LZ5pM3jSmY7O3FYosYYhbmLFDqT4eBmnANyw@mail.gmail.com>
Date: Mon, 20 Jul 2015 17:01:30 +0300
Message-ID: <CAA91j0X6x2G7-gv2-mEw2AeT8mkJhf-AB5gNxt7LDetQ8tCmsw@mail.gmail.com>
Subject: Re: Wimboot fails to get initrd data (probably regression)
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22b
Cc: bernhardu@vr-web.de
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
X-List-Received-Date: Mon, 20 Jul 2015 14:01:38 -0000

On Mon, Jul 20, 2015 at 4:47 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
> But code already does exactly the same.
>

Ignore this. I see. Thank you!

