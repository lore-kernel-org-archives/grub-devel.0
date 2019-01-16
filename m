Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjt5L-00084f-HE
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2019 16:50:55 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49154)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjt5J-00084R-Ix
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:50:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjt5I-0007hI-Ly
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:50:53 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:39243)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gjt5I-0007YJ-9L
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:50:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38996 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1273067AbfAPVuu (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 16 Jan 2019 22:50:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 16 Jan 2019 22:50:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Prarit Bhargava <prarit@redhat.com>
Cc: grub-devel@gnu.org, javierm@redhat.com, mleitner@redhat.com,
	aruiz@redhat.com
Subject: Re: [PATCH v2 2/3] grub: Make grub_envblk_iterate() return an int
Message-ID: <20190116215047.5vxuu2gov72dxevf@tomti.i.net-space.pl>
References: <20190116183443.14978-1-prarit@redhat.com>
	<20190116183443.14978-3-prarit@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190116183443.14978-3-prarit@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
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
X-List-Received-Date: Wed, 16 Jan 2019 21:50:54 -0000

On Wed, Jan 16, 2019 at 01:34:42PM -0500, Prarit Bhargava wrote:
> grub_envblk_iterate() is a void.  Future functions will require the
> ability to interpret return codes from the iteration, so
> grub_envblk_iterate() should be an int.
>
> The value of 0 returned from the hook functions is overloaded and cannot
> be parsed by callers to grub_envblk_iterate() for error handling.  To fix
> this add GRUB_ERR_ITERATE_STOP and GRUB_ERR_ITERATE_CONTINUE to the error
> returns so the iteration can be stopped and continued respectively.
>
> Make grub_envblk_iterate() return an int.
>
> Signed-off-by: Prarit Bhargava <prarit@redhat.com>

I do not like this patch. First of all GRUB errors are defined as an enum
not as an int. The second: do not add error codes if they are not really
needed. And yours are not needed at all.

Daniel

