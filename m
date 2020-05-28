Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeCNA-0004So-Ql
	for mharc-grub-devel@gnu.org; Thu, 28 May 2020 02:50:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45494)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jeCN9-0004RZ-DJ
 for grub-devel@gnu.org; Thu, 28 May 2020 02:50:35 -0400
Received: from us-smtp-1.mimecast.com ([207.211.31.81]:46951
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jeCN8-00036v-DR
 for grub-devel@gnu.org; Thu, 28 May 2020 02:50:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1590648632;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lzOFz+ljgrF5Zy7+NY6pDoNJN0tsNSF2vWiwe2mClJY=;
 b=JP0hvcNEggJkR+aAERUEOlQtWwLWrrmflcidkzl/z+46LOUzpY1JxpXsDD/GCqZJ1oaroJ
 zUzLUBQHRFmj1vz97xAtANDhWf88UlrrnQbK0QB72SdhogdIDW5u4HCvyihIrzTDnj4F3w
 8MrF5PJx4YSDzstdCIfSPIyoHmGPPNA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-191-Wn451IwoMxu_CLgKm3E7Sg-1; Thu, 28 May 2020 02:50:31 -0400
X-MC-Unique: Wn451IwoMxu_CLgKm3E7Sg-1
Received: by mail-wm1-f70.google.com with SMTP id b65so392029wmb.5
 for <grub-devel@gnu.org>; Wed, 27 May 2020 23:50:30 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=lzOFz+ljgrF5Zy7+NY6pDoNJN0tsNSF2vWiwe2mClJY=;
 b=iNi5u7nP8OOWIwThWwGh0swhGYnxae3UrVU5Xk7d3l+SMOO38/Std8rynuUQHwRY2s
 auuBU8/VEgJ0nyCc8N4QJXfadeGQxI9XrzRm0yM3nRmgvD5fDxUXXdFdG35wCwB3kj3L
 9Pnkxkoex9F7B+VH7Zv3sQQVmQiER/7M31uTtOMfHKqF9j87FP/susAR+3f40CTPFkuT
 nPnLqhHOTJESZ9w0ZogcAbrG85YSwjKdbhx/BSiU+UhejHY0CiFQEeuu1AbEG2xr3i7c
 vHvCxjJW3rwUGiKSsjTZoEMzz3NnTg9gh33CMXfYc0iq6f6ZcZGV/Yh3i8neXjfqq8IO
 s1FQ==
X-Gm-Message-State: AOAM532xypHoYJlhIXk4T4ci1l09Y/jltKwybThkak9gwVbSs74QjeQL
 sqewp7GE45cGIwcJ9lWlUgPE2llXUv7PaV0iBfV43RvaKcDrzjG2xn1p/L3Kji8jZvS4lm8RTA/
 oQLcR0NC2ayQ=
X-Received: by 2002:a1c:2bc2:: with SMTP id r185mr1960728wmr.49.1590648630043; 
 Wed, 27 May 2020 23:50:30 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJx466cUVobNhs6euiA7J8KyEBi8S0gw4qRPcc6slGAX//E7Kkoemom3God07y4Wt+WlDQN6YQ==
X-Received: by 2002:a1c:2bc2:: with SMTP id r185mr1960712wmr.49.1590648629844; 
 Wed, 27 May 2020 23:50:29 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id p4sm4946971wrq.31.2020.05.27.23.50.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 27 May 2020 23:50:29 -0700 (PDT)
Subject: Re: [PATCH 1/6] grub-install: Fix inverted test for NLS enabled when
 copying locales
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: cjwatson@ubuntu.com, higgi1pt@gmail.com, fsf@martin-whitaker.me.uk,
 mailing-lists@martin-whitaker.me.uk, mjg59@srcf.ucam.org, olaf@aepfle.de,
 phcoder@gmail.com
References: <20200525190215.16390-1-daniel.kiper@oracle.com>
 <20200525190215.16390-2-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <fa9ca5e1-90ed-0a08-fc88-d6d540ab910d@redhat.com>
Date: Thu, 28 May 2020 08:50:27 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200525190215.16390-2-daniel.kiper@oracle.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=207.211.31.81; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-1.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/28 02:50:32
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Thu, 28 May 2020 06:50:35 -0000

On 5/25/20 9:02 PM, Daniel Kiper wrote:
> From: Martin Whitaker <fsf@martin-whitaker.me.uk>
> 
> Commit 3d8439da8 (grub-install: Locale depends on nls) attempted to avoid
> copying locale files to the target directory when NLS was disabled.
> However the test is inverted, and it does the opposite.
> 
> Signed-off-by: Martin Whitaker <fsf@martin-whitaker.me.uk>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


