Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP5tb-0000gX-Hd
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 10:53:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45900)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jP5tY-0000cg-S3
 for grub-devel@gnu.org; Thu, 16 Apr 2020 10:53:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jP5tX-000502-IX
 for grub-devel@gnu.org; Thu, 16 Apr 2020 10:53:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43168)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jP5tX-0004zV-7l
 for grub-devel@gnu.org; Thu, 16 Apr 2020 10:53:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59962 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1949813AbgDPOxY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Apr 2020 16:53:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Apr 2020 16:53:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Flavio Suligoi <f.suligoi@asem.it>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v2] version: add a module to get GRUB version
Message-ID: <20200416145321.g3ncasucaiclfhvr@tomti.i.net-space.pl>
References: <1586952276-27366-1-git-send-email-f.suligoi@asem.it>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1586952276-27366-1-git-send-email-f.suligoi@asem.it>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Apr 2020 14:53:38 -0000

On Wed, Apr 15, 2020 at 02:04:36PM +0200, Flavio Suligoi wrote:
> Sometimes, writing a custom grub.cfg configuration file,
> especially with embedded systems, it is indispensable
> to know the version of the running GRUB.
> This is essential for every automatic sw update procedure.
>
> Additionally to the standard GRUB version, I added a
> supplementary "OEM" version, to keep track of the OEM
> custom GRUB version.
>
> For further script test and processing, the version
> can be also saved in an environment variable.
>
> Command syntax:
>
> grub> help version
> Usage: version [OPTIONS]
>
> Print GRUB or GRUB+OEM version.
> If --set is specified, the version is assigned to variable.
>
> -s, --set=VARNAME       Assign return value to variable VARNAME.
> -o, --oem               Add OEM version.
> -h, --help              Display this help and exit.
> -u, --usage             Display the usage of this command and exit.
> grub>

Do we really need a module for that? I do not think so. I would prefer
if the GRUB sets a number of variables immediately after load. Please
take a look at grub_cpu or grub_platform variables currently available
in the GRUB. They are good examples. Going that way we should have, e.g.
grub_ver variable. Additionally, I would add for convenience grub_major,
grub_minor, grub_commit and grub_oem. So, let's assume that we have 2.06
version. Then grub_major should be "2" and grub_minor "06". grub_commit
and grub_oem should not exists. If we have 2.06.d5a32255d then
grub_major should be "2", grub_minor "06" and grub_commit "d5a32255d".
grub_oem should not exists. If we have 2.06.d5a32255d_1.0.0, then ...
and grub_oem should be "1.0.0". There should not be any requirement to
have grub_commit nor grub_oem. So, e.g. 2.06_1.0.0 would be a valid
version too.

grub_commit and grub_oem should be enabled at ./configure call. By
default grub_major and grub_minor should be set only. I think that
AC_DEFINE() autoconf macro could be useful for you.

Last but not, version displayed at the GRUB load have to be consistent
with what is set in the variables.

If you have any questions drop me a line.

Daniel

