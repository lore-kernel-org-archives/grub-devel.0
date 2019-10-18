Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iLMyS-0003Ws-Vr
	for mharc-grub-devel@gnu.org; Fri, 18 Oct 2019 03:47:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59810)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iLMyO-0003VE-Dr
 for grub-devel@gnu.org; Fri, 18 Oct 2019 03:46:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iLMyK-00007o-M2
 for grub-devel@gnu.org; Fri, 18 Oct 2019 03:46:54 -0400
Received: from us-smtp-2.mimecast.com ([205.139.110.61]:28830
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iLMyI-00006U-No
 for grub-devel@gnu.org; Fri, 18 Oct 2019 03:46:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1571384804;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4qpVPvc4YMLVgPwGa1EqOnrI0U25uWBa1g3BxXS1Nbo=;
 b=EKmcKZBtpvh6DInMIqtx+ADXoPoIYOdCJnhOu/znS7zMwLZrpQAbFhOan4So8GVxyYwfib
 omw7VNa/xkJLjf/tgUFPEX30SHwkePRjexFWqm+aOB+zcXy57BGqCx1XN4tbNjhKk8v4tr
 PR0fNHPdB6soB4vMQJOsolZicfSNJJ8=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-70-HZK7TmV_PtylLVivTOX-Qw-1; Fri, 18 Oct 2019 03:46:42 -0400
Received: by mail-wr1-f70.google.com with SMTP id k4so2200991wru.1
 for <grub-devel@gnu.org>; Fri, 18 Oct 2019 00:46:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=OFZbsYwt6YKgpWLHasmZ1dIoI5YlPdMBU/ZZZS+ig0s=;
 b=FzAFJWg71iHS6dPZYHwmqwqEqAfrHT1pTByII2xEPptC8tQPMRar9CID9VKqfhQSOb
 x3UjHZL1iFG3I28pR03Qx7j85B2QzLg21o5/6b1CTGuu/4JOdxext+fAmC1sbmyfau13
 5ha/2QxlCMaha+NJhbZhff86uTN5UQT3CqrgExs61TqsDrNf1kdH59+BTvY6QgAMkX0t
 3Fe38apxOH8yavzUeKMITivhnCst/yORkkADQSFAt2fFRYjcxxVT/8EGAIUmJntnLDoK
 AD+QffqFgmO2NftENkRxAUJyPGRHCHVVx6l+Q0nE4VK93537Pe4FWVzfmH8nMl809X+o
 nkMQ==
X-Gm-Message-State: APjAAAWJg29lkJXgVEsxrcXZv6IwiExjjn8Aa6t0VPLatv34o6KIShgv
 iboTGfjsdKZ9LFB2kzofRbjV2+y4qE98GG7iOyUSFfo2sai4UdBUj2YP9y6SzB43TdTy10u9+MN
 LwMMBs2xum/w=
X-Received: by 2002:a7b:c631:: with SMTP id p17mr6391439wmk.5.1571384801342;
 Fri, 18 Oct 2019 00:46:41 -0700 (PDT)
X-Google-Smtp-Source: APXvYqwxBwW7qRF97/lTVvMCKZseLImxl58bEa/RwoRxP54EMWaJhPSMHnvuGluGjEaBnBh01af7eQ==
X-Received: by 2002:a7b:c631:: with SMTP id p17mr6391425wmk.5.1571384801078;
 Fri, 18 Oct 2019 00:46:41 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id v16sm4570327wrt.12.2019.10.18.00.46.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Oct 2019 00:46:40 -0700 (PDT)
Subject: Re: [PATCH 1/3] Set net_<interface>_client{id, uuid} variables from
 DHCP options
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
References: <20191004224427.22480-1-javierm@redhat.com>
 <20191004224427.22480-2-javierm@redhat.com>
 <20191015141931.auoezcg5d632o3uf@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <b3363d26-d5ad-d5b4-03f6-7ecdf2c881f6@redhat.com>
Date: Fri, 18 Oct 2019 09:46:39 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191015141931.auoezcg5d632o3uf@tomti.i.net-space.pl>
Content-Language: en-US
X-MC-Unique: HZK7TmV_PtylLVivTOX-Qw-1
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
X-List-Received-Date: Fri, 18 Oct 2019 07:46:58 -0000

Hello Daniel,

On 10/15/19 4:19 PM, Daniel Kiper wrote:
> On Sat, Oct 05, 2019 at 12:44:25AM +0200, Javier Martinez Canillas wrote:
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
>=20
> In general "Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>"
> but a few nit picks below...
>

Thanks for the review.

>> ---
>>
>>  grub-core/net/bootp.c | 85 +++++++++++++++++++++++++++++++++++++++----
>>  include/grub/net.h    |  2 +
>>  2 files changed, 79 insertions(+), 8 deletions(-)
>>
>> diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
>> index 04cfbb04504..0e6e41a1699 100644
>> --- a/grub-core/net/bootp.c
>> +++ b/grub-core/net/bootp.c
>> @@ -95,6 +95,49 @@ enum
>>  /* Max timeout when waiting for BOOTP/DHCP reply */
>>  #define GRUB_DHCP_MAX_PACKET_TIMEOUT 32
>>
>> +static char *
>> +grub_env_write_readonly (struct grub_env_var *var __attribute__ ((unuse=
d)),
>> +                         const char *val __attribute__ ((unused)))
>=20
> s/grub_env_write_readonly/grub_env_ro_write/?
>

I noticed that this function already exists in grub-core/net/net.c, take a
look to commit e4dbf247b65 ("add grub_env_set_net_property function").

So I'll just remove this and the cryptic set_env_limn_ro() function.

>> +{
>> +  return NULL;
>> +}
>> +
>> +static void
>> +set_env_limn_ro (const char *intername, const char *suffix,
>> +                 const char *value, grub_size_t len)
>=20
> I have hard time reading this. What does "limn" stand for?
> Could we make the name of this function less cryptic?
>

Yes, same. But this function also already exists in grub-core/net/net.c as
mentioned. It's called grub_env_set_net_property() and I'll use that.

Sorry for missing that this patch could be much more simpler after a rebase
to the latest GRUB version.

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


