Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jC2mM-0002eZ-OH
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 10:56:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51243)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jC2mK-0002e7-HR
 for grub-devel@gnu.org; Wed, 11 Mar 2020 10:56:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jC2mJ-0005Va-Jc
 for grub-devel@gnu.org; Wed, 11 Mar 2020 10:56:12 -0400
Received: from us-smtp-delivery-1.mimecast.com ([207.211.31.120]:42120
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jC2mJ-0005Rn-Fr
 for grub-devel@gnu.org; Wed, 11 Mar 2020 10:56:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583938570;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=faev7HVcFwL8kIEImT8qI1CHC0gdLU3DZh4OCiKN5Vs=;
 b=PaETKnLpH3Op9rJ0lye3dJ1qWRztVWgR5lncPfXihZTojZObkRknPitYupU+XBTArJGIvH
 7cbr9MxXKnBVewwkiK+ge2NrcSom9J2D0rSDE5YvLoJ6BFh0xW3UeynLrie1MzlqMO84C3
 dtyYx0IDjQEMcM8rnxxYvWW6sVsOB1Y=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-183-nAtaWIiVPbu9TmORM9ztGA-1; Wed, 11 Mar 2020 10:56:09 -0400
X-MC-Unique: nAtaWIiVPbu9TmORM9ztGA-1
Received: by mail-wr1-f72.google.com with SMTP id c16so1087760wrt.2
 for <grub-devel@gnu.org>; Wed, 11 Mar 2020 07:56:09 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=faev7HVcFwL8kIEImT8qI1CHC0gdLU3DZh4OCiKN5Vs=;
 b=dcrG25/x7Irws0q3d/J/OVZMhUNYzkv8gbjQgWCEOqhQk9qNqPPkf8hVtB6efZpU2F
 60B5KJF7omkNsMflMKTcY5gPclLyOr+tlKX8/EjBck6tQuihyjpjO0KU+awvMgaESE6B
 YfwWjKAJzk0fmX1PSSe7zyu0PQh2MOWujtuuYF2HGd31lziq3XbZ/y3/aub+Uoq5uwhH
 ZtCKmlBJ1jqwF8SBGDlojTgRFiSLvbit6fURzxFcMTgVOACUOQ2UKLG8rVdZU4BuYz0Y
 sZuztxNY9l6U9Q5TEA13iCZclPHOgAI1kdzFbunTUJ3Tp+2y1wjRxzSGy79gsFFoMJhg
 BKRg==
X-Gm-Message-State: ANhLgQ0EyjJOpuQj3Q+L1HnOeI0vQ5SG7UybWqAmcoZiWGQQaR3j79Gb
 M/1xcxghNnefFN7f4iJFGWBMQBLaz8Iym8gy+HCQFKEHYpNPNaS8dKPDnLeisaC4JZMxzSVsB1d
 pV8FHXuiEL8A=
X-Received: by 2002:a5d:4d48:: with SMTP id a8mr5010322wru.246.1583938568247; 
 Wed, 11 Mar 2020 07:56:08 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vsNwPLFF2NEVhFWoT0r42dzqjscnqqGUwyldVQ0uuqRzd+eTPup6WYXIVnMZoku81z4/oo3QQ==
X-Received: by 2002:a5d:4d48:: with SMTP id a8mr5010295wru.246.1583938568006; 
 Wed, 11 Mar 2020 07:56:08 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id 133sm9168455wmd.5.2020.03.11.07.56.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 11 Mar 2020 07:56:07 -0700 (PDT)
Subject: Re: [PATCH] Warn if MBR gap is small and user uses advanced modules
To: Daniel Kiper <dkiper@net-space.pl>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, mchang@suse.com,
 ionic@ionic.de, pjones@redhat.com
References: <CAEaD8JNeCdWj=roOc-i-MiVunq3WbjJF2c4tSexnqUZLzS4w-A@mail.gmail.com>
 <20200311124314.mvk3luylog4r2af6@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <e82125fd-c9a2-219e-c413-04e7e14a3811@redhat.com>
Date: Wed, 11 Mar 2020 15:56:06 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200311124314.mvk3luylog4r2af6@tomti.i.net-space.pl>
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
X-List-Received-Date: Wed, 11 Mar 2020 14:56:13 -0000

Hello Daniel,

On 3/11/20 1:43 PM, Daniel Kiper wrote:
> Adding Michael, Mihai, Javier and Peter...
> 
> Below you can find what more or less Vladimir and I agreed WRT small MBR
> gap. In general Vladimir convinced me to phase out small MBR gaps
> support gradually. This is first step in this journey. We think that we
> have to build some warnings into the code and extend documentation.
> Please chime in what you think about that...
>

I agree that is a good approach. And I'm happy to keep carrying the patch
that adds file/line to grub_error() in Fedora until we don't have the gap
size restriction anymore.

For Vladimir's patch, I see that you pointed out things so I'll wait for
v2 to do a review.

Best regards, -- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


