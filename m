Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jGRn3-0003Lm-6o
	for mharc-grub-devel@gnu.org; Mon, 23 Mar 2020 14:27:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34413)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jGRn0-0003Ks-EP
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:27:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jGRmy-000726-Vr
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:27:06 -0400
Received: from us-smtp-delivery-74.mimecast.com ([216.205.24.74]:48528)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jGRmy-0006yx-SI
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:27:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1584988024;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8Uul0IpMZt5lld7idSdDCISHwyF00d3Ze3COwdS663o=;
 b=PSBoHkaLCEtT/QDcFp2AUCni5Qciz1kyTgslsw20rDdzHKPX51GlpDgaA8b1HiobMoyAsW
 VboLnqA6FwIwqL4wD6SK65jRF31oGEdUtNvDkKrgU8e27+dG8jGl5RjhKqqD3SbZgTKWQh
 fPyFRvUFfz+UJRigkLnibbNjfZep8Zg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-465-u5fE3UoqMoWMlxLhO_fddg-1; Mon, 23 Mar 2020 14:27:02 -0400
X-MC-Unique: u5fE3UoqMoWMlxLhO_fddg-1
Received: by mail-wm1-f72.google.com with SMTP id f185so143064wmf.8
 for <grub-devel@gnu.org>; Mon, 23 Mar 2020 11:27:02 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=8Uul0IpMZt5lld7idSdDCISHwyF00d3Ze3COwdS663o=;
 b=pFUzni7za4gvdbxx1K58NwbcfE9BKzJLX9KWh7Eu8ZFeVkGOVspccLvONlyheUCz+L
 50iDxMc6eVe9HPgabE0aBAPkOkYMwoTVcOiR4qRX+iGa1SkM8Hl7ZmZJCsQZRniWm9wj
 C75N3tj5dVypPeJGyfQqnThop7jbuhtevy/wCgQDWtDeVci6Pdapv9G65hvLn326qAqX
 yVbi/GaV81FYxJxx+cpy3649CC9AxThl2cz3UC9/kGUOItJVlMLR86UVFe8YeQicpzQ1
 Ut2XTPe+BtdKXz7D1YuFpg77eg94cKFsz3WcYmMLV8J5C3jaKVDzJgzVfEoiNXdNWNqi
 XpQQ==
X-Gm-Message-State: ANhLgQ1CDiJ84232KNfJlktj7F1jWr3XNeTDYw4cP8046RUm+oG/ZjUk
 JPgb1sFsJYlUuwMgBz1cgqgRyiQxMUebV/KSB13Y9QsphQWzgNEnE5qYmQ8op3UFXeHU4lvnku6
 cf67olT2mEVQ=
X-Received: by 2002:a05:600c:4013:: with SMTP id
 i19mr694561wmm.17.1584988021136; 
 Mon, 23 Mar 2020 11:27:01 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vuRazY+1Gc98wAkfEJDus06HnIaCokcQ8lh1KtHbRUFExGjy92xUEpn07OYHUWc66NMVhLUsw==
X-Received: by 2002:a05:600c:4013:: with SMTP id
 i19mr694547wmm.17.1584988020952; 
 Mon, 23 Mar 2020 11:27:00 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id a8sm469798wmb.39.2020.03.23.11.27.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 23 Mar 2020 11:27:00 -0700 (PDT)
Subject: Re: [PATCH] grub.d: Use linuxefi and initrdefi commands if platform
 is efi
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
References: <20200323115315.5941-1-tianjia.zhang@linux.alibaba.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <e9266352-2dd1-5093-3cec-aa08d4c82079@redhat.com>
Date: Mon, 23 Mar 2020 19:26:59 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200323115315.5941-1-tianjia.zhang@linux.alibaba.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 216.205.24.74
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
X-List-Received-Date: Mon, 23 Mar 2020 18:27:07 -0000

On 3/23/20 12:53 PM, Tianjia Zhang wrote:
> When the platform is EFI platform, use 'linuxefi' and 'initrdefi'
> commands instead of 'linux' and 'initrd'.
>

These two commands are added by most distros as a part of their Secure Boot
patch-set, but aren't present in upstream GRUB so this patch doesn't apply.
 
Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


