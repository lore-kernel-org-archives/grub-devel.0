Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iP4h9-0005aV-R0
	for mharc-grub-devel@gnu.org; Mon, 28 Oct 2019 09:04:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56748)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iP4h5-0005Sq-OD
 for grub-devel@gnu.org; Mon, 28 Oct 2019 09:04:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iP4h3-0001zq-12
 for grub-devel@gnu.org; Mon, 28 Oct 2019 09:04:22 -0400
Received: from mx1.redhat.com ([209.132.183.28]:33612)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iP4h2-0001z5-RE
 for grub-devel@gnu.org; Mon, 28 Oct 2019 09:04:20 -0400
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id DDCEC859FF
 for <grub-devel@gnu.org>; Mon, 28 Oct 2019 13:04:18 +0000 (UTC)
Received: by mail-wm1-f70.google.com with SMTP id t203so2064866wmt.7
 for <grub-devel@gnu.org>; Mon, 28 Oct 2019 06:04:18 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=2EOgHjgSHLE9wwZJ6qgbbAKJH0PKgxGWyAdul83ELng=;
 b=MCva2iEZh4RJg0A4ctDoLE1Wy7qmjKqVAwM6BaphxWdOKXNtzf2xzoWAD67xwy5Y+3
 djlrmqihkilZOe8wvcYgmOcZe6I0rnBJBYodUEvks07nfKzbwJm/GZEGXdMvffVPKF1G
 rObrIVL9+l6UyvSysPHCCxzKKMrxhE9XbpMNjrw7QdeZXAJPY0VI28NdgZWts20R0U3G
 No7MK21+ibDqy47/uAbhp909/0wkLWdRvlbEXjgJFRd4vrYznlh+z16TM9vOjOxYV4ik
 1TdzIQIHWxs9wjx3VKEwRpPs49ZK7gWaGwxVfLibwbDZ6vyPUQZNP2UFNaYw8ozq06Bu
 5ntQ==
X-Gm-Message-State: APjAAAXtsMf1wvp43oVK7bL/C1EwXE4hK8Txsx3KIzPO5WmOjQHbd11Q
 GYmuW2wvMpOHvOQOUrS6a47lCf3l22KYvAVvheJlypF+05vCDC07ZayKwlNHJEpgWi5A9412urt
 VEI9j3JKsHuk=
X-Received: by 2002:a1c:f401:: with SMTP id z1mr15100448wma.66.1572267857680; 
 Mon, 28 Oct 2019 06:04:17 -0700 (PDT)
X-Google-Smtp-Source: APXvYqxGnrIiDQ3cQntOP12ax8bVw22YiNYzZuFPY6eb66skmL4aNGOWQLbkoOjcq4/3+tcFi01Ztw==
X-Received: by 2002:a1c:f401:: with SMTP id z1mr15100434wma.66.1572267857492; 
 Mon, 28 Oct 2019 06:04:17 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id u7sm12582164wre.59.2019.10.28.06.04.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Oct 2019 06:04:16 -0700 (PDT)
Subject: Re: [PATCH 1/2] Add grub_util_readlink()
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Adam Jackson <ajax@redhat.com>
References: <20191018124221.15934-1-javierm@redhat.com>
 <20191023091919.skto4jn5k5llvaub@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <8f303e1e-5989-bb5b-f217-4373ef1acf02@redhat.com>
Date: Mon, 28 Oct 2019 14:04:15 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191023091919.skto4jn5k5llvaub@tomti.i.net-space.pl>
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
X-List-Received-Date: Mon, 28 Oct 2019 13:04:26 -0000

Hello Daniel,

On 10/23/19 11:19 AM, Daniel Kiper wrote:
> On Fri, Oct 18, 2019 at 02:42:20PM +0200, Javier Martinez Canillas wrote:
>> From: Peter Jones <pjones@redhat.com>
>>
>> Add a grub_util_readlink() helper function.
> 
> OK but for patches like that one I will be always asking for an explannation
> in the commit message why we need this functionality/function(s). So, please
> always add it. If you do that for this ptach feel free to add my RB.
>

Yes, sorry for missing that there wasn't an explanation about why the
change is needed. I've added now a proper commit message for v2.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

