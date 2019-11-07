Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSll2-0000Nn-VL
	for mharc-grub-devel@gnu.org; Thu, 07 Nov 2019 12:39:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53644)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iSlkw-0000KH-EC
 for grub-devel@gnu.org; Thu, 07 Nov 2019 12:39:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iSlkt-0004WI-Et
 for grub-devel@gnu.org; Thu, 07 Nov 2019 12:39:37 -0500
Received: from mx1.redhat.com ([209.132.183.28]:57656)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iSlkt-0004Vq-8v
 for grub-devel@gnu.org; Thu, 07 Nov 2019 12:39:35 -0500
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 5B97F81F18
 for <grub-devel@gnu.org>; Thu,  7 Nov 2019 17:39:33 +0000 (UTC)
Received: by mail-wr1-f69.google.com with SMTP id b4so1466708wrn.8
 for <grub-devel@gnu.org>; Thu, 07 Nov 2019 09:39:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=eoD/uUEkh/i2SS4n9AmNguQOrOBY59kHvw1kk+h3VVM=;
 b=AMmexy00wESxCoMfT3nzKybm9RA9PeUIkKHDjpe6PN3dL5bQ/0bhRxkd6uac3IwxcI
 QAaAP0yJ52jw+5kmND53NAPWcmeGLWZaLPVzjP5mYUx/vOatjqXsIZcpykGSY8ueK2XO
 kYMphYOL6WrP06UbM5tLqeesse3bzunfxcGX2JcCdJey95MxLWwxm7mdOGy46dqeC5bJ
 VWtrU83HHFcSgXIIn0TF9cV+RUWCkrLJJj2/7x2VptRSdwRRtH6nNWNI+kBmAzlcKTJn
 TPHOCrKCi9Hi8GD9DGJ5NJX3/0r0HCaBRWpFXMDSZ2ZMR92kGUY9KbZY19OkTUKqOZBm
 rpsw==
X-Gm-Message-State: APjAAAU+7vm9q9LnTlHk9igQTZ3ocfG0z4TVl4jvUmkQhCmErij4n4Db
 8NvE9ZHFrlsXrZ+hW9wIr0OWEkhf0CS4JV3wO4KHStTjcdSi6ZycAGGGX5qxX5z+z1Joxz/tZ/S
 6pqNuolNouh0=
X-Received: by 2002:adf:dbc3:: with SMTP id e3mr1771818wrj.185.1573148371420; 
 Thu, 07 Nov 2019 09:39:31 -0800 (PST)
X-Google-Smtp-Source: APXvYqwj0YkTM/Jut0yNb7+p1/Z5f+gcli1l2VlWY5qBcoLxXm4RO1lH2fl5KjbdQFje5Mu1lo0N/A==
X-Received: by 2002:adf:dbc3:: with SMTP id e3mr1771794wrj.185.1573148371188; 
 Thu, 07 Nov 2019 09:39:31 -0800 (PST)
Received: from [192.168.1.14] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id b1sm3066261wrw.77.2019.11.07.09.39.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 07 Nov 2019 09:39:30 -0800 (PST)
Subject: Re: [PATCH] arm64: make sure fdt has #address-cells and #size-cells
 properties
To: Leif Lindholm <leif.lindholm@linaro.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mark Salter <msalter@redhat.com>, Daniel Kiper <daniel.kiper@oracle.com>
References: <20191031103740.5400-1-javierm@redhat.com>
 <20191107164035.GR16820@bivouac.eciton.net>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <55ab3ab9-557c-4ae9-6417-54b3973e04c8@redhat.com>
Date: Thu, 7 Nov 2019 18:39:26 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.2.0
MIME-Version: 1.0
In-Reply-To: <20191107164035.GR16820@bivouac.eciton.net>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Nov 2019 17:39:41 -0000

Hello Leif,

On 11/7/19 5:40 PM, Leif Lindholm wrote:
> On Thu, Oct 31, 2019 at 11:37:40AM +0100, Javier Martinez Canillas wrote:
>> From: Mark Salter <msalter@redhat.com>
>>
>> Recent upstream changes to kexec-tools relies on #address-cells
>> and #size-cells properties in the FDT. If grub2 needs to create
>> a chosen node, it is likely because firmware did not provide one.
>> In that case, set #address-cells and #size-cells properties to
>> make sure they exist.
> 
> I assumed we fixed that in 347210a5d5ce
> ("efi/fdt: Set address/size cells to 2 for empty tree")?
> 

That indeed seems to be the case. I missed that was already fixed when
rebasing Mark's patch because the fix was a different one.

So it's another patch that can be dropped from our package, thanks a
lot for pointing it out.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

