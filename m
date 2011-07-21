Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjrIx-00035T-CS
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 07:20:35 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1QjrIv-00035N-Jw
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:20:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1QjrIu-0006EI-SC
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:20:33 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:54527)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1QjrIu-0006E4-Pk
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:20:32 -0400
Received: by vws4 with SMTP id 4so1058303vws.0
	for <grub-devel@gnu.org>; Thu, 21 Jul 2011 04:20:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=+sJQLZIreOOZvU7C5lr1/Q4uDqjMqpjOhokFFZD4dSI=;
	b=l4lvFu1WbsIBoTX87MnwB99qfgal3OmuJJlYVI4m23x/rWAu/aioOggPh3hWkT8a6v
	hq524hbk8RFCKIon97YsydYWLRe/D4TFEa2TIEL1Fwfw3riS/G8X0nk1hoisbsYrE+Fk
	HSYvzdC5SKpXe6dZolQ7zSe+L72VV0Irq3jqI=
MIME-Version: 1.0
Received: by 10.220.103.135 with SMTP id k7mr31004vco.123.1311247231953; Thu,
	21 Jul 2011 04:20:31 -0700 (PDT)
Received: by 10.220.51.77 with HTTP; Thu, 21 Jul 2011 04:20:31 -0700 (PDT)
In-Reply-To: <CAJnayPAj7=0zYghGYooDJ=D+c3tOhqm6frg+FbzxVs9pCN1b+A@mail.gmail.com>
References: <CAJnayPBc3yz36=SM2-H+cNPd4-Ra0P5A3R6K1xxK=u_+2bnwvg@mail.gmail.com>
	<CAJnayPAj7=0zYghGYooDJ=D+c3tOhqm6frg+FbzxVs9pCN1b+A@mail.gmail.com>
Date: Thu, 21 Jul 2011 20:50:31 +0930
Message-ID: <CAELHeEfvRTBD_gfzi4ez0m0Az+SrXS5Uk3Ed-cv1F3unH_eZ5w@mail.gmail.com>
Subject: Re: Legacy GRUB to GRUB2
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Thu, 21 Jul 2011 11:20:34 -0000

Hi,

On Thu, Jul 21, 2011 at 2:44 PM, Yash Jain <yash2learn@gmail.com> wrote:
> Could you please let me know how can i upgrade to GRUB2(because
> trusted GRUB is based on legacy GRUB) or it is still fine if i can use
> the legacy GRUB to load kernel 2.6.37.

I'm still using GRUB-legacy with "linux-2.6.38-gentoo-r6", and it
works perfectly. I'm not using any patches provided by GRUB-IMA, but I
doubt Linux developers have changed anything that would break those
patches (or any other boot loader that supports Linux), and I doubt
there's any reason for you to switch to GRUB2 in the short term.

In the longer term, eventually you'll need to switch to a boot loader
that supports UEFI (the firmware/BIOS that GRUB-legacy relies on is
slowly being deprecated). For Linux your choices are limited to GRUB2
and ELILO, and neither of these boot loaders have any support for
ensuring boot files haven't been tampered with. If you have a strict
requirement for that (e.g. Dept. of Defence or something), then you
may have no choice but to switch to an OS that cares more about your
security than the freedom of malicious attackers.


Cheers,

Brendan

