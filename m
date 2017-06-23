Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dOVsl-0005rt-5q
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2017 17:12:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tytso@thunk.org>) id 1dOUe3-00026W-1d
	for grub-devel@gnu.org; Fri, 23 Jun 2017 15:53:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tytso@thunk.org>) id 1dOUe0-0001ox-0W
	for grub-devel@gnu.org; Fri, 23 Jun 2017 15:53:31 -0400
Received: from imap.thunk.org ([74.207.234.97]:44652)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tytso@thunk.org>) id 1dOUdz-0001lG-QW
	for grub-devel@gnu.org; Fri, 23 Jun 2017 15:53:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=thunk.org;
	s=ef5046eb; 
	h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=5DIdmcvRV815N1Ul7U7c94QVZg8aGhg2oBXjUgGylLk=; 
	b=uZ1Wm3spIA5gN2/abv7xSxXi59JhA6JqJhbfxBdn3aM9//owd2ZqTkeo/eelbEDrMZOYVYhmHUWYaF3fYruMnGaBjHDNPY/vjCkyuZE9eIdLi/SxYcqufdgk6hnOPwoOEQ1KBAHDoTCXd8UM9Qvj1iGk3Dg03hQclnPMhiCJnFQ=;
Received: from root (helo=callcc.thunk.org)
	by imap.thunk.org with local-esmtp (Exim 4.84_2)
	(envelope-from <tytso@thunk.org>)
	id 1dOUdr-0000wt-98; Fri, 23 Jun 2017 19:53:19 +0000
Received: by callcc.thunk.org (Postfix, from userid 15806)
	id B6435C0017C; Fri, 23 Jun 2017 15:53:18 -0400 (EDT)
Date: Fri, 23 Jun 2017 15:53:18 -0400
From: Theodore Ts'o <tytso@mit.edu>
To: Felipe A Rodriguez <far@illumenos.com>
Cc: linux-ext4@vger.kernel.org, grub-devel@gnu.org
Subject: Re: Possible regression in e2fsprogs-1.43.4
Message-ID: <20170623195318.cfs4ftpmy5nhcccy@thunk.org>
References: <B2DFC17F-1CFC-410E-9449-2393D51C700B@illumenos.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <B2DFC17F-1CFC-410E-9449-2393D51C700B@illumenos.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: tytso@thunk.org
X-SA-Exim-Scanned: No (on imap.thunk.org); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.207.234.97
X-Mailman-Approved-At: Fri, 23 Jun 2017 17:12:46 -0400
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
X-List-Received-Date: Fri, 23 Jun 2017 19:53:32 -0000

+grub-devel

On Sat, Jun 10, 2017 at 04:00:20PM +0200, Felipe A Rodriguez wrote:
> Upgrading from e2fsprogs-1.42.13 to e2fsprogs-1.43.4 causes the boot
> loader to fail (unknown filesystem error) on the x86_64 VM I use for
> initial testing.  I traced the problem to changes in the e2fsprogs
> configuration file which now sets 64 bit flags.  I tried upgrading
> to GRUB 2.02 but that did not resolve the problem.  Reverting the
> changes per the patch below fixes the problem.

Hmm, my laptop has been using a file system with the 64-bit feature
enabled for quite some time, and my Debian Stretch system has been
using Grub 2.02 to boot my system without any difficulties.

I've done a quick check of the Debian patches and none of them seem to
modify Grub's ext2/ext4 file system implementation.  So I don't know
what to tell you.  Are you sure you properly reinstalled grub on the
boot device after you upgraded to grub 2.02?

Cheers,

						- Ted

