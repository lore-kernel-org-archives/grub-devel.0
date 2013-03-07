Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UDTwi-00068j-Ou
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2013 01:04:52 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50250)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UDTwg-00067t-IE
	for grub-devel@gnu.org; Thu, 07 Mar 2013 01:04:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UDTwe-0002SW-So
	for grub-devel@gnu.org; Thu, 07 Mar 2013 01:04:50 -0500
Received: from mail-lb0-f170.google.com ([209.85.217.170]:42655)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UDTwe-0002SN-Lg
	for grub-devel@gnu.org; Thu, 07 Mar 2013 01:04:48 -0500
Received: by mail-lb0-f170.google.com with SMTP id ge1so157946lbb.29
	for <grub-devel@gnu.org>; Wed, 06 Mar 2013 22:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=9k7HcWD1sRh6XVLv+Yr77d2ZGSNG5FuS/uYBkUfjgps=;
	b=Z6j/tAgftSMFnwlpa+kghWRbimsXFjyu3xccfi7ATjanDBvHmKQG53eVWlH06YKKEy
	1/NTOnRk75n8vTCSYt3KLl3g83OGJTH7UNoxwH8z5VlSCwaVMrBGO4ZvPwO051a+aq6E
	7dhNpZVKDnB2QxFByV9i9pDuUesGjVONORfi5TX3QkQXee9Qwnt2k3NdAwxDb2kZLrZK
	0Pst9qKIbinyKgD80B4HqULBo39o65Nir6RVd10/xdzNHo+6ZKTcaim9jKgn4wuVBpM1
	Gcry6Ht4owkaWjw69PnSam7/C53XEuLW62PW/payOegaCH8WhhcyDwr0x38kVYjRh64E
	IpNg==
MIME-Version: 1.0
X-Received: by 10.152.111.67 with SMTP id ig3mr27374463lab.41.1362636287624;
	Wed, 06 Mar 2013 22:04:47 -0800 (PST)
Received: by 10.112.138.227 with HTTP; Wed, 6 Mar 2013 22:04:47 -0800 (PST)
In-Reply-To: <1997391.f64Or3NSgo@icedphoenix>
References: <1997391.f64Or3NSgo@icedphoenix>
Date: Thu, 7 Mar 2013 10:04:47 +0400
Message-ID: <CAA91j0ULGfVEz+UUbNqqG18oiFE3qLNV9MMc=XN9ivJhFY7+Hg@mail.gmail.com>
Subject: Re: [PATCH] fixed progress_bar highlight_style box displaying
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.170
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
X-List-Received-Date: Thu, 07 Mar 2013 06:04:51 -0000

On Thu, Mar 7, 2013 at 8:29 AM, Vladimir Testov
<vladimir.testov@rosalab.ru> wrote:
>>I am curious why would you need border elements. To me having left and
>
>>right padding sounds like being wrong for horizontal progress bar. It
>
>>draws something when there is zero content.
>
> Didn't get your idea. If we don't have borders of the highlight_style
> element then paddings of the element are zero and everything is the same as
> before. If we want to have more detailed view of the highlight_style element
> - we can use it. (with the patch)
>
>
>
> Or maybe you didn't get how exactly the scrollbar is beeing drawn in
> "styled" mode...
>
>
>
> Please, be more specific.
>
>
>
> Should I sent some screenshots, describing what exactly has been changed and
> why?
>

It always makes sense when dealing with GUI

