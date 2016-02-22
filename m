Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aXmnz-0002Ah-Ht
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2016 04:29:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53173)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aXmnx-000282-DN
	for grub-devel@gnu.org; Mon, 22 Feb 2016 04:29:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aXmnw-0000ZE-7I
	for grub-devel@gnu.org; Mon, 22 Feb 2016 04:29:21 -0500
Received: from mail-oi0-x233.google.com ([2607:f8b0:4003:c06::233]:36726)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aXmnw-0000Z9-2w
	for grub-devel@gnu.org; Mon, 22 Feb 2016 04:29:20 -0500
Received: by mail-oi0-x233.google.com with SMTP id w5so51032854oie.3
	for <grub-devel@gnu.org>; Mon, 22 Feb 2016 01:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=/BHiORKa96pd9V0a8uYiikxblRq8W0d8+gXtQ7XEU4c=;
	b=fbF+19zs1oXg4dzarZ+Di+KDyXLW82404lSgfSyXxzkajugNu6PZa0oU1jXhgi18eq
	PJNNV0X7oIuyGhXnGHHs5+p0xJn5VKC43otBKVJqhlLfzzux18yuz6e6iKmn4o17y9CS
	o9aOCTG1sHk+L3ppJ7UumJShsZMVFVdD5oFPU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=/BHiORKa96pd9V0a8uYiikxblRq8W0d8+gXtQ7XEU4c=;
	b=IsS1C6va/6K01PLdjiRDD+ZL1wY56Lcq823CnO/o76mZZO66m1bn8K8c+GdWwQmMca
	ag+Ka+mZfHo9OhLrwfq1URYgDDEIuf+bwZxHpftPlbyuJLZMiavDNM+NjiWywK/obPYs
	CZq85oYz+4F24tWPMnS6iFJA+GYSrsu2+EQdwZEBtzgXs7dc9xnESfLgZWMIB7BBeAo9
	s2E3v0UD6o5vj3w6te+x6S7GqrD9wkBlWFJiSChk568+ZatN0uyAMfMZmYXuFgAXv1Ne
	WuabfwmqGsAAd02/Ddrhzb9QYSu6HGHOSXjERjvWoZV1JgP6V7q1TFXhe0EYfpAuu4uh
	qhBg==
X-Gm-Message-State: AG10YOTXsT04wCJCtzHqnxngyUwWure2vrTrCMBiTAXycDfOFU+cibH4OGuSNZIR9JJxt/bJm5Zys4eV5gwJoKrb
MIME-Version: 1.0
X-Received: by 10.202.200.88 with SMTP id y85mr21425031oif.69.1456133358971;
	Mon, 22 Feb 2016 01:29:18 -0800 (PST)
Received: by 10.202.71.3 with HTTP; Mon, 22 Feb 2016 01:29:18 -0800 (PST)
In-Reply-To: <1455899332-9054-1-git-send-email-julien.grall@linaro.org>
References: <1455899332-9054-1-git-send-email-julien.grall@linaro.org>
Date: Mon, 22 Feb 2016 17:29:18 +0800
Message-ID: <CADyBb7s=c9VYdgMpEVDhoF7FP8cOX-K+DOSpGXiUUWLaPY-3ng@mail.gmail.com>
Subject: Re: [PATCH] arm64: xen_boot: Fix xen boot using Grub on AARCH64
From: Fu Wei <fu.wei@linaro.org>
To: Julien Grall <julien.grall@linaro.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::233
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Ian Campbell <ian.campbell@citrix.com>,
	Steve Capper <steve.capper@arm.com>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	xen-devel <xen-devel@lists.xen.org>, stefano.stabellini@citrix.com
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
X-List-Received-Date: Mon, 22 Feb 2016 09:29:22 -0000

Hi Julien,

On 20 February 2016 at 00:28, Julien Grall <julien.grall@linaro.org> wrote:
> Xen is currently crashing because of malformed compatible property for
> the boot module. This is because the property string is not
> null-terminated as requested by the ePAR spec.
> ---
>  grub-core/loader/arm64/xen_boot.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
> index a914eb8..8ae43d7 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -156,7 +156,7 @@ prepare_xen_module_params (struct xen_boot_binary *module, void *xen_boot_fdt)
>        grub_fdt_add_subnode (xen_boot_fdt, chosen_node, module_name);
>
>    retval = grub_fdt_set_prop (xen_boot_fdt, module_node, "compatible",
> -                             MODULE_CUSTOM_COMPATIBLE, sizeof(MODULE_CUSTOM_COMPATIBLE) - 1);
> +                             MODULE_CUSTOM_COMPATIBLE, sizeof(MODULE_CUSTOM_COMPATIBLE));
>    if (retval)
>      return grub_error (GRUB_ERR_IO, "failed to update FDT");
>
> --
> 1.9.1

I have tested it. yes, xen will crash without this patch.
Tested-by: Fu Wei <fu.wei@linaro.org>

BTW, since Vladimir has simplified the xen boot code , and Now Xen
distinguishes modules by order.
------
menuentry 'Foundation Model Xen test with initramfs' {
    xen_hypervisor /xen -- no-bootscrub console=dtuart conswitch=x
dtuart=serial0 dom0_mem=512M dom0_max_vcpus=2
    xen_module /dom0_kernel_Image console=hvc0 root=/dev/ram0 ro
    xen_module /dom0_initramfs.cpio
    xen_module /xsm
    devicetree /fvp-base-gicv2-psci.dtb
}
-----

Maybe we should update doc to  coordinate with this change.

And another problem is: How does XEN identify XSM?
Test with the config file above, I got "(XEN) MODULE[3]:
00000008fabb4000 - 00000008fabb65e7 Unknown"

Please correct me if I miss something.


>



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

