Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXYK4-0004cU-0K
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 06:02:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXYK0-0004b8-TM
	for grub-devel@gnu.org; Wed, 20 Jan 2010 06:02:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXYJv-0004Xx-6r
	for grub-devel@gnu.org; Wed, 20 Jan 2010 06:01:59 -0500
Received: from [199.232.76.173] (port=56398 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXYJu-0004Xl-RC
	for grub-devel@gnu.org; Wed, 20 Jan 2010 06:01:54 -0500
Received: from mxout-08.mxes.net ([216.86.168.183]:42819)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <martin@martinorr.name>) id 1NXYJu-0000dn-7o
	for grub-devel@gnu.org; Wed, 20 Jan 2010 06:01:54 -0500
Received: from wm3.irbs.net (wm3.irbs.net [216.86.168.241])
	by smtp.mxes.net (Postfix) with ESMTP id BBDBE509DA
	for <grub-devel@gnu.org>; Wed, 20 Jan 2010 06:01:52 -0500 (EST)
Received: from localhost (wm3.irbs.net [216.86.168.241])
	by wm3.irbs.net (Postfix) with ESMTPA id 7385A206EE2
	for <grub-devel@gnu.org>; Wed, 20 Jan 2010 06:01:52 -0500 (EST)
Received: from proxy.rub.u-psud.fr (proxy.rub.u-psud.fr [194.199.165.10])
	by legacy.mxes.net (Horde MIME library) with HTTP; Wed, 20 Jan 2010
	11:01:52 +0000
Message-ID: <20100120110152.mk10lag4084ww40s@legacy.mxes.net>
Date: Wed, 20 Jan 2010 11:01:52 +0000
From: Martin Orr <martin@martinorr.name>
To: grub-devel@gnu.org
References: <20100118210353.u0mrvwbf4cw8o48s@legacy.mxes.net>
	<20100119222651.GA8599@thorin>
In-Reply-To: <20100119222651.GA8599@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.0.5)
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: RFC: Support Linux command line variants in grub-mkconfig
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Jan 2010 11:02:01 -0000

On Tue 19 Jan 22:26:51 2010, Robert Millan wrote:

> On Mon, Jan 18, 2010 at 09:03:53PM +0000, Martin Orr wrote:
>> I would like to be able to choose between alternative Linux command
>> lines in my GRUB menu (specifically, I want a "selinux=3D0" option, but I
>> can imagine that people might want other things).  I could add an extra
>> script to /etc/grub.d to do this, but then I have to copy the logic in
>> 10_linux to detect what kernel versions are available, and they do not
>> appear in the correct place in the menu.  It would be simpler if you
>> could specify variant command lines in /etc/default/grub and have them
>> handled automatically in 10_linux.
>>
>> The attached patch allows (for example) the following configuration in
>> /etc/default/grub:
>> GRUB_LINUX_VARIANTS=3D"noselinux kms"
>>
>> GRUB_CMDLINE_LINUX_noselinux=3D"selinux=3D0"
>> GRUB_LABEL_LINUX_noselinux=3D"SELinux disabled"
>>
>> GRUB_CMDLINE_LINUX_kms=3D"i915.modesetting=3D1"
>> GRUB_LABEL_LINUX_kms=3D"KMS enabled"
>>
>> This patch is only intended as a demonstration: various details of the
>> implementation still need to be sorted out, such as
>> internationalization.  Suggestions of wildly different
>> approaches/configuration interfaces are welcome.
>
> I think this is growing severely overengineered.  It is already more
> complex than it needs to be.
>
> The scripts in /etc/grub.d *are* config files.  There's no reason you
> can't edit them to suit your needs.

I agree that my solution does seem rather overengineered.

My problem is that while /etc/grub.d/* may be config files in some=20
technical sense, they don't behave like them.  In particular for most=20
config files, changes you make are largely "orthogonal" to the rest of=20
the file whereas my changes to /etc/grub.d are mixed in with complex=20
logic which I have no interest in changing.  Combined with frequent=20
changes to the default version of the file, this makes merging new=20
versions a burden.

My patch reduces the configuration needed to set up variant command=20
lines to a few lines  in /etc/default/grub, which are indeed orthogonal=20
to the rest of the file.

To specify more precisely what I dislike about just editing 10_linux,=20
the change that I would want to make (and I would guess that this is=20
the change people would most often want to make) is to add an extra=20
call to linux_entry.  But linux_entry is an "internal" interface which=20
could change its arguments in arbitrary ways, and it doesn't even=20
provide the features I need (specifically a label argument, added to=20
the title of the menu entry) so I end up having to patch linux_entry=20
itself as well as adding a new call, and keep these matching whenever=20
the default linux_entry changes.

Best wishes,

--=20
Martin Orr



