Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNEoX-00056B-CZ
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2019 07:28:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54423)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iNEoT-0004zQ-4K
 for grub-devel@gnu.org; Wed, 23 Oct 2019 07:28:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iNEoR-0008N9-UR
 for grub-devel@gnu.org; Wed, 23 Oct 2019 07:28:25 -0400
Received: from us-smtp-2.mimecast.com ([207.211.31.81]:59686
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iNEoR-0008MT-R0
 for grub-devel@gnu.org; Wed, 23 Oct 2019 07:28:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1571830103;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LH5GNs2N1ikFRV2Bgt5+v47yAPE6vQhwLLiF83ptS4Y=;
 b=UjF+6NiDxMVeIhfswYUKne8MIgcnurMhyCzgvD2gKZqJS/lYtrsq8jklQRdp0OPPfksAlY
 kcCTe3HCscAl9FoCIWtVC0ert4oCgLpj7fSyDMQ8C3hkBYEsPSnuzEvfS6/nMHbM8IGh0g
 JaHObVVZsSAXcsXhDclfvfzRZUAMMl8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-253-yW4zca3BMrCPTkQ_SPTA8Q-1; Wed, 23 Oct 2019 07:28:19 -0400
Received: by mail-wr1-f71.google.com with SMTP id v7so8883529wrf.4
 for <grub-devel@gnu.org>; Wed, 23 Oct 2019 04:28:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=xUFrhSEkKOmxb2KTKddpEPR7SkJ3ECpGuTbHzOkYYNw=;
 b=oPgbctzqQdUeNwIh5aqmkjzumh7cNxhm2q2tbuBfKlKbT8W/wwDqizVWfjtL64SITr
 tHHPAGke7oKpAkQ6JIQzrPqfoZUjuI02FpLJa7Npt3f9ENK+hIiNQRCSXZcPBs0jXBK9
 Z0OZVk7KSbc2h5o1csn8CVGckMlmdODtunGRRCaCyMjSMKmPei8esFEXfmjii708aCJQ
 uJGXoduQjb9am9oxPQ3IdffLaPu3oCgGTvAPCDgyakUJ2kogj3B+cZmZ6rEmI9uWXNRd
 f4gXkjeD0fLBw5Ls23umnS6jmkNej8AEHyonRbEuI3PCM/qOVV9svjANSRRlf7936Q5Y
 M2lg==
X-Gm-Message-State: APjAAAUMvCcrgPIuY0L+UdiL8xTM69/2L2o//bRblQFCv5PkYHa0SEty
 EEXvgxv5Frmc6Ma5Hyl6Htfs+mrOP9/xfjwasyAXVyp+pp46ln7Kpezn2GSf/w/rxNl000jSobo
 BXxIDrTVRI5k=
X-Received: by 2002:a7b:cb54:: with SMTP id v20mr7184531wmj.91.1571830096245; 
 Wed, 23 Oct 2019 04:28:16 -0700 (PDT)
X-Google-Smtp-Source: APXvYqxBKdikJwneUtxNo4ithZUZOUcgaWWKu0aseph7TB3tME7zK6ca7pu1TRbxaf6jtVR/SZUMlQ==
X-Received: by 2002:a7b:cb54:: with SMTP id v20mr7184521wmj.91.1571830096041; 
 Wed, 23 Oct 2019 04:28:16 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id n205sm9621190wmf.22.2019.10.23.04.28.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Oct 2019 04:28:14 -0700 (PDT)
Subject: Re: [PATCH v3 2/5] net/dhcp: Consistently use hexadecimal numbers for
 options enum
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
References: <20191022084814.8071-1-javierm@redhat.com>
 <20191022084814.8071-3-javierm@redhat.com>
 <20191022141611.3xvviuvk6hvvzftc@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <b6fb3ae9-60f7-5aee-d9b9-d2e861577514@redhat.com>
Date: Wed, 23 Oct 2019 13:28:14 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191022141611.3xvviuvk6hvvzftc@tomti.i.net-space.pl>
Content-Language: en-US
X-MC-Unique: yW4zca3BMrCPTkQ_SPTA8Q-1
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
X-List-Received-Date: Wed, 23 Oct 2019 11:28:27 -0000

On 10/22/19 4:16 PM, Daniel Kiper wrote:
> On Tue, Oct 22, 2019 at 10:48:11AM +0200, Javier Martinez Canillas wrote:
>> The bootp/dhcp options enum values are a mixture of hexadecimal and deci=
mal
>> numbers. Change this to consistently use hexadecimal numbers for all val=
ues.
>>
>> Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>>
>> ---
>>
>> Changes in v3:
>> - Add patch to cleanup bootp/dhcp options enum.
>>
>> Changes in v2: None
>>
>>  include/grub/net.h | 14 +++++++-------
>>  1 file changed, 7 insertions(+), 7 deletions(-)
>>
>> diff --git a/include/grub/net.h b/include/grub/net.h
>> index 4a9069a1474..a6982990ab0 100644
>> --- a/include/grub/net.h
>> +++ b/include/grub/net.h
>> @@ -462,13 +462,13 @@ enum
>>      GRUB_NET_BOOTP_DOMAIN =3D 0x0f,
>>      GRUB_NET_BOOTP_ROOT_PATH =3D 0x11,
>>      GRUB_NET_BOOTP_EXTENSIONS_PATH =3D 0x12,
>> -    GRUB_NET_DHCP_REQUESTED_IP_ADDRESS =3D 50,
>> -    GRUB_NET_DHCP_OVERLOAD =3D 52,
>> -    GRUB_NET_DHCP_MESSAGE_TYPE =3D 53,
>> -    GRUB_NET_DHCP_SERVER_IDENTIFIER =3D 54,
>> -    GRUB_NET_DHCP_PARAMETER_REQUEST_LIST =3D 55,
>> -    GRUB_NET_DHCP_TFTP_SERVER_NAME =3D 66,
>> -    GRUB_NET_DHCP_BOOTFILE_NAME =3D 67,
>> +    GRUB_NET_DHCP_REQUESTED_IP_ADDRESS =3D 0x32,
>> +    GRUB_NET_DHCP_OVERLOAD =3D 0x34,
>> +    GRUB_NET_DHCP_MESSAGE_TYPE =3D 0x35,
>> +    GRUB_NET_DHCP_SERVER_IDENTIFIER =3D 0x36,
>> +    GRUB_NET_DHCP_PARAMETER_REQUEST_LIST =3D 0x37,
>> +    GRUB_NET_DHCP_TFTP_SERVER_NAME =3D 0x42,
>> +    GRUB_NET_DHCP_BOOTFILE_NAME =3D 0x43,
>=20
> Ugh... Checked RFC 2132. And it uses decimals instead of hexes.
> So, could you convert all of them to decimals? If you do that
> feel free to add my RB here. Sorry for the confusion. I should
> consult the RFC earlier.
>

Right, I should had done the same. I'll fix in v4 and also mention
that RFC in the commit message. Thanks a lot for pointing it out.

> Daniel
>=20

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


