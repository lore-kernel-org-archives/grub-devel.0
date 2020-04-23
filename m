Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRZOb-00033I-LO
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2020 06:47:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35548)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRZOQ-00031L-TZ
 for grub-devel@gnu.org; Thu, 23 Apr 2020 06:47:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRZOP-0005rV-2t
 for grub-devel@gnu.org; Thu, 23 Apr 2020 06:47:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:57410)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jRZON-0005r9-Jv
 for grub-devel@gnu.org; Thu, 23 Apr 2020 06:47:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52202 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1949749AbgDWKIj (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 23 Apr 2020 12:08:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 23 Apr 2020 12:08:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gitignore: Add a few forgotten files
Message-ID: <20200423100837.jllsb57rjitmd2xl@tomti.i.net-space.pl>
References: <20200422194439.320988-1-hun@n-dimensional.de>
 <2acfbf19-fab9-65ce-2c64-65bc9376812f@physik.fu-berlin.de>
 <20200422223135.158a21da@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200422223135.158a21da@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/23 06:47:34
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Thu, 23 Apr 2020 10:47:43 -0000

On Wed, Apr 22, 2020 at 10:31:35PM +0200, Hans Ulrich Niedermann wrote:
> On Wed, 22 Apr 2020 21:54:14 +0200
> John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:
>
> > On 4/22/20 9:44 PM, Hans Ulrich Niedermann wrote:
> > > Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
> > > ---
> > >  .gitignore | 3 +++
> > >  1 file changed, 3 insertions(+)
> > >
> > > diff --git a/.gitignore b/.gitignore
> > > index 819cd185d..149b3713a 100644
> > > --- a/.gitignore
> > > +++ b/.gitignore
> > > @@ -3,6 +3,7 @@
> > >  10_*
> > >  20_linux_xen
> > >  30_os-prober
> > > +/30_uefi-firmware
> > >  40_custom
> > >  41_custom
> > >  *.1
> > > @@ -18,6 +19,7 @@ build-grub-gen-asciih
> > >  build-grub-gen-widthspec
> > >  build-grub-mkfont
> > >  cdboot_test
> > > +/ChangeLog
> > >  cmp_test
> > >  config.cache
> > >  config.guess
> > > @@ -31,6 +33,7 @@ configure
> > >  core_compress_test
> > >  DISTLIST
> > >  docs/*.info
> > > +/docs/*.info-*
> > >  docs/stamp-vti
> > >  docs/version.texi
> > >  ehci_test
> >
> > What's with the preceding slash in the filenames? Is it really
> > "/30_uefi-firmware"?
>
> Yes.
>
> If a ".gitignore" file contains
>
>     /ChangeLog
>
> then git will only ignore a file named "ChangeLog" located in the same
> directory where the .gitignore file is, i.e. a file like
> "subdir/ChangeLog" will not match.
>
> If a ".gitignore" file contains
>
>     Makefile
>
> then git will ignore all files named Makefile located in the same
> directory where the .gitignore file is _and_in_all_of_its_subdirs_.
>
> The files I want to ignore are created in just one specific
> (sub)directory, so I want to ignore those files only in their
> respective (sub)directory. Ignoring other files located in some other
> directory just because they happen to have the same name does not make
> sense and would be a mistake.
>
> Of course, this means it would make most sense to actually change most
> lines in .gitignore to start with "/", but I just wanted to _add_ a few
> forgotten files here without rewriting everything from scratch, but
> without copying the mistakes of the existing lines to the newly added
> lines.

I have checked the .gitignore file and it looks like complete mess. So,
if you touch this file I would like to ask you to do some cleanups.
First of all group all entries with "/" and without it in separate
groups (one empty line separator is OK; I think that entries with "/"
should land in first group but I am not strongly tied to that). This
should go into patch one. Then sort both groups alphabetically (second
patch). And at the end add your entries into relevant groups (third
patch or four one if you do next). If you could identify which currently
existing entries have "/" missing and add it that would be perfect
(third patch).

And some more hints. If you post more than one patch please create cover
letter (git send-email --compose ...). Please create new thread for new
patchset and do not attach it to the existing threads. If you need to
repost the patches please repost whole series as new thread instead of
individual patches. Though I will review patches posted up until now.

Daniel

