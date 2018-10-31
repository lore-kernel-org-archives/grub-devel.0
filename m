Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gHpuY-0005sR-CW
	for mharc-grub-devel@gnu.org; Wed, 31 Oct 2018 08:47:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57383)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gHpuW-0005sI-QN
	for grub-devel@gnu.org; Wed, 31 Oct 2018 08:47:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gHpuS-0001aR-Lg
	for grub-devel@gnu.org; Wed, 31 Oct 2018 08:47:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33894)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gHpuO-0001PT-Qs
	for grub-devel@gnu.org; Wed, 31 Oct 2018 08:47:42 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1877813AbeJaMqL (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 31 Oct 2018 13:46:11 +0100
Date: Wed, 31 Oct 2018 13:46:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alex Zimnitsky <aavzz@yandex.ru>
Cc: grub-devel@gnu.org
Subject: Re: grub2-bhyve
Message-ID: <20181031124611.GD13223@router-fw-old.i.net-space.pl>
References: <1540632712.4291.126.camel@localhost>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1540632712.4291.126.camel@localhost>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 31 Oct 2018 12:47:49 -0000

Hi Alex,

On Sat, Oct 27, 2018 at 12:31:52PM +0300, Alex Zimnitsky wrote:
> Hola!
>
> There is a rather dated project named `grub2-bhyve' which grub-loads an
> OS to be a bhyve (freebsd hypervisor) guest.
>
> Is there anything fundamental that prevents implementing bhyve support
> in mainline-grub2?

It is difficult to say something if we do not see the code, the patches
or a design document. I would suggest to post a such thing here and then
we can tell you more.

Daniel

