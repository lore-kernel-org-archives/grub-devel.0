Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jA9v2-00059P-TO
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 05:09:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42590)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jA9v0-00058x-09
 for grub-devel@gnu.org; Fri, 06 Mar 2020 05:09:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jA9uy-0006fd-CX
 for grub-devel@gnu.org; Fri, 06 Mar 2020 05:09:21 -0500
Received: from us-smtp-2.mimecast.com ([207.211.31.81]:33687
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jA9ux-0006Zz-Ec
 for grub-devel@gnu.org; Fri, 06 Mar 2020 05:09:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583489354;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SSG8DtNDsurVdB9Hnxw7dOKWCUYtatBPBrQpvdSAiLU=;
 b=YSbkHPW2TdZoNMLsq8FztfyM49I/JmNbM/7udCdiy7BZZHFr2mFykoHkMW/G7EJbSujbwp
 OpSIDJGiNMkjSaiXaz9Phk08ET4jrp2Xc7hqnTGeUXi45o2mk7UTgVUdvHYOOJjGTPnCs6
 NElD/9qwnFtweea7r5P3Fho9vDtWtQc=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-425-aDHmHgOaNSacSszdVavrsw-1; Fri, 06 Mar 2020 05:09:11 -0500
X-MC-Unique: aDHmHgOaNSacSszdVavrsw-1
Received: by mail-wm1-f70.google.com with SMTP id w3so445505wmg.4
 for <grub-devel@gnu.org>; Fri, 06 Mar 2020 02:09:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=SSG8DtNDsurVdB9Hnxw7dOKWCUYtatBPBrQpvdSAiLU=;
 b=EguAwWKo8ZMivk8HazfGnEU7GFzpxZKRJa6EE/rwVa8t6o53M6pbkm5zWJ3EUIQFKA
 vBRzNttTi0T4rVvA1hXW6nauLQs+s4/BZ9tClPcTIRrd0A6W9/8YGCaNitu/s9XqlQ6d
 I2kmNWK+OGppO/79b6XTony8ItxfKF594VMbMMf61uwbVefdjwaCuAeTHgC59Qv2V5Z4
 31nTyiDdQY/EESHmDRDEwk4dPfCaVLKGJYMhexgKPxxC/Nok37/lH2vYsva+pEbJgVa9
 37tMpZOgHVxGeebHK+1QqBFN2FyZyJyeRtPRiVKT+6Sj6tC7HZXIflaVYMcTfOJjNMVl
 JeIg==
X-Gm-Message-State: ANhLgQ1qvlhckpWtL6xIvxm+0aqrlctHZZ/0geW2bQ0zKLwik354XPw6
 mhqBg8YJA/J/T6/jpo4OPMSeXiOsELTsPxhj6Pf7PlvszBziJalzs8rIQ/T8j4CrOJde1bgPEF5
 3+MoKix+lQVA=
X-Received: by 2002:a5d:4f85:: with SMTP id d5mr3266393wru.130.1583489350302; 
 Fri, 06 Mar 2020 02:09:10 -0800 (PST)
X-Google-Smtp-Source: ADFU+vsbhhdHMrLyvdfZPS6AAtbAghM9QG2L+RIQZnK93x6oBA/jbvFHdY0OlRf60x3Awm+Mu0zBMg==
X-Received: by 2002:a5d:4f85:: with SMTP id d5mr3266373wru.130.1583489350052; 
 Fri, 06 Mar 2020 02:09:10 -0800 (PST)
Received: from [10.201.33.17] ([195.166.127.210])
 by smtp.gmail.com with ESMTPSA id c2sm13000007wma.39.2020.03.06.02.09.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 06 Mar 2020 02:09:09 -0800 (PST)
Subject: Re: [PATCH] Enable the datetime module for the emu platform
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
References: <20200305215218.2996938-1-floppym@gentoo.org>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <dc1314b8-0ce1-631f-f6b4-afb464da631e@redhat.com>
Date: Fri, 6 Mar 2020 11:09:08 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200305215218.2996938-1-floppym@gentoo.org>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 207.211.31.81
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
X-List-Received-Date: Fri, 06 Mar 2020 10:09:23 -0000

Hello Mike,

On 3/5/20 10:52 PM, Mike Gilbert wrote:
> Fixes a build failure:
> 
> grub-core/commands/date.c:49: undefined reference to `grub_get_weekday_name'
> grub-core/commands/ls.c:155: undefined reference to `grub_unixtime2datetime'
> 
> Bug: https://bugs.gentoo.org/711512
> Signed-off-by: Mike Gilbert <floppym@gentoo.org>
> ---

Patch looks good to me and it fixes the issue.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Tested-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


