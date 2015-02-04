Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIp9N-0003gD-Sz
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 20:53:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40845)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1YIp9L-0003eZ-3G
	for grub-devel@gnu.org; Tue, 03 Feb 2015 20:53:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1YIp9E-0007L4-K9
	for grub-devel@gnu.org; Tue, 03 Feb 2015 20:53:03 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:37615)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1YIp9E-0007Kl-Em
	for grub-devel@gnu.org; Tue, 03 Feb 2015 20:52:56 -0500
Received: from mail-ie0-f179.google.com (mail-ie0-f179.google.com
	[209.85.223.179])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 065D33407D4
	for <grub-devel@gnu.org>; Wed,  4 Feb 2015 01:52:54 +0000 (UTC)
Received: by mail-ie0-f179.google.com with SMTP id x19so29815477ier.10
	for <grub-devel@gnu.org>; Tue, 03 Feb 2015 17:52:52 -0800 (PST)
MIME-Version: 1.0
X-Received: by 10.50.20.228 with SMTP id q4mr21370311ige.1.1423014772260; Tue,
	03 Feb 2015 17:52:52 -0800 (PST)
Received: by 10.64.111.132 with HTTP; Tue, 3 Feb 2015 17:52:52 -0800 (PST)
In-Reply-To: <CAJCQCtTaNEVvxSZ7gXHMXAv4+mPERJCNzTrp6dYCSHi6D5LhbQ@mail.gmail.com>
References: <CAJCQCtTaNEVvxSZ7gXHMXAv4+mPERJCNzTrp6dYCSHi6D5LhbQ@mail.gmail.com>
Date: Tue, 3 Feb 2015 20:52:52 -0500
Message-ID: <CAJ0EP41086Ypy=yE+JSqmAaajwR8bqrEgSoaVHfgkuP_m73HUg@mail.gmail.com>
Subject: Re: grub-install no bootsector
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Wed, 04 Feb 2015 01:53:04 -0000

On Tue, Feb 3, 2015 at 2:35 PM, Chris Murphy <lists@colorremedies.com> wrote:
> Are these two equivalent, or identical? And if so, which is preferred?
>
> grub2-install --no-bootsector <dev>
> grub2-install --grub-setup=/bin/true <dev>
>

Yes, they are equivalent. --no-bootsector is preferred for new usage.

http://git.savannah.gnu.org/cgit/grub.git/commit/?id=55e2c84fe32f49242b54fc90e0b6a5ade1dc1ab0

