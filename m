Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iGeI9-0004o2-Vv
	for mharc-grub-devel@gnu.org; Sat, 05 Oct 2019 03:15:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52703)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iGeI7-0004nw-FX
 for grub-devel@gnu.org; Sat, 05 Oct 2019 03:15:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iGeI5-0006yg-4h
 for grub-devel@gnu.org; Sat, 05 Oct 2019 03:15:46 -0400
Received: from us-smtp-2.mimecast.com ([207.211.31.81]:54626
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iGeI4-0006xJ-Po
 for grub-devel@gnu.org; Sat, 05 Oct 2019 03:15:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1570259742;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5vqx0qh7fC+o6enn1dRWhqvKF3sklVAiO4F4erZj/Mo=;
 b=c0HpTZX/T/jyVW+ptJjF5ycSngkOkLMxhSD9glsHsYeMSWpHpgGrhczWWwKkE5eO2Qj/8b
 2wfoNIB4DphUDqJr698ODj6IdXit1x6uO4B/ADLdehz+k6+S6nNT99z51dKOdw2BnnTPlp
 7qwyDmPi5+EbPIvzp1cWWs8+wsTYqqg=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-139-m2Eb1mO_MTOBevP5lBtEkA-1; Sat, 05 Oct 2019 03:15:40 -0400
Received: by mail-wr1-f71.google.com with SMTP id v18so3813231wro.16
 for <grub-devel@gnu.org>; Sat, 05 Oct 2019 00:15:39 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=9fGImzbqCRtxqNgHA6KNwMneFHm79L9oSyh+3+K7gBE=;
 b=DyVXE7e6K8KPI9iiwmvbCuHbtlK3SKersrlxo/WLiy8MXugA5gJZqxrFkYpIeY3PBX
 C7NPi358XqWRRvgY5dW+pl5IFbYy2zoDjlXvYBiNwHJQnyVGMQYSJvMpaN51Lppcqq3V
 TRIz+KQSsNybJniSJk680CAg4iGU1+xVposdOUAT1wbcQRHNDaGOqsFYZtLmoDDXpefR
 6GQCNDEV2m2gNFbX1OCWz49g5ZxSd7cPQIaWug/VZKiOemD58YkuEbe5IUOF5KwVb8Pb
 1qw7M74Yb3lBy0i3UoPd9bkOdEied33/cZsaxDj8pl5PopEimNDEtw20kqGuOAmqdop2
 jpxQ==
X-Gm-Message-State: APjAAAVG0vXKFHhYsN6RKp+x1rbVsQf42Oko37oh5QNeEdkB4r2LIn36
 0ZosYCXge1nRI3pOuXRwWe33G0+DAegR0RBWsh7ixp3L9AczfZ0zFiDnqHdnd7OBPgvRkli+VIC
 rkCZw4tu2Ot8=
X-Received: by 2002:adf:e951:: with SMTP id m17mr14307915wrn.154.1570259738936; 
 Sat, 05 Oct 2019 00:15:38 -0700 (PDT)
X-Google-Smtp-Source: APXvYqwi8b19W40hcFeyfViH2oDuzEvdsOay3CGoCiFM8e7zpMHZZHeW99l59s0onY90dhfvAqKCYA==
X-Received: by 2002:adf:e951:: with SMTP id m17mr14307897wrn.154.1570259738732; 
 Sat, 05 Oct 2019 00:15:38 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id s9sm6787792wme.36.2019.10.05.00.15.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Oct 2019 00:15:37 -0700 (PDT)
Subject: Re: [PATCH 2/3] Add %X option to printf functions
To: Steve McIntyre <steve@einval.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
References: <20191004224427.22480-1-javierm@redhat.com>
 <20191004224427.22480-3-javierm@redhat.com>
 <20191005014716.GV5783@tack.einval.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <c5e68049-7b61-879a-d112-5f04c3d06b67@redhat.com>
Date: Sat, 5 Oct 2019 09:15:35 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191005014716.GV5783@tack.einval.com>
Content-Language: en-US
X-MC-Unique: m2Eb1mO_MTOBevP5lBtEkA-1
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
X-List-Received-Date: Sat, 05 Oct 2019 07:15:48 -0000

Hello Steve,

On 10/5/19 3:47 AM, Steve McIntyre wrote:
> On Sat, Oct 05, 2019 at 12:44:26AM +0200, Javier Martinez Canillas wrote:

[snip]

>> =09  c =3D 'x';
>> =09  /* Fall through. */
>> =09case 'x':
>> +=09case 'X':
>> =09case 'u':
>> =09case 'd':
>> =09  {
>=20
> Ummm, isn't this exactly the same patch that Colin Watson proposed and
> I reviewed back in March, as part of his changeset for UEFI?
>=20
> https://lists.gnu.org/archive/html/grub-devel/2019-03/msg00121.html
>=20
> Oh, that never got applied. :-(
>=20

That patch does the same indeed. If that gets applied then
I could just drop this patch from the series.

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


