Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLmY8-0000HD-IV
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 07:37:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53489)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jLmY6-0000CU-8B
 for grub-devel@gnu.org; Tue, 07 Apr 2020 07:37:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jLmY4-0002tO-O7
 for grub-devel@gnu.org; Tue, 07 Apr 2020 07:37:45 -0400
Received: from us-smtp-delivery-1.mimecast.com ([207.211.31.120]:55113
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jLmY4-0002sy-Jo
 for grub-devel@gnu.org; Tue, 07 Apr 2020 07:37:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1586259464;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XZ/Jul/WCldjoAqXmq5u3xQFbTGolnQINj5CmrkJzVk=;
 b=D6wnf1pLSdqwk9mUEz9nf9oWOrID59h0UhNHTlRPz0Mr+J1XUd9adt6hSrhgGcL+UHhnyn
 BZKNOC8XnNlLBUlxT2p7M0pmeS/G0CSU/ZjSK2AaQ7njje5goElaBsoypYSX/ZhzLksGC+
 5NEt9nRrFYnQE/TO9lpXPxQYksEV0pw=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-57-VgdbqjSjOL-o_D26qTg87w-1; Tue, 07 Apr 2020 07:37:42 -0400
X-MC-Unique: VgdbqjSjOL-o_D26qTg87w-1
Received: by mail-wr1-f72.google.com with SMTP id i18so1588136wrx.17
 for <grub-devel@gnu.org>; Tue, 07 Apr 2020 04:37:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=XZ/Jul/WCldjoAqXmq5u3xQFbTGolnQINj5CmrkJzVk=;
 b=Yf7+nHhhr+ofKNfa/gr68mrV94uo4ENfJDLECHe9uYO879NvFWUXJjUvTWiAoZ8FTb
 hGyC9GkZIYZWiwv7iPcvlycF1U+UCidrM2vTFUhpR+bEtfJIfsx4rJFjeVUXLRRIDpSi
 iuJ3YBfjOiRZ4FS57bp5zS+/WGRuPyigSJeBs9O9DlGGAOwyMldMpol+8ENC+3H7XQqQ
 SKJFh5kt8LiLiliQ3e3a0PCikjZn9RMinM+1SxjnZGSzkj/Ch2xsW2rjGYHRvhgzFrRU
 zn8IgGyPd3eqr+/DCBNCHAGCoXIbFTRFgNeVK5u2lvwS544YM8lB2boQryLysvrVBRUu
 IxvA==
X-Gm-Message-State: AGi0Pubrk2cYwIQAxnfoIyLOQYdQf96+hxnp8On+S3NV/Yk1r4bX4c7B
 h0qdMyBZp2nvrkNXFTiSFmff/k/WMXm0S84UtUHmspzqy3zVPr1GGqMaDRIdZRQalRoPd0oUr7G
 PBORsR0D3nrQ=
X-Received: by 2002:a1c:82:: with SMTP id 124mr1852823wma.63.1586259461354;
 Tue, 07 Apr 2020 04:37:41 -0700 (PDT)
X-Google-Smtp-Source: APiQypKP+wl9CREYecDz1qGNmljworenmNWP8f5L+4/m8k2E5GOv2zTKSVsrw7VM5wq3CtToyUuZtQ==
X-Received: by 2002:a1c:82:: with SMTP id 124mr1852799wma.63.1586259461064;
 Tue, 07 Apr 2020 04:37:41 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id r5sm14442767wrt.8.2020.04.07.04.37.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 07 Apr 2020 04:37:39 -0700 (PDT)
Subject: Re: [PATCH v2 2/4] configure: Enforce gnu99 C language standard
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, eschwartz@archlinux.org, floppym@gentoo.org,
 leif@nuviainc.com, olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
References: <20200403124503.12779-1-daniel.kiper@oracle.com>
 <20200403124503.12779-3-daniel.kiper@oracle.com>
 <0d9659d3-dc03-9f50-8bd6-c62afe0848b2@redhat.com>
 <20200407104120.ky53dwbi2b3gvbtb@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <21e70d94-6ef0-8949-4cd3-769bd0183127@redhat.com>
Date: Tue, 7 Apr 2020 13:37:38 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200407104120.ky53dwbi2b3gvbtb@tomti.i.net-space.pl>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=windows-1252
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
X-List-Received-Date: Tue, 07 Apr 2020 11:37:47 -0000

On 4/7/20 12:41 PM, Daniel Kiper wrote:
> On Tue, Apr 07, 2020 at 11:38:16AM +0200, Javier Martinez Canillas wrote:
>> On 4/3/20 2:45 PM, Daniel Kiper wrote:
>>> Commit d5a32255d (misc: Make grub_strtol() "end" pointers have safer
>>> const qualifiers) introduced "restrict" keyword into some functions
>>> definitions. This keyword was introduced in C99 standard. However, some
>>> compilers by default may use C89 or something different. This behavior
>>> leads to the breakage during builds when c89 or gnu89 is in force. So,
>>> let's enforce gnu99 C language standard for all compilers. This way

I got confused by the intention of this patch since you said enforce
here. Probably it should something like set gnu99 by default and allow
users to override.

[snip]

>>>
>>
>> I would add a comment here explaining why gnu99 is enforced.
> 
> I am not convinced that we should repeat here what is said in the commit
> message...
>

I disagree. If you are reading this file is much easier to read the comment
than having to do a git blame and git show to figure out the rationale of it.

>>> +BUILD_CFLAGS="-std=gnu99 $BUILD_CFLAGS"
>>> +HOST_CFLAGS="-std=gnu99 $HOST_CFLAGS"
>>> +TARGET_CFLAGS="-std=gnu99 $TARGET_CFLAGS"
>>> +
>>
>> Do you want to allow distros to override the -std option or do you want to
>> always force to use gnu99? If the latter then I think instead it should be:
>>
>> BUILD_CFLAGS="$BUILD_CFLAGS -std=gnu99"
>> HOST_CFLAGS="$HOST_CFLAGS -std=gnu99"
>> TARGET_CFLAGS="$TARGET_CFLAGS -std=gnu99"
> 
> I want to allow everybody to override the defaults. In general I think
> that we should not impose any artificial limits. If user wants to shoot in
> his/her foot he/she should be allowed to do that... In most cases...
>

Yes, that makes sense to me. Specially since as Leif said one could want to use
a higher version. I just asked since it wasn't clear to me.

The change looks good, so if you re-post feel free to add

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
 
Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


