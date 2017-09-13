Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1drzaL-0007F8-CF
	for mharc-grub-devel@gnu.org; Wed, 13 Sep 2017 00:47:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35904)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1drzaJ-0007Di-Fs
	for grub-devel@gnu.org; Wed, 13 Sep 2017 00:47:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1drzaF-0001Qm-Jy
	for grub-devel@gnu.org; Wed, 13 Sep 2017 00:47:35 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38889)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1drzaF-0001QG-8e
	for grub-devel@gnu.org; Wed, 13 Sep 2017 00:47:31 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1806258AbdIMEpt (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 13 Sep 2017 06:45:49 +0200
Date: Wed, 13 Sep 2017 06:45:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 4/4] loader: drop local implementations of
	find_efi_mmap_size
Message-ID: <20170913044549.GD17930@router-fw-old.local.net-space.pl>
References: <20170905204114.9462-1-leif.lindholm@linaro.org>
	<20170905204114.9462-5-leif.lindholm@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170905204114.9462-5-leif.lindholm@linaro.org>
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
X-List-Received-Date: Wed, 13 Sep 2017 04:47:36 -0000

On Tue, Sep 05, 2017 at 09:41:14PM +0100, Leif Lindholm wrote:
> Now we have a grub_efi_find_mmap_size, replace near-identical implementations
> in i386/linux and mbi2 loaders with calls to that one.

Please do it in separate patches. And I think that
grub-core/commands/efi/lsefimmap.c:grub_cmd_lsefimmap()
begs for similar change too. In general please look for

grub_efi_get_memory_map (&map_size, NULL, NULL, &desc_size, 0)

calls or something like that.

Daniel

