Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLklp-0007ep-VF
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 05:43:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36129)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jLklo-0007ej-2n
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:43:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jLkln-00064F-40
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:43:47 -0400
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:35761)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jLkln-00063H-0M
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:43:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1586252626;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ETWYVyDJD3xM0kdUCA0Sn5qW8RQ/uT8M1+qjlm25Xq0=;
 b=MIv6ljlC75EL70qhOZZF/IOnA4Ke8SQ2kf1NBDTaHwnj2nEWIX1/mvjP3vsFixoHb4CviM
 82EbppwBkneXVExLkpYg01OitbRw6yoAQFXxSqP5mnpL5fMyukxoilOrLXBPdQeoOBCG2x
 AjnfiU1TME4FX3nYeBVoHYNJL75GND0=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-20-LZF6Sif3OKaO2DWpSpUIvA-1; Tue, 07 Apr 2020 05:43:30 -0400
X-MC-Unique: LZF6Sif3OKaO2DWpSpUIvA-1
Received: by mail-ed1-f70.google.com with SMTP id b100so2574655edf.15
 for <grub-devel@gnu.org>; Tue, 07 Apr 2020 02:43:30 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=ETWYVyDJD3xM0kdUCA0Sn5qW8RQ/uT8M1+qjlm25Xq0=;
 b=YANZAVSGbvn2sZVmNys/r6AveNe3kEVitYm811PvS3AdB5BwH7lYavOHcvKZkxDUpV
 2MBSrhIrB4F28zY+hFAG4MMJ/uFZGIUS9JJVplOHCvYdqk+ZTPcA2Bi9YC96G74576Kj
 MN5YfyW6+KVXprYWF354QUFTU5phgtFVRJkooi77aMhgJMseUpwLs/X0Qaklo3v78WDl
 9CzC5gvwBjOl0/+AgBVFgqJp0sLpIR7o/0nzuA1ZyArpAlUArQtLmw9YnfT0SaYBYyOT
 jtz/3hZO6ZiPlOKu6qICdE93zqRWIPGBQtEPnX30s/0L5PIhSgazJ683aCyPwZqYuTg+
 1C9w==
X-Gm-Message-State: AGi0PuYWioymeMIfA5plbDoZ9DLqP6Og+UyKa53aMkvBYZrt4b/kjGaW
 oMYsqf2S49Y37Gujv79Mgn7hAloeLFJjRJwqluLXc4bOAFT9n5bnxNNB80mZwZixA5FblY100B9
 nLjaPxNiQusM=
X-Received: by 2002:a17:906:7c11:: with SMTP id
 t17mr1204638ejo.73.1586252609513; 
 Tue, 07 Apr 2020 02:43:29 -0700 (PDT)
X-Google-Smtp-Source: APiQypLZiWHpDaLKRTvAMbGM0mkN4tPAj3wlSURJ2LfUXyj5DcAisHh3Td8t14Fb1zWy8CYWHNoJyA==
X-Received: by 2002:a17:906:7c11:: with SMTP id
 t17mr1204621ejo.73.1586252609209; 
 Tue, 07 Apr 2020 02:43:29 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id y17sm3163191ejg.35.2020.04.07.02.43.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 07 Apr 2020 02:43:28 -0700 (PDT)
Subject: Re: [PATCH v2 3/4] INSTALL/configure: Update install doc and
 configure comment
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: eschwartz@archlinux.org, floppym@gentoo.org, leif@nuviainc.com,
 olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
References: <20200403124503.12779-1-daniel.kiper@oracle.com>
 <20200403124503.12779-4-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <1332b423-48b1-831b-fa01-b3a8dd89603d@redhat.com>
Date: Tue, 7 Apr 2020 11:43:25 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200403124503.12779-4-daniel.kiper@oracle.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Tue, 07 Apr 2020 09:43:49 -0000

On 4/3/20 2:45 PM, Daniel Kiper wrote:
> ..to reflect the GRUB build reality in them.
> 
> Additionally, fix ./configure command example formatting in INSTALL file.
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  INSTALL      | 51 +++++++++++++++++++++++++++------------------------
>  configure.ac | 10 ++++++----
>  2 files changed, 33 insertions(+), 28 deletions(-)
> 

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


