Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6Z74-00037Z-S3
	for mharc-grub-devel@gnu.org; Fri, 05 May 2017 05:01:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59845)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=2919ee2c3=Andrew.Cooper3@citrix.com>)
	id 1d6Z72-00036l-GR
	for grub-devel@gnu.org; Fri, 05 May 2017 05:01:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=2919ee2c3=Andrew.Cooper3@citrix.com>)
	id 1d6Z6y-0004tI-Gr
	for grub-devel@gnu.org; Fri, 05 May 2017 05:01:20 -0400
Received: from smtp.eu.citrix.com ([185.25.65.24]:17775)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <prvs=2919ee2c3=Andrew.Cooper3@citrix.com>)
	id 1d6Z6y-0004rw-7d
	for grub-devel@gnu.org; Fri, 05 May 2017 05:01:16 -0400
X-IronPort-AV: E=Sophos;i="5.38,291,1491264000"; d="scan'208";a="45479888"
Subject: Re: [Xen-devel] [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add
	xen_boot command support for aarch64
To: Fu Wei <fu.wei@linaro.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<680df766-68fa-4506-837b-48906594a6c2@citrix.com>
	<alpine.DEB.2.10.1705031346040.9240@sstabellini-ThinkPad-X260>
	<CADyBb7uqwpDZ_Fexd-Xuk1OKJMecYusrZXT1Cj-ciuPtgfrqsg@mail.gmail.com>
CC: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
	<grub-devel@gnu.org>, <arvidjaar@gmail.com>, Vladimir Serbinenko
	<phcoder@gmail.com>, <xen-devel@lists.xensource.com>, Jon Masters
	<jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>, Julien Grall
	<julien.grall@arm.com>, Linaro UEFI Mailman List
	<linaro-uefi@lists.linaro.org>
From: Andrew Cooper <andrew.cooper3@citrix.com>
Message-ID: <a510a4b0-c7d4-7a50-18b6-a170e1e208cc@citrix.com>
Date: Fri, 5 May 2017 10:01:09 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <CADyBb7uqwpDZ_Fexd-Xuk1OKJMecYusrZXT1Cj-ciuPtgfrqsg@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AMSPEX02CAS02.citrite.net (10.69.22.113) To
	AMSPEX02CL02.citrite.net (10.69.22.126)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 185.25.65.24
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
X-List-Received-Date: Fri, 05 May 2017 09:01:22 -0000

On 05/05/17 09:57, Fu Wei wrote:
> Hi Stefano,
>
> On 4 May 2017 at 04:53, Stefano Stabellini <sstabellini@kernel.org> wrote:
>> On Wed, 3 May 2017, Andrew Cooper wrote:
>>> On 02/05/17 08:06, fu.wei@linaro.org wrote:
>>>> From: Fu Wei <fu.wei@linaro.org>
>>>>
>>>> This patch adds the support of xen_boot command for aarch64:
>>>>     xen_hypervisor
>>>>     xen_module
>>>> These two commands are only for aarch64, since it has its own protocol and
>>>> commands to boot xen hypervisor and Dom0, but not multiboot.
>>>>
>>>> For other architectures, they are still using multiboot and module
>>>> commands.
>>>>
>>>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>> Sorry if I am jumping in late and asking awkward questions, but what is
>>> special about Xen/aarch64 here?  Why is it using a non-standard entry
>>> mechanism?
>> Multiboot is not available on ARM. The boot protocol we have on ARM is
>> FDT based:
>>
>> http://xenbits.xen.org/gitweb/?p=xen.git;a=blob;f=docs/misc/arm/device-tree/booting.txt
>>
>> We often refer to it as "multiboot for arm" but in fact it is not
>> related to the x86 multiboot in any way.
>>
>> In Grub, the two protocols (multiboot and
>> docs/misc/arm/device-tree/booting.txt) are kept clearly distinct
>> (55A687E5.4070106@gmail.com). Hence, the need for this patch.
> Exactly, great thanks for your explanation! :-)

So it really is an entirely custom Xen booting protocol.

It is unfortunate that this wasn't reviewed sensibly at the time (and
implemented in a project-neutral way), but it looks like the time to fix
that properly has long since passed.

~Andrew

