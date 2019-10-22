Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iMpNV-00023k-Fb
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2019 04:18:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45008)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iMpNR-0001zc-LX
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:18:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iMpNO-0000Ht-60
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:18:47 -0400
Received: from mx1.redhat.com ([209.132.183.28]:36434)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iMpNM-0000Bg-DP
 for grub-devel@gnu.org; Tue, 22 Oct 2019 04:18:45 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id B197985537
 for <grub-devel@gnu.org>; Tue, 22 Oct 2019 08:18:42 +0000 (UTC)
Received: by mail-wr1-f71.google.com with SMTP id f15so5093725wrs.13
 for <grub-devel@gnu.org>; Tue, 22 Oct 2019 01:18:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=x4BGplkYcsgQBSW6wIL4XKXXvk67+zGoh5ZTuKaZQWE=;
 b=IUUDztainm/SDnHVSynqmGmdLQwQY3Wwj591MA5EWvN8i28iGht5Co6txvjsAxwcmC
 l2acMTpmCNd4sN+Y0t3RdWFf3fhrQakJ4DyLbB3lX1GfqP14cpIl/UaqvLi+BxlWEzDr
 ai7vDzqdq91p6sCujW18doI2SsiM29tepHHDYnwRzXQ00kqCRSedr+/9SAWbTFF8Dk6f
 K+lRLViIaLgrj7nUpxtP1nWIMBIyGC/u3uDoV2E/dXc7MsXqDIOB/CvSgDMFB8xrkWOc
 MWhGs+ho6zFHs9+eFK+6ewP2b1FP6ssbyYMHUi2Cx9NQM7aNyZhlRFcqepN4Pq4YqquG
 tYXw==
X-Gm-Message-State: APjAAAVxwoF+wl7tZhAdgwPwZkQlr2GZlw64nF4/SpvS6d/pgp0kivD3
 3ZjYf218TmbVdGmgQ9R7YI+Gkwe5Po2MnLNqheY0Uq+1+eWQlBshrIUBR6DnB9f/lNrzi09jGb/
 IvOIjcihbDdM=
X-Received: by 2002:a1c:7913:: with SMTP id l19mr1918442wme.26.1571732321505; 
 Tue, 22 Oct 2019 01:18:41 -0700 (PDT)
X-Google-Smtp-Source: APXvYqzGX5JElwFCLo5d/Zn0jg4Z+GLkY6sbyHfmEa2uD8BDmcttKU5qXZ/VnNqx5g6sib0cZTFWPw==
X-Received: by 2002:a1c:7913:: with SMTP id l19mr1918417wme.26.1571732321201; 
 Tue, 22 Oct 2019 01:18:41 -0700 (PDT)
Received: from [192.168.1.13] ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id f17sm5862809wrs.66.2019.10.22.01.18.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Oct 2019 01:18:40 -0700 (PDT)
Subject: Re: [PATCH] Update to minilzo-2.08
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>
References: <20191018124513.17492-1-javierm@redhat.com>
 <20191021144815.pbp4r4lecm4nm66z@tomti.i.net-space.pl>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <2a9f1e5c-0c2f-f4b3-256a-496bd3968db4@redhat.com>
Date: Tue, 22 Oct 2019 10:18:39 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.0
MIME-Version: 1.0
In-Reply-To: <20191021144815.pbp4r4lecm4nm66z@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Tue, 22 Oct 2019 08:18:51 -0000

Hello Daniel,

On 10/21/19 4:48 PM, Daniel Kiper wrote:
> On Fri, Oct 18, 2019 at 02:45:13PM +0200, Javier Martinez Canillas wrote:
>> From: Peter Jones <pjones@redhat.com>
>>
>> This fixes CVE-2014-4607 - lzo: lzo1x_decompress_safe() integer overflow
>>
>> Resolves: http://savannah.gnu.org/bugs/?42635
> 
> OK but I would like to know how did you come up with that patch.
> Please describe the process in docs/grub-dev.texi. Good example is
> in commit 35b909062 (gnulib: Upgrade Gnulib and switch to bootstrap
> tool). You can also look at commit 461f1d8af (zstd: Import upstream
> zstd-1.3.6).
>

Fair enough. I'll do that in v2.
 
> Daniel
> 

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

