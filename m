Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jGRiv-0000NM-QX
	for mharc-grub-devel@gnu.org; Mon, 23 Mar 2020 14:22:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33537)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jGRit-0000Hv-5y
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:22:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jGRir-0001z6-8R
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:22:50 -0400
Received: from us-smtp-delivery-74.mimecast.com ([63.128.21.74]:42839)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jGRiq-0001yD-Rc
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:22:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1584987767;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Br1EJLttv4CBY5o61Vb+bnyYahTjnxZXmAeM7dMwI4Y=;
 b=iR436Ej38qtzy9TDLs79X1sZNCpAhC3sIPKwTD0eIwF6QRggRONqo9/1rmXSrj5U+JEOWs
 1nHSBTUzLj7wOzqb8IyKdBFwTA8DVhWD4IsbEenGJicguvARObWs8arVk6CgHlxa1r7IVt
 H2SvNwYupK0g3gsyFFIXjKWhVDTfOtk=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-316-9MI6U-5dNUOoXT1TUlainw-1; Mon, 23 Mar 2020 14:22:46 -0400
X-MC-Unique: 9MI6U-5dNUOoXT1TUlainw-1
Received: by mail-wr1-f69.google.com with SMTP id d17so7709407wrs.7
 for <grub-devel@gnu.org>; Mon, 23 Mar 2020 11:22:45 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=Br1EJLttv4CBY5o61Vb+bnyYahTjnxZXmAeM7dMwI4Y=;
 b=p6zTR3LU4iRaN08k2gJm2K5QvK05PXxAsK7w5PNNlw/vm14g2aUQQJZ6ANt1hH42Oz
 eCCjAwL1ipSRXAXPc1O1Vf9oPtir1N5vu1ZiKEnJcEGvKnxNDrQm8Fm2cJ2/1CIPwJWm
 258dRc631ZIO/PQn7DBsx3fi4/XtqkB1fCsOIGpXHhjRblrWBDMTADx1A5T5eimiV1IT
 BaLuk5WN5BC2kLScs9Skp/L4SmB9OC1R8/UtExaxTwSXTv7Q9uPRFLPHaHuyywTflTks
 X0Om8tRwMW8bYTmwn6TFL0DQGq8PGMnrCfgjfOqyrV9vgjbqlJsZ7iew65Dk0lhwDfF1
 xNRw==
X-Gm-Message-State: ANhLgQ3c+ao6Lx4o3w2g1jxz0br6Ezm+qre58g/9HBk4ZZ9NKeuUryW5
 6i7UIFm5CEhqsZY9Vki29LEy1CIs3Ot9dv4Yd9OONoE11U5b71NYKB+7lsAPqh+5xV6stLlt9C/
 kIM4/1hfejIw=
X-Received: by 2002:a05:600c:2c51:: with SMTP id
 r17mr642707wmg.64.1584987764838; 
 Mon, 23 Mar 2020 11:22:44 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vsf5ZeAYZsEMxOcEB4KEDXl0zY/deOQc+0SGpgKGV0Cy7Ov95lFbP8tk5Fy0RdQk5SqiCnI6g==
X-Received: by 2002:a05:600c:2c51:: with SMTP id
 r17mr642679wmg.64.1584987764556; 
 Mon, 23 Mar 2020 11:22:44 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id w7sm25674575wrr.60.2020.03.23.11.22.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 23 Mar 2020 11:22:43 -0700 (PDT)
Subject: Re: [PATCH] efi/tpm: Fix memory leak in grub_tpm1/2_log_event()
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
References: <20200323115251.5827-1-tianjia.zhang@linux.alibaba.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <7d92a74c-3ffe-70b1-62f5-3c867cc6ccfe@redhat.com>
Date: Mon, 23 Mar 2020 19:22:43 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200323115251.5827-1-tianjia.zhang@linux.alibaba.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 63.128.21.74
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
X-List-Received-Date: Mon, 23 Mar 2020 18:22:52 -0000

Hello Tianjia,

On 3/23/20 12:52 PM, Tianjia Zhang wrote:
> The memory requested for the event is not released here,
> causing memory leaks. This patch fixes this problem.
> 
> Signed-off-by: Jia Zhang <zhang.jia@linux.alibaba.com>
> Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> ---

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


