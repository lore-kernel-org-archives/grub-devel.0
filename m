Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQaOq-0008M0-5O
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2022 16:21:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38534)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hdegoede@redhat.com>)
 id 1oQaOl-0008K3-Mx
 for grub-devel@gnu.org; Tue, 23 Aug 2022 16:21:21 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:24785)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hdegoede@redhat.com>)
 id 1oQaOh-0003V8-Mw
 for grub-devel@gnu.org; Tue, 23 Aug 2022 16:21:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1661286061;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1UWvtYdnsUS9GSrXSiMKKl1UINM4rFuWBZlHPKb86Zs=;
 b=h+j1WnzZgOLpZ+wAOhqmN7+6LnvnFZUsEDk9WMFA1fvumhcvtDZbKpD8vZRSyJH/2JjhoR
 /tZner6z0YC5R6TQ9DSyIghmYPbpJCdUA8hQWrgDiBq5tOT9Lb9L9vMgS1vZFLVdQnc4RI
 9hx4zSqLDQuE//HMmQ7gqPcUCq11CBA=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-137-BdwqMPyBNsyR0QdYO41mqA-1; Tue, 23 Aug 2022 16:19:35 -0400
X-MC-Unique: BdwqMPyBNsyR0QdYO41mqA-1
Received: by mail-ed1-f70.google.com with SMTP id
 y10-20020a056402358a00b00446da94e669so3819363edc.3
 for <grub-devel@gnu.org>; Tue, 23 Aug 2022 13:19:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc;
 bh=1UWvtYdnsUS9GSrXSiMKKl1UINM4rFuWBZlHPKb86Zs=;
 b=G6rKuXi9rSdVL4Zr5ZL/VnMHlx2pC9U0mAVTQ9GhrGrcEqbjWp4N2kce4IsfVQ1E0y
 OMogCQuzzJa2tF2VGr3FkNzudq5Bn+0QLn4qZS27sJ4PL0U43rCRfTcgs5i6NuUctQ8z
 gp/+/51jrcEBe8Bjl6chh+EXJP81NdUtYSIJ8zerrxtIEko+3Sen0ZrVKLYeUBpHSatE
 jskPxziZZ9yYEKcIpPHqSDu8bfpFoexbLU76r+L0JPBZk/Ax8mLnHs/a6/fEi4aFkKrr
 To1aEryMoeyWissMWzvGQEFgH9clnYAPlP6ZgypRmhjMgIHBypGQOlTYcPf3M+ikKvQ6
 6idA==
X-Gm-Message-State: ACgBeo00AV5zMONQz4Z15xwswvPCSe/SKfKOpVmy8e7EDk5usb01WSuW
 Xs7nchwwYs8yPvFWbcrn3wdvgPDZJ2RRYD4np7yr8kSASbuZ+P+4IqoEpopBD/5NsZpRUgzYYz9
 HAZ+jxbikkzep1KxlHR397quNCes36ni2YN0r+OVbLV9qiy8wOWmfPfC7VRvFeKU=
X-Received: by 2002:a17:906:9bf0:b0:73d:81e8:54b3 with SMTP id
 de48-20020a1709069bf000b0073d81e854b3mr794611ejc.258.1661285973722; 
 Tue, 23 Aug 2022 13:19:33 -0700 (PDT)
X-Google-Smtp-Source: AA6agR71cPmJ/2LUARG7LIn+8aGX2FDEhY/X8DGglbxdXYNf3IrOVR1jzS838f0kPI6U/4lySiOVtw==
X-Received: by 2002:a17:906:9bf0:b0:73d:81e8:54b3 with SMTP id
 de48-20020a1709069bf000b0073d81e854b3mr794598ejc.258.1661285973431; 
 Tue, 23 Aug 2022 13:19:33 -0700 (PDT)
Received: from ?IPV6:2001:1c00:c1e:bf00:d69d:5353:dba5:ee81?
 (2001-1c00-0c1e-bf00-d69d-5353-dba5-ee81.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:c1e:bf00:d69d:5353:dba5:ee81])
 by smtp.gmail.com with ESMTPSA id
 gh35-20020a1709073c2300b0072f0a9a8e6dsm233330ejc.194.2022.08.23.13.19.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 23 Aug 2022 13:19:32 -0700 (PDT)
Message-ID: <2e52cefd-e7d7-4c12-f271-844c973adf9e@redhat.com>
Date: Tue, 23 Aug 2022 22:19:32 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.12.0
Subject: Re: Lagging cursor in GRUB menu with HiDPI display
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Paul Menzel <pmenzel@molgen.mpg.de>
References: <d363d122-f176-cadf-12b2-95307fbfdeb2@molgen.mpg.de>
From: Hans de Goede <hdegoede@redhat.com>
In-Reply-To: <d363d122-f176-cadf-12b2-95307fbfdeb2@molgen.mpg.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=hdegoede@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Aug 2022 20:21:21 -0000

Hi Paul,

On 8/23/22 17:01, Paul Menzel wrote:
> Dear GRUB folks,
> 
> 
> Trying to navigate the GRUB menu on a HiDPI display (GOP driver), in this case a Dell XPS 13 9370, the cursor response is quite lagging. Especially in the edit mode (c) moving around a line is quite slow. Each step takes, I’d say, half a second.
> 
> Using a font with a bigger size, it’s still reproducible.
> 
> Is that a known problems, and do you know of workarounds?

This sounds like your grub build may not have this patch yet:

https://lists.gnu.org/archive/html/grub-devel/2022-01/msg00170.html

That patch at least fixes the drawing of the regular boot menu
being slow when using the EFI console (so when NOT using
grub's gfxterm console).

Assuming you are not using grub's gfxterm for the console,
then you could try that as a workaround.

Regards,

Hans


