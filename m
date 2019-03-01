Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gzgib-0002Ib-T8
	for mharc-grub-devel@gnu.org; Fri, 01 Mar 2019 06:52:45 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39553)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gzgia-0002IJ-8h
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:52:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gzgiZ-0004WL-BE
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:52:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:38601)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gzgiY-0004U0-WE
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:52:43 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45680 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1897942AbfCALwk (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 1 Mar 2019 12:52:40 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 1 Mar 2019 12:52:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] Fix syslinux_test in out-of-tree builds
Message-ID: <20190301115237.k3di2l65m2jfnhn4@tomti.i.net-space.pl>
References: <20190227102630.ewphb6fxf36lmusu@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190227102630.ewphb6fxf36lmusu@riva.ucam.org>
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
X-List-Received-Date: Fri, 01 Mar 2019 11:52:45 -0000

On Wed, Feb 27, 2019 at 10:26:30AM +0000, Colin Watson wrote:
> syslinux_parse simplifies some filenames by removing things like ".."
> segments, but the tests assumed that @abs_top_srcdir@ would be
> untouched, which is not true in the case of out-of-tree builds where
> @abs_top_srcdir@ may contain ".." segments.
>
> Performing the substitution requires some awkwardness in Makefile.am due
> to details of how config.status works.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

