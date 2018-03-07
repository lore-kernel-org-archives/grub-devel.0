Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1etgio-0001HS-FC
	for mharc-grub-devel@gnu.org; Wed, 07 Mar 2018 16:35:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34757)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1etgim-0001HH-Ac
	for grub-devel@gnu.org; Wed, 07 Mar 2018 16:35:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1etgii-0005j3-BA
	for grub-devel@gnu.org; Wed, 07 Mar 2018 16:35:36 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:43311)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1etgih-0005ij-Uo
	for grub-devel@gnu.org; Wed, 07 Mar 2018 16:35:32 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1830656AbeCGVfa (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 7 Mar 2018 22:35:30 +0100
Date: Wed, 7 Mar 2018 22:35:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: yannik@sembritzki.me
Cc: grub-devel@gnu.org
Subject: Re: Support for detached LUKS header
Message-ID: <20180307213530.GB19421@router-fw-old.local.net-space.pl>
References: <74a4eb55-9771-05bd-2859-e2e83f704dc2@sembritzki.me>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <74a4eb55-9771-05bd-2859-e2e83f704dc2@sembritzki.me>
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
X-List-Received-Date: Wed, 07 Mar 2018 21:35:37 -0000

On Tue, Mar 06, 2018 at 11:30:14AM +0100, Yannik Sembritzki wrote:
> Hello,
>
> unfortunately, the patches for cryptomount
>
> ?????? 0001-Cryptomount-support-LUKS-detached-header.patch
> ?????? 0002-Cryptomount-support-key-files.patch
> ?????? 0003-Cryptomount-luks-allow-multiple-passphrase-attempts.patch
> ?????? 0004-Cryptomount-support-plain-dm-crypt.patch
> ?????? 0005-Cryptomount-support-for-hyphens-in-UUID.patch
>
> which were submitted to grub-devel in 2015 (see
> https://lists.gnu.org/archive/html/grub-devel/2015-06/msg00109.html) and
> were again discussed on the grub-help mailing list last year, with the
> result of revisiting after the next release, have still not been merged.
>
> The author of these patches has provided a summary page about the
> patches here: http://grub.johnlane.ie/
>
> I would personally advocate for merging these patches, as I see immense
> use in them. To provide plausible deniability in a crypto setup,
> detached luks headers are very much required.
>
> Could anyone give their approval for merging?

May I ask you or the original author to rebase the patches
on the latest master? Then I will take a look. And please
do not forget to CC me.

Daniel

