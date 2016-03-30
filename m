Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1alJdK-0007DV-EP
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2016 13:10:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49589)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1alJdI-0007DO-Bm
	for grub-devel@gnu.org; Wed, 30 Mar 2016 13:10:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1alJdH-0005S9-C7
	for grub-devel@gnu.org; Wed, 30 Mar 2016 13:10:16 -0400
Received: from mail-ob0-x22a.google.com ([2607:f8b0:4003:c01::22a]:36696)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1alJdH-0005S5-6M
	for grub-devel@gnu.org; Wed, 30 Mar 2016 13:10:15 -0400
Received: by mail-ob0-x22a.google.com with SMTP id m7so3811497obh.3
	for <grub-devel@gnu.org>; Wed, 30 Mar 2016 10:10:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=5fRZ+oMZbcIm0+kkD/+ztrCM550YFZR1gXBh2eAhZK0=;
	b=OssBHTv6lKGDP4M5LFn6BIsFF1NwPZP5RRe88Gw1S9X9apegF0mpDhEvbmEfoa6BXz
	24ZrKco39RWkbjU6J2rttO1QgoPkCwNGs1najXMN5tJ7cp4j7Ws3HAhoUBTlbvXUUd5d
	TLSNBH4P2pXznNTooIFGCaRrqUlJgC1dchVBs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=5fRZ+oMZbcIm0+kkD/+ztrCM550YFZR1gXBh2eAhZK0=;
	b=RE3rPCXX5jOyMhFrxU1gJ+0CvTh3qX7UhfG/Zsng+ZgKNEjUP+tFYhwPPR5hxorrQD
	aBvANHlVLpOBMYrsMC6TmPrR03H9QBfIQ3+BH7hzCQC4Viwnyjb3hrFL/QZrJL4BY3Ti
	2L0EtkN5h4x7iFI/pOPU8YdtM1wY6DXvd4EMmV0KYVLm1ppcAO5OeN6PJ00UqOB/BaTd
	pVtiOQCuHRv56gTkFDlrHCLl2wEqpzOO2i0FiQDZD4fwMWdDk3Axh8X8iBeEzqfKqr4p
	9FbPkFWDrw00YZ7Dsg0E8GeQVBuo/PG+i2wC8ul4HEVw7zCSNrVueThRqyMIw+xmfI9g
	AZeQ==
X-Gm-Message-State: AD7BkJJUfIetJ5la0RkD5zUYkOohHqlXP+VSsJS0OvQbN0HSwvOdh7tG1sAYSmrFKzeXR3a6ZQspUENrFJMTYtwe
MIME-Version: 1.0
X-Received: by 10.60.40.71 with SMTP id v7mr5692200oek.30.1459357802479; Wed,
	30 Mar 2016 10:10:02 -0700 (PDT)
Received: by 10.202.72.2 with HTTP; Wed, 30 Mar 2016 10:10:02 -0700 (PDT)
In-Reply-To: <56FBF64A.5050105@linaro.org>
References: <1455899332-9054-1-git-send-email-julien.grall@linaro.org>
	<56FBF64A.5050105@linaro.org>
Date: Thu, 31 Mar 2016 01:10:02 +0800
Message-ID: <CADyBb7spetxVXVKCqndZQCc=rCOusNsfCssMN9aC0xcco_W_kw@mail.gmail.com>
Subject: Re: [PATCH] arm64: xen_boot: Fix xen boot using Grub on AARCH64
From: Fu Wei <fu.wei@linaro.org>
To: Julien Grall <julien.grall@linaro.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::22a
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
X-List-Received-Date: Wed, 30 Mar 2016 17:10:17 -0000

Hi Julien,

I have posted the v3 , please check
http://lists.xen.org/archives/html/xen-devel/2016-03/msg03564.html

And I hope GRUB patch can be merged :-)

On 30 March 2016 at 23:52, Julien Grall <julien.grall@linaro.org> wrote:
> Hello,
>
> Ping?
>
> Regards,
>
>
> On 19/02/16 16:28, Julien Grall wrote:
>>
>> Xen is currently crashing because of malformed compatible property for
>> the boot module. This is because the property string is not
>> null-terminated as requested by the ePAR spec.
>> ---
>>   grub-core/loader/arm64/xen_boot.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/grub-core/loader/arm64/xen_boot.c
>> b/grub-core/loader/arm64/xen_boot.c
>> index a914eb8..8ae43d7 100644
>> --- a/grub-core/loader/arm64/xen_boot.c
>> +++ b/grub-core/loader/arm64/xen_boot.c
>> @@ -156,7 +156,7 @@ prepare_xen_module_params (struct xen_boot_binary
>> *module, void *xen_boot_fdt)
>>         grub_fdt_add_subnode (xen_boot_fdt, chosen_node, module_name);
>>
>>     retval = grub_fdt_set_prop (xen_boot_fdt, module_node, "compatible",
>> -                             MODULE_CUSTOM_COMPATIBLE,
>> sizeof(MODULE_CUSTOM_COMPATIBLE) - 1);
>> +                             MODULE_CUSTOM_COMPATIBLE,
>> sizeof(MODULE_CUSTOM_COMPATIBLE));
>>     if (retval)
>>       return grub_error (GRUB_ERR_IO, "failed to update FDT");
>>
>>
>
> --
> Julien Grall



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

