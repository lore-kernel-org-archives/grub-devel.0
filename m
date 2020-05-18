Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jai93-0003wd-1q
	for mharc-grub-devel@gnu.org; Mon, 18 May 2020 11:57:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53148)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jai91-0003sC-Cv
 for grub-devel@gnu.org; Mon, 18 May 2020 11:57:35 -0400
Received: from us-smtp-2.mimecast.com ([207.211.31.81]:48676
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jai8z-00012V-Tn
 for grub-devel@gnu.org; Mon, 18 May 2020 11:57:34 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1589817452;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Xv1u4hka2iTMgC8OdwS5Ym6G5oPrS9xhaCajXsNhCqk=;
 b=RdCYnMuooaVWjFZObIFMDwBFtNTBt4pkZJ+jH69bnOAZFBPyFb3W5yKJUZZNpX0f2X0dbL
 8HrIZmZCnWyrLu8RPHzjhvGGjEluZsz7CWL6tcfyr9R9rKKXAXNQzrp4OeuXnIPVPAmK7S
 spnuY1MqMmIcypGCq1g9cw5rUfIPzTM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-41-bASCBlipPZW09t9c7OEBxQ-1; Mon, 18 May 2020 11:57:30 -0400
X-MC-Unique: bASCBlipPZW09t9c7OEBxQ-1
Received: by mail-wm1-f69.google.com with SMTP id t62so2514wmt.7
 for <grub-devel@gnu.org>; Mon, 18 May 2020 08:57:30 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=Xv1u4hka2iTMgC8OdwS5Ym6G5oPrS9xhaCajXsNhCqk=;
 b=S/BZiwk/mtoOwj97hQqYiYebuRGbCj+6duBXhWh5umyMFCREDgq9Y+DZpM1ykmWVR8
 buMZ7qKtY6k6/QWc6RoWa0xbjCv3F3gvFW6Y3WPQ1z038w3Z0cFRkfCDn4uOdRwBUOXJ
 7gVxEb9HuoBvDFQ0ovhav67GBDdSUqpR9kDJx4Zzu4iOGaBsWuBdjqp9xIcg0c64nVEs
 uGgQktSqWrhE0rt/pO3HgaWe2eidV/otR2k20wr+6/e1nHjQuRjkAeinnftUNAlyf1cU
 wrmSLzaQGwxXqxQx1/EOqy9YO0gKIXH7zJxE3ENmdd1K264R5qSy6wJVQlg12pJbSUEB
 CfRw==
X-Gm-Message-State: AOAM532BM8F5VNbiAATvu6gWCx+1MotKfrsQBqY8NjbkzZVGh9g3bgZF
 tt4QHWkvhSBcPP8lg1LDaGJe1Ww9WylC7zPXgNftNx5SbaUmZalY7Z1AWHRzeiGGRtvJOqHV+E/
 /t7xSWqB4GXI=
X-Received: by 2002:adf:fdd0:: with SMTP id i16mr20599519wrs.389.1589817449442; 
 Mon, 18 May 2020 08:57:29 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJw9gtVVRtYjYE2kHIP4tjq8yp+Ko1oSs/wNE0QkiaELzvodjEcfHvzK9gCZlPKqJUzVSUUTdQ==
X-Received: by 2002:adf:fdd0:: with SMTP id i16mr20599504wrs.389.1589817449232; 
 Mon, 18 May 2020 08:57:29 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id v20sm19997246wrd.9.2020.05.18.08.57.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 18 May 2020 08:57:28 -0700 (PDT)
Subject: Re: [PATCH v3 2/5] configure: Set gnu99 C language standard by default
To: Daniel Kiper <dkiper@net-space.pl>, Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, eschwartz@archlinux.org, floppym@gentoo.org,
 glaubitz@physik.fu-berlin.de, leif@nuviainc.com, olaf@aepfle.de,
 phcoder@gmail.com, pjones@redhat.com, ps@pks.im
References: <20200513120251.9861-1-daniel.kiper@oracle.com>
 <20200513120251.9861-3-daniel.kiper@oracle.com>
 <87v9kyq7tj.fsf@dja-thinkpad.axtens.net>
 <20200518154952.snfclj26ibmbbkk3@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <bd3ee959-79a4-eb82-e828-59fe41b5e0d0@redhat.com>
Date: Mon, 18 May 2020 17:57:27 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200518154952.snfclj26ibmbbkk3@tomti.i.net-space.pl>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=207.211.31.81; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-1.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/17 22:52:27
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Mon, 18 May 2020 15:57:35 -0000

Hello Daniel,

On 5/18/20 5:49 PM, Daniel Kiper wrote:

[snip]

>>
>> Without this patch, clang-9 fails on the use of nested functions in
>> commit cb2f15c54489 ("normal/main: Search for specific config files for
>> netboot") - I'll send a fix for that shortly. If I revert that as a
>> temporary measure, clang will build.
> 
> Javier, could you take a look at this too?
>

Sure, I'll take a look to this.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


