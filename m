Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hH4gg-0005iX-IY
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2019 06:54:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43131)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hH4ge-0005iO-Sc
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:54:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hH4gd-00073m-Oi
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:54:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:48988)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hH4gd-00071t-Dt
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:54:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43654 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1904114AbfDRKy3 convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Thu, 18 Apr 2019 12:54:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 18 Apr 2019 12:54:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB fails to load kernel on linux-sparc64
Message-ID: <20190418105425.wzalofbuqzuadz2w@tomti.i.net-space.pl>
References: <b8c6749b-acec-d290-72aa-1996e0d0d200@physik.fu-berlin.de>
	<29D460D6-FD5B-43ED-928A-8225056DB640@oracle.com>
	<3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
	<CAEaD8JOZV-F7jVtKKhUa4bqKw4G4tC+7tZ1jp+trKr21YvgE=w@mail.gmail.com>
	<bb10d0ff-86ef-0726-b029-55853c56ee7d@physik.fu-berlin.de>
	<9de6ffd2-8f1e-763c-023b-336ebf61aa73@physik.fu-berlin.de>
	<82FC619C-0A07-4C64-A5BC-B4FF088E914B@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <82FC619C-0A07-4C64-A5BC-B4FF088E914B@oracle.com>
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
X-List-Received-Date: Thu, 18 Apr 2019 10:54:38 -0000

On Wed, Apr 17, 2019 at 11:43:01AM -0600, Eric Snowberg wrote:
> > On Apr 17, 2019, at 3:40 AM, John Paul Adrian Glaubitz <glaubitz@ph=
ysik.fu-berlin.de> wrote:
> > On 4/17/19 11:34 AM, John Paul Adrian Glaubitz wrote:
> >> Going to decompress the kernel now and see if that helps. I'm just=
 surprised
> >> that GRUB supposedly doesn't support compressed kernels on sparc64=
 when
> >> we have used that before with 2.02.
> >
> > Okay, the uncompressed kernel works. Guess it was just pure luck th=
at it
> > worked with the compressed one in the past.
>
> I don=E2=80=99t know the history behind the compression limitation, i=
t was
> documented as a platform limitation before I started using GRUB on
> SPARC64.  It may be related to the hardcoded 2M heap.  In the past
> I=E2=80=99ve bumped it up and had better results with other things. Y=
ou could
> try increasing it in: grub-core/kern/ieee1275/init.c (line 156) and
> see if it resolves your problem. I don=E2=80=99t know the impact a ch=
ange like
> this would cause to older platforms or if the maintainers would accep=
t
> such a change.

I will be happy if somebody fixes this decompression issue and makes
GRUB working with compressed kernels on SPARC platforms. However,
relevant fix has to be tested on various SPARC machines. Though even
then I am not convinced to treat this as a release material. Until you
convince me that I should...

Daniel

