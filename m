Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNg8d-0002JD-Rn
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 12:39:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60324)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iNg8a-0002Cs-AA
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:39:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iNg8Y-0004hA-EV
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:38:59 -0400
Received: from us-smtp-2.mimecast.com ([207.211.31.81]:43695
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iNg8Y-0004fk-Ay
 for grub-devel@gnu.org; Thu, 24 Oct 2019 12:38:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1571935136;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sA7lYhMP0ysg+y2wRGBISQLrbv/yfHwaXS3Dor2WKnE=;
 b=HLXDDVYAPbFx6/+qfPmzmhuI7ozOE0p3hwVLpwdMQdPZrzCi68XqwQ81NB/LftdWIFQyAK
 L7Cx9Qz/4tELxZ6UXAN1kXGWUJsmPfjp3CTNMcKP22jmPhnHc5ENTPzQrpTbhImXQmXgzr
 /M5Y8gI3orOvarETVDFKKni7Ue7MTi4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-163-KwijjIm_PPaWzPHHul4GNg-1; Thu, 24 Oct 2019 12:38:53 -0400
Received: by mail-wr1-f72.google.com with SMTP id i10so5044153wrp.7
 for <grub-devel@gnu.org>; Thu, 24 Oct 2019 09:38:53 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=KgLERnuEZn/Fnb68cpyMT7M3XLHVYIBFwz+z4NF9bYw=;
 b=cUeiUwN8Ri2TNbseHXVQ/74I6i+3TXSG3O5a8NmIpUXDATPisVqys7O5bVCRPvlBVn
 VFH8jgSYVpjnK8w0O2xXGbmgwU1tMdUvDPmcrk61qJBJR9zSY4gWLxP7LKmEHxJrvO1J
 jrcyTGzKHb05YmMxdVNj64Qnw6I+w9KMgLa0b87UijsIjH1ZjKOH2NCA6iP5dZpAaLxv
 wkBewmwFw+CgjA086wuQwaxMxuy6Tfu7vC8MqOoNyVpVvreK7vBgfSBY7YURuNGYCFZW
 ND5RCbPwbSjN2VTigQeX97I1sNSQwXPJKSUpgujJNiiJ7kaH69pjUvGIPvMg1TVOPDGn
 blPg==
X-Gm-Message-State: APjAAAXck+3xgDuTbFV1V664hRqy2qmFcFhx2GMTFppSxH6MiWBMpv+2
 akPnmdb+fgrlZ9DLubwuAtIlgeNr5fBvAHX3UXTLk+HKremotwq1KFF6SE4tFVYNMZC0x2xmX+V
 4Bbl0iyle98Y=
X-Received: by 2002:a1c:48c4:: with SMTP id v187mr5901978wma.27.1571935132721; 
 Thu, 24 Oct 2019 09:38:52 -0700 (PDT)
X-Google-Smtp-Source: APXvYqzLKjWENvG11R9wbbdDKOq7Es+dfz73hK/Ym29PhZyVDoEOjaQZqmVCGu0SylqOy9QNuCQ2IQ==
X-Received: by 2002:a1c:48c4:: with SMTP id v187mr5901963wma.27.1571935132507; 
 Thu, 24 Oct 2019 09:38:52 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id u68sm3980534wmu.12.2019.10.24.09.38.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Oct 2019 09:38:51 -0700 (PDT)
Subject: Re: [PATCH] Fix security issue when reading username and password
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20191018123901.13945-1-javierm@redhat.com>
 <CAEaD8JPXCTqJBKRZ-0aN28i7-AVPGTMqoN35QTZLoJaZCb6HYA@mail.gmail.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <f622696f-8bf6-bcc7-a20e-d04f3de7018f@redhat.com>
Date: Thu, 24 Oct 2019 18:38:50 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPXCTqJBKRZ-0aN28i7-AVPGTMqoN35QTZLoJaZCb6HYA@mail.gmail.com>
Content-Language: en-US
X-MC-Unique: KwijjIm_PPaWzPHHul4GNg-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Thu, 24 Oct 2019 16:39:02 -0000

Hello Vladimir,

On 10/24/19 5:47 PM, Vladimir 'phcoder' Serbinenko wrote:
> This has been committed years ago:
> https://git.savannah.gnu.org/cgit/grub.git/commit/grub-core/lib/crypto.c?=
id=3D451d80e52d851432e109771bb8febafca7a5f1f2
> Please contact whoever you got your GRUB from
>=20

Oh I see. Since is not the same patch than the one mentioned in their post =
[0],
I didn't realize that the fix has already landed. Thanks for pointing it ou=
t.

I'll just drop this patch then.

[0]: http://hmarco.org/bugs/patches/0001-Fix-CVE-2015-8370-Grub2-user-pass-=
vulnerability.patch

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


