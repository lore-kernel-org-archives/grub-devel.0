Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jC3jZ-0003hU-8z
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 11:57:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33899)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jC3jW-0003Wm-GI
 for grub-devel@gnu.org; Wed, 11 Mar 2020 11:57:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jC3jU-0008HY-KZ
 for grub-devel@gnu.org; Wed, 11 Mar 2020 11:57:22 -0400
Received: from us-smtp-1.mimecast.com ([207.211.31.81]:38045
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jC3jU-0008HT-Gb
 for grub-devel@gnu.org; Wed, 11 Mar 2020 11:57:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583942240;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CNZD9R4JfsvuTMfqIC0rRH9bWLYCSENtU8hfwFfYggg=;
 b=L/9m4red5/BjBzdCfM3wpn4CVPmqkxfH2+aDkyhgNbc/d9fI4UJPy3jtOtlv30diOIT+R+
 XtKJvUt5dij+sRboVuaIPo7R4zEYiSLutD/+OrlVMcQtLol5PSJvl08Tu9mJGfn7nnucu5
 YklCAYUw3kacZPki/TE1Ub7Uc7B6A04=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-307-UwbjnWMOPzmXFCtKUkAnLA-1; Wed, 11 Mar 2020 11:57:16 -0400
X-MC-Unique: UwbjnWMOPzmXFCtKUkAnLA-1
Received: by mail-wr1-f71.google.com with SMTP id j17so1144136wru.19
 for <grub-devel@gnu.org>; Wed, 11 Mar 2020 08:57:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=CNZD9R4JfsvuTMfqIC0rRH9bWLYCSENtU8hfwFfYggg=;
 b=SjgQZrjG98j5wDejOU8YP6vmPupvbCBj8bDRU27FkCnlfqgwcKz2no3EXlXRCenSpA
 zSrf0hdPOcsoPPln0ZNZKPDUuQbq8OsfsbQhBp96xzUzOGTNKgrOMgB0Rrg8Eem1k9I/
 TvqIlScmRPppeVfupYzpv1KQ+LlntabRtF9S4MWVttiug1WvDGovoCC610dNujt2SvAP
 T9PaHSAXCD0mMqvDKQPRqadWzqZ31YWomZsqzp/k5fRwvbHObCT5Ri+g0zaQKWYbxRBG
 DzYdNOa8xHtr7vDOYMh55EeNOeN0WxqWZyCtcnZ0NZ65luJ9iqpFXqL615lVi4T4z9zz
 3Y/A==
X-Gm-Message-State: ANhLgQ09f/Spz6IZ6o9OAioIfMEoR7lIVKm3cl01Kg+NWpxtfuk8ivar
 KtT9qIKSeB2ZZ3PgCbJfx6j4Og5Fj+ODehTNBUbdtOJ4eM/fNoX4y7IFqOKuJX4coLP77But5oJ
 VCXxxzVRA3fY=
X-Received: by 2002:a1c:25c5:: with SMTP id l188mr4671114wml.105.1583942235290; 
 Wed, 11 Mar 2020 08:57:15 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vsufT512eCSFUcrIoH1Us5oxpNaU7lWdrATiffCyJhfWx5ijPG+eo0J7x+fpcEPMbiu67QuWw==
X-Received: by 2002:a1c:25c5:: with SMTP id l188mr4671100wml.105.1583942235041; 
 Wed, 11 Mar 2020 08:57:15 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id s7sm32794100wrm.13.2020.03.11.08.57.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 11 Mar 2020 08:57:14 -0700 (PDT)
Subject: Re: compile error in master, restrict is missing
To: Olaf Hering <olaf@aepfle.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, pjones@redhat.com
References: <20200311084433.65e9d369.olaf@aepfle.de>
 <20200311103908.comjbljgbtyfrnsf@tomti.i.net-space.pl>
 <20200311115957.6aa21344.olaf@aepfle.de>
 <c55d2220-f79a-803f-8681-7e57bfc7821b@redhat.com>
 <20200311164149.5763e1e5.olaf@aepfle.de>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <b4348893-c6e0-cb1a-3044-3fbfb1ccb5ef@redhat.com>
Date: Wed, 11 Mar 2020 16:57:13 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200311164149.5763e1e5.olaf@aepfle.de>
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
X-List-Received-Date: Wed, 11 Mar 2020 15:57:23 -0000

On 3/11/20 4:41 PM, Olaf Hering wrote:
> Am Wed, 11 Mar 2020 12:30:01 +0100
> schrieb Javier Martinez Canillas <fmartine@redhat.com>:
> 
>> +#if !(defined(__STDC_VERSION__) && (__STDC_VERSION__ >= 199901L))   
>
> This does not help. I have seen similar code in one of the zstd headers.
> 

Yes, I mentioned in the commit message that it was taken from there...

I would had expected that change to avoid the build failure. I wonder
why it didn't help.

> Whatever the outcome will be, it should get a 'Fixes commit d5a32255d' tag.
>

Agreed.

Daniel said that instead he will add a -std=gnu99 option so the compiler
uses C99 even if is not its default.
 
> Olaf
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


