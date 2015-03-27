Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YbVL8-0005uK-T2
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2015 10:34:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbVL7-0005uD-2M
	for grub-devel@gnu.org; Fri, 27 Mar 2015 10:34:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbVL2-00074S-6c
	for grub-devel@gnu.org; Fri, 27 Mar 2015 10:34:25 -0400
Received: from mail.emea.novell.com ([130.57.118.101]:42483)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbVL1-00073r-Un
	for grub-devel@gnu.org; Fri, 27 Mar 2015 10:34:20 -0400
Received: from EMEA1-MTA by mail.emea.novell.com
	with Novell_GroupWise; Fri, 27 Mar 2015 14:34:18 +0000
Message-Id: <5515787C020000780006EA96@mail.emea.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Fri, 27 Mar 2015 14:34:19 +0000
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH 18/18] x86: add multiboot2 protocol support for EFI
	platforms
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<1422640462-28103-19-git-send-email-daniel.kiper@oracle.com>
	<550810B1020000780006AA3A@mail.emea.novell.com>
	<20150327130652.GM8294@olila.local.net-space.pl>
	<55156AF0020000780006E92B@mail.emea.novell.com>
	<20150327142626.GP8294@olila.local.net-space.pl>
In-Reply-To: <20150327142626.GP8294@olila.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 130.57.118.101
Cc: Juergen Gross <JGross@suse.com>, grub-devel@gnu.org, keir@xen.org,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	andrew.cooper3@citrix.com, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, phcoder@gmail.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Fri, 27 Mar 2015 14:34:26 -0000

>>> On 27.03.15 at 15:26, <daniel.kiper@oracle.com> wrote:
> On Fri, Mar 27, 2015 at 01:36:32PM +0000, Jan Beulich wrote:
>> >>> On 27.03.15 at 14:06, <daniel.kiper@oracle.com> wrote:
>> > On Tue, Mar 17, 2015 at 10:32:01AM +0000, Jan Beulich wrote:
>> >> >>> On 30.01.15 at 18:54, <daniel.kiper@oracle.com> wrote:
>> >> > +        /* Skip Multiboot2 information fixed part */
>> >> > +        lea     MB2_fixed_sizeof(%ebx),%ecx
>> >>
>> >> Let's please not add more assumptions than necessary about stuff
>> >> being below 4G.
>> >
>> > I am not sure what do you mean by that.
>>
>> See the 32-bit register used for addressing here (and in many more
>> places)?
>=20
> This is what I expected but I was confused because you were referring =
only
> here to this problem. Anyway, is it possible to do this in different =
way?
> Should we care if image is always loaded at 0x100000 right now? Even =
with
> Xen early boot code being relocatable loader could not load image higher
> than 0xffffffff - 14 MiB.

I don't understand what you're alluding to. Just use 64-bit registers
for memory accesses and LEAs, and be done. This will result in smaller
code as a benefit.

Jan


