Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iBIxI-0006BD-2r
	for mharc-grub-devel@gnu.org; Fri, 20 Sep 2019 09:28:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54395)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iBIxF-00068n-8D
 for grub-devel@gnu.org; Fri, 20 Sep 2019 09:28:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iBIxE-0000yQ-2O
 for grub-devel@gnu.org; Fri, 20 Sep 2019 09:28:09 -0400
Received: from us-smtp-delivery-1.mimecast.com ([207.211.31.120]:41539
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iBIxD-0000xj-Rw
 for grub-devel@gnu.org; Fri, 20 Sep 2019 09:28:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1568986087;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CcIffrKeQ+DD/uzgu6DDsBB6yUNyzODzkWANfg/6R/0=;
 b=RxxXUC7Z7raI0k+x588zcb5jPBDSW7BVo89oSx62OT5163eRDGpzXnzqH6DF8yE2asUaO+
 QGmEG5nW9OFjx8kMFblYgu2478dEV+TXKgmzK4cvQUHNKOSUACTMbA2jp9/lBzoEoxdgMp
 GVkfzizKzVQCrVgXSxpLw/WN8m62r/Q=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-329-W4Dr3nNQNRqg57YmFRMXjQ-1; Fri, 20 Sep 2019 09:28:05 -0400
Received: by mail-wr1-f69.google.com with SMTP id v13so2280325wrq.23
 for <grub-devel@gnu.org>; Fri, 20 Sep 2019 06:28:05 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=0MGFnfOlITYyIOeeVzCHHCf0pw8xnMgNBis6bPk3X48=;
 b=Samb+hHwHe/pivne1RO2UUafnknhqytHNfy3tWAW/2j6Bn5cSOEH3CJClqMCDMfpnb
 4DWn5hW4KgvnXwCy8d4Vs0S8fcJubGumJh/r5KOYmYMQjysHyjhnI2e18mjsdD2YKSIp
 mUw5F3AHFUZkjdha7Zzk0I6lbBCgp4UPcCsg/MFMCg92kvzTIvJ+rFyVtlYHsJPVxejb
 0c0lezMWUcIKKprPrglRLVbctwUsALe5nB6eXQujm6M/V1b9b43e5bRoMmXeLXDzvu8u
 1EpFhGsKVSu8ORZPkeYqLAS43DiEtszAHCerfmE+S7J6RCXlnlHN3i4rfju7BZHJuPpd
 9TjA==
X-Gm-Message-State: APjAAAVAmG8L2fqkyxNC8Y916vE7JJlF7YK4nsLFJejq2G7qHNrV43AB
 B6M2qdZme7f/eI2zEOOgIWXHw4KZhlj0/XZDhHQAmav5YQmbf52usHdDHta3qEXlp5o0pCa0D8c
 qbUVGrgj1od0=
X-Received: by 2002:a1c:ed04:: with SMTP id l4mr3671456wmh.81.1568986084697;
 Fri, 20 Sep 2019 06:28:04 -0700 (PDT)
X-Google-Smtp-Source: APXvYqzB1dzaT+/YrnGbqfmfjOWHa2dSthhFZg+T/6I1V6aaVAeYOd9pVlGEOu2Sm0RBOYEj+u9cnA==
X-Received: by 2002:a1c:ed04:: with SMTP id l4mr3671445wmh.81.1568986084508;
 Fri, 20 Sep 2019 06:28:04 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id l9sm1808155wme.45.2019.09.20.06.28.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 20 Sep 2019 06:28:03 -0700 (PDT)
Subject: Re: [PATCH] Add %X option to printf functions.
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
References: <20190917155444.5691-1-javierm@redhat.com>
 <20190918130048.smkyfpy54kjyzyow@tomti.i.net-space.pl>
 <a84d1f36-b146-bd3b-6b9a-255e7dedcd66@redhat.com>
 <20190920125758.ofrjivllxsge6pyr@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <b9b4655d-d41c-fc53-673b-b2458faeb683@redhat.com>
Date: Fri, 20 Sep 2019 15:28:02 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
MIME-Version: 1.0
In-Reply-To: <20190920125758.ofrjivllxsge6pyr@tomti.i.net-space.pl>
Content-Language: en-US
X-MC-Unique: W4Dr3nNQNRqg57YmFRMXjQ-1
X-Mimecast-Spam-Score: 0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Fri, 20 Sep 2019 13:28:10 -0000

On 9/20/19 2:57 PM, Daniel Kiper wrote:
> On Thu, Sep 19, 2019 at 02:00:31PM +0200, Javier Martinez Canillas wrote:
>> Hello Daniel,
>>
>> Thanks for the quick feedback.
>>
>> On 9/18/19 3:00 PM, Daniel Kiper wrote:
>>> On Tue, Sep 17, 2019 at 05:54:44PM +0200, Javier Martinez Canillas wrot=
e:
>>>> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>>>>
>>>> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>>>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>>>
>>> May I ask you to add an explanation to the commit message why?
>>> If you do that you can add "Reviewed-by: Daniel Kiper <daniel.kiper@ora=
cle.com>".
>>>
>>
>> The reason why we had this patch is that a following patch was using thi=
s
>> %X format specifier to print IP addresses as uppercase hexadecimal.
>=20
> OK but then I would like to see patch using "%X" immediately following th=
is one.
> So, both have to be posted together.
>
> And please add similar explanation as you did above to the commit message=
.

Ok, I'll re-post with a better commit message as a series when posting the
other patch that's using the %X specifier then.

>=20
>> But as Vladimir suggested, we could just use %x and grub_toupper(). So I=
f
>> adding an %X format specifier seems unnecessary and would only make grub
>> core bigger, then I'll just change the other patch and drop this one.
>=20
> TBH I prefer to have grub_printf() behavior similar to regular printf().
> And I do not think that this change will increase core image size much.
>

Yes, agreed.
=20
> Daniel
>=20

Best regards,
--=20
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


