Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZFmIo-0001b0-1n
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2015 12:46:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44146)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=63240c440=Ian.Campbell@citrix.com>)
	id 1ZFmIl-0001Zx-Hw
	for grub-devel@gnu.org; Thu, 16 Jul 2015 12:46:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=63240c440=Ian.Campbell@citrix.com>)
	id 1ZFmIf-0002Sk-OQ
	for grub-devel@gnu.org; Thu, 16 Jul 2015 12:46:27 -0400
Received: from smtp.citrix.com ([66.165.176.89]:62143)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=63240c440=Ian.Campbell@citrix.com>)
	id 1ZFmIf-0002SW-Jc
	for grub-devel@gnu.org; Thu, 16 Jul 2015 12:46:21 -0400
X-IronPort-AV: E=Sophos;i="5.15,488,1432598400"; d="scan'208";a="281679056"
Message-ID: <1437065172.32371.261.camel@citrix.com>
Subject: Re: [PATCH v2 1/3] arm64: Add Xen boot support file
From: Ian Campbell <ian.campbell@citrix.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
Date: Thu, 16 Jul 2015 17:46:12 +0100
In-Reply-To: <55A687E5.4070106@gmail.com>
References: <=fu.wei@linaro.org>
	<1436777640-31871-1-git-send-email-fu.wei@linaro.org>
	<1436777640-31871-2-git-send-email-fu.wei@linaro.org>
	<55A687E5.4070106@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.12.9-1+b1 
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: grub-devel@gnu.org, xen-devel@lists.xensource.com,
	stefano.stabellini@eu.citrix.com, arvidjaar@gmail.com,
	jcm@redhat.com, leif.lindholm@linaro.org, ryan.harkin@linaro.org,
	linaro-uefi@lists.linaro.org, fu.wei@linaro.org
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
X-List-Received-Date: Thu, 16 Jul 2015 16:46:29 -0000

On Wed, 2015-07-15 at 18:18 +0200, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
wrote:
> On 13.07.2015 10:53, fu.wei@linaro.org wrote:
> > From: Fu Wei <fu.wei@linaro.org>
> >=20
> > This patch adds Xen boot support file:
> > grub-core/loader/arm64/xen_boot.c
> > include/grub/arm64/xen_boot.h
> >=20
> > This patch also adds commands register code and hearder file into
> > grub-core/loader/arm64/linux.c
> >=20
> >   - This adds support for the Xen boot on ARM specification for arm64.
> >   - The implementation for Xen is following  <Multiboot on ARM Specific=
ation>:
> >       http://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions/M=
ultiboot
> Please don't refer to this protocol as multiboot anywhere in grub or
> around because it's NOT multiboot and we don't want to confuse those 2
> protocols.

That's fair enough, my hope was that the docs and communal knowledge
about how to write a grub.cfg for Xen x86/multiboot could remain
unchanged for Xen on arm (e.g. by using the same multiboot1 command
names, which surely won't be reused on arm), but I can see why you would
object to that and updating 20_linux_xen to DTRT on both arches solves
the majority of that concern.

WRT to what to call it instead: I did try and design it[0] to not be Xen
specific, so it would be nice to avoid making it so in the command names
if possible. I suspect this may lead to a certain amount of
bikeshedding, if so we should just call it something Xen specific and
move on I think.

For a non-Xen specific name how about "fbm -- fdt boot module" protocol
and associated commands fbm_kernel + fbm_module?

Ian.

[0]
http://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions/Multiboot


