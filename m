Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1essbi-0003hV-E9
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2018 11:04:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49798)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1essbf-0003gt-KK
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:04:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1essbb-0004oz-Lx
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:04:55 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:38590)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1essbb-0004oR-AM
	for grub-devel@gnu.org; Mon, 05 Mar 2018 11:04:51 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1830238AbeCEQEq (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 5 Mar 2018 17:04:46 +0100
Date: Mon, 5 Mar 2018 17:04:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: glaubitz@physik.fu-berlin.de
Cc: 891773@bugs.debian.org, grub-devel@gnu.org,
	eric.snowberg@oracle.com
Subject: Re: [PATCH] ieee1275: Fix crash in of_path_of_nvme when of_path is
	empty
Message-ID: <20180305160445.GB27749@router-fw-old.local.net-space.pl>
References: <20180301223453.28642-1-glaubitz@physik.fu-berlin.de>
	<20180301223453.28642-2-glaubitz@physik.fu-berlin.de>
	<716E9371-2418-4766-A562-B6163006CEE7@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <716E9371-2418-4766-A562-B6163006CEE7@oracle.com>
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
X-List-Received-Date: Mon, 05 Mar 2018 16:04:56 -0000

On Thu, Mar 01, 2018 at 08:10:10PM -0700, Eric Snowberg wrote:
> > On Mar 1, 2018, at 3:34 PM, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:
> >
> > The of_path_of_nvme function (commit 2391d57, ieee1275: add nvme
> > support within ofpath) introduced a functional regression:
> >
> > On systems which are not based on Open Firmware but have at
> > least one NVME device, find_obppath will return NULL and thus
> > trying to append the disk name to of_path will result in a
> > crash.
> >
> > The proper behavior of of_path_of_nvme is, however, to just
> > return NULL in such cases, like other users of find_obppath,
> > such as of_path_of_scsi.
> >
> > Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> > ---
> > grub-core/osdep/linux/ofpath.c | 5 ++++-
> > 1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/osdep/linux/ofpath.c b/grub-core/osdep/linux/ofpath.c
> > index 1c30e7233..61806212e 100644
> > --- a/grub-core/osdep/linux/ofpath.c
> > +++ b/grub-core/osdep/linux/ofpath.c
> > @@ -389,8 +389,11 @@ of_path_of_nvme(const char *sys_devname __attribute__((unused)),
> >     }
> >
> >   of_path = find_obppath (sysfs_path);
> > +
> > +  if (of_path)
> > +    strcat (of_path, disk);
> > +
> >   free (sysfs_path);
> > -  strcat (of_path, disk);
> >   return of_path;
> > }
> >
> > --
> > 2.16.2
>
> Reviewed-by: Eric Snowberg <eric.snowberg@oracle.com>

Applied. Please CC me next time.

Daniel

