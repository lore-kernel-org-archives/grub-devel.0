Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifmBM-0004n2-FM
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 09:44:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46470)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1ifmBJ-0004lc-N1
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:44:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1ifmBF-0000lA-BG
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:44:34 -0500
Received: from us-smtp-2.mimecast.com ([205.139.110.61]:35643
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1ifmBF-0000fU-6R
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:44:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1576248268;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bS5WZ5qFCyQxha4KtdIQu2trUree5AP8R6yoMQVdUgA=;
 b=C9FprAjDm9DkHxpe/94N0dWvGgyAn6LevKHimMHORnRshVmEPIEZYHqOy1QelcpVf1UZOm
 JFR+V/DX6kfxLPPEdDmdbjhsuOi3B1Jpe/9P+D7ercWlvXVGafW2ozaIfXH8peDboDrPSB
 HGyryL59aKpIbd3ToOU7jE7pza5GgYs=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-174-Q1rJLGwLO_aQKOxGLtbVuQ-1; Fri, 13 Dec 2019 09:44:25 -0500
Received: by mail-wm1-f71.google.com with SMTP id z2so1849762wmf.5
 for <grub-devel@gnu.org>; Fri, 13 Dec 2019 06:44:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=bS5WZ5qFCyQxha4KtdIQu2trUree5AP8R6yoMQVdUgA=;
 b=NB8Dc9tdu+MnyLkSAd0Q9tfy2T6/MHW9YWxs+QR1/FGdS3NcdzSp+jC9CSGXNd/vID
 GdHS8QE1vRKZvMR3z8hMHGB0YorqtYWzIOJpesDfKliAyVsAgO81g2jkF3274VjnCfqV
 tgDhxK0NwnSpGMxMjQHUaCHdqTvK4NgEq0cr54lwGRBxFGwjXgmGPZvSpuE8y0yK3wv2
 1wUr5DfA3tLKn+Kb1NtGdNFWsnOczzUqEVrpF23rvW2xhhdVPbxOGek5zwQyrNiAtk+l
 NrqoynXy0Ch/4ieqzvbzWsvKC0YhqouHdTSqAoqUWoD/Iji2Gh0mG6FsQjmxdoAj/5p8
 vRfA==
X-Gm-Message-State: APjAAAWgAnSkdnI+ehaxLAeaH5oU62YjK6UH6shGiMCo/nxlmr5428le
 ft9rWda/7nVbL4qPlVxIHMuwsloz51L25zGMdaHoKhknDKxeoSQa1XhUIm2Khwk8eJpl4TQU1wQ
 MZ8MeRX78auM=
X-Received: by 2002:a05:600c:d7:: with SMTP id
 u23mr13129293wmm.145.1576248264096; 
 Fri, 13 Dec 2019 06:44:24 -0800 (PST)
X-Google-Smtp-Source: APXvYqwy9hR5mAF1f3f5MUVmHk5LTRLGQUJwVD7M8HtEI7ioSFJabMrT+U8LO8AgktJdH7pJMI9k2A==
X-Received: by 2002:a05:600c:d7:: with SMTP id
 u23mr13129275wmm.145.1576248263870; 
 Fri, 13 Dec 2019 06:44:23 -0800 (PST)
Received: from [192.168.1.14] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id e12sm10254537wrn.56.2019.12.13.06.44.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 13 Dec 2019 06:44:23 -0800 (PST)
Subject: Re: [PATCH v3 1/2] Add grub_util_readlink()
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Adam Jackson <ajax@redhat.com>, Daniel Kiper <daniel.kiper@oracle.com>
References: <20191030104815.25837-1-javierm@redhat.com>
 <20191105114225.cez3earozdphv2om@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <b7812dc7-44f8-e643-f733-bbf9e58e630f@redhat.com>
Date: Fri, 13 Dec 2019 15:44:21 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.2.2
MIME-Version: 1.0
In-Reply-To: <20191105114225.cez3earozdphv2om@tomti.i.net-space.pl>
Content-Language: en-US
X-MC-Unique: Q1rJLGwLO_aQKOxGLtbVuQ-1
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
X-List-Received-Date: Fri, 13 Dec 2019 14:44:38 -0000

Hello Daniel,

On 11/5/19 12:42 PM, Daniel Kiper wrote:

[snip]

>> --- grub-core/osdep/windows/hostdisk.c
>> +++ grub-core/osdep/windows/hostdisk.c
>> @@ -365,6 +365,12 @@ grub_util_mkdir (const char *dir)
>>    free (windows_name);
>>  }
>>
>> +ssize_t
>> +grub_util_readlink (const char *name, char *buf, size_t bufsize)
>> +{
>> +  return readlink(name, buf, bufsize);
>> +}
>> +
>>  int
>>  grub_util_rename (const char *from, const char *to)
>>  {
> 
> This change breaks Windows build. I think that you should drop it and
> do some #ifdefery in patch #2. I mean I would leave existing code for
> Windows only and add new code for POSIX compliant systems.
>

Ok, will do.
 
[snip]

>>  #if defined (__NetBSD__)
>> diff --git include/grub/osdep/hostfile_windows.h include/grub/osdep/hostfile_windows.h
>> index bf6451b6db4..8c92d0591bb 100644
>> --- include/grub/osdep/hostfile_windows.h
>> +++ include/grub/osdep/hostfile_windows.h
>> @@ -41,6 +41,8 @@ typedef struct grub_util_fd_dir *grub_util_fd_dir_t;
>>
>>  int
>>  grub_util_rename (const char *from, const char *to);
>> +ssize_t
>> +grub_util_readlink (const char *name, char *buf, size_t bufsize);
>>  int
>>  grub_util_unlink (const char *name);
>>  void
> 
> This change is also probably not needed then...
>

Do we really need this grub_util_readlink() indirection level then?
Can the #ifdef code for POSIX just use readlink(2) directly?
 
Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


