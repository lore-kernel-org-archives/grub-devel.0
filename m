Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZrdBR-0001IB-5a
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2015 22:43:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43838)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZrdBO-0001He-Qm
	for grub-devel@gnu.org; Wed, 28 Oct 2015 22:43:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZrdBN-0000CQ-R8
	for grub-devel@gnu.org; Wed, 28 Oct 2015 22:43:18 -0400
Received: from mail-oi0-x233.google.com ([2607:f8b0:4003:c06::233]:33053)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZrdBN-0000CM-ML
	for grub-devel@gnu.org; Wed, 28 Oct 2015 22:43:17 -0400
Received: by oiad129 with SMTP id d129so16445032oia.0
	for <grub-devel@gnu.org>; Wed, 28 Oct 2015 19:43:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro_org.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=pOs1G3goL4fd316MvULhTpCiWu/2z7Ed3gUbIVEga9k=;
	b=M1FqUiRM72/5p1ZMwy/5gzBAibweWpzBVAk3IvVJW0slD/jY0LRlWNDQrzvdiS49AN
	QHIC6xNnBhx7YmfcB4vDwXbcVESfiiva+2jfACi+K7DrMbbmFE/yso3aalETxGPCGSdN
	89mxhwaUhnOZdBtLgyuASplbf7tPMlSJ97hkH+9gR61ezMeAasMGAYXWaT+yLqAL9UOx
	AYn74c3ofk+/rpBMn55XIKhlDHRj8ONQYDfIObxZ+5ZphtV8VStriDqA4NufC4IqDMbf
	29myF72iGl7RO5H4sgBE2qszsLFdVf7rMxOtMwWUA5P1h0DJZORpFKhxzK80J2KRoQb2
	v/WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=pOs1G3goL4fd316MvULhTpCiWu/2z7Ed3gUbIVEga9k=;
	b=GB5y3aXn2x5jl040gb6Ri8MtbqOfTShmcahsrxyfc5sXNkKCyl0+ZEJq+VhuLdiIbx
	6TJXim95MdkK4lf1H3LJqVPNjAAJ3zNWehXo8gWbZ/935zGEG0dqkMUk+5A2JqdJ1zvn
	wwzP53HqVsspU2s4Uhy4s1bIQqxrfyRnxCsA7Up6b/sTCZuVnSr9YaFK8kOhoulxopfh
	R3VMknKuiFmJcENm6dEfVKjrFWpv162IQ1Mpv1CM96i4/vJDf4yOPsSnIgqZZZOVEmTi
	C4dI4f0S0sa+MUlvVleCvrSELGvYOuZrmLi4q6xPWvfoav8FVzVqtQfnlBF7U7Af/BvX
	Rm2Q==
X-Gm-Message-State: ALoCoQmtwr1MJA9HvLtzERVbMqlXza85RB5Cv96ZKjDo9Xe/7qfwP/Xuf1UpmxAjF1ZthYbw95Ug
MIME-Version: 1.0
X-Received: by 10.202.194.9 with SMTP id s9mr33407570oif.56.1446086596739;
	Wed, 28 Oct 2015 19:43:16 -0700 (PDT)
Received: by 10.202.209.84 with HTTP; Wed, 28 Oct 2015 19:43:16 -0700 (PDT)
In-Reply-To: <alpine.DEB.2.02.1510011714390.14155@kaball.uk.xensource.com>
References: <=fu.wei@linaro.org>
	<1437628583-23667-1-git-send-email-fu.wei@linaro.org>
	<CADyBb7uXHPTHob=UTCbZ=zxKDZxycg3YM+PFu2nnn4D=Mo5a=w@mail.gmail.com>
	<CADyBb7vSU-So9+eGZNGOzg+SE8KpkmHCAwmkf1dCNnaa+tHQBg@mail.gmail.com>
	<alpine.DEB.2.02.1509301522450.14155@kaball.uk.xensource.com>
	<alpine.DEB.2.02.1510011714390.14155@kaball.uk.xensource.com>
Date: Thu, 29 Oct 2015 10:43:16 +0800
Message-ID: <CADyBb7vihvSTkTOjDWZeOEUXThnPTg2Rw5AegNc9Oc4yKh_BPw@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] arm64: Add Xen boot support (via fdt)
From: Fu Wei <fu.wei@linaro.org>
To: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::233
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
X-List-Received-Date: Thu, 29 Oct 2015 02:43:19 -0000

Hi Stefano,

Sorry for late response, I will try to test my latest patch ASAP. but
I don't see this problem before.
will let you know the result , thanks for your testing

On 2 October 2015 at 00:19, Stefano Stabellini
<stefano.stabellini@eu.citrix.com> wrote:
> On Wed, 30 Sep 2015, Stefano Stabellini wrote:
>> Hi Fu,
>>
>> I backported your patches to the CentOS aarch64 grub2 rpm.  I am testing
>> it on X-Gene with EFI firmware. It works fine when booting Xen, but
>> booting native kernels (no Xen) doesn't work anymore. Grub prints
>>
>> error: out of memory.
>>
>> Press any key to continue...
>>
>> grub is still able to continue and load Linux, but then the kernel fails
>> to boot with "Cannot open root device", even though the grub config is
>> still same as before and the rootfs (which is xfs) hasn't changed.
>> Reverting the patches solved the problem.
>>
>> Do you have any ideas on what is causing the issue? Maybe the initramfs
>> hasn't been properly loaded?
>
> It looks like the following chunk of commit
> f8451af8251a3866cb8b7307b9917dd5d34fbd0a "arm64: Export useful functions
> from linux.c" causes troubles:
>
>
> diff --git a/grub-core/loader/linux.c b/grub-core/loader/linux.c
> index 117232f..a63a11a 100644
> --- a/grub-core/loader/linux.c
> +++ b/grub-core/loader/linux.c
> @@ -205,7 +205,8 @@ grub_initrd_init (int argc, char *argv[],
>        initrd_ctx->nfiles++;
>        initrd_ctx->components[i].size
>         = grub_file_size (initrd_ctx->components[i].file);
> -      initrd_ctx->size += ALIGN_UP (initrd_ctx->components[i].size, 4);
> +      if (argc != 1)
> +       initrd_ctx->size += ALIGN_UP (initrd_ctx->components[i].size, 4);
>      }
>
>    if (newc)
>
>
> Simply removing this change seems to fix the issue and Xen still boots
> fine.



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

