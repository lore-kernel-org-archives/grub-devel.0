Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W3ssY-0004XO-O5
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2014 14:45:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34411)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3ssN-0004V4-AD
	for grub-devel@gnu.org; Thu, 16 Jan 2014 14:45:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3ssG-00072x-1i
	for grub-devel@gnu.org; Thu, 16 Jan 2014 14:45:15 -0500
Received: from mout.gmx.net ([212.227.17.22]:58645)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1W3ssF-00072N-PJ
	for grub-devel@gnu.org; Thu, 16 Jan 2014 14:45:07 -0500
Received: from scdbackup.webframe.org ([87.167.175.77]) by mail.gmx.com
	(mrgmx002) with ESMTPSA (Nemesis) id 0LkgEO-1VVv2E28pQ-00aT6V for
	<grub-devel@gnu.org>; Thu, 16 Jan 2014 20:45:06 +0100
Date: Thu, 16 Jan 2014 20:43:54 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-shell: Pass -no-pad to xorriso when building floppy images
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <20140116231353.7fbde35a@opensuse.site>
In-Reply-To: <20140116231353.7fbde35a@opensuse.site>
Message-Id: <27976457337021019265@scdbackup.webframe.org>
X-Provags-ID: V03:K0:RtwBA9HUvdF8Beis+GR3ApoBmH9sHoQOdsida0bls8grfQnahyS
	6gSP5xHKliActjS4Cal8fn2PusK8dWyDyO2I6/hOdNgIBokcs7rH9gKh0nDlDRjtJvPTm6O
	4HentB2ccnFoXYRlk2JNp6lMXJaybD0XAlPsdPfWcc1k0VdIAKXiRimp4aJC5hLDxbk00PO
	l0WWIp9qVXT4fYhS53pCA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 212.227.17.22
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Jan 2014 19:45:22 -0000

Hi,

> I think it is enough to say that everything after first "--" is passed
> onto xorriso. The fact that second "--" will enter native xorriso is
> documented in xorriso manual; anyone who would like to make use of this
> feature probably knows it.

This becomes quite confusing by the fact that even before the
first "--" the non-dashed arguments are interpreted as options
of xorriso's mkisofs emulation.
(I understand this from the interaction via ARGP_KEY_ARG
 between util/grub-mkrescue.c and grub-core/gnulib/argp-parse.c)

I would prefer to see a short mentioning that "--" has a special
meaning for the mkisofs emulation too, and that the first "--"
will not reach xorriso.


But again: Is this substantial change of user interface intentional ?

It makes the first "--" mandatory if any of xorriso's dashed
arguments shall be used. This demand is new and surprising.


Have a nice day :)

Thomas


