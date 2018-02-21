Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eoSUr-00024c-0p
	for mharc-grub-devel@gnu.org; Wed, 21 Feb 2018 06:23:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39602)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eoSUo-00022g-RW
	for grub-devel@gnu.org; Wed, 21 Feb 2018 06:23:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eoSUm-0006g7-3c
	for grub-devel@gnu.org; Wed, 21 Feb 2018 06:23:34 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:43922)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eoSUl-0006fU-Oc
	for grub-devel@gnu.org; Wed, 21 Feb 2018 06:23:32 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828262AbeBULWE (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 21 Feb 2018 12:22:04 +0100
Date: Wed, 21 Feb 2018 12:22:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Peter Jones <pjones@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 3/3] .mod files: Strip annobin annotations and
	.eh_frame, and their relocations
Message-ID: <20180221112204.GD6557@router-fw-old.local.net-space.pl>
References: <20180220144844.GA29532@router-fw-old.local.net-space.pl>
	<20180220232533.6896-1-pjones@redhat.com>
	<20180220232533.6896-3-pjones@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180220232533.6896-3-pjones@redhat.com>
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
X-List-Received-Date: Wed, 21 Feb 2018 11:23:35 -0000

On Tue, Feb 20, 2018 at 06:25:33PM -0500, Peter Jones wrote:
> This way debuginfo built from the .module will still include this
> information, but the final result won't have the data we don't actually
> need in the modules, either on-disk, loaded at runtime, or in prebuilt
> images.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I will apply this patch with other ones at once by the end of this week.

Daniel

