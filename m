Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iLNBt-0003Jy-Lm
	for mharc-grub-devel@gnu.org; Fri, 18 Oct 2019 04:00:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34375)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iLNBk-0003HN-Ch
 for grub-devel@gnu.org; Fri, 18 Oct 2019 04:00:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iLNBj-00067s-7k
 for grub-devel@gnu.org; Fri, 18 Oct 2019 04:00:44 -0400
Received: from us-smtp-delivery-1.mimecast.com ([207.211.31.120]:34435
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iLNBj-00067D-3n
 for grub-devel@gnu.org; Fri, 18 Oct 2019 04:00:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1571385642;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QBfaa8a8OFe0ybsbSEyeWRZxK8TG7C2PAcCzBYoLlS8=;
 b=XAh5qe9f5LfDDRqZlVKi47qBBwlEACT3zRm0+ADGXVkUu8vk02qOf+/0mcQnlAE/Xvgh9O
 LWGW1BlbsSRCp3nZCqPmRKW9LMskl4taAPG4QmXrB9wxHK6x1wt8ZWOI5314YPuUdzNhmD
 fM65s/Qxz52mNU5KPjaRezDDiYiYuM4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-207-2stUzTp4P36J-n8YLKJGxw-1; Fri, 18 Oct 2019 04:00:39 -0400
Received: by mail-wm1-f69.google.com with SMTP id v26so244170wmh.2
 for <grub-devel@gnu.org>; Fri, 18 Oct 2019 01:00:39 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=7zWpWuHu9BZdDMEW8XjsvvubVuUEzU7A6n0RnUW+sfA=;
 b=QV4QOY4lUhs49v8eH8rtaHOjXkoFqnWJQ/JOXG5Wu6j+26SFewVuKftBFG0kNVhOzA
 4IMDJWmSrnhZquOcBdaEfbQlIf7dn7cqA/4avnNmgEl2sclLk6EMGeNQ43MX8yWugmBo
 JiweUF9kItV2wsjXqmVFkRCtEZBzhIVkAv1Vtd/zDElHcipklHH1sCg/TmyLdG5Xy4vB
 vFWltS6GH/HxFinvBKp5M79/MSnEr4yE9XcjGmSQsVkzGeGy8xXkUsYiGy32RWr4dcs/
 FXRJbGztkRQN43uzgWETkgC/LwcXVSg81E1aE90N6f1mbTKZ6S3iOHbbTuPyK4Njp82v
 +FQQ==
X-Gm-Message-State: APjAAAVSZjWhgKNB6SxQD4V7hcUhKEBxcKUwViZIjPRI+HQ1OuP1u5kp
 0k6hiGTHw4FIl5ILBuxzm3sUbyPxTDrnmlhkYB1alqdXkeuxLYyJo+XfUnhiwydkc9HUd2vGswz
 yLGSP5cF+Igk=
X-Received: by 2002:a1c:990a:: with SMTP id b10mr6273829wme.39.1571385638681; 
 Fri, 18 Oct 2019 01:00:38 -0700 (PDT)
X-Google-Smtp-Source: APXvYqyJUSAI7OiIQdESbKK5Ni/WH8zWHdTMSfVy/bf4YibbEe04H9EullSJ7PCkJ11l0bbQrg+YMg==
X-Received: by 2002:a1c:990a:: with SMTP id b10mr6273811wme.39.1571385638452; 
 Fri, 18 Oct 2019 01:00:38 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id s12sm4800310wra.82.2019.10.18.01.00.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Oct 2019 01:00:37 -0700 (PDT)
Subject: Re: [PATCH 0/3] Search for specific config files using UUID, MAC and
 IP
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
References: <20191004224427.22480-1-javierm@redhat.com>
 <20191015143708.6ntmcbglxno7aiur@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <c6de66f7-7e05-3f52-3149-6126f46c217a@redhat.com>
Date: Fri, 18 Oct 2019 10:00:36 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191015143708.6ntmcbglxno7aiur@tomti.i.net-space.pl>
Content-Language: en-US
X-MC-Unique: 2stUzTp4P36J-n8YLKJGxw-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Fri, 18 Oct 2019 08:00:50 -0000

Hello Daniel,

On 10/15/19 4:37 PM, Daniel Kiper wrote:
> On Sat, Oct 05, 2019 at 12:44:24AM +0200, Javier Martinez Canillas wrote:
>> Hello,
>>
>> This series contains some patches that have been carried in Fedora (and
>> other distros) for a long time. It allows to fetch GRUB configurations
>> that are customized for each machine by using the client UUID, MAC and
>> IP addresses as suffixes for the grub.cfg file.
>>
>> This procedure is similar to what is used by pxelinux and yaboot:
>> http://www.syslinux.org/wiki/index.php/PXELINUX#config
>>
>> Patch #1 sets net_<interface>_client{id,uuid} environment variables by
>> using the DHCP client ID and UUID options if these are found.
>>
>> Patch #2 adds a %X format specifier to make the grub_printf() function
>> more similar to printf() and not require to use %x plus grub_toupper().
>>
>> Finally Patch #3 adds the support to fetch the config files using the
>> UUID, MAC and IP as suffixes. If these aren't found, the default GRUB
>> config filename is used as a fallback.
>=20
> Except some nitpicks LGTM. You can repost the patch series or I can
> fix these minor things before applying.
>

Thanks for the feedback. I've posted a v2 that addresses all the issues
you pointed out. Please let me know if anything else is missing.

> Daniel
>=20

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


