Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kGJUh-00038v-IW
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2020 06:07:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44024)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kGJUg-00034b-1O
 for grub-devel@gnu.org; Thu, 10 Sep 2020 06:07:54 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:35209)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1kGJUd-0007pl-KO
 for grub-devel@gnu.org; Thu, 10 Sep 2020 06:07:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1599732471;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IcT4lMTSDSF2wPN64dl5U9i0tt1CXoZvwIIR0HKmIsA=;
 b=NN1xQXTElks7uImYdmYvgDRHZcZereScOipi5exHx0huTHD5Rcan569cOc6ZHdDzQIXkPQ
 XdW1Qne6/RqTrWtY0LzBmXLgTTxliihWyjhceCQv6P1eniS1zPNJDjVRYMEl8sXpVgsmGK
 hRuaf4IH1hBQXqVtCF3tWrFOm5DBf4U=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-577-iQcmPZb_OPqV-4n2WeUSGw-1; Thu, 10 Sep 2020 06:07:49 -0400
X-MC-Unique: iQcmPZb_OPqV-4n2WeUSGw-1
Received: by mail-wr1-f69.google.com with SMTP id f18so2069966wrv.19
 for <grub-devel@gnu.org>; Thu, 10 Sep 2020 03:07:49 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=IcT4lMTSDSF2wPN64dl5U9i0tt1CXoZvwIIR0HKmIsA=;
 b=AmxchYIYrgCVH+CRl/vnj9JXfUzX7k2UZX1HYJIKJHu4tOldiFB3LE+sujH+jhJEDq
 cMSsNPhEV83HkQypUlkadwP6Z0tpeWeNrDSD/7XNgq2xNQbcrS1OP2PT61PNjVyeS9Ir
 5IQZQWszfxYp0BJlouBRIjyDfoOfYkWkBglFQLCw45p2cZWf2pZ7vb+tDUutAKF/g2k9
 NZeGNnDgQzO2NTk5IIaQYK2gqfMulKTKb6h+3uQFUHzReC0OLuqsIWBfqoAhE5d2fFoT
 0JucJmJc2oeChvFfzamqNmcNfsHAaTxISXlzFkqBfFNmKq/Xsa9HRy4QvRA8Rtxl/msi
 8SDw==
X-Gm-Message-State: AOAM5310WFmMECQuGXp98PjI1JvIYyWeTZ27w8S7j5dLDTLM76zM29Mj
 yiGvSYGF6PBWXn94f/wWeplIgex075XsRCQthB+pgJsbpLA+F7ruMwh7nC65UAuocIQUzmFk00h
 VyM2QQUfyY08=
X-Received: by 2002:adf:ec90:: with SMTP id z16mr7822957wrn.145.1599732465694; 
 Thu, 10 Sep 2020 03:07:45 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJyGccjU7HalnIGqFTj2z2ApEmfTkR+A/mm9U0qB51rWPiaUA1oT6dSuAfdI3dI+U5QUvJJ3pg==
X-Received: by 2002:adf:ec90:: with SMTP id z16mr7822942wrn.145.1599732465468; 
 Thu, 10 Sep 2020 03:07:45 -0700 (PDT)
Received: from [192.168.1.58] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id p9sm2788328wma.42.2020.09.10.03.07.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Sep 2020 03:07:44 -0700 (PDT)
Subject: Re: [PATCH] tftp: roll-over block counter to prevent data packets
 timeouts
To: Alexey Makhalov <amakhalov@vmware.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, Peter Jones <pjones@redhat.com>
References: <20200901123035.1048013-1-javierm@redhat.com>
 <20200907193609.vc7otpx73kztropt@tomti.i.net-space.pl>
 <0d1ae251-dc6b-11b8-d82f-0104663a9acc@redhat.com>
 <20200909111213.tkrcstuyg42dq3k2@tomti.i.net-space.pl>
 <CD1C24C4-3C51-45D0-90AC-4466F6774723@vmware.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <403594a0-a3d0-f9cc-e68e-b5681010732c@redhat.com>
Date: Thu, 10 Sep 2020 12:07:42 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.10.0
MIME-Version: 1.0
In-Reply-To: <CD1C24C4-3C51-45D0-90AC-4466F6774723@vmware.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0.001
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Language: en-US
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/10 00:49:43
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-3.576, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 10 Sep 2020 10:07:54 -0000

On 9/10/20 12:00 AM, Alexey Makhalov wrote:

[snip]

>>>>> Fixes: 781b3e5efc3 ("tftp: Do not use priority queue")
>>>>
>>>> Please drop this line.
>>>>
>>>
>>> Same question here. I think is important information, specially for
>>> downstream since they could allow people to decide whether they need
>>> to backport this patch or not.
>>
>> You duplicate the information which is above. Additionally, IMO "Fixes:"
>> should contain bug number, CVE number, link to the bug, etc. not the
>> commit id.
> 
> I think “Fixes: commit id” should remain in place. It provides direct information
> from what commit the bug existed in case of regression.
>

Yes, I think the same. For example I usually do git log --grep="Fixes:", but
don't have a strong opinion and I'm OK with dropping it if Daniel prefer that.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


