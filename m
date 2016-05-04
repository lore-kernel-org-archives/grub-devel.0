Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1axv9P-0003VJ-Un
	for mharc-grub-devel@gnu.org; Wed, 04 May 2016 07:39:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42121)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1axv9H-0003HF-Gg
	for grub-devel@gnu.org; Wed, 04 May 2016 07:39:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1axv8w-0004dW-Np
	for grub-devel@gnu.org; Wed, 04 May 2016 07:39:18 -0400
Received: from eru.sfritsch.de ([188.40.99.202]:55494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1axv8w-0004Xr-I9
	for grub-devel@gnu.org; Wed, 04 May 2016 07:39:02 -0400
Date: Wed, 4 May 2016 13:38:46 +0200 (CEST)
From: Stefan Fritsch <sf@sfritsch.de>
X-X-Sender: stf@eru.sfritsch.de
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Implement checksum verification for gunzip
In-Reply-To: <5728D67F.2010208@gmail.com>
Message-ID: <alpine.DEB.2.11.1605041337310.18623@eru.sfritsch.de>
References: <alpine.DEB.2.11.1605011429120.4698@eru.sfritsch.de>
	<5728D67F.2010208@gmail.com>
User-Agent: Alpine 2.11 (DEB 23 2013-08-11)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="683461219-1443714433-1462361926=:18623"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.40.99.202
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
X-List-Received-Date: Wed, 04 May 2016 11:39:29 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--683461219-1443714433-1462361926=:18623
Content-Type: TEXT/PLAIN; charset=utf-8
Content-Transfer-Encoding: 8BIT

On Tue, 3 May 2016, Andrei Borzenkov wrote:

> 01.05.2016 15:32, Stefan Fritsch пишет:
> > This implements the crc32 check for the gzip format. Support for zlib's
> > adler checksum is not included, yet.
> >     
> 
> That looks fine, but it is something for post 2.02. Ping if it gets forgot.

Sure.

> > diff --git a/contrib/grub2/grub-core/io/gzio.c b/contrib/grub2/grub-core/io/gzio.c
> > index 0f2ea6b..432f0aa 100644
> > --- a/contrib/grub2/grub-core/io/gzio.c
> > +++ b/contrib/grub2/grub-core/io/gzio.c
> > @@ -43,6 +43,7 @@
> >  #include <grub/dl.h>
> >  #include <grub/deflate.h>
> >  #include <grub/i18n.h>
> > +#include <grub/crypto.h>
> >  
> >  GRUB_MOD_LICENSE ("GPLv3+");
> >  
> > @@ -94,6 +95,14 @@ struct grub_gzio
> >    struct huft *tl;
> >    /* The distance code table.  */
> >    struct huft *td;
> > +  /* The checksum algorithm */
> > +  const gcry_md_spec_t *hdesc;
> 
> Are different algorithms possible?
> 

Yes. The struct is shared by zlib and gzip, and zlib uses adler instead of 
crc32.

Cheers,
Stefan
--683461219-1443714433-1462361926=:18623--

