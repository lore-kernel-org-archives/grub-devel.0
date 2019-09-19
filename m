Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAv7A-0008DR-LX
	for mharc-grub-devel@gnu.org; Thu, 19 Sep 2019 08:00:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34934)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iAv76-00088g-7c
 for grub-devel@gnu.org; Thu, 19 Sep 2019 08:00:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iAv72-0004Yb-Jq
 for grub-devel@gnu.org; Thu, 19 Sep 2019 08:00:43 -0400
Received: from us-smtp-2.mimecast.com ([207.211.31.81]:30212
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iAv70-0004V4-V1
 for grub-devel@gnu.org; Thu, 19 Sep 2019 08:00:39 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1568894436;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=H4SCHxAPgxmiZXnBR5+7zgAstrdRCli5dFLSh2QZpwg=;
 b=eMQSoKWi54OJJdNiWBApVYth+Aznf8olxWJ9iPs6PpES4IONYne5PsFPhDa3mBg52PbB5M
 4C4W1bO0xGQPasyQNLdKxGSN0CzGF9kZNgkAAL8D4u2PWe8qks7lAU9CXG/klJQwfqvqrO
 JdFiHQn3u2JsjC/BsRDfRWgjh/9zgPo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-21-V_zQj7wsNeq4zbrWHGgCEQ-1; Thu, 19 Sep 2019 08:00:34 -0400
Received: by mail-wr1-f69.google.com with SMTP id f11so919354wrt.18
 for <grub-devel@gnu.org>; Thu, 19 Sep 2019 05:00:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=M2osvEVsoAN/L+6+G40wjx8pCvt3qTFp0DFz9iWquK0=;
 b=CIYpOjEFavhum5ht1tzUcQrF0Y3/bZQCnMkipAWrOz9hHdcHsnmnCJ65n1RcsdEvNm
 5xzTsOAyonf36GEcj+BshGTMSG6VZgM0GV0avltS4O4IZDam+BqxOiYUfdzTbO7vB2MT
 j1HcMVuHCODMeRSVy5Zc7xuRROyrpcHR1Hwxk7Ies2vjo7Ll1dp0cefkNP43tOAobAJv
 HMIwbSwoGPUChWWcnkJnkq2NqryhQQKjHYBul1lEekVox6ZCRfQSw9JI+K/GvEh8Szd6
 JRYForx+fE5yN9cuCCvCDj/a//21qhqNhh/kjtDVoKjSLyaQBWbmm05zWyrwppLsYyyz
 n1yA==
X-Gm-Message-State: APjAAAXXzY4jtE+nJUFdmCypyNzPGigCIvjoFNQARTckcuK161f9QnW3
 3rBvsUU1Wt8znV7ayDV6OQvUFymC932IqScjRqOyfytAzWZ2TG1SbZiFLdC60r6+IQaM6FvcxLY
 AOdk0b3kWQ2I=
X-Received: by 2002:a1c:c189:: with SMTP id r131mr2570939wmf.153.1568894433788; 
 Thu, 19 Sep 2019 05:00:33 -0700 (PDT)
X-Google-Smtp-Source: APXvYqw/l+wHv7JUff29NSuhRmhxuU6IZzD0QqjL3n8zyKuydUn1OMuOptfAq/uImOEuYfgKZ71sUQ==
X-Received: by 2002:a1c:c189:: with SMTP id r131mr2570925wmf.153.1568894433576; 
 Thu, 19 Sep 2019 05:00:33 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id b194sm9370548wmg.46.2019.09.19.05.00.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 19 Sep 2019 05:00:32 -0700 (PDT)
Subject: Re: [PATCH] Add %X option to printf functions.
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
References: <20190917155444.5691-1-javierm@redhat.com>
 <20190918130048.smkyfpy54kjyzyow@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <a84d1f36-b146-bd3b-6b9a-255e7dedcd66@redhat.com>
Date: Thu, 19 Sep 2019 14:00:31 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
MIME-Version: 1.0
In-Reply-To: <20190918130048.smkyfpy54kjyzyow@tomti.i.net-space.pl>
Content-Language: en-US
X-MC-Unique: V_zQj7wsNeq4zbrWHGgCEQ-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Thu, 19 Sep 2019 12:00:47 -0000

Hello Daniel,

Thanks for the quick feedback.

On 9/18/19 3:00 PM, Daniel Kiper wrote:
> On Tue, Sep 17, 2019 at 05:54:44PM +0200, Javier Martinez Canillas wrote:
>> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>>
>> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>=20
> May I ask you to add an explanation to the commit message why?
> If you do that you can add "Reviewed-by: Daniel Kiper <daniel.kiper@oracl=
e.com>".
>

The reason why we had this patch is that a following patch was using this
%X format specifier to print IP addresses as uppercase hexadecimal.

But as Vladimir suggested, we could just use %x and grub_toupper(). So If
adding an %X format specifier seems unnecessary and would only make grub
core bigger, then I'll just change the other patch and drop this one.

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


