Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLkTP-0007FH-Bf
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 05:24:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33696)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jLkTM-00079f-So
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:24:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jLkTK-0002tl-QH
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:24:44 -0400
Received: from us-smtp-1.mimecast.com ([207.211.31.81]:50394
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jLkTK-0002tR-M0
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:24:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1586251482;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BoXREXgkSQ2Gh1ssstEw6TytBvnvZbPQgYRfEqXOGvM=;
 b=e4gJx1IHusYB2JrFT24pJ0sPYRzixe2vQnfh5ZY0jrGEBczZS6vXNoMIauciXq9FZMuO9y
 7ZklBylzAMk2/Fg1ZOu5y19gcnSnS8AZDsC4TCOr1A/bW5NqwXDRskqhQKhVsugbYB7+Sr
 G8Hi0mbB4fZE0vkQ8zquJfcx19mUQxw=
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-477-f5V-u240NKmCsyhxQ5ujqg-1; Tue, 07 Apr 2020 05:24:41 -0400
X-MC-Unique: f5V-u240NKmCsyhxQ5ujqg-1
Received: by mail-ed1-f71.google.com with SMTP id h12so2533159edv.11
 for <grub-devel@gnu.org>; Tue, 07 Apr 2020 02:24:40 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=BoXREXgkSQ2Gh1ssstEw6TytBvnvZbPQgYRfEqXOGvM=;
 b=oP2hbZUPCzQBON7Bz4ojfPQPHjAdXSPNE9yj3oC61CzpxnjjFvOjIXS4igwCnnIg+W
 BqZCY9HZHwnPXPcPbGnsCxYjFDpyVxEJUFA2N6XP4RJKOvqHCiGnqhyDhzzR+B3+Nlkv
 Xe9m/3SiqZlA3//VFxb/5sgHnfxOKTijOiwNHo+uLa0nhXGw98sCK5LXV1kOFdsru9eJ
 rp/42wOoHvtfpAtOqdwLp38j699QOQw+3JsL0jMSdqZhTI76OPEcBQPW3CZ8Ai2n7YeS
 MJPO3AXT3BWns217k6SlsTeQlN+0zZwpIxMydL8IeNXMPtS1So+gxt1WCzlrVwvYgE5V
 TgOQ==
X-Gm-Message-State: AGi0PuYzYoBLQYsaXNS5ODNqqUUIUNECLZzi1CKWTeVCwzpbpoenZUQZ
 1YgwtRhJrspNJuz8kDd2TbnxhtXZBKMbFMNmVz/yWVvqw81JVxvOOvIoLocBQ7tH28Yaht48GXI
 /BDLqzcQX4Uc=
X-Received: by 2002:a17:906:b2c4:: with SMTP id
 cf4mr1168569ejb.190.1586251479675; 
 Tue, 07 Apr 2020 02:24:39 -0700 (PDT)
X-Google-Smtp-Source: APiQypL7tBnpYQ3JoxdZwhH6s0JMIdBsLo7ItEcVo3n32binT4R8RX1FuIqF3WqeGsyPtIUROuL1jw==
X-Received: by 2002:a17:906:b2c4:: with SMTP id
 cf4mr1168559ejb.190.1586251479536; 
 Tue, 07 Apr 2020 02:24:39 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id w4sm3176126ejz.44.2020.04.07.02.24.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 07 Apr 2020 02:24:38 -0700 (PDT)
Subject: Re: [PATCH v2 1/4] configure: Drop unneeded TARGET_CFLAGS expansion
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: eschwartz@archlinux.org, floppym@gentoo.org, leif@nuviainc.com,
 olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
References: <20200403124503.12779-1-daniel.kiper@oracle.com>
 <20200403124503.12779-2-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <60db7d27-ece3-551d-eb7b-400a87fdd25e@redhat.com>
Date: Tue, 7 Apr 2020 11:24:35 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200403124503.12779-2-daniel.kiper@oracle.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=windows-1252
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
X-List-Received-Date: Tue, 07 Apr 2020 09:24:46 -0000

On 4/3/20 2:45 PM, Daniel Kiper wrote:
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  configure.ac | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/configure.ac b/configure.ac
> index 88c0adbae..b2576b013 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -77,7 +77,7 @@ grub_TRANSFORM([grub-file])
>  
>  # Optimization flag.  Allow user to override.
>  if test "x$TARGET_CFLAGS" = x; then
> -  TARGET_CFLAGS="$TARGET_CFLAGS -Os"
> +  TARGET_CFLAGS=-Os
>  fi
>

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


