Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gNTum-0005WF-MH
	for mharc-grub-devel@gnu.org; Thu, 15 Nov 2018 21:31:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43371)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1gNTuk-0005UN-Gb
	for grub-devel@gnu.org; Thu, 15 Nov 2018 21:31:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1gNTuj-0006Pm-2r
	for grub-devel@gnu.org; Thu, 15 Nov 2018 21:31:21 -0500
Received: from mail-oi1-x243.google.com ([2607:f8b0:4864:20::243]:43696)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1gNTui-0006Nr-Mu
	for grub-devel@gnu.org; Thu, 15 Nov 2018 21:31:21 -0500
Received: by mail-oi1-x243.google.com with SMTP id u18so326422oie.10
	for <grub-devel@gnu.org>; Thu, 15 Nov 2018 18:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=F2UMhun6dhhpVxInAS/hw/8Mix740DGnhvzWLbQ0b5M=;
	b=J6+KlUgP5e9PeFHdBBtfr867PSYyKu/paV9D6yAoOYu6Utl4Id+lxvyDH3LXlKx6XB
	smlbajk80LSGRyP+F58TjCFFjQF3agxLN/QnHLpr3zeJpoAj0vmahTfHPwKIBMzRvFpu
	bWbYC9Ufi28zGjNHLP6pyTrpJkMOGB9PfYySw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=F2UMhun6dhhpVxInAS/hw/8Mix740DGnhvzWLbQ0b5M=;
	b=suRi3dX5j9M4HdUw0AjvU0D5sBaNY+U6IjTUaE7TfHnIDHqlUXKZc9f6fwL1sdkuvN
	x/YJ4jyf5drppwlQIPMw4M/5c4hu5WWOcESa337OWhhjjOREQmP95c46maEjUUmMq/uV
	VGQ/r72A/GpgpLQ0IrH+5gsAQ47Q3Fl9JoTnC1/8+tPXzkOyTeyMPpIexM5qj3DqhrDj
	D2ZdiRkvnHv3sdr5F27/UnOijEJQHQ5MchbgBGs8DH6SfxH+R4tIVe1mYId7clxqejrx
	TsscA8xv2zBnaFUk6inGKy560xAhmA8ueAfHMB25N1RzJCFQod5757T2A9jL9AcQuO1C
	SdeQ==
X-Gm-Message-State: AGRZ1gJZYPRqQeRbdpkzUXvzjKF7sScIEnd2/f3dbld96v/7C+NuhFje
	OogCRvM82WD7s2RKIhmrXi7Mkpm2oHkQtudZtpCEYA==
X-Google-Smtp-Source: AFSGD/W+aDb3nGnd5/OAHTKIipNVzkWoLIbo1ue3fcnkm/Qo951M82IAdg4zo/sQCG43Yer94xN/hicyvCsZo7x7BLg=
X-Received: by 2002:aca:3144:: with SMTP id x65-v6mr28606oix.194.1542335479646;
	Thu, 15 Nov 2018 18:31:19 -0800 (PST)
MIME-Version: 1.0
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
In-Reply-To: <20181114192919.24655-1-leif.lindholm@linaro.org>
From: Fu Wei Fu <fu.wei@linaro.org>
Date: Fri, 16 Nov 2018 10:31:08 +0800
Message-ID: <CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
Subject: Re: [PATCH 0/5] Fix non-x86 builds after verifiers framework merged
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>, Julien Grall <julien.grall@arm.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::243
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
X-List-Received-Date: Fri, 16 Nov 2018 02:31:23 -0000

Hi Leif,

Great thanks for your information, will do ASAP when I am back home.
On Thu, 15 Nov 2018 at 03:29, Leif Lindholm <leif.lindholm@linaro.org> wrote:
>
> The verifiers framework caused some breakage for non-x86
> platforms that need fixing.
>
> Basically, this boils down to:
> - Add an include guard for verify.h.
> - Add a new file type for device tree blobs.
> - Fix an error added to arm64/linux.c.
> - Add file types to grub_file_open calls.
>
> Note: only the common and arm64 fixes have actually been tested.
>
> Fu Wei, Julien - can you guys have a look at fixing arm64/xen_boot.c?
> I'm not 100% certain how multiboot should be handled.
>
> Cc: Fu Wei <fu.wei@linaro.org>
> Cc: Julien Grall <julien.grall@arm.com>
> Reported-by: Alexander Graf <agraf@suse.de>
>
> Leif Lindholm (5):
>   grub/verify.h: add include guard
>   file.h: add device tree file type
>   loader/efi/fdt.c: fixup grub_file_open call
>   arm64/efi: fix breakage caused by verifiers
>   arm-uboot, ia64, sparc64: fix up grub_file_open calls
>
>  grub-core/loader/arm/linux.c              | 6 +++---
>  grub-core/loader/arm64/linux.c            | 3 ++-
>  grub-core/loader/efi/fdt.c                | 2 +-
>  grub-core/loader/ia64/efi/linux.c         | 2 +-
>  grub-core/loader/sparc64/ieee1275/linux.c | 2 +-
>  include/grub/file.h                       | 2 ++
>  include/grub/verify.h                     | 5 +++++
>  7 files changed, 15 insertions(+), 7 deletions(-)
>
> --
> 2.11.0
>


-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

