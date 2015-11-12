Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZwvMz-0000VG-Cr
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2015 12:09:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZwvMr-0000Tx-Vh
	for grub-devel@gnu.org; Thu, 12 Nov 2015 12:09:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZwvMo-0002Op-OC
	for grub-devel@gnu.org; Thu, 12 Nov 2015 12:09:01 -0500
Received: from prv-mh.provo.novell.com ([137.65.248.74]:51712)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZwvMo-0002OU-HM
	for grub-devel@gnu.org; Thu, 12 Nov 2015 12:08:58 -0500
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Thu, 12 Nov 2015 10:08:56 -0700
Message-Id: <5644D5B702000078000B46A0@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Thu, 12 Nov 2015 10:08:55 -0700
From: "Jan Beulich" <JBeulich@suse.com>
To: "Andrei Borzenkov" <arvidjaar@gmail.com>
Subject: Re: [Xen-devel] Uniform commands for booting xen
References: <56449726.8090707@gmail.com>
	<5644C1F502000078000B455F@prv-mh.provo.novell.com>
	<5644C522.10302@gmail.com>
In-Reply-To: <5644C522.10302@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.248.74
Cc: phcoder@gmail.com, "xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 12 Nov 2015 17:09:08 -0000

>>> On 12.11.15 at 17:58, <arvidjaar=40gmail.com> wrote:
> 12.11.2015 18:44, Jan Beulich =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>>> On 12.11.15 at 14:41, <phcoder=40gmail.com> wrote:
>>> Hello, all. I=27d like to have set of commands that would boot xen on =
all
>>> platforms. I thought of following set:
>>>
>>> xen_hypervisor FILE XEN_OPTIONS
>>> xen_kernel FILE KERNEL_OPTIONS
>>> xen_initrd INITRD INITRD INITRD
>>> all initrds are concatenated.
>>> xen_xsm ???
>>
>> xen_ucode (and we might add more going forward). I don=27t see
>> why the multiboot mechanism (kernel plus any number of modules)
>> can=27t be used, without adding any Xen-specific directives.
>>
>=20
> Loader commands traditionally reflected underlying protocol. Using=20
> multiboot command in this case would be confusing as this is not=20
> multiboot.

Why would it not be multiboot?

Jan

