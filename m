Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifm0y-000502-PS
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 09:33:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59314)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1ifm0v-0004xc-CM
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:33:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1ifm0u-0000Ua-B5
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:33:53 -0500
Received: from us-smtp-2.mimecast.com ([205.139.110.61]:30518
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1ifm0u-0000St-5M
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:33:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1576247631;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=X4c4g0xnnGxM9fk5QO4pdDj94NaMeoGltl0qPNh9SSs=;
 b=fFOdQk484+10FjlGM4uyG6vLqNEIL+wfm79Rj77eZ9syp3I4qyEK4vWfCApNLTKaA7m+jC
 0u8chP4tD8MY7gwmYtjjaVvZFTEirossJopfgCXNZwBuTnvA4efrUH2JmAKzejV1z/ZTd7
 GkTEBMoVtm2/Jxh5xRw0X0chV39pKGU=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-378-wBn5bIQuN9G6WebSGidY2Q-1; Fri, 13 Dec 2019 09:33:48 -0500
Received: by mail-wr1-f70.google.com with SMTP id z10so2621196wrt.21
 for <grub-devel@gnu.org>; Fri, 13 Dec 2019 06:33:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=X4c4g0xnnGxM9fk5QO4pdDj94NaMeoGltl0qPNh9SSs=;
 b=JdHVutvsj2cl4gEVHdv1yvzV6tbDefwZDmI2IYuGIW9cqsdQ6zZulMkbozqIHGtIre
 GbU4kbA4FQrdqqyJVq5y2Vouk6NOzQwIkOz1tK0ApgcAib8Dm/xMhNtHVNpK00mn9VQT
 BssaprlKN5DgfCnsGvcHsT8rjaDqxzJo8E6r3ldEBpfxMPqjcpcN6GSAolcNs81tr8kG
 W5ZXxDgg/A0aNFYsLHa7UIJZNWL4WSsvpCeLtUwBBjHJ+nOl0nBTyPotuDUqKaoF0eZB
 1rGYcUzjM32HWpGzAmsjuJrS1tn+Nki/aiv+g1T0Q9gPqtqzAn3EVfT4TdyoafJcfLjp
 5BQA==
X-Gm-Message-State: APjAAAVtSRwX/wDYzD/E/h6haRaRX5pbt2UM+czxd6QjDKWNl/7VuDY4
 rTtqEomTUQyUzVqo8JCq7ofgvbWyhKhM1aM17VI18WILrGJcn2kc6qIE3M20JFsKagbsllaAXOU
 XxPfzn+xDsZE=
X-Received: by 2002:a1c:145:: with SMTP id 66mr4354747wmb.11.1576247626921;
 Fri, 13 Dec 2019 06:33:46 -0800 (PST)
X-Google-Smtp-Source: APXvYqzj6ahzGOD2TNBdPsTTvVUNQarXJuC4g1g+NAdq1zbZT6/cdX9ccxvVWeD1OFgSwu/lWxdpCg==
X-Received: by 2002:a1c:145:: with SMTP id 66mr4354729wmb.11.1576247626762;
 Fri, 13 Dec 2019 06:33:46 -0800 (PST)
Received: from [192.168.1.14] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id w8sm10812882wmm.0.2019.12.13.06.33.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 13 Dec 2019 06:33:46 -0800 (PST)
Subject: Re: [PATCH] ofnet: Fix incorrect mask for ppc64
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20191031103450.3436-1-javierm@redhat.com>
 <CAEaD8JOaa8-MC39p-DPfHkkvh+71P7K+Ny4hr83E2y2F7m+2mw@mail.gmail.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <8a919d06-2904-0f96-1d76-9c94beb93e56@redhat.com>
Date: Fri, 13 Dec 2019 15:33:44 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.2.2
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOaa8-MC39p-DPfHkkvh+71P7K+Ny4hr83E2y2F7m+2mw@mail.gmail.com>
Content-Language: en-US
X-MC-Unique: wBn5bIQuN9G6WebSGidY2Q-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 205.139.110.61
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
X-List-Received-Date: Fri, 13 Dec 2019 14:33:54 -0000

Hello Vladimir,

Thanks a lot for your feedback.

On 10/31/19 12:58 PM, Vladimir 'phcoder' Serbinenko wrote:
> Please don't chain swap_bytes32 with le_to_cpu32 as it's a less readable
> equivalent of be_to_cpu32
>

That's correct. In fact I think that the patch is wrong and what we should
do is just to drop the grub_le_to_cpu32() instead. I'll get access to a
ppc64le machine to test and post a v2 doing that.
 
Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


