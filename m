Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h96pe-0003Kc-QP
	for mharc-grub-devel@gnu.org; Wed, 27 Mar 2019 07:34:58 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58558)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h96pd-0003JV-3V
	for grub-devel@gnu.org; Wed, 27 Mar 2019 07:34:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h96pb-0002id-Mu
	for grub-devel@gnu.org; Wed, 27 Mar 2019 07:34:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60511)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h96pa-0002ht-Ip
	for grub-devel@gnu.org; Wed, 27 Mar 2019 07:34:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34020 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900959AbfC0Leu convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 27 Mar 2019 12:34:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 27 Mar 2019 12:34:48 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	=?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Subject: Re: [PATCH v2] msr: Rearrange return values.
Message-ID: <20190327113448.76kihnz4dc4zc5du@tomti.i.net-space.pl>
References: <20190325183729.14884-1-jesusdf@gmail.com>
	<20190326113051.54g6pmft6gwddhfr@tomti.i.net-space.pl>
	<20190326114019.n75dtloybkju2wzp@tomti.i.net-space.pl>
	<758B2B96-2E06-4050-8D17-2F379E700C6B@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <758B2B96-2E06-4050-8D17-2F379E700C6B@oracle.com>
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
X-List-Received-Date: Wed, 27 Mar 2019 11:34:58 -0000

On Tue, Mar 26, 2019 at 06:42:01PM -0600, Eric Snowberg wrote:
> > On Mar 26, 2019, at 5:40 AM, Daniel Kiper <dkiper@net-space.pl> wro=
te:
> > On Tue, Mar 26, 2019 at 12:30:51PM +0100, Daniel Kiper wrote:
> >> CC-ing Eric.
> >>
> >> On Mon, Mar 25, 2019 at 07:37:29PM +0100, Jes=FAs Di=E9guez Fern=E1=
ndez wrote:
> >>> Rearrange return values in the function declaration of rdmsr.h an=
d wrmsr.h.
> >>
> >> The most important thing here is extern drop. By the way we do cle=
anup.
> >> Anyway, I can fix the commit message before push if you do not obj=
ect.
> >> So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > Err... Forgot to CC Eric. So, again this time with Eric address.
> > Eric, could you test this patch?
> >
>
> The V1 patch compiles and builds fine.
>
> I see compile errors with the V2 patch on OL7.6:
>
> In file included from commands/i386/rdmsr.c:29:0:
> ../include/grub/i386/rdmsr.h:28:1: error: no previous prototype for _=
grub_msr_read_ [-Werror=3Dmissing-prototypes]
>  grub_msr_read (grub_uint32_t msr_id)
>  ^
> In file included from commands/i386/wrmsr.c:29:0:
> ../include/grub/i386/wrmsr.h:28:1: error: no previous prototype for _=
grub_msr_write_ [-Werror=3Dmissing-prototypes]
>  grub_msr_write (grub_uint32_t msr_id, grub_uint64_t msr_value)
>  ^
> cc1: all warnings being treated as errors
> cc1: all warnings being treated as errors

Hmmm... That looks strange. Will take closer look at it.

Daniel

