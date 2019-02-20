Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwYZn-0006RY-JE
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2019 15:34:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40075)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwYZm-0006R4-1G
	for grub-devel@gnu.org; Wed, 20 Feb 2019 15:34:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gwYZl-0002Vj-3J
	for grub-devel@gnu.org; Wed, 20 Feb 2019 15:34:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49393)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gwYZk-0002Tf-L2
	for grub-devel@gnu.org; Wed, 20 Feb 2019 15:34:40 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:32918 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1896851AbfBTUee (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 20 Feb 2019 21:34:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 20 Feb 2019 21:34:32 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, "rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>, schwab@suse.de,
	"greentime @ andestech . com" <greentime@andestech.com>,
	leif.lindholm@linaro.org, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>, Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v6 09/11] RISC-V: Add libgcc helpers for clz
Message-ID: <20190220203432.goafg4du7nq46k6m@tomti.i.net-space.pl>
References: <20190212103108.56963-1-agraf@suse.de>
	<20190212103108.56963-10-agraf@suse.de>
	<20190218195528.kfifazvs5fzjxyrt@tomti.i.net-space.pl>
	<d65442c9-493d-8366-13cd-fbce02135c7d@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d65442c9-493d-8366-13cd-fbce02135c7d@suse.de>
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
X-List-Received-Date: Wed, 20 Feb 2019 20:34:43 -0000

On Tue, Feb 19, 2019 at 02:26:04PM +0100, Alexander Graf wrote:
> On 02/18/2019 08:55 PM, Daniel Kiper wrote:
> > On Tue, Feb 12, 2019 at 11:31:06AM +0100, Alexander Graf wrote:
> > > Gcc may decide it wants to call helper functions to execute clz. Provide
> > Do we know when it happens? Could we add that to the commit message?
>
> Uh, on bitfield operations? I don't know - gcc just does it.

OK, let's ignore it.

> > > them in our own copy of libgcc.
> > >
> > > Signed-off-by: Alexander Graf <agraf@suse.de>
> > > ---
> > >   grub-core/kern/compiler-rt.c | 42 ++++++++++++++++++++++++++++++++++++++++++
> > >   include/grub/compiler-rt.h   |  7 +++++++
> > >   2 files changed, 49 insertions(+)
> > >
> > > diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt.c
> > > index 5cfcb3907..404902119 100644
> > > --- a/grub-core/kern/compiler-rt.c
> > > +++ b/grub-core/kern/compiler-rt.c
> > > @@ -417,3 +417,45 @@ __aeabi_llsl (grub_uint64_t u, int b)
> > >     __attribute__ ((alias ("__ashldi3")));
> > >
> > >   #endif
> > > +
> > > +#ifdef __riscv
> > > +
> > > +/* Based on libgcc from gcc suite.  */
> > > +int
> > > +__clzsi2 (grub_uint32_t val)
> > > +{
> > > +  int i = 32;
> > > +  int j = 16;
> > > +  int temp;
> > > +
> > > +  for (; j; j >>= 1)
> > > +    {
> > > +      if ((temp = val) >> j)
> > > +        {
> > > +          if (j == 1)
> > > +            {
> > > +              return (i - 2);
> > > +            }
> > > +          else
> > > +            {
> > > +              i -= j;
> > > +              val = temp;
> > > +            }
> > > +        }
> > > +    }
> > > +  return (i - val);
> > > +}
> > > +
> > > +int
> > > +__clzdi2 (grub_uint64_t val)
> > > +{
> > > +  if (val >> 32)
> > > +    {
> > > +      return __clzsi2 (val >> 32);
> > > +    }
> > > +  else
> > > +    {
> > > +      return __clzsi2 (val) + 32;
> > > +    }
> > > +}
> > I assume that __clzsi2() and __clzdi2() are exact copies from libgcc.
> > If no then I have an itching to drop redundant curly braces.
>
> Yes, copied from libgcc.

Then Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

