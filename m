Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dPfoL-0004UH-PQ
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2017 22:01:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49226)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tytso@thunk.org>) id 1dPfoI-0004T6-FI
	for grub-devel@gnu.org; Mon, 26 Jun 2017 22:00:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tytso@thunk.org>) id 1dPfoH-0007qA-2U
	for grub-devel@gnu.org; Mon, 26 Jun 2017 22:00:58 -0400
Received: from imap.thunk.org ([2600:3c02::f03c:91ff:fe96:be03]:58806)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tytso@thunk.org>) id 1dPfoG-0007oy-Mn
	for grub-devel@gnu.org; Mon, 26 Jun 2017 22:00:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=thunk.org;
	s=ef5046eb; 
	h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=FBHnKdngCxMQvjs2aDT6s6DBY7BHSSWxN2FN2rhPXP0=; 
	b=xoPI/oKgHwyZRMuoU2VCkb0iMSecj6AErTx1LG9H1mAb77DxnCuOfMwAPG2GAibrzq5PjOtgHdJU3ZuQCtFtprZR9fZGfZB/JZtdgqsrI21PjlJXAo2tLCicvJWHL8bRiN5gBg8y7zART1vAme98zB/3BCc35hbVqxrEjhGsFmA=;
Received: from root (helo=callcc.thunk.org)
	by imap.thunk.org with local-esmtp (Exim 4.84_2)
	(envelope-from <tytso@thunk.org>)
	id 1dPfoD-0004at-6z; Tue, 27 Jun 2017 02:00:53 +0000
Received: by callcc.thunk.org (Postfix, from userid 15806)
	id 68EF7C008BB; Mon, 26 Jun 2017 21:53:38 -0400 (EDT)
Date: Mon, 26 Jun 2017 21:53:38 -0400
From: Theodore Ts'o <tytso@mit.edu>
To: Felipe A Rodriguez <far@illumenos.com>
Cc: Christian Hesse <list@eworm.de>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	linux-ext4@vger.kernel.org
Subject: Re: Possible regression in e2fsprogs-1.43.4  [RESOLVED]
Message-ID: <20170627015338.5heipzrsmp4dwsmd@thunk.org>
References: <B2DFC17F-1CFC-410E-9449-2393D51C700B@illumenos.com>
	<20170623195318.cfs4ftpmy5nhcccy@thunk.org>
	<20170623232935.13fa4688@leda>
	<048DD704-9937-4E2F-9BBD-2430CB734E2D@illumenos.com>
	<F43FD2C9-608B-4D5E-A61A-749993688E61@illumenos.com>
	<20170626024019.hni2k6uwfb7sknaw@thunk.org>
	<53DF6A08-AA60-4A9C-BD29-46475DAB528A@illumenos.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <53DF6A08-AA60-4A9C-BD29-46475DAB528A@illumenos.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: tytso@thunk.org
X-SA-Exim-Scanned: No (on imap.thunk.org); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2600:3c02::f03c:91ff:fe96:be03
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
X-List-Received-Date: Tue, 27 Jun 2017 02:00:59 -0000

On Mon, Jun 26, 2017 at 08:46:48AM +0200, Felipe A Rodriguez wrote:
> > So when you say that enabling the 64-bit file system feature causes a
> > regression by causing Grub to fail to be able to read the root file
> > system, I have to respectfully disagree.  I do it all the time when I
> > reboot my kernel, and it Works For Me...
> 
> Huh ???  I indicated GRUB 2.00 stopped working with the upgrade to 1.43.4, but GRUB 2.02 works fine.

You originally said:

On Sat, Jun 10, 2017 at 04:00:20PM +0200, Felipe A Rodriguez wrote:
> Upgrading from e2fsprogs-1.42.13 to e2fsprogs-1.43.4 causes the boot
> loader to fail (unknown filesystem error) on the x86_64 VM I use for
> initial testing.  I traced the problem to changes in the e2fsprogs
> configuration file which now sets 64 bit flags.  I tried upgrading
> to GRUB 2.02 but that did not resolve the problem.
 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

In your follow up, you didn't bother line wrapping your message, so I
misparsed the sentence where you stated "Grub 2.02 does resolve the
problem" because it was burried in a several hundred character long
line.  My apologies.

					- Ted



