Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZtNDb-0002gT-Cb
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2015 17:04:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36609)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1ZtNDV-0002gN-W4
	for grub-devel@gnu.org; Mon, 02 Nov 2015 17:04:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1ZtNDR-0004sh-0G
	for grub-devel@gnu.org; Mon, 02 Nov 2015 17:04:41 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:45068)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1ZtNDQ-0004rv-R6
	for grub-devel@gnu.org; Mon, 02 Nov 2015 17:04:36 -0500
Received: from mail-ig0-f172.google.com (mail-ig0-f172.google.com
	[209.85.213.172])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id A4E503406BF
	for <grub-devel@gnu.org>; Mon,  2 Nov 2015 22:04:33 +0000 (UTC)
Received: by igpw7 with SMTP id w7so57793726igp.1
	for <grub-devel@gnu.org>; Mon, 02 Nov 2015 14:04:31 -0800 (PST)
X-Received: by 10.50.65.74 with SMTP id v10mr15156141igs.54.1446501871588;
	Mon, 02 Nov 2015 14:04:31 -0800 (PST)
MIME-Version: 1.0
Received: by 10.107.6.193 with HTTP; Mon, 2 Nov 2015 14:04:12 -0800 (PST)
In-Reply-To: <5637AFDE.7080807@gmail.com>
References: <5637AFDE.7080807@gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 2 Nov 2015 17:04:12 -0500
Message-ID: <CAJ0EP42fHtH1feLThppS9qLvUjQh-AdDctXs==L3QkNngmRQ2A@mail.gmail.com>
Subject: Re: C.UTF-8 may not be present resulting in failed build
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
X-List-Received-Date: Mon, 02 Nov 2015 22:04:46 -0000

On Mon, Nov 2, 2015 at 1:47 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> Extra catalogs added in da0d5b3f explicitly require C.UTF-8 locale. This
> locale may not be present (e.g. openSUSE does not have it).

I think it is specific to Debian-derived distros actually. We don't
have it on Gentoo either.

