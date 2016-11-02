Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c1wbz-0007uw-EP
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2016 10:33:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54067)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c1wbx-0007uf-BW
	for grub-devel@gnu.org; Wed, 02 Nov 2016 10:33:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c1wbs-0005ue-Et
	for grub-devel@gnu.org; Wed, 02 Nov 2016 10:33:53 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56709)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c1wbs-0005uQ-3n
	for grub-devel@gnu.org; Wed, 02 Nov 2016 10:33:48 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1654422AbcKBObv (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 2 Nov 2016 15:31:51 +0100
Date: Wed, 2 Nov 2016 15:31:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: arvidjaar@gmail.com
Subject: Re: [RFD] match kernel and modules at run time
Message-ID: <20161102143151.GB21819@router-fw-old.local.net-space.pl>
References: <da42e042-7658-b480-4cc6-a9f217cb6e72@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <da42e042-7658-b480-4cc6-a9f217cb6e72@gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Wed, 02 Nov 2016 14:33:54 -0000

On Sat, Oct 29, 2016 at 09:54:24AM +0300, Andrei Borzenkov wrote:
> Distributions are usually using some distro-specific means to record
> bootloader location for future updates (like debconf,
> /etc/default/grub_installdevice or similar). Unfortunately those means
> are not widely known; but it is very easy to hit Internet post that
> recommends "grub-install /dev/sda" as ultimate grub repair tool.
>
> The problem is that this will work ... until next grub update. Then -
> depending on bootloader location recorded in distro configuration
> database - core.img used for booting starts to diverge from modules in
> /boot/grub. With unpredictable effects.

Hmmm... IIRC, modules are always updated when install happens. If it
is true then this should not be a problem. Am I right?

> Last confirmed example is here:
>
> https://forums.opensuse.org/showthread.php/520709-Opensuse-13-2-Howto-set-password-for-single-user-mode-in-grub2?p=2797852#post2797852

AIUI, this is more about password issue...

> Anyone thinks this is a problem (I obviously do)?

I agree to some extent.

> I see several possible steps to mitigate it.
>
> 1. Define grub install locations in /etc/default/grub and use them by
> grub-install. This way distributions can converge on using it, which
> makes grub-install more safe.

I think that we should store default install options there too. Then if
somebody calls grub-install without arguments it should get all config
data from /etc/default/grub. Otherwise it should care about command
line arguments.

> Cons - users will still hit Internet articles that recommend explicit
> device names years from now.

IMO, we should not care a lot about that.

> 2. Use some form of checksum and verify it during module load. Similar
> to what Linux kernel does.
>
> Pros - guarantees that module built for different kernel will fail to
> load, making it obvious instead of crashing in unpredictable way later.

We should have two options: fail or warn.

> Cons - likely increases core size; and platform most susceptible to this
> issue is also one most sensitive to core size.

Why? I have a feeling that we have some hashing functions there. Additionally,
I think that we can store hashes in modules. They should be generated using
version number (or something like that; core.img hash?) stored in core.img and
contents of a given module. Does it make sense in general? Of course the details
should be worked out. Or stolen from somewhere... ;-))) Linux?

> 3. Variant of 3 - generate single random number on every build.
>
> Cons - reproducible builds; will block module loading even if they are
> binary compatible.

No, please, this way we would not be able, or at least it would be
complicated, to rebuild the same binary version.

Daniel

