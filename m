Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gzgx2-0005Gq-AA
	for mharc-grub-devel@gnu.org; Fri, 01 Mar 2019 07:07:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43552)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gzgwy-0005FL-3t
	for grub-devel@gnu.org; Fri, 01 Mar 2019 07:07:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gzgww-0002xj-I7
	for grub-devel@gnu.org; Fri, 01 Mar 2019 07:07:35 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:38627)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gzgwu-0002wo-Js
	for grub-devel@gnu.org; Fri, 01 Mar 2019 07:07:34 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45698 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1897961AbfCAMH3 (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 1 Mar 2019 13:07:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 1 Mar 2019 13:07:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/1] Upgrade Gnulib; switch to bootstrap tool
Message-ID: <20190301120726.3pfehbcsbncm7eqs@tomti.i.net-space.pl>
References: <20190227100258.42vx2sbt4whznm6d@riva.ucam.org>
	<20190227100354.tz4lsk44pzkhoog6@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190227100354.tz4lsk44pzkhoog6@riva.ucam.org>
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
X-List-Received-Date: Fri, 01 Mar 2019 12:07:37 -0000

On Wed, Feb 27, 2019 at 10:03:55AM +0000, Colin Watson wrote:
> Upgrade Gnulib files to 20190105.
>
> It's much easier to maintain GRUB's use of portability support files
> from Gnulib when the process is automatic and driven by a single
> configuration file, rather than by maintainers occasionally running
> gnulib-tool and committing the result.  Removing these
> automatically-copied files from revision control also removes the
> temptation to hack the output in ways that are difficult for future
> maintainers to follow.  Gnulib includes a "bootstrap" program which is
> designed for this.
>
> The canonical way to bootstrap GRUB from revision control is now
> "./bootstrap", but "./autogen.sh" is still useful if you just want to
> generate the GRUB-specific parts of the build system.
>
> GRUB now requires Autoconf >= 2.63 and Automake >= 1.11, in line with
> Gnulib.
>
> Gnulib source code is now placed in grub-core/lib/gnulib/ (which should
> not be edited directly), and GRUB's patches are in
> grub-core/lib/gnulib-patches/.  I've added a few notes to the developer
> manual on how to maintain this.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

But you forgot to update Autoconf and Automake required version in INSTALL
file. If it is not a problem for you I will update it before pushing
this patch.

Daniel

