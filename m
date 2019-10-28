Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iP8cn-0001BE-Fe
	for mharc-grub-devel@gnu.org; Mon, 28 Oct 2019 13:16:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47625)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iP8ci-00014o-Pq
 for grub-devel@gnu.org; Mon, 28 Oct 2019 13:16:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iP8cf-0002kM-Uj
 for grub-devel@gnu.org; Mon, 28 Oct 2019 13:16:06 -0400
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:47094
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iP8ca-0002cO-1G
 for grub-devel@gnu.org; Mon, 28 Oct 2019 13:16:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1572282950;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5F6IUmx2EwrxFG3xAzulJ0HC4HuhyIY1KdhGqdtDJxI=;
 b=E9Hk9EapVbSpl4VVvVnGM/LjxP0XF8v1B58Y2LMTSFky1LmgpShK0d0ZrOwaOADIls1RQN
 pJ+Bqq9EogX7fPopwMfNe5Z1cNsOLbzb+wl169UcBwOEoy3GX26lrKIjqK5UBQSygJFwQJ
 XHnQcFXgcYQ4zCLUiAZ3xtYczNQDb6U=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-362-HbhuPuK6M-GdoOb4BB2Nzg-1; Mon, 28 Oct 2019 13:15:47 -0400
Received: by mail-wr1-f72.google.com with SMTP id s9so6731147wrw.23
 for <grub-devel@gnu.org>; Mon, 28 Oct 2019 10:15:47 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=P7s4DuyAXBea8/UI9pj3R+pvWvboHUh/k4H1486pcv0=;
 b=ddShK7PRttrueV1C3HYqtZfNr/mazVIZJZlODFeXNZNdGK4EuWkCPNX/1elMv6Iasc
 2Y06AuhvA42Xp8UDUVRsrTGH68t+HqRqF3lhcG695bi+oxRFP74lyTPyT+iC1f3YqzcM
 aiehjhtDGoTLwXtY+igT4ciM1hh7srEEPd+lGtyd//soQyJnUDMNiFOJ5K2MSlfL1fTJ
 HeztsDX3LhWPUddWyKzegPD9PZxiQhU1FfzEDlFaNzdSPDhmSlaI1z79YW/t7egQ0Hhc
 0yvUUBPDorcdIQ5Pd+NUFzDEdcOMrFQ4og/IGWpi8ThsSl5n2X1Au7fpH3BdUq041erO
 WBXw==
X-Gm-Message-State: APjAAAVz08Gnyha4oTeBlhgSCNPGbZUtRraGiYsenp2OiPmOT6NVM+nz
 y8e4GMdqfV6iIWq8/KXlv6uyTnBiB1OBMcbowq+Hx4HT55SlRygfy7y418qW9RWCTmENnTZ5VOl
 GxeEMp8VPiCI=
X-Received: by 2002:adf:b199:: with SMTP id q25mr17034117wra.320.1572282946189; 
 Mon, 28 Oct 2019 10:15:46 -0700 (PDT)
X-Google-Smtp-Source: APXvYqwp2QPN4mxhRT7KIo05cT/zCxvxrYYz+/X+x+SrQDWrQpee4Dc2Uzgr7/wg2ek6tBTr0OVKBQ==
X-Received: by 2002:adf:b199:: with SMTP id q25mr17034100wra.320.1572282946007; 
 Mon, 28 Oct 2019 10:15:46 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id r5sm14715729wrs.57.2019.10.28.10.15.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Oct 2019 10:15:45 -0700 (PDT)
Subject: Re: [PATCH v4 3/5] net/dhcp: Set net_<interface>_client{id, uuid}
 variables from DHCP options
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
References: <20191023130034.12834-1-javierm@redhat.com>
 <20191023130034.12834-4-javierm@redhat.com>
 <20191028145432.seirtv4uf2ttuaa4@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <e8ebd486-0f57-bfc0-5ce3-42ebfebe7832@redhat.com>
Date: Mon, 28 Oct 2019 18:15:44 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191028145432.seirtv4uf2ttuaa4@tomti.i.net-space.pl>
Content-Language: en-US
X-MC-Unique: HbhuPuK6M-GdoOb4BB2Nzg-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 28 Oct 2019 17:16:11 -0000


On 10/28/19 3:54 PM, Daniel Kiper wrote:
> On Wed, Oct 23, 2019 at 03:00:31PM +0200, Javier Martinez Canillas wrote:
>> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>>
>> This patch sets a net_<interface>_clientid and net_<interface>_clientuui=
d
>> GRUB environment variables, using the DHCP client ID and UUID options if
>> these are found.
>>
>> In the same way than net_<interface>_<option> variables are set for othe=
r
>> options such domain name, boot file, next server, etc.
>>
>> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>=20
> I was going to push this today but I have found a few issues with this
> patchset... :-((( Details below...
>

Thanks a lot for pointing them out. I'll fix these issues when posting a v5=
.

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


