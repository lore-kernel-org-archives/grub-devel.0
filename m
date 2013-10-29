Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vb4fX-0004Mg-Ia
	for mharc-grub-devel@gnu.org; Tue, 29 Oct 2013 04:28:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39354)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Vb4fO-0004Lm-PK
	for grub-devel@gnu.org; Tue, 29 Oct 2013 04:28:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Vb4fI-0003ap-PD
	for grub-devel@gnu.org; Tue, 29 Oct 2013 04:28:46 -0400
Received: from nat28.tlf.novell.com ([130.57.49.28]:42304)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Vb4fI-0003ab-Fb
	for grub-devel@gnu.org; Tue, 29 Oct 2013 04:28:40 -0400
Received: from EMEA1-MTA by nat28.tlf.novell.com
	with Novell_GroupWise; Tue, 29 Oct 2013 08:28:39 +0000
Message-Id: <526F7FC402000078000FD7BA@nat28.tlf.novell.com>
X-Mailer: Novell GroupWise Internet Agent 12.0.2 
Date: Tue, 29 Oct 2013 08:28:36 +0000
From: "Jan Beulich" <JBeulich@suse.com>
To: "=?UTF-8?Q?Vladimir=20'=CF=86-coder/phcoder'=20Serbinenko?="
	<phcoder@gmail.com>
Subject: Re: EFI and multiboot2 devlopment work for Xen
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<526599A8.9090501@gmail.com> <52663D54.2020800@gmail.com>
	<20131028162603.GA4716@phenom.dumpdata.com> <526EA686.70008@gmail.com>
In-Reply-To: <526EA686.70008@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 130.57.49.28
Cc: The development of GNU GRUB <grub-devel@gnu.org>, keir@xen.org,
	david.woodhouse@intel.com, stefano.stabellini@eu.citrix.com,
	Daniel Kiper <daniel.kiper@oracle.com>,
	linux-kernel@vger.kernel.org, xen-devel@lists.xen.org,
	seth.goldberg@oracle.com, ross.philipson@citrix.com,
	boris.ostrovsky@oracle.com, richard.l.maliszewski@intel.com,
	ian.campbell@citrix.com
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
X-List-Received-Date: Tue, 29 Oct 2013 08:28:52 -0000

>>> On 28.10.13 at 19:01, Vladimir 'f-coder/phcoder' Serbinenko<phcoder@gma=
il.com> wrote:
>>>> Will a multiboot2 tag with whole EFI memory map solve your problem?
>>> I added such a tag in documentation and wrote a patch for it (attached)=
.
>>> Awaiting for someone to test it to commit
>>=20
>> Great! I think from Xen perspective we first need to have Xen be able
>> to understand multiboot2 - that is something Daniel had been working =
on.
>> I will let Daniel talk more about it.
>>=20
>> Seth, would you have any time to test the patch against Solaris to
>> make sure it works?
>>=20
> I've committed that patch. BTW do you want protected mode or long mode
> entry point for x86_64 variant? Currently it's protected mode but I
> planned to add long mode possibility but it wasn't a priority.

32-bit protected mode is obviously the more consistent model
with multiboot1. But since we'll want to avoid switching back to
real mode when booted from UEFI, long mode would certainly
be an option too (just that the code paths would need to
diverge more).

Jan


