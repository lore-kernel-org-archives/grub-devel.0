Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gzerf-0004f9-86
	for mharc-grub-devel@gnu.org; Fri, 01 Mar 2019 04:53:59 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41396)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1gzerd-0004dx-56
	for grub-devel@gnu.org; Fri, 01 Mar 2019 04:53:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1gzerc-0003sy-DQ
	for grub-devel@gnu.org; Fri, 01 Mar 2019 04:53:57 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:47608)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1gzerc-0003rw-6n
	for grub-devel@gnu.org; Fri, 01 Mar 2019 04:53:56 -0500
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1gzerZ-0001sd-GV; Fri, 01 Mar 2019 09:53:53 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1gzerX-0001uC-3l; Fri, 01 Mar 2019 09:53:51 +0000
Date: Fri, 1 Mar 2019 09:53:51 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "922741-forwarded@bugs.debian.org" <922741-forwarded@bugs.debian.org>,
	George Caswell <tetsujin@scope-eye.net>
Subject: Re: [PATCH] util: Detect more I/O errors
Message-ID: <20190301095351.t6vp5qgfr36526ho@riva.ucam.org>
References: <155065044692.1778.10181739878482866355.reportbug@frontier>
	<20190227091008.ley2ngnc5lbvr4ox@riva.ucam.org>
	<AT5PR8401MB1169AD85523DD7656ADA06DBAB750@AT5PR8401MB1169.NAMPRD84.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AT5PR8401MB1169AD85523DD7656ADA06DBAB750@AT5PR8401MB1169.NAMPRD84.PROD.OUTLOOK.COM>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Fri, 01 Mar 2019 09:53:58 -0000

On Thu, Feb 28, 2019 at 04:32:44PM +0000, Elliott, Robert (Persistent Memory) wrote:
> > -----Original Message-----
> > From: Grub-devel <grub-devel-bounces+elliott=hpe.com@gnu.org> On
> > Behalf Of Colin Watson
> ...
> > -void
> > +int
> >  grub_util_file_sync (FILE *f)
> >  {
> > -  fflush (f);
> > +  if (fflush (f) != 0)
> > +    return -1;
> >    if (!allow_fd_syncs)
> > -    return;
> > -  fsync (fileno (f));
> > +    return 0;
> > +  return fsync (fileno (f));
> >  }
> 
> Since that's just returning -1 for an error (both for fflush and fsync),
> not errno which contains the reason for the error...
> 
> > diff --git a/util/editenv.c b/util/editenv.c
> > index c6f8d2298..eb2d0c03a 100644
> > --- a/util/editenv.c
> > +++ b/util/editenv.c
> > @@ -55,7 +55,8 @@ grub_util_create_envblk_file (const char *name)
> >  		     strerror (errno));
> > 
> > 
> > -  grub_util_file_sync (fp);
> > +  if (grub_util_file_sync (fp) < 0)
> > +    grub_util_error (_("cannot sync `%s': %s"), namenew, strerror
> > (errno));
> 
> callers like this will interpret the -1 as EPERM, which isn't the
> true reason.

No, this is a mistaken analysis.  The code you're quoting passes errno
to strerror when rendering the error message, *not* the return code of
grub_util_file_sync.  It is therefore not possible for it to
misinterpret -1 as EPERM.  The same holds for all similar call sites in
my patch.  (In any case, the value of EPERM is typically 1, not -1; you
may be thinking of the kernel practice of returning -errno, which is not
common in userspace code.)

The pattern I've followed for grub_util_file_sync and other similar
functions is the commonplace one used by many C library functions: it
either returns 0, or it returns some other value (in this case -1) and
sets errno to indicate the error.  It is of course necessary to ensure
that it only returns -1 when something has already set errno, but I
believe that's the case throughout my patch.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

