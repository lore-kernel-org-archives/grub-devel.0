Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eKnYS-0002Rw-1n
	for mharc-grub-devel@gnu.org; Fri, 01 Dec 2017 10:48:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@linaro.org>) id 1eKnXm-0001hj-Tx
	for grub-devel@gnu.org; Fri, 01 Dec 2017 10:48:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@linaro.org>) id 1eKnWP-0007Wo-Vp
	for grub-devel@gnu.org; Fri, 01 Dec 2017 10:48:02 -0500
Received: from mail-qt0-x233.google.com ([2607:f8b0:400d:c0d::233]:37926)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <julien.grall@linaro.org>)
	id 1eKnWP-0007W6-Me
	for grub-devel@gnu.org; Fri, 01 Dec 2017 10:46:37 -0500
Received: by mail-qt0-x233.google.com with SMTP id d4so13511869qtj.5
	for <grub-devel@gnu.org>; Fri, 01 Dec 2017 07:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=nH2p3S9vgF+LDpjHt20llj2hq1lbpK6w7suwF9vAm4M=;
	b=SVnEnrYi5HngJOExeZjy4txh5Gyz4T+ThGnpISoSDpjSS0NVem1FmlLzPoturl6MMa
	rGTUlCapqNYjSzOyngiJktu9yQi5iSXXDn72Y5eqPGA4WDKkoKGm4iwuemymKDmmphGM
	jkt8C6kjo1/FVkSJ3jQhxIORrWoSW+me/puOs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=nH2p3S9vgF+LDpjHt20llj2hq1lbpK6w7suwF9vAm4M=;
	b=lNogLT1QyTvhHSWkss+oPG3Z753fr2phX6nLxwmPjFoCi0gQxcD/BRr5OJ9pAQw5hI
	7GMBhd96PtFRDSEX9eKwdSlmklheIiKD1+DWH8vN2lPrzzcF8LMFGrXib5NVGQT0k36V
	BuQTnaaiOTgCHBWMckADymNeboBwnYtmGTaodCsIX3FzNA5sTaEMLA9a0sEEF2nBerp5
	gupuzD20FTISNN634MPgSyFjFKdgZ8OSnK7G1pfgfN7+8fT1sxv1xHuDXpoCq+fm6XPn
	+gvEUpf+qBwRfUhWn9/ZwvRcaBUyohUxzSX/LBtpHz2vYbo5hF5dppPjtN7hGko/U9tw
	Gx5Q==
X-Gm-Message-State: AKGB3mJjZvxSfVgWXkWMpsO6XkWpV55zXqULRo0XvBhhuhcS3dfW/lIY
	ggBFws9kDL1Sad3zVcheo9U97HUwdVmdTAHb4EmbVGjN
X-Google-Smtp-Source: AGs4zMalS1CP01FwNWZCHjy/QrJIiQMIu9c7tDMx76ep6ANOf63hBp2g3mpXuSmK0cMFfJG5L/mnDx858wahv75c3Qs=
X-Received: by 10.200.24.58 with SMTP id q55mr5970658qtj.184.1512079592668;
	Thu, 30 Nov 2017 14:06:32 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.53.60 with HTTP; Thu, 30 Nov 2017 14:06:32 -0800 (PST)
In-Reply-To: <20171130212257.GD16962@olila.local.net-space.pl>
References: <20171129170812.31951-1-julien.grall@linaro.org>
	<20171130130609.GA12877@olila.local.net-space.pl>
	<4ca4323f-54a3-b788-fef2-f764adb03ca8@linaro.org>
	<20171130212257.GD16962@olila.local.net-space.pl>
From: Julien Grall <julien.grall@linaro.org>
Date: Thu, 30 Nov 2017 22:06:32 +0000
Message-ID: <CAEC2CxptaoZWmhR89nuMLKGzdh2Xjt_DZYa9avcM-PQ0eebb6A@mail.gmail.com>
Subject: Re: [PATCH] arm64/xen: Add missing #address-cells and #size-cells
	properties
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Xen-devel <xen-devel@lists.xen.org>, 
	Fu Wei Fu <fu.wei@linaro.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::233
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
X-List-Received-Date: Fri, 01 Dec 2017 15:48:42 -0000

On 30 November 2017 at 21:22, Daniel Kiper <daniel.kiper@oracle.com> wrote:
> On Thu, Nov 30, 2017 at 01:22:37PM +0000, Julien Grall wrote:
>> Hi Daniel,
>>
>> On 30/11/17 13:06, Daniel Kiper wrote:
>> >On Wed, Nov 29, 2017 at 05:08:12PM +0000, Julien Grall wrote:
>> >>The properties #address-cells and #size-cells are used to know the
>> >>number of cells for ranges provided by "regs". If they don't exist, the
>> >>value are resp. 2 and 1.
>> >>
>> >>Currently, when multiboot nodes are created it is assumed that #address-cells
>> >
>> >IIRC ARM boot protocol is not related to Multiboot protocol in any way.
>> >So, calling it in that way is very confusing. Could you invent a better
>> >not confusion name. Or at least provide a spec. I am happy to see it
>> >in GRUB2 tree.
>>
>> That's the name of the node see the MODULE_CUSTOM_COMPATIBLE in the
>> code... But this it not the Linux Arm boot protocol, it is an
>> extension currently only used by Xen. See [1].
>
> Oh, boy! It is unfortunate. Sadly it looks that we have to live with
> this right now... Too late for change... I would just add the comment
> to this file that this is not related to the Multiboot protocol family
> in any way.

I will send a patch for that.

>
>> >>and #size-cells are exactly 2. However, they are never set by GRUB and
>> >>will result to later failure when the device-tree is generated by GRUB
>> >>or contain different values.
>> >>
>> >>To prevent this failure, create the both properties in the chosen nodes.
>> >>
>> >>Signed-off-by: Julien Grall <julien.grall@linaro.org>
>> >>---
>> >>  grub-core/loader/arm64/xen_boot.c | 11 +++++++++++
>> >>  1 file changed, 11 insertions(+)
>> >>
>> >>diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
>> >>index c95d6c5a8..6780b1f0c 100644
>> >>--- a/grub-core/loader/arm64/xen_boot.c
>> >>+++ b/grub-core/loader/arm64/xen_boot.c
>> >>@@ -115,6 +115,17 @@ prepare_xen_hypervisor_params (void *xen_boot_fdt)
>> >>    if (chosen_node < 1)
>> >>      return grub_error (GRUB_ERR_IO, "failed to get chosen node in FDT");
>> >>
>> >>+  /*
>> >>+   * The address and size are always written using 64-bits value. Set
>> >
>> >Here you say "64-bits value"...
>> >
>> >>+   * #address-cells and #size-cells accordingly.
>> >>+   */
>> >>+  retval = grub_fdt_set_prop32 (xen_boot_fdt, chosen_node, "#address-cells", 2);
>> >
>> >...and then call grub_fdt_set_prop32(). I am confused...
>>
>> #address-cells and #size-cells are property to know the number of
>> cells per address/size.
>>
>> The address and size are 64-bit (i.e 2 cells) as you can see the
>> call to grub_fdt_set_reg64 in the prepare_xen_module_params.
>
> Understood! I will apply this patch next week.

Thank you!

Cheers,

-- 
Julien Grall

