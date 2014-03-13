Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WNyOp-0003sX-JE
	for mharc-grub-devel@gnu.org; Thu, 13 Mar 2014 01:41:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39696)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WNyOj-0003iL-EI
	for grub-devel@gnu.org; Thu, 13 Mar 2014 01:41:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WNyOe-0003lc-Qg
	for grub-devel@gnu.org; Thu, 13 Mar 2014 01:41:41 -0400
Received: from mail-lb0-x22a.google.com ([2a00:1450:4010:c04::22a]:53142)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WNyOe-0003kh-I8
	for grub-devel@gnu.org; Thu, 13 Mar 2014 01:41:36 -0400
Received: by mail-lb0-f170.google.com with SMTP id s7so340034lbd.29
	for <grub-devel@gnu.org>; Wed, 12 Mar 2014 22:41:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding;
	bh=W3BK3q5txBnhwHVq6ScCdIqZJgL4uMJIShfmqflr0s0=;
	b=KFTe1bU9c3CFLkNNeDUH5QXWezUYVo8fyhXppLSIfB1His73W+M1F+1yvgcG0W1Ft2
	1Nl1Alj3iN5kgyjzueObr1d3wtKiUZzydcI38dAuoRM2H1lCaOfuERsYiPxMHz8SkQGq
	bHolucqp1Rr0lIWKLBkRHJtpV9FpYpoxqh1+S8dclnsjqc6Txi+wtFOh1rvscYoXCExb
	jN0SlCvHgLVgNHJWp/YQX4k9lg7u62wLoEzkWiupr22t9042KqDxRmtfBQgD5+6sM0Xx
	mp1S4TVJNdmoWEzNwnEJsajNB2m7II3nToPK1xEugm+0NvccYkNoIhwvVqYxiDAXTkhG
	gUEA==
X-Received: by 10.112.52.104 with SMTP id s8mr897745lbo.7.1394689294556;
	Wed, 12 Mar 2014 22:41:34 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id vv8sm1118348lbb.13.2014.03.12.22.41.33
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Wed, 12 Mar 2014 22:41:33 -0700 (PDT)
Date: Thu, 13 Mar 2014 09:41:32 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Questions about booting Linux kernel using AARCH64 GRUB
Message-ID: <20140313094132.519d624b@opensuse.site>
In-Reply-To: <20140312105059.GH12169@bivouac.eciton.net>
References: <CA+iBv_Zt1HfXiSxkunAdJ+ZMQC_g199QREu3vfkXAfsXnooy5A@mail.gmail.com>
	<20140312105059.GH12169@bivouac.eciton.net>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22a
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
X-List-Received-Date: Thu, 13 Mar 2014 05:41:46 -0000

=D0=92 Wed, 12 Mar 2014 10:50:59 +0000
Leif Lindholm <leif.lindholm@linaro.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Hi Cedric,
>=20
> On Wed, Mar 12, 2014 at 11:00:43AM +0800, =E6=9E=97=E6=8F=86=E6=96=8C wro=
te:
> > I got some questions about the routine "grub_linux_boot" in "grub-core/=
loader/
> > arm64/linux.c"
> > from master branch of this repo: "git://git.savannah.gnu.org/grub.git" =
and
> > would like your help.
> > The questions are as follows:
> >=20
> > 1. From my understanding, this routine uses bootservice->load_image in =
line 274
> > and bootservice->start_image in line 297 to load/start the Linux kernel=
 (i.e.
> > zImage), is it correct?
> > Or it is actually loading something else?
> >=20
> > 2. If question 1 were true, does it mean that the Linux kernel should b=
e in PE
> > format? Because=C2=A0
> > bootservice->load_image requires the file to be in that format otherwis=
e it
> > will return "UNSUPPORTED", which is the problem I'm facing now.
> >=20
> > 3. If question 2 were true, how to solve this problem? Do I have to twe=
ak
> > zImage to PE format?
>=20
> The answer to all three questions is actually the same:
>=20
> You are correct that load_image/start_image require a valid EFI
> application.
>=20

Is it something AArch64 specific? On x86 grub can load native vmlinuz;
is it not possible on AArch64? I mean, it is fine to rely on EFI, but
then you at least need to rename "linux" into "linuxefi" to match
existing x86 convention, otherwise it is extremely confusing.

> On (U)EFI platforms, Linux can be compiled with a built-in "stub" loader,
> while at the same time remaining a valid bzImage-zImage/Image. The stub
> loader is a PE/COFF EFI application.
> The Linux configuration option is CONFIG_EFI_STUB.
>=20
> The support for doing this on arm64 is not yet in mainline Linux, but
> we are hoping it can be merged for 3.15. If you want to use it before
> then, support is in https://git.linaro.org/arm/acpi/leg-kernel.git.
>=20
> Best Regards,
>=20
> Leif
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


