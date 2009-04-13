Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtDF6-000820-Gj
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 23:53:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtDF5-00080e-1R
	for grub-devel@gnu.org; Sun, 12 Apr 2009 23:53:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtDF0-0007x8-FY
	for grub-devel@gnu.org; Sun, 12 Apr 2009 23:53:54 -0400
Received: from [199.232.76.173] (port=34756 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtDF0-0007x5-9h
	for grub-devel@gnu.org; Sun, 12 Apr 2009 23:53:50 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:17655)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LtDEz-0000fY-Om
	for grub-devel@gnu.org; Sun, 12 Apr 2009 23:53:50 -0400
Received: by ti-out-0910.google.com with SMTP id b6so1567460tic.18
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 20:53:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=5c6eRf1/Pk84JjEo0Z+ZReq77+v0BR5WgSWY/D7N900=;
	b=Y622PbYOrdTff6ZGulluZNFcjIUxeNrcD73MLAkMmiiZEf5ZdEkY2ZHDN7OskeMOma
	rMcvdLYcvMy5h61/mn+KaTLIZv0uNeVNLJ/LYl60IMcN8UwHTgrRIk/kFPlmwC/WCoHt
	aU5EPiMoX6V4+bLE4c6+J2vkuxlzmoHyn0t8A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=L+imNC9YU5Ys5rAE58KhgoM4Tsvg3YITulBOYUmGiSjValCWTzC1juEp5xgt4fTNSc
	+mPjK0CfAYY+ilSfmpzQSFqnyGgMJjkdFryMMxvSZu4X27bt+9ETFgYwUIjjB+FFeGfK
	v5KIMIeteleKeSK+AgvxRNZ9sE52ohmKPWziI=
MIME-Version: 1.0
Received: by 10.110.5.14 with SMTP id 14mr8335930tie.40.1239594827791; Sun, 12 
	Apr 2009 20:53:47 -0700 (PDT)
In-Reply-To: <7abf96460904121958g4096dde2m5e396eb8e0a64a86@mail.gmail.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<49E29515.1090804@gmail.com>
	<7abf96460904121926w20636510i4541c27b6630d075@mail.gmail.com>
	<7abf96460904121958g4096dde2m5e396eb8e0a64a86@mail.gmail.com>
Date: Mon, 13 Apr 2009 11:53:47 +0800
Message-ID: <ca0f59980904122053o70e0d9e2h53921629120fc134@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 13 Apr 2009 03:53:55 -0000

On Mon, Apr 13, 2009 at 10:58 AM, Chip Panarchy <forumanarchy@gmail.com> wrote:
> Hello
>
> Sorry, I forgot to thank PHcoder.
>
> Thank you also PHcoder, with Bean's patch, and your
> enchancements/patch-of-patch, I should be able to successfully install
> FreeBSD 64-bit onto a Logical Partition
> (http://forums.freebsd.org/showthread.php?t=3248), by using the GRUB2
> bootloader, instead of the FreeBSD BootLoader.
>
> So much thanks to both PHcoder and Bean!
>
> You have greatly helped me (and others), this will help me so much!!!
>
> Thanks once again,

Hi,

You're welcome. I only test primary partition, but logical partition
should be working as well.

BTW, there is currently no port for grub2 in freebsd, but I think it
should build properly, anyone wants to maintain a port ?

-- 
Bean


