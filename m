Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHqEk-00056k-Lg
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 10:45:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45718)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jHqEg-00054F-LU
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:45:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jHqEe-0003eE-B0
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:45:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37961)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jHqEd-0003ae-Ve
 for grub-devel@gnu.org; Fri, 27 Mar 2020 10:45:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59538 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1068718AbgC0OpV (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 27 Mar 2020 15:45:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 27 Mar 2020 15:45:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: PGNet Dev <pgnet.dev@gmail.com>
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, pmenzel@molgen.mpg.de
Subject: Re: fs/ntfscomp.c:82:11: =?utf-8?Q?error?=
 =?utf-8?B?OiDigJhmbGfigJkgbWF5IGJlIHVzZQ==?= =?utf-8?Q?d?= uninitialized in
 this function [-Werror=maybe-uninitialized]
Message-ID: <20200327144519.cjmiftxrlaa47r4x@tomti.i.net-space.pl>
References: <bb19a213-63ee-3eb8-463c-3721f01f981d@gmail.com>
 <67da1ace-cfc0-ac9d-5f65-5aac2ba38ca2@molgen.mpg.de>
 <20200326103901.GA31860@mercury>
 <7c3d6f54-acd2-46a4-7f16-8a79a8309b47@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7c3d6f54-acd2-46a4-7f16-8a79a8309b47@gmail.com>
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
X-List-Received-Date: Fri, 27 Mar 2020 14:45:28 -0000

On Thu, Mar 26, 2020 at 04:10:05AM -0700, PGNet Dev wrote:
> On 3/26/20 1:39 AM, Paul Menzel wrote:
>
> > I am unable to reproduce this with
>
> 1st sanity re-check:
>
>
>
> I _am_ able to reproduce this consistently, with same error.
>
>
>
> I've tested now on multiple machines; not identical, but all similarly opensuse + GCC10 dev envs ...
>
>
>
>
> > Here is the code in question:
>
> snip
>
> > Why is it complaining complaining in line 82 and not 78, where `flg` is already accessed?
>
> On 3/26/20 3:39 AM, Michael Chang wrote:
> > Looking into build log, the build option seems to have been overridden
> > with CFLAGS settings like this.
> >
> > CFLAGS="-O3 -Wall -fstack-protector-strong -funwind-tables
> > -fasynchronous-unwind-tables -fmessage-length=0 -grecord-gcc-switches
> > -march=native -mtune=native"
> >
> > I'm not sure if -O3 is considered as supported  since that will result
> > in larger binaries we are striving to reduce all the time. Also the
> > optimization it brings would require careful review if we don't enable
> > it by default.
> >
> > In addition, -fstack-protector-strong breaks the build even harder with
> > a lot of __stack_chk_fail undefined symbol in the modules.
> >
> > If going with default build option, I also don't have this compliation
> > error.
>
>
> indeed.
>
> building with
>
> 	unset CC CPP
> +	unset LD CFLAGS CPPFLAGS CXXFLAGS
>
> 	./bootstrap
> 	./autogen.sh
>
> 	./configure \
> 	--prefix=/usr/local/grub-build-test
>
> 	make V=1
>
> completes without error, and installs,
>
>
> 	/usr/local/grub-build-test/bin/grub-mkrescue --version
> 		/usr/local/grub-build-test/bin/grub-mkrescue (GRUB) 2.05
>
>
> which I can certainly manage easily enough for local build.
>
> > If going with default build option
>
> _is_ a 'clear' env expected/recommended/required for a grub2 build?

You control your own build environment. So, if you add options which are
not supported by the GRUB then there is pretty good chance that the
build or generated output will fall apart at some point. However, if you
think a given compiler option should be supported by the GRUB or even
used by default please provide a patch with good explanation why we
should take it.

> if so, does this need to be handled at config time?

I am not sure what do you mean by that.

Daniel

