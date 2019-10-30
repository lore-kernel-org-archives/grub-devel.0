Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPnKT-0008U8-Ep
	for mharc-grub-devel@gnu.org; Wed, 30 Oct 2019 08:44:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38479)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iPnKQ-0008KF-E3
 for grub-devel@gnu.org; Wed, 30 Oct 2019 08:43:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iPnKN-0001pK-QU
 for grub-devel@gnu.org; Wed, 30 Oct 2019 08:43:57 -0400
Received: from mx1.redhat.com ([209.132.183.28]:46474)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iPnKN-0001nk-Fh
 for grub-devel@gnu.org; Wed, 30 Oct 2019 08:43:55 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id F1A93368E3
 for <grub-devel@gnu.org>; Wed, 30 Oct 2019 12:43:52 +0000 (UTC)
Received: by mail-wm1-f72.google.com with SMTP id d140so1560164wmd.1
 for <grub-devel@gnu.org>; Wed, 30 Oct 2019 05:43:52 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=Ux6+0XEwx91eOXV6crX65Wx0HUwSArykToLcyFoBSGQ=;
 b=ngpBKC1wjL3eT9q0T8MWrM/gItoHLBt/KEbe/xbs1P2sdv6LpMKgPBmxF5L/CnORjr
 rsYP7N9kDFUCv1FGeeD1OQGSfLO6xMKjjH653OOZXAvM9Kbba9a3oE9zhYC+E5YH3V7H
 2ns1z1hCA2A5Z9SSg53bYyOctuUJ/CTmYLE6J+4VOXSiAlK2lthhJOAsBJl0yphWMB3X
 m1y0r54FaBeNVl+fFHuJrZZzBduIdYH2gj2/W3/1RkFHkzm/MzNoR2FLtrR0kx6HslCC
 aM47TOBTyUS0wmXp1O0OWQ4B2wbQNUJbxkm5PqqhY1eCPe76Ab3RNeI1eJoj1UyLqTN7
 8xKw==
X-Gm-Message-State: APjAAAXac0VmqpYCwq5qihXhSTW5YORl4SKANliQQ1hIJbd0m2EFW4eF
 tVsGzzqbNbJ/dlYaq9jBU4b5sd4HCwAcJGQ1+NrQwxSl4tEEtudWFf2AzjuLSlnszVGZFwArtvz
 1R9RaAoHyp5Y=
X-Received: by 2002:adf:efd1:: with SMTP id i17mr23560770wrp.172.1572439431714; 
 Wed, 30 Oct 2019 05:43:51 -0700 (PDT)
X-Google-Smtp-Source: APXvYqxp0rG8ElvQoLi2x8qxdoJmFOhOux3lLdwW+1kLnBdl+4hHbrabqCwrrcGBo2C7ShGbnrh5fg==
X-Received: by 2002:adf:efd1:: with SMTP id i17mr23560753wrp.172.1572439431526; 
 Wed, 30 Oct 2019 05:43:51 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id x7sm130822wrg.63.2019.10.30.05.43.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Oct 2019 05:43:50 -0700 (PDT)
Subject: Re: [PATCH] Enable pager by default
To: Daniel Kiper <dkiper@net-space.pl>, phcoder@gmail.com
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>
References: <20191018124318.16361-1-javierm@redhat.com>
 <20191021145619.gewxm5eys4qu2ahp@tomti.i.net-space.pl>
 <6569e1ee-36e9-b774-0332-b746d591843b@redhat.com>
 <20191022140428.ignbsxgngmq4bm6x@tomti.i.net-space.pl>
 <59a34f9e-2fa2-2702-6896-b176e2b4ad79@redhat.com>
 <20191024145042.k3zybdll6cqiydz2@tomti.i.net-space.pl>
 <f8f4ab5f-e9be-9182-5dd0-ed2bc130f9b8@redhat.com>
 <20191030121201.uo3grz7v3tjevtok@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <ea486c07-1350-71a7-4ea4-824b449b3487@redhat.com>
Date: Wed, 30 Oct 2019 13:43:50 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.1
MIME-Version: 1.0
In-Reply-To: <20191030121201.uo3grz7v3tjevtok@tomti.i.net-space.pl>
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
X-List-Received-Date: Wed, 30 Oct 2019 12:43:59 -0000

On 10/30/19 1:12 PM, Daniel Kiper wrote:
> On Fri, Oct 25, 2019 at 11:02:04AM +0200, Javier Martinez Canillas wrote:

[snip]

>>
>> But I'll wait for the discussion to settle and a solution to be agreed upon,
>> before posting a new patch for this.
> 
> After some thinking it seems to me that Valdimir is right and we should
> not over-complicate the solution. Let's print the message on interactive
> screen how to enable paging.
>

Ok, sounds good to me.
 
> Daniel
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

