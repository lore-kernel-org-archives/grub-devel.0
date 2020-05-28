Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeCtA-00036L-8D
	for mharc-grub-devel@gnu.org; Thu, 28 May 2020 03:23:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jeCt8-000342-CQ
 for grub-devel@gnu.org; Thu, 28 May 2020 03:23:38 -0400
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:33374
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jeCt7-0007oQ-Hw
 for grub-devel@gnu.org; Thu, 28 May 2020 03:23:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1590650616;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FadWBGwcK0xPq2/tpIz2HR0Pv4fHzqFjfp1p1tMkx+A=;
 b=O6/Uda7phSHqThwjsNX0mPLo+qCm+pqxv7rQBLTAq4+1GBwjSdpggO0+Ok7a73K6DF1NDU
 0Y75HNkUVhjjBNUJHP80cQ9KobN47gT33vQSO0/3qT/wE86HkiGXGQNtz+DM7Pk71tNFkH
 c8dXiZhKv7xPcxcOP71iuFqy0D+GR3s=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-142-gUGyWz6kO6e-EeKIYnHGCQ-1; Thu, 28 May 2020 03:23:35 -0400
X-MC-Unique: gUGyWz6kO6e-EeKIYnHGCQ-1
Received: by mail-wr1-f70.google.com with SMTP id l1so8553459wrc.8
 for <grub-devel@gnu.org>; Thu, 28 May 2020 00:23:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=FadWBGwcK0xPq2/tpIz2HR0Pv4fHzqFjfp1p1tMkx+A=;
 b=XoUVIdHVI3d6ZjhLA5adDX7xhgIDx0re9p/nPXTETaqZ5SOxAnl3XVBLNiBXUPansC
 0skC3QUfVgAo7UjjT9kXYG7FcZkRxx4Kl9hXAPl30EEfQMhjsWANgJHzRnaRrsqG29zE
 rkISx247ZsxWDl9CQmGv1xI2lq2YFn/wPXsdzgT8a9TSker1sHWcyBgP4XNmkf6xDqes
 y0yM8O34fp+WTKQR4DeUDzA5iB4OjYlaygwk1/RF0xc3FX4Nqhv/VJt/lSkk2GmXhMFD
 d3IKxKwWRAQuFpGsbUk4UXo04TXoWvWiVDUVL/539yF/CyJHf+2/FLOHNw5txKAIRCah
 MYAA==
X-Gm-Message-State: AOAM5300Hc8xxocQcRoy2Jt+h4hNy155yTb9vxPUpq/gTVjrFOganuaM
 3O+F+UTDcSQ2XiQvvhQwC6xgLio7pErZcGiwbcNN/O5mH/T2LByQfMLsj6ddYaj2Mt1E612LyJ4
 GMXlpYUNKdXg=
X-Received: by 2002:adf:ab44:: with SMTP id r4mr2073446wrc.261.1590650614021; 
 Thu, 28 May 2020 00:23:34 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzi+26mrHu3Gi5N2n20nAGN9Gpp+VvXBB9EpCFKzHziqxcyJ/vjpOJgfU/piecMWRfi+cyRCg==
X-Received: by 2002:adf:ab44:: with SMTP id r4mr2073429wrc.261.1590650613788; 
 Thu, 28 May 2020 00:23:33 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id a6sm4998182wrn.38.2020.05.28.00.23.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 28 May 2020 00:23:32 -0700 (PDT)
Subject: Re: [PATCH 5/6] i386/efi/init: Drop bogus include
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: cjwatson@ubuntu.com, higgi1pt@gmail.com, fsf@martin-whitaker.me.uk,
 mailing-lists@martin-whitaker.me.uk, mjg59@srcf.ucam.org, olaf@aepfle.de,
 phcoder@gmail.com
References: <20200525190215.16390-1-daniel.kiper@oracle.com>
 <20200525190215.16390-6-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <a6b84236-51e2-9c20-3892-c8df86b5de57@redhat.com>
Date: Thu, 28 May 2020 09:23:31 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200525190215.16390-6-daniel.kiper@oracle.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=205.139.110.61; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-1.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/28 01:10:51
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Thu, 28 May 2020 07:23:38 -0000

On 5/25/20 9:02 PM, Daniel Kiper wrote:
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/kern/i386/efi/init.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/grub-core/kern/i386/efi/init.c b/grub-core/kern/i386/efi/init.c
> index da499aba0..a28316cc6 100644
> --- a/grub-core/kern/i386/efi/init.c
> +++ b/grub-core/kern/i386/efi/init.c
> @@ -27,7 +27,6 @@
>  #include <grub/efi/efi.h>
>  #include <grub/i386/tsc.h>
>  #include <grub/loader.h>
> -#include <grub/tpm.h>
>  
>  void
>  grub_machine_init (void)
> 

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


