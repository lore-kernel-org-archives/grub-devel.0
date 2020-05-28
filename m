Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeCi2-0000yw-Dz
	for mharc-grub-devel@gnu.org; Thu, 28 May 2020 03:12:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48576)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jeCi1-0000yS-5j
 for grub-devel@gnu.org; Thu, 28 May 2020 03:12:09 -0400
Received: from us-smtp-delivery-1.mimecast.com ([207.211.31.120]:30020
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jeCi0-0003ly-CS
 for grub-devel@gnu.org; Thu, 28 May 2020 03:12:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1590649927;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Jf6XS+lF+OpI9g3yquK+33tYW5HdX2M7VVmaA1n9M2Q=;
 b=gjOLq/649RUqiPlkqi7G7WeJZRbxJAsT3yMLV8PNBf59cMzKSSXqKFhmWJNRSwoNQjNnXc
 9QXRqttyiSY63CkRQsNPZs6bSa6kl4VNQDvkql8pFJRph7cdbeG3aNEy0p3cTUKApGHpmd
 2dU+CVL82Dh/T8+xKxC+RZyePlIN7ks=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-381-0i6XXltWNdWZEgkDRWU3GA-1; Thu, 28 May 2020 03:12:04 -0400
X-MC-Unique: 0i6XXltWNdWZEgkDRWU3GA-1
Received: by mail-wm1-f72.google.com with SMTP id x11so407156wmc.9
 for <grub-devel@gnu.org>; Thu, 28 May 2020 00:12:04 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=Jf6XS+lF+OpI9g3yquK+33tYW5HdX2M7VVmaA1n9M2Q=;
 b=booRCtdfPtrqZuYYHLKA1PvwxIGODU/U4FdeY6IXGPvEmPeoB+J98KX8BaNmK/tD/a
 Bwk14miA/2G8IIqZXtX7noVxpYeXIr+Tm7KzSPp/jgLB1AfO2yESFnboOOz+wAgUvUQb
 xvUjSVqglE/+H/nLRKp/iEuVQ/dM9CL0Kt7/wFnaWArw06JgjXadqg1I64LHl3+BdJNP
 /QVuWptuuUF2SPyCXU9U6CnitnRc56KRJ5fmfGmFFBDujG4zpuWan7QTILuDfuz+bLNo
 BXlar6+jYiWYJ6ETiNVy2uobkgJQhezojY/XDWd7VYeLlM6AtXab+3dQojYLp50jhBe/
 lQzw==
X-Gm-Message-State: AOAM532LKF9A/mspxZEnR9hSGfJpQJi/9bxTAA5Iqr7gkeYaFYUuMWG3
 zz0o/HryXDyaRv1g77vzSsukX+sIh1Eupvl2PBwRk1phonF+UeViWyHBMf348tk0n5F3IhlYlKf
 eCfRqZk/Ml7g=
X-Received: by 2002:a1c:5606:: with SMTP id k6mr2066041wmb.10.1590649923172;
 Thu, 28 May 2020 00:12:03 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJz/mB7NvYIX9frSsP0/gFeRL8PljbJiZzXZUvQBvuwu6suOVZ9ekMy5Fb8hRP5eY5MUjxzseg==
X-Received: by 2002:a1c:5606:: with SMTP id k6mr2066017wmb.10.1590649923001;
 Thu, 28 May 2020 00:12:03 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id a10sm5143982wmf.46.2020.05.28.00.12.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 28 May 2020 00:12:02 -0700 (PDT)
Subject: Re: [PATCH 3/6] docs: Fix devicetree command description
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: cjwatson@ubuntu.com, higgi1pt@gmail.com, fsf@martin-whitaker.me.uk,
 mailing-lists@martin-whitaker.me.uk, mjg59@srcf.ucam.org, olaf@aepfle.de,
 phcoder@gmail.com
References: <20200525190215.16390-1-daniel.kiper@oracle.com>
 <20200525190215.16390-4-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <68cf1cae-2e8b-c1af-9155-ff58d8a6770c@redhat.com>
Date: Thu, 28 May 2020 09:12:01 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200525190215.16390-4-daniel.kiper@oracle.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=207.211.31.120; envelope-from=javierm@redhat.com;
 helo=us-smtp-1.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/28 03:11:04
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Thu, 28 May 2020 07:12:09 -0000

On 5/25/20 9:02 PM, Daniel Kiper wrote:
> Specifically fix the subsection and drop bogus reference to the GNU/Linux.
> 
> Reported-by: Patrick Higgins <higgi1pt@gmail.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


