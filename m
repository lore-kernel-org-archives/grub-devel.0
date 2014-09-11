Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XS8Yj-0003Bb-GS
	for mharc-grub-devel@gnu.org; Thu, 11 Sep 2014 13:53:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1XS8Yd-0003Au-Ja
	for grub-devel@gnu.org; Thu, 11 Sep 2014 13:53:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1XS8Ya-0001Eq-MK
	for grub-devel@gnu.org; Thu, 11 Sep 2014 13:53:23 -0400
Received: from mail-pd0-x22e.google.com ([2607:f8b0:400e:c02::22e]:60514)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1XS8Ya-0001Ec-Er
	for grub-devel@gnu.org; Thu, 11 Sep 2014 13:53:20 -0400
Received: by mail-pd0-f174.google.com with SMTP id v10so13794721pde.19
	for <grub-devel@gnu.org>; Thu, 11 Sep 2014 10:53:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=tf8Bjg1qV9Y3sOm1I6QDeTaLuHYNXtTzds3W9DTAJUw=;
	b=B67UWwHPB4OOfX21GVlgkHxViD7NvGL1w8MsZ9XHy31oVz3A1h1GO6nkOChAXtQEX4
	snU6Tdgc/2/BX86sCz7ibGrYGqKh1S7QQHJb+zHvzRVti15f1CMH7QqgC+QvseTv0bY4
	oU65VDSM0mlfMknjAqMR2htkfwzyzoahWhATtbCp6Vu3bZUN5DeD2VlzM0/EsuhclqJz
	2mBwf9Lf8cE7PBxT1VFYSr0bMHK5vtdgsZGXsqFX4VEkFFGkGYC4Tyz2dWxMorhwpuPn
	QSobcMwp+nQKMro5yC7S8ey06y3iFPyyAUmMIZNBYUZOKBrBErEcmlest/lOavjYCgbp
	MWkg==
X-Received: by 10.67.23.164 with SMTP id ib4mr3831961pad.31.1410457998825;
	Thu, 11 Sep 2014 10:53:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.70.48.235 with HTTP; Thu, 11 Sep 2014 10:52:38 -0700 (PDT)
In-Reply-To: <540CB400.2060004@doug-brunner.com>
References: <540CB400.2060004@doug-brunner.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Thu, 11 Sep 2014 10:52:38 -0700
Message-ID: <CAHh2SOTRxdtZyN71v+aQGgHgBXuQUUTHNHihvurPu2OcSbwCEg@mail.gmail.com>
Subject: Re: [PATCH] Add config option to prefer Linux kernel versions by
	substring match
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c02::22e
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
X-List-Received-Date: Thu, 11 Sep 2014 17:53:28 -0000

On Sun, Sep 7, 2014 at 12:37 PM, Doug Brunner <doug@doug-brunner.com> wrote:
> Hi all,
>
> First time submitting - please let me know if I'm doing anything wrong.
>
> This patch adds an option, GRUB_LINUX_PREF_VERSION_SUBSTR, that can be set to prioritize Linux kernels containing a
> given substring. This takes precedence over version ordering, so if you have 3.14.1-generic, 3.14.2-generic,
> 3.8.13-fnord1, and 3.8.13-fnord2 and the substring is 'fnord', the order is:
> 3.8.13-fnord2
> 3.8.13-fnord1
> 3.14.2-generic
> 3.14.1-generic
>
> Rationale: I and others, (see e.g. http://askubuntu.com/questions/216398/set-older-kernel-as-default-grub-entry) needed
> to change the Linux kernel version GRUB sets as default. The process is error-prone: you have to figure out where in the
> GRUB menu it will appear, then enter that in /etc/default/grub, and if the menu position changes due to new kernels
> added to the system you have to do it all over again. I had older kernels with a distinctive local version naming scheme
> that I wanted preferred over the stock kernels, but it could also be used to specify a particular kernel version.

Your rationale, as stated, is completely solved by using the menuentry
ID, as documented in "info -f grub -n 'Simple configuration' ", rather
than using a menuentry number. The answer given to that askubuntu.com
question is a poor one, as noted by one of the commentors (though that
commenter recommends menuentry titles, which have their own issues,
again as documented in the texinfo manual).

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

