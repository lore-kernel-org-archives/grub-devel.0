Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h3mpq-0002XT-OS
	for mharc-grub-devel@gnu.org; Tue, 12 Mar 2019 15:13:10 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54876)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h3mpo-0002Td-LT
	for grub-devel@gnu.org; Tue, 12 Mar 2019 15:13:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h3mpn-0004Ly-Q0
	for grub-devel@gnu.org; Tue, 12 Mar 2019 15:13:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60502)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h3mpn-0004Hz-Bm
	for grub-devel@gnu.org; Tue, 12 Mar 2019 15:13:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35530 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1895095AbfCLTNC convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Tue, 12 Mar 2019 20:13:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 12 Mar 2019 20:12:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/2] Add new MSR modules (rdmsr/wrmsr)
Message-ID: <20190312191259.rzcrsknbqpwk7hj7@tomti.i.net-space.pl>
References: <20190308002637.31530-1-jesusdf@gmail.com>
	<20190308002637.31530-3-jesusdf@gmail.com>
	<20190308111415.mjmtt3qthoxswpuy@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190308111415.mjmtt3qthoxswpuy@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 12 Mar 2019 19:13:09 -0000

On Fri, Mar 08, 2019 at 12:14:15PM +0100, Daniel Kiper wrote:
> On Fri, Mar 08, 2019 at 01:26:37AM +0100, Jes=FAs Di=E9guez Fern=E1nd=
ez wrote:
> > In order to be able to read from and write to model-specific regist=
ers,
> > two new modules are added. They are i386 specific, as the cpuid mod=
ule.
> >
> > rdmsr module registers the command rdmsr that allows reading from a=
 MSR.
> > wrmsr module registers the command wrmsr that allows writing to a M=
SR.
> >
> > wrmsr module is disabled if UEFI secure boot is enabled.
> >
> > Please note that on SMP systems, interacting with a MSR that has a
> > scope per hardware thread, implies that the value only applies to
> > the particular cpu/core/thread that ran the command.
> >
> > Also, if you specify a reserved or unimplemented MSR address, it wi=
ll
> > cause a general protection exception (which is not currently being =
handled)
> > and the system will reboot.
> >
> > Signed-off-by: Jes=FAs Di=E9guez Fern=E1ndez <jesusdf@gmail.com>
>
> LGTM. Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> There are a few comments nitpicks which I fix before committing the p=
atches.
>
> If there are no objections I will commit the patches next week.
>
> Thank you for doing the work.

I had to tweak your patches because they broke build at least for coreb=
oot
and x86-64 UEFI. Now they are in.

Daniel

