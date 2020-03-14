Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jD70e-0007D6-7V
	for mharc-grub-devel@gnu.org; Sat, 14 Mar 2020 09:39:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51656)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jD70b-0007Cl-9C
 for grub-devel@gnu.org; Sat, 14 Mar 2020 09:39:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jD70Z-0000hQ-PA
 for grub-devel@gnu.org; Sat, 14 Mar 2020 09:39:20 -0400
Received: from us-smtp-delivery-1.mimecast.com ([207.211.31.120]:48172
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jD70Z-0000dn-KO
 for grub-devel@gnu.org; Sat, 14 Mar 2020 09:39:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1584193158;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XSHmDH8tqJS5+Uy1weSG/+vnlaEGgjXfY6iaHpD8/uI=;
 b=K02grww/I2n6xKX7aPSVzt1/VVw8ysa3KHjbm541//gkwGVNevyc6AOVXW3M2e/PG6zYtF
 foopr2724/f2/JauSTECn+glmR5jI2HUd9TumwW7RKUD/bYhoSqzlmF82kffUVmSGUMUFP
 5AF9/Qd7ZVk2Wvd8F60rwBJIAXb0po4=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-333-kq3MkItMOQ-v1KzMyuY7lg-1; Sat, 14 Mar 2020 09:39:15 -0400
X-MC-Unique: kq3MkItMOQ-v1KzMyuY7lg-1
Received: by mail-ed1-f70.google.com with SMTP id ck15so10597417edb.6
 for <grub-devel@gnu.org>; Sat, 14 Mar 2020 06:39:14 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=XSHmDH8tqJS5+Uy1weSG/+vnlaEGgjXfY6iaHpD8/uI=;
 b=Z7lvHyHkc+/KnWVFcOvU8HaLUIRiAdB4qz10TjGwDsLaGnFDdhh9dKzFLRz3RwrzM9
 Jl/p0lsru/mtQnPOUQX/d5JFlw8Ke0L8NKXETYsw7MDtdT2UymDCxMYlvYO7CIrQSgEp
 +iROAjR/WWEFxuXxF4kZpBpPT7zZseRS8wCdDCtlT924F0s/WxJgmGeb79Fx1xbUYZ82
 NARWe2RNs3Bn4p5/rx3C7NAVfNK3lZnoxi3lqj8ujdNvJbZ2sHpS/4oMkYuScfphhVRD
 +vNkDjlEk8bczkdwqBhp0tZ0CFptD4qbr62SPDHIfIqhLMKcBiFI5XyCWs2r4L14j0fF
 x7mg==
X-Gm-Message-State: ANhLgQ2n08FdZ0ICRdSLts7AlnhKXx8vxXtKyuksM21uYUQpJVbH6uYa
 P5I1FRQBmHnSp5JcZ6l2C/LXKJpM5vjelU+J4WkGCa0Ut1d71eQjOKQT28DPRrEJCJ282Wqc1Vd
 GG2l76CJZlYU=
X-Received: by 2002:a17:906:1504:: with SMTP id
 b4mr6047775ejd.275.1584193153802; 
 Sat, 14 Mar 2020 06:39:13 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vvN12W7JMDgRLT9p0JnyhF6+dsWdNupsMYftg1vg3TT/6XFwgdLKZFLyp2augdRfP0mfElW+g==
X-Received: by 2002:a17:906:1504:: with SMTP id
 b4mr6047761ejd.275.1584193153509; 
 Sat, 14 Mar 2020 06:39:13 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id e4sm2312560edy.30.2020.03.14.06.39.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 14 Mar 2020 06:39:12 -0700 (PDT)
Subject: Re: [PATCH 07/10] kern/term: Accept ESC, F4 and holding SHIFT as user
 interrupt keys
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Hans de Goede <hdegoede@redhat.com>
References: <20200313191502.827748-1-javierm@redhat.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <eb3a48a9-374c-1c35-74d8-ad1290c09a98@redhat.com>
Date: Sat, 14 Mar 2020 14:39:10 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200313191502.827748-1-javierm@redhat.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 207.211.31.120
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
X-List-Received-Date: Sat, 14 Mar 2020 13:39:22 -0000

On 3/13/20 8:15 PM, Javier Martinez Canillas wrote:
> From: Hans de Goede <hdegoede@redhat.com>
> 
> On some devices the ESC key is the hotkey to enter the BIOS/EFI setup
> screen, making it really hard to time pressing it right. Besides that
> ESC is also pretty hard to discover for a user who does not know it
> will unhide the menu.
> 
> This commit makes F4, which used to be the hotkey to show the Windows
> boot menu during boot for a long long time, also interrupt sleeps /
> stop the menu countdown.
>

Hans pointed me out that this part of the commit message is wrong after
I modified his patch to use F4 as a hotkey instead of F8. I did this
because that was decided in the previous version of this patch:

https://lists.gnu.org/archive/html/grub-devel/2018-03/msg00136.html

But F4 is not a hotkey used by Windows so this whole paragraph should be
removed. And instead explain that F4 was chosen because is not used as a
hotkey to enter the BIOS setup by any vendor.

[snip]
 
> +int
> +grub_key_is_interrupt (int key)
> +{
> +  /* ESC sometimes is the BIOS setup hotkey and may be hard to discover, also
> +     check F4, which was the key to get the Windows bootmenu for a long time. */

And this comment should also be fixed since is wrong now.

I'll fix both issues on v2 but will wait first for review before doing that.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


