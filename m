Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iMpDf-0007ug-1a
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2019 04:08:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43833)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iMpDc-0007qH-6Q
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:08:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iMpDa-0003Zx-Qp
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:08:40 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:60977
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iMpDa-0003Zd-Mu
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:08:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1571731718;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tSwJq0hH2bY09qA5KjCKzsdqZ8dtcCuUkU0Hg7oknjM=;
 b=EVEEFaOqf1612gnP/R7iOENzmpV1W9aN9QcmXBOKdNOnvTskvBJDUs/5blakASNwDjTN52
 qufR9aRVUE+Vx0oDECohr4jzcM/GChJORk9ohY5k2bvGBsIwsG9abFaGcPWJJun932xQvC
 7C0HoL/lBcdQkhLUeSIwdjiSmW6Oajw=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-292-E0VlDfwLO3yw6_0qLuRHng-1; Tue, 22 Oct 2019 04:08:34 -0400
Received: by mail-wm1-f69.google.com with SMTP id v26so3776090wmh.2
 for <grub-devel@gnu.org>; Tue, 22 Oct 2019 01:08:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=wZcYDlBQ5RgrVC1oc4DezNlzN3bWpKp4TUoHVIV90aI=;
 b=S/AYz9erIv4z70jN0kwrrNTwfWCYqznmMACoWRY7ezTe0HjTloejVtjPsRellWFFaJ
 oRe5KLGmjvZWAZdFoe7bpN9hzolV21VVN1cQB9EC/7gsqylKhmZP8w5uyKSc7C3F2w/u
 hxo9WyG5iwLBqZ6gW497aYKNpWlHkTzK9O+7jU21NnRJY2a+AaGzmOwVZZXXraTqIw+8
 9mYrc4sJjxynovcfPwfA+nYETmpPOD0MKYg5sY5lDb2K/n73DRJUJojW8iiPUkfE4ylC
 iY0uUJB4WH+XSgdya3NVbyPyTsTEAx18Ymp9/A5xdhdVszRhIvQyqoZEJTQni+R5yKQe
 zhaQ==
X-Gm-Message-State: APjAAAUXg97vZhcBBkr72/Bj+9Lq5qGkgt1StBbR45cWxE143nFO/rSW
 /1htkliZV3OxDkxNMEAcvqm4ZL2XSOIT6cyE9HCVLKN4uTN4fpFSTKw6KnB9n4tW3v70xEHcOyC
 QodY2eV26RKE=
X-Received: by 2002:adf:dc44:: with SMTP id m4mr563742wrj.203.1571731712892;
 Tue, 22 Oct 2019 01:08:32 -0700 (PDT)
X-Google-Smtp-Source: APXvYqzNjMlUK3spJsdM5Hwsvo5VtN4s3kXzq9w9E08X83BkNqQJ73A6Di+Dy0n7ZqI9TRrElqyDVQ==
X-Received: by 2002:adf:dc44:: with SMTP id m4mr563724wrj.203.1571731712627;
 Tue, 22 Oct 2019 01:08:32 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id d4sm24591367wrc.54.2019.10.22.01.08.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Oct 2019 01:08:31 -0700 (PDT)
Subject: Re: [PATCH v2 2/3] Set net_<interface>_client{id, uuid} variables from
 DHCP options
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
References: <20191018075910.31263-1-javierm@redhat.com>
 <20191018075910.31263-3-javierm@redhat.com>
 <20191021144020.hmfuj6aecbrb3h43@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <652de437-206f-8022-3e6f-b1ec7ef154ae@redhat.com>
Date: Tue, 22 Oct 2019 10:08:30 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191021144020.hmfuj6aecbrb3h43@tomti.i.net-space.pl>
Content-Language: en-US
X-MC-Unique: E0VlDfwLO3yw6_0qLuRHng-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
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
X-List-Received-Date: Tue, 22 Oct 2019 08:08:42 -0000

Hello Daniel,

On 10/21/19 4:40 PM, Daniel Kiper wrote:
> On Fri, Oct 18, 2019 at 09:59:09AM +0200, Javier Martinez Canillas wrote:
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
> It seems to me that this RB should land in patch #3. Does not it?

Ups, sorry about that.

> Anyway, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> :-)
> except one thing...
>=20
>> ---
>>
>> Changes in v2:
>> - Use the existing grub_env_set_net_property() and remove duplicated cod=
e.
>>
>>  grub-core/net/bootp.c | 48 +++++++++++++++++++++++++++++++++++--------
>>  include/grub/net.h    |  2 ++
>>  2 files changed, 42 insertions(+), 8 deletions(-)
>>
>> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
>> index 04cfbb04504..377006da938 100644
>> --- a/grub-core/net/bootp.c
>> +++ b/grub-core/net/bootp.c
>> @@ -95,6 +95,14 @@ enum
>>  /* Max timeout when waiting for BOOTP/DHCP reply */
>>  #define GRUB_DHCP_MAX_PACKET_TIMEOUT 32
>>
>> +static char
>> +hexdigit (grub_uint8_t val)
>> +{
>> +  if (val < 10)
>> +    return val + '0';
>> +  return val + 'a' - 10;
>> +}
>> +
>>  static const void *
>>  find_dhcp_option (const struct grub_net_bootp_packet *bp, grub_size_t s=
ize,
>>  =09=09  grub_uint8_t opt_code, grub_uint8_t *opt_len)
>> @@ -152,6 +160,9 @@ again:
>>        if (i + taglength >=3D size)
>>  =09return NULL;
>>
>> +      grub_dprintf("net", "DHCP option %u (0x%02x) found with length %u=
.\n",
>> +                   tagtype, tagtype, taglength);
>> +
>>        /* FIXME RFC 3396 options concatentation */
>>        if (tagtype =3D=3D opt_code)
>>  =09{
>> @@ -406,6 +417,35 @@ grub_net_configure_by_dhcp_ack (const char *name,
>>    if (opt && opt_len)
>>      grub_env_set_net_property (name, "extensionspath", (const char *) o=
pt, opt_len);
>>
>> +  opt =3D find_dhcp_option (bp, size, GRUB_NET_BOOTP_CLIENT_ID, &opt_le=
n);
>> +  if (opt && opt_len)
>> +    grub_env_set_net_property (name, "clientid", (const char *) opt, op=
t_len);
>> +
>> +  opt =3D find_dhcp_option (bp, size, GRUB_NET_BOOTP_CLIENT_UUID, &opt_=
len);
>> +  if (opt && opt_len =3D=3D 17)
>> +    {
>> +      /* The format is 9cfe245e-d0c8-bd45-a79f-54ea5fbd3d97 */
>> +
>> +      opt +=3D 1;
>> +      opt_len -=3D 1;
>> +
>> +      char *val =3D grub_malloc (2 * opt_len + 4 + 1);
>> +      int i =3D 0;
>> +      int j =3D 0;
>> +      for (i =3D 0; i < opt_len; i++)
>> +        {
>> +          val[2 * i + j] =3D hexdigit (opt[i] >> 4);
>> +          val[2 * i + 1 + j] =3D hexdigit (opt[i] & 0xf);
>> +
>> +          if ((i =3D=3D 3) || (i =3D=3D 5) || (i =3D=3D 7) || (i =3D=3D=
 9))
>> +            {
>> +              j++;
>> +              val[2 * i + 1+ j] =3D '-';
>> +            }
>> +        }
>> +      grub_env_set_net_property (name, "clientuuid", (char *) val, 2 * =
opt_len + 4);
>> +    }
>> +
>>    inter->dhcp_ack =3D grub_malloc (size);
>>    if (inter->dhcp_ack)
>>      {
>> @@ -631,14 +671,6 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
>>      }
>>  }
>>
>> -static char
>> -hexdigit (grub_uint8_t val)
>> -{
>> -  if (val < 10)
>> -    return val + '0';
>> -  return val + 'a' - 10;
>> -}
>> -
>>  static grub_err_t
>>  grub_cmd_dhcpopt (struct grub_command *cmd __attribute__ ((unused)),
>>  =09=09  int argc, char **args)
>> diff --git a/include/grub/net.h b/include/grub/net.h
>> index 4a9069a1474..556c54e579f 100644
>> --- a/include/grub/net.h
>> +++ b/include/grub/net.h
>> @@ -462,6 +462,8 @@ enum
>>      GRUB_NET_BOOTP_DOMAIN =3D 0x0f,
>>      GRUB_NET_BOOTP_ROOT_PATH =3D 0x11,
>>      GRUB_NET_BOOTP_EXTENSIONS_PATH =3D 0x12,
>> +    GRUB_NET_BOOTP_CLIENT_ID =3D 0x3d,
>> +    GRUB_NET_BOOTP_CLIENT_UUID =3D 0x61,
>>      GRUB_NET_DHCP_REQUESTED_IP_ADDRESS =3D 50,
>>      GRUB_NET_DHCP_OVERLOAD =3D 52,
>>      GRUB_NET_DHCP_MESSAGE_TYPE =3D 53,
>=20
> I have just realized that this enum is a mixture of decimals and hexes.
> This is a mess. Could you add a patch before that patch changing all
> decimals to hexes and sort them properly?
>=20

Sure. I'll do that.

I also noticed that we have a patch that adds documentation about the
netboot grub.cfg selection order so I'll also include that patch in v3.

> Daniel
>=20

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


