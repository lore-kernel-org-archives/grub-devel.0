Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZEyp5-0003BP-T0
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2015 07:56:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45556)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZEyp3-0003Ap-7R
	for grub-devel@gnu.org; Tue, 14 Jul 2015 07:56:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZEyoy-0006VO-UU
	for grub-devel@gnu.org; Tue, 14 Jul 2015 07:56:29 -0400
Received: from mail-oi0-f46.google.com ([209.85.218.46]:36314)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZEyoy-0006UV-QO
	for grub-devel@gnu.org; Tue, 14 Jul 2015 07:56:24 -0400
Received: by oibn4 with SMTP id n4so4646373oib.3
	for <grub-devel@gnu.org>; Tue, 14 Jul 2015 04:56:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=EaK4gYald+xApST9orvJDRdooHVt44d35DX8R2nxWy8=;
	b=OV9gK0ah4z6V1T3zKvkS60nooxriM16n3MzkfppEDibz/JF+zNh+2VWhEfAC5n56I7
	q1aJBmyZRvgel3RNMv9e+NwNWRMmS1iRyXBkvyIrvvGbt75dX4apAW2tBtuvLCfR7RBE
	UaF26A4rQdarndoBACG6qfb3KbcEk6vQ7U4ioNIuEiamzC2d9+nk5baUOk0VgsDbevWR
	EWlJHmFTXBr10KP018jW6pSUmQH6JRemdq4q535hQF5UEa/QDhXw1Uq5OdrsocdKUOve
	i9RtI3Fq2C8lejAM3RfsYnIXN5FmefYDB1oceLzLvZTot68agwezm7eLuHShQC7xEfel
	bp3g==
X-Gm-Message-State: ALoCoQkIWEuehw7IAEiKX2UsO7aWwqXnEaEWsjv0p0OlMgO9TfNyYKV0hGrAMSUqxMK8SSnrRrbe
MIME-Version: 1.0
X-Received: by 10.202.55.7 with SMTP id e7mr33338965oia.56.1436874983321; Tue,
	14 Jul 2015 04:56:23 -0700 (PDT)
Received: by 10.202.3.198 with HTTP; Tue, 14 Jul 2015 04:56:23 -0700 (PDT)
In-Reply-To: <1436866153.25044.38.camel@citrix.com>
References: <=fu.wei@linaro.org>
	<1436777640-31871-1-git-send-email-fu.wei@linaro.org>
	<1436866153.25044.38.camel@citrix.com>
Date: Tue, 14 Jul 2015 19:56:23 +0800
Message-ID: <CADyBb7vD7bVwo5pNr7gagxvPRE1St=+ZWVTnq+OkPBJ1p691UQ@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v2 0/3] arm64: Add multiboot support (via fdt)
	for Xen boot
From: Fu Wei <fu.wei@linaro.org>
To: Ian Campbell <ian.campbell@citrix.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.218.46
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>, Jon Masters <jcm@redhat.com>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ryan Harkin <ryan.harkin@linaro.org>,
	Vladimir Serbinenko <phcoder@gmail.com>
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
X-List-Received-Date: Tue, 14 Jul 2015 11:56:30 -0000

Hi Ian,
Great thanks for your testing, will add your tested-by in my next patchset :-)

On 14 July 2015 at 17:29, Ian Campbell <ian.campbell@citrix.com> wrote:
> On Mon, 2015-07-13 at 16:53 +0800, fu.wei@linaro.org wrote:
>> From: Fu Wei <fu.wei@linaro.org>
>>
>>   - This adds support for the Xen boot on ARM specification for arm64.
>
> I have used this to PXE boot Xen on a mustang board. My (handcrafted)
> grub.cfg was:
>
>         set default=0
>         set timeout=5
>         menuentry 'pxe multiboot xen' {
>           echo "xen_hypervisor /trap/xen.efi"
>           xen_hypervisor /trap/xen.efi conswitch=x watchdog console=dtuart dtuart=/soc/serial@1c020000 dom0_mem=512M,max:512M
>           echo "xen_module /trap/vmlinuz"
>           xen_module /trap/vmlinuz root=/dev/mapper/trap--vg-root ro  console=hvc0
>           echo "xen_module /trap/initrd.gz"
>           xen_module /trap/initrd.gz
>           boot
>         }
>
> Tested-by: Ian Campbell <ian.campbell@citrix.com>
>
> I didn't yet try a local boot from hdd since I'm sure it would work
> equivalently and there still seems to be some discussion around how the
> update-grub side should fit together.
>
> Thanks!
>
> Ian.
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

