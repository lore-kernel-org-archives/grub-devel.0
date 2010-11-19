Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PJI1t-00046j-4e
	for mharc-grub-devel@gnu.org; Thu, 18 Nov 2010 22:52:53 -0500
Received: from [140.186.70.92] (port=40779 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PJI1p-00045G-Ux
	for grub-devel@gnu.org; Thu, 18 Nov 2010 22:52:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1PJI1o-0004lV-KM
	for grub-devel@gnu.org; Thu, 18 Nov 2010 22:52:49 -0500
Received: from mail-qw0-f41.google.com ([209.85.216.41]:59725)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1PJI1o-0004lG-FU
	for grub-devel@gnu.org; Thu, 18 Nov 2010 22:52:48 -0500
Received: by qwf7 with SMTP id 7so306512qwf.0
	for <grub-devel@gnu.org>; Thu, 18 Nov 2010 19:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=qggf+4S8hBQm3+72GwLv9iYUpTg3VsAYITgPT5TWpRk=;
	b=M+bPO1A2N83pKI3g+TpC46hQOh55gnOj5WrNbFBnes7FCB23EtCRlEtdJhip8xKcdy
	/o5Y/gZg73ruJt0uzM9lic4Vhe5D/l5VQ5v9csB4GXeYbUqieLuT6Iqpf1v2YvpI76sD
	CQMA9e950Lcdomm+D1dnnS9f23YIm9gjoY1tg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=EOvN5+qn56R4F4oRv9STlH+uO3hD2uwQ7owjHJILKCkq8hpWkMNgylMG13nLxogw+A
	Unby7S8Wt3f0uhgVI31RAf+/x6N0XW0bQerMeLUY8nOu2cEyPbicxmkH2yzT2MFxqulc
	3f5nXwUaCqcsuCfy6N++bRmOOGnjmhn5cMUHk=
MIME-Version: 1.0
Received: by 10.229.189.131 with SMTP id de3mr1300160qcb.183.1290138766842;
	Thu, 18 Nov 2010 19:52:46 -0800 (PST)
Received: by 10.220.92.4 with HTTP; Thu, 18 Nov 2010 19:52:46 -0800 (PST)
In-Reply-To: <AANLkTimsooARHd16qnKM_J-WX6f-ZSBf5OjZoWiUZiAx@mail.gmail.com>
References: <AANLkTimsooARHd16qnKM_J-WX6f-ZSBf5OjZoWiUZiAx@mail.gmail.com>
Date: Fri, 19 Nov 2010 14:22:46 +1030
Message-ID: <AANLkTi=7GR3ufV0Bu3Bwrx-JEDbRD0nbUX7wVx7YM3_t@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: RFC: Plan for new "hwmatch" command
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Nov 2010 03:52:51 -0000

Hi,

On Thu, Nov 18, 2010 at 3:28 PM, Evan Broder <evan@ebroder.net> wrote:
> =A0 Based on some off-list discussion, I'd like to try a different
> angle for the Lua patches I submitted a week or two ago. For context,
> Ubuntu is interested in setting gfxpayload=3Dkeep as often as we can in
> the next release [1]. Since gfxpayload=3Dkeep doesn't work with all
> hardware/driver combinations, we need a way to selectively turn it on,
> based on a whitelist or blacklist.

I'm curious why setting gfxpayload=3Dkeep doesn't work with all
hardware/driver combinations; and by extension, also wondering if
Ubuntu is relying on extending an already over-complicated generic
boot loader (GRUB) to hide symptoms of problems that exist elsewhere
(rather than fixing the problem/s that exist elsewhere, and maybe not
setting gfxpayload=3Dkeep until those problems are fixed).

Mostly, I'm wondering where GRUB's responsibilities end and OS
responsibilities start, and how this can effect the GRUB developer's
ability to maintain GRUB in the upcoming months/years/decades; given
that it's easy to add features but almost impossible to remove them.


Cheers,

Brendan

