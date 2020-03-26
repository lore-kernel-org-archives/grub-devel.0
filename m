Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHJmG-0000zb-Gz
	for mharc-grub-devel@gnu.org; Thu, 26 Mar 2020 00:05:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35599)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jHJmD-0000zM-UM
 for grub-devel@gnu.org; Thu, 26 Mar 2020 00:05:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jHJmC-00081u-RZ
 for grub-devel@gnu.org; Thu, 26 Mar 2020 00:05:53 -0400
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433]:36328)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jHJmC-00081k-K4
 for grub-devel@gnu.org; Thu, 26 Mar 2020 00:05:52 -0400
Received: by mail-pf1-x433.google.com with SMTP id i13so2140544pfe.3
 for <grub-devel@gnu.org>; Wed, 25 Mar 2020 21:05:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:subject:to:cc:references:from:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=R3diJs5W5qoWu/UcC3BbPVqZ9qR5wVurHlMpmgVeQYE=;
 b=UWOvfvOjgXwOE8vEIp/4cT4hT7RYwzK6wdk0Ht0b3l6kyqaYZk904QRstkU+bAv8ae
 FyggOrrBokw6rMmUZ4iVEsfOlxYtV3VqVFLasC5vRk/6RJIVGcRYbCnIkwIDbXn4aNqy
 wny4V5xaFKC587dvU+jXxcUcwCu087UsN+GWI5+7r5By/MHG4HvxbENBu9tdiN6HEjg9
 xqQ/67852rcpBaGFWgFK+Uvtezrpi1BUfcxfmL6N7EeyTrWKTQ4rZDxe4f/lcxzSvqpJ
 gAzdf9EAF4j/ErUVNUGbTd0I7dU4U2kefhIIZoQ4PUBBoLBSdgICqpAaQDa62ylDWtbR
 hVwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:subject:to:cc:references:from
 :message-id:date:user-agent:mime-version:in-reply-to
 :content-language:content-transfer-encoding;
 bh=R3diJs5W5qoWu/UcC3BbPVqZ9qR5wVurHlMpmgVeQYE=;
 b=rbnRCbNVH3jz+8atxO88Y3rnocLYZzmJDq+fh97FGdYkEoKQVwNqNakmVwheoeCTSu
 AkfiDX6RljtM4WTEyA1JOP7X5srkMSpJyNZgG5sqh0UMhDvBO9JeM6nCs3fnwpBrJ29G
 QQVZk6gqs345NgWS/cAIRFhZ1TlcsdslgbcMYwusXDrnzNShfliD72Zh52UP3v3ztD6Z
 aZNYcmCoIegcwwcVT5TqJ7uh4DTd5i+4ZoQzB6M/4vbf+rNjojz1zE+E1t1a5RuKJrVy
 q34BQb4cneEtgdsJFwmkFWY9wD8v3TkD568eU8b5WotoJ+kdBm30Q/g1qd3lxbVF2FOf
 EgbQ==
X-Gm-Message-State: ANhLgQ0XdJWbedOlZHk5XzBQr+AHPR8tefNRk4P2Z0v3Z+1OeSt6CDks
 s4HX8OPNUu3AbpKE1r+PIT6t32+G6gQ=
X-Google-Smtp-Source: ADFU+vvuePd1c2NVjj1obeige4ISPQ+AdzZSt9J3hZdHr91U+3V9BsFFt+p3k/oeDHbB2+gTOupvbw==
X-Received: by 2002:a62:e909:: with SMTP id j9mr7071672pfh.134.1585195551287; 
 Wed, 25 Mar 2020 21:05:51 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id w16sm538787pfj.79.2020.03.25.21.05.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 25 Mar 2020 21:05:50 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
Subject: Re: disk/mdraid1x_linux.c:181:15: warning: array subscript ...
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <c9220057-3f5d-ae09-6c86-7d5c17356e86@gmail.com>
 <9634719282783168194@scdbackup.webframe.org> <20200325072728.GA13446@mercury>
 <4529f884-f8d0-1cf5-0331-0c76d1b5e4bc@gmail.com>
 <20200326032939.GB4258@mercury>
From: PGNet Dev <pgnet.dev@gmail.com>
Message-ID: <be8b8c74-de20-0a2f-eacb-b68b1005e37d@gmail.com>
Date: Wed, 25 Mar 2020 21:05:49 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200326032939.GB4258@mercury>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::433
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
X-List-Received-Date: Thu, 26 Mar 2020 04:05:55 -0000

On 3/25/20 8:29 PM, Michael Chang wrote:
>> with your patches, no immediate mdraid1x or zfs build errors
> 
> Thanks a lot for your test and validation.
> 
>> one does surface, now, for ntfscomp ...
> 
> I am also using openSUSE, somehow I didn't have the ntfscomp build error
> on my gcc-10 build test. :(
> 
> Would you mind to start a new thread for it ?
> 
> Thanks,
> Michael

done

-->	https://lists.gnu.org/archive/html/grub-devel/2020-03/msg00240.html

o/


