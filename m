Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLOLB-0001rs-RA
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2020 05:46:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45501)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jLOL8-0001l4-Mv
 for grub-devel@gnu.org; Mon, 06 Apr 2020 05:46:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jLOL7-000681-CI
 for grub-devel@gnu.org; Mon, 06 Apr 2020 05:46:46 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:28426
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jLOL7-00067b-88
 for grub-devel@gnu.org; Mon, 06 Apr 2020 05:46:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1586166404;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Dlm7SOIVCqe17exe0pBpbyx5wIORzMf5XIKGlx8AQHc=;
 b=JD3EcaHiqL8w3ms0idZmwyR9lCPclyIyeZdLgMIat8YwY5PsQKSC48ZNbVFlqkghdnik7I
 tw47lybnU2VMOkScFZwrD22E4eukmHVl1axW713ZPRys+kK3+cXYatOFUU4XipeKb0cQZE
 RsEhgJhBse86mSkiJp1pOqG06XSPWMc=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-484-HxdNPQtlPKiR2N47gx7viA-1; Mon, 06 Apr 2020 05:46:39 -0400
X-MC-Unique: HxdNPQtlPKiR2N47gx7viA-1
Received: by mail-wr1-f71.google.com with SMTP id d1so8070653wru.15
 for <grub-devel@gnu.org>; Mon, 06 Apr 2020 02:46:39 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=Dlm7SOIVCqe17exe0pBpbyx5wIORzMf5XIKGlx8AQHc=;
 b=et8wK2th5kwG3QH+OAuv2cpGv5j+0ZKFQyyc+pxirP+Y0NOZ/aQYHo2FF690iFH2E4
 cDOvbhmHbwbJAm/2cakePfble+kjSM9ryFpTbI3zTy/Zy8GGRf77p6DVfEppFWy8HsXg
 0I252O8ez4lQQizd2FKXzaulZQI+j7VaGvBKoPKR58fmCVY4ZZPmpgFEBr3N9HoJoawo
 hobIplhdVl49yVRYcrUZ9O33g2pjuvMzdbznXQzUInICi/QoralAxdJi7n6VR8qM+E8F
 vzbRQzniMwZxlcpst1+5PZBKwyxiuEZadsSs2DTGDqihf0oFjfIFFpULuhOk9cYcYeSp
 vmQQ==
X-Gm-Message-State: AGi0PuafhZcLIPtcTdlhFoCdYlF+gan/u39G2FFhatEbJdhqWvv8elTq
 E9K5KM6hWx0A1x5h7zktwlFlGor4B1XTRfkkuPY2d8dy5iAgifrR+eztRsVy1fCXx2NWZXrFjBR
 QSDd2feJpCkY=
X-Received: by 2002:adf:b6ab:: with SMTP id j43mr18831477wre.109.1586166398445; 
 Mon, 06 Apr 2020 02:46:38 -0700 (PDT)
X-Google-Smtp-Source: APiQypIIK366h7OX5u2MQS0I9lg8vCkIXm1bKMytq/+51klv7Ucuw5RZRVFUZILNkNokMbHdIp4uoQ==
X-Received: by 2002:adf:b6ab:: with SMTP id j43mr18831452wre.109.1586166398200; 
 Mon, 06 Apr 2020 02:46:38 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id 9sm23482408wmm.6.2020.04.06.02.46.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 06 Apr 2020 02:46:36 -0700 (PDT)
Subject: Re: [PATCH 08/10] templates: Output a menu entry for firmware setup
 on UEFI FastBoot systems
To: Dimitri John Ledkov <xnox@ubuntu.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>,
 Steve Langasek <steve.langasek@ubuntu.com>
References: <20200313191553.828329-1-javierm@redhat.com>
 <CANBHLUg_5Smrowz1ROOYkcNEeF_tHFawqCUjuLUNXeppcp_6yg@mail.gmail.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <87a8df5f-8a34-3e66-2462-9fafef8631d6@redhat.com>
Date: Mon, 6 Apr 2020 11:46:35 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <CANBHLUg_5Smrowz1ROOYkcNEeF_tHFawqCUjuLUNXeppcp_6yg@mail.gmail.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.120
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
X-List-Received-Date: Mon, 06 Apr 2020 09:46:47 -0000

On 4/3/20 9:05 PM, Dimitri John Ledkov wrote:
> There should be a slightly more recent version of the patch which changes
> the label to "UEFI Firmware Settings" which more consistent with vendor
> Bios documentation, GUI tools, systemctl, and Windows 10. We are currently
> trying to have that label consistently everywhere in Ubuntu.
> 
> I was thinking to upstream this patch too. So +1 from me.
>

Thanks a lot Dmitri for the pointer. So I'll squash the following patch in v2
besides addressing the issues pointed out by Daniel.

https://git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu/commit/?h=ubuntu&id=17d13c57205

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


