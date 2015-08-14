Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZQBpO-0006DL-3V
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2015 06:03:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50880)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZQBpK-00069h-UU
	for grub-devel@gnu.org; Fri, 14 Aug 2015 06:03:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZQBpH-0001jX-2c
	for grub-devel@gnu.org; Fri, 14 Aug 2015 06:03:06 -0400
Received: from prv-mh.provo.novell.com ([137.65.248.74]:42102)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZQBpG-0001ii-Rf
	for grub-devel@gnu.org; Fri, 14 Aug 2015 06:03:02 -0400
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Fri, 14 Aug 2015 04:03:00 -0600
Message-Id: <55CDD8F4020000780009AF3C@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Fri, 14 Aug 2015 04:03:00 -0600
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>,
	"Konrad Rzeszutek Wilk" <konrad.wilk@oracle.com>
Subject: Re: [Xen-devel] [PATCH v2 08/23] x86: add multiboot2 protocol support
References: <1437402558-7313-1-git-send-email-daniel.kiper@oracle.com>
	<1437402558-7313-9-git-send-email-daniel.kiper@oracle.com>
	<20150810191747.GE13576@l.oracle.com>
	<20150813192212.GI3503@olila.local.net-space.pl>
In-Reply-To: <20150813192212.GI3503@olila.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.248.74
Cc: Juergen Gross <JGross@suse.com>, grub-devel@gnu.org, wei.liu2@citrix.com,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	andrew.cooper3@citrix.com, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, phcoder@gmail.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	keir@xen.org, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Fri, 14 Aug 2015 10:03:08 -0000

>>> On 13.08.15 at 21:22, <daniel.kiper@oracle.com> wrote:
> On Mon, Aug 10, 2015 at 03:17:48PM -0400, Konrad Rzeszutek Wilk wrote:
>> On Mon, Jul 20, 2015 at 04:29:03PM +0200, Daniel Kiper wrote:
>> > @@ -34,6 +57,42 @@ multiboot1_header_start:       /*** MULTIBOOT1 =
HEADER ****/
>> >          .long   -(MULTIBOOT_HEADER_MAGIC + MULTIBOOT_HEADER_FLAGS)
>> >  multiboot1_header_end:
>> >
>> > +/*** MULTIBOOT2 HEADER ****/
>> > +/* Some ideas are taken from grub-2.00/grub-core/tests/boot/kernel-i3=
86.S file. */
>> > +        .align  MULTIBOOT2_HEADER_ALIGN
>> > +
>> > +.Lmultiboot2_header:
>>
>> How come you use .L? It makes this hidden while the multiboot1 headers
>> are visible? Makes it a bit harder to see the contents of this under
>> an debugger.
>=20
> Good point. IIRC, Jan asked about that. I will remove .L if he does =
not=20
> object.

For this particular one I think it's okay to drop the .L, but generally
I'd like to see .L used more widely for any auxiliary labels (i.e. only
"main" labels - function entry points and data objects - should have
their labels present in the final symbol table).

Jan


