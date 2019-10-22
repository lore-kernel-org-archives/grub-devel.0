Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iMpYl-0000oP-H6
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2019 04:30:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46413)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iMpYh-0000ne-Rg
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:30:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iMpYg-0005wL-1M
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:30:26 -0400
Received: from mx1.redhat.com ([209.132.183.28]:52068)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iMpYf-0005w7-RV
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:30:25 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 908215945E
 for <grub-devel@gnu.org>; Tue, 22 Oct 2019 08:30:24 +0000 (UTC)
Received: by mail-wm1-f72.google.com with SMTP id z205so7085169wmb.7
 for <grub-devel@gnu.org>; Tue, 22 Oct 2019 01:30:24 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=5eSjZrDyxLwH2BaInfUcqH62EyhefzI5a3TdbqoZsXs=;
 b=k/yrBGbCrXGPLNTeQU888hlWNfpvx9d4aERl6TU4O5BzGRi0cl7ZtWTQ+GpgL5eFlm
 jl42Pdgn/Ke7r7UQI8iphAOTyHSYyCh9tjy/83TlGp2iw+d+/GL3QKoYkrLdWuOwGBOH
 i3pZXqfzqWbNEfUAZBWxOACjgraDZdp9+RHBw+o5niRjvevohrRAs9k050Aswvu4+6hV
 41CEeehSMo4rJieU/cyTMe16siO/b0ysxu4XKme1IORS05LS+ZW7j3weRcVsf4hCJeLV
 OLkJ+8F0ZbSZuJDMsdEIE2ci5DvxNRGFaE1noZWtgFyUKueXxQQAkVBBv5qS3AV78/vi
 Sy5g==
X-Gm-Message-State: APjAAAWjv2Rm5tQhJMFCs/417uZacpgA8FctaeBpFTgO4RTq0d1NR7bS
 TrU7lQpSYGtv5qZU/c/a17I4HeSVmWR0QkjwkCWndAMgbSpf/1iXRdAbiQ6bxpBA57Z1xFjMQss
 5oavZpzpsteU=
X-Received: by 2002:a1c:e912:: with SMTP id q18mr1847705wmc.42.1571733023246; 
 Tue, 22 Oct 2019 01:30:23 -0700 (PDT)
X-Google-Smtp-Source: APXvYqzuYBtVEQGMYwDQYkEjfqH5PrtBPLIF2VgbHUz4Kbu8XHGnTuXzjcN6jA6C2QUNrXSjvzMEzw==
X-Received: by 2002:a1c:e912:: with SMTP id q18mr1847680wmc.42.1571733022961; 
 Tue, 22 Oct 2019 01:30:22 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id g69sm4807476wme.31.2019.10.22.01.30.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Oct 2019 01:30:21 -0700 (PDT)
Subject: Re: [PATCH] Enable pager by default
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>
References: <20191018124318.16361-1-javierm@redhat.com>
 <20191021145619.gewxm5eys4qu2ahp@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <6569e1ee-36e9-b774-0332-b746d591843b@redhat.com>
Date: Tue, 22 Oct 2019 10:30:20 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191021145619.gewxm5eys4qu2ahp@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Tue, 22 Oct 2019 08:30:30 -0000

Hello Daniel,

On 10/21/19 4:56 PM, Daniel Kiper wrote:
> On Fri, Oct 18, 2019 at 02:43:18PM +0200, Javier Martinez Canillas wrote:
>> From: Peter Jones <pjones@redhat.com>
>>
>> When user enters into the GRUB shell and tries to use help command, lot of
>> information is scrolled out of screen and the user doesn't have chance to
>> read it. Also, there isn't any information about 'set pager=1' at the end
>> of the help output, to tell the user how scrolling could be enabled.
>>
>> So just enable pager by default which leads to a much better experience.
> 
> Hmmm... What will happen if a command produce tons of output during boot
> process? I am afraid that it will hang indefinitely waiting for an user
> input. This should not happen. So, I tend to agree that current help
> command behavior is annoying but I do not like the solution.
>

Ok. I'll then explore having a paginated output only for the help command
instead of globally enabling it by default.
 
> Daniel
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

