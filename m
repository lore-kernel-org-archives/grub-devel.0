Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ceU9U-0002m0-BO
	for mharc-grub-devel@gnu.org; Thu, 16 Feb 2017 17:03:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ceU9S-0002lt-5o
	for grub-devel@gnu.org; Thu, 16 Feb 2017 17:03:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ceU9P-0003YM-1Q
	for grub-devel@gnu.org; Thu, 16 Feb 2017 17:03:46 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:37139)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ceU9O-0003VC-Mc
	for grub-devel@gnu.org; Thu, 16 Feb 2017 17:03:42 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1760843AbdBPWDg (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 16 Feb 2017 23:03:36 +0100
Date: Thu, 16 Feb 2017 23:03:36 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: dennis.wassenberg@secunet.com
Subject: Re: UEFI secure boot
Message-ID: <20170216220336.GA31716@router-fw-old.local.net-space.pl>
References: <aa5822cd-df9a-2827-91f8-0ab19de8d6a9@secunet.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aa5822cd-df9a-2827-91f8-0ab19de8d6a9@secunet.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Feb 2017 22:03:47 -0000

On Thu, Feb 16, 2017 at 09:21:19AM +0100, Dennis Wassenberg wrote:
> Hi all,
>
> I have a question regarding grub2 in relation with UEFI secure boot. I
> do use a grub2 efi binary which is signed with sbsigntools. If the grub2
> starts I think there is in general no information about that the grub2
> is booted in secure boot environment.

Why do you need that?

> Is there a possibility to show that in grub2? I found no way to do that.

If there is an use case why not.

> Are you interested in having the possibility to show the uefi secure
> boot status (e.g. EFI variable secureboot)?

I am going to work on shim protocol verification for Multiboot2
compatible images. I hope that it will be taken into GRUB2 2.03.

Daniel

