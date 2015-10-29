Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZrgLh-0006LK-F6
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2015 02:06:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48991)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZrgLc-0006L5-Ba
	for grub-devel@gnu.org; Thu, 29 Oct 2015 02:06:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZrgLa-0001Nx-W1
	for grub-devel@gnu.org; Thu, 29 Oct 2015 02:06:04 -0400
Received: from mail-oi0-x232.google.com ([2607:f8b0:4003:c06::232]:35378)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZrgLa-0001Nr-Mm
	for grub-devel@gnu.org; Thu, 29 Oct 2015 02:06:02 -0400
Received: by oifu63 with SMTP id u63so19582155oif.2
	for <grub-devel@gnu.org>; Wed, 28 Oct 2015 23:06:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro_org.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=hwFZU/oiAhQCmFC9Zl2T52bBbYA8cgGw8sDZ6/15yJs=;
	b=UKcZZh3yLO7Rd4Q4TcRkoVdWQBh8YgeF+pECTTObse7Z4l7dGBymGaDK+54MVL5vSk
	mRxEieMBG19tmUsvxTnR+BbcUKvVBpkSeAtgtYiGNVU1lAp2sAdeLFuS8lfFSVBjD1pt
	krZ1p4hSwSz9wzGF/9I+vHcJx9Oc3pLS68AFDM8iNvKWsGMG28GVZnWy1afRxz7v3Sh7
	XeaxOSIV0x1chLVSNJ0UylZkT5lDdYavY1baw70Tgb/oMlEP91YVA3q0WUK8G+GRrzbc
	jLKnqlmdKiHkCTCXCdt7h8PNCU5E7npXs4uKxHbaw/XmGCaJlYBZlPdVOzU6ItMb80hG
	DF9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=hwFZU/oiAhQCmFC9Zl2T52bBbYA8cgGw8sDZ6/15yJs=;
	b=PTo21IHTrS+MTvWtQJesQbyhEt74SS9a1+dzhw4npOg5vhBacHa5DlVvHbPTQFJTIn
	XZhu02CxGUewfX5D625Lj5U0wQin0e+0DZ3bg3mTd8ber0B2JrA17m1+sJwFE/IOEM9s
	VlJPZgxe9xGzXKxZcG7zvlIfT4LcS9KCbr5lN+C2OQCFjR3vFZ6CxHVN0QawUfhX400T
	drI5Vp/cGaoEfi8pEvSsHLueaMHJMVznuX8AWWUltJujiQcJ862PTaoRAVBDeRijx3FY
	DN0j3kuE+CIrfBQ2RB32xqDOeiQkybKod+QX43ry2eN2LIZOPPxw4W3b6N5vB9Mpf6ST
	KIlQ==
X-Gm-Message-State: ALoCoQkymCdBEuL26MhbVObj/Zwiol5qW1mMzWInfQ/RZUlU2CaNIMVRtOuiOfhQmBa3Qz7RRo20
MIME-Version: 1.0
X-Received: by 10.60.99.7 with SMTP id em7mr35125804oeb.63.1446098761937; Wed,
	28 Oct 2015 23:06:01 -0700 (PDT)
Received: by 10.202.209.84 with HTTP; Wed, 28 Oct 2015 23:06:01 -0700 (PDT)
In-Reply-To: <alpine.DEB.2.02.1509301522450.14155@kaball.uk.xensource.com>
References: <=fu.wei@linaro.org>
	<1437628583-23667-1-git-send-email-fu.wei@linaro.org>
	<CADyBb7uXHPTHob=UTCbZ=zxKDZxycg3YM+PFu2nnn4D=Mo5a=w@mail.gmail.com>
	<CADyBb7vSU-So9+eGZNGOzg+SE8KpkmHCAwmkf1dCNnaa+tHQBg@mail.gmail.com>
	<alpine.DEB.2.02.1509301522450.14155@kaball.uk.xensource.com>
Date: Thu, 29 Oct 2015 14:06:01 +0800
Message-ID: <CADyBb7sCKP1XjyBbx-9j5s7Dh9XqkdxPorAOgfHJhs3PJ=-m8g@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] arm64: Add Xen boot support (via fdt)
From: Fu Wei <fu.wei@linaro.org>
To: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::232
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ryan Harkin <ryan.harkin@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Jon Masters <jcm@redhat.com>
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
X-List-Received-Date: Thu, 29 Oct 2015 06:06:08 -0000

Hi Stefano,

I have tried my grub on Foundation model, but I did not get this
error, I guess that is the UEFI problem ?

On 1 October 2015 at 00:00, Stefano Stabellini
<stefano.stabellini@eu.citrix.com> wrote:
> Hi Fu,
>
> I backported your patches to the CentOS aarch64 grub2 rpm.  I am testing
> it on X-Gene with EFI firmware. It works fine when booting Xen, but
> booting native kernels (no Xen) doesn't work anymore. Grub prints
>
> error: out of memory.
>
> Press any key to continue...
>
> grub is still able to continue and load Linux, but then the kernel fails
> to boot with "Cannot open root device", even though the grub config is
> still same as before and the rootfs (which is xfs) hasn't changed.
> Reverting the patches solved the problem.
>
> Do you have any ideas on what is causing the issue? Maybe the initramfs
> hasn't been properly loaded?
>
>
> Thanks,
>
> Stefano
>
>
> On Tue, 8 Sep 2015, Fu Wei wrote:
>> Hi Vladimir,
>>
>> Do you have any suggestion on this patchset?
>> Do I need to improve anything?
>>
>> Great thanks for your help.
>>
>> On 4 August 2015 at 16:34, Fu Wei <fu.wei@linaro.org> wrote:
>> > Hi Vladimir,
>> >
>> > this patchset follows all your comment of v2 patchset.
>> > Do you have any suggestion on this patchset?
>> >
>> > Great thanks for your help.
>> >
>> >
>> > On 23 July 2015 at 13:16,  <fu.wei@linaro.org> wrote:
>> >> From: Fu Wei <fu.wei@linaro.org>
>> >>
>> >>   - This adds support for the Xen boot on ARM specification for arm64.
>> >>
>> >>   - Add and export some accessor functions of "loaded" flag and
>> >>     grub_linux_get_fdt function in include/grub/arm64/linux.h for xen boot.
>> >>
>> >>   - Introduce xen_hypervisor, xen_linux, xen_initrd and xen_xsm
>> >>     to load different binaries for xen boot.
>> >>     Introduce xen_module to load common or custom module for xen boot.
>> >>
>> >>   - This Xen boot support is a separated  module for aarch64,
>> >>     but reuse the existing code of devicetree in linux module.
>> >>
>> >>   - Add the support of xen_hypervisor, xen_linux and xen_initrd
>> >>     in util/grub.d/20_linux_xen.in
>> >>
>> >>   - Add the introduction of all xen boot commands in docs/grub.texi
>> >>
>> >>   - The example of this support is <How to boot Xen with GRUB on AArch64 the Foundation FVP model>
>> >>     https://wiki.linaro.org/LEG/Engineering/Grub2/Xen_booting_on_Foundation_FVP_model_by_GRUB
>> >>
>> >> Changelog:
>> >> v3: create separate module for xen boot: xen_boot
>> >>     create separate commands for different types of module
>> >>     delete order-dependent for commands of xen module
>> >>     simplify the code
>> >>
>> >> v2: remove the patches which have been accepted.
>> >>     according to Vladimir's suggestion, change the command manes
>> >>     and relevant code:
>> >>         multiboot-->xen_hypervisor
>> >>         module-->xen_module
>> >>     improve the option parsing support for xen_hypervisor/xen_module commands.
>> >>     add a patch for adding xen_hypervisor/xen_module support
>> >>     in util/grub.d/20_linux_xen.in.
>> >>     update docs/grub.texi patch for the new command names.
>> >>
>> >> v1: The first version upstream patchset to grub-devel mailing list
>> >>
>> >>
>> >> Fu Wei (4):
>> >>   arm64: Add and export some accessor functions for xen boot
>> >>   arm64: Add xen_boot module file
>> >>   * util/grub.d/20_linux_xen.in: Add support of the XEN boot on aarch64
>> >>   arm64: Add the introduction of xen boot commands in docs/grub.texi
>> >>
>> >>  docs/grub.texi                    |  56 ++++
>> >>  grub-core/Makefile.core.def       |   7 +
>> >>  grub-core/loader/arm64/linux.c    |  13 +
>> >>  grub-core/loader/arm64/xen_boot.c | 685 ++++++++++++++++++++++++++++++++++++++
>> >>  include/grub/arm64/linux.h        |   6 +-
>> >>  util/grub.d/20_linux_xen.in       |  16 +-
>> >>  6 files changed, 779 insertions(+), 4 deletions(-)
>> >>  create mode 100644 grub-core/loader/arm64/xen_boot.c
>> >>
>> >> --
>> >> 1.8.3.1
>> >>
>> >
>> >
>> >
>> > --
>> > Best regards,
>> >
>> > Fu Wei
>> > Software Engineer
>> > Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> > Ph: +86 21 61221326(direct)
>> > Ph: +86 186 2020 4684 (mobile)
>> > Room 1512, Regus One Corporate Avenue,Level 15,
>> > One Corporate Avenue,222 Hubin Road,Huangpu District,
>> > Shanghai,China 200021
>>
>>
>>
>> --
>> Best regards,
>>
>> Fu Wei
>> Software Engineer
>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> Ph: +86 21 61221326(direct)
>> Ph: +86 186 2020 4684 (mobile)
>> Room 1512, Regus One Corporate Avenue,Level 15,
>> One Corporate Avenue,222 Hubin Road,Huangpu District,
>> Shanghai,China 200021
>>



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

