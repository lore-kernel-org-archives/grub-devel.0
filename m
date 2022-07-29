Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oHVeP-0004km-BQ
	for mharc-grub-devel@gnu.org; Fri, 29 Jul 2022 15:27:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42704)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oHVeN-0004kA-Jt
 for grub-devel@gnu.org; Fri, 29 Jul 2022 15:27:55 -0400
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334]:35702)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oHVeL-0006wo-L4
 for grub-devel@gnu.org; Fri, 29 Jul 2022 15:27:55 -0400
Received: by mail-ot1-x334.google.com with SMTP id
 g20-20020a9d6a14000000b0061c84e679f5so3973695otn.2
 for <grub-devel@gnu.org>; Fri, 29 Jul 2022 12:27:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=2m5q398k38315O240hENL757EB1UgDRXdzBv30jWt5k=;
 b=7x2HIrVD2fFX5rxCEzrNLlm1+JloHCI8m/MsW+3VLDoM8e5CWDhdXfnWqzTQQ+E96y
 rtmfdLY8AF2kEBwU98sGREyvSbtu995DlzUtUvbRB5y7zxMhMHO0v2quMV5LX0nzdQtf
 5A531f6X7902GvxLCGpQ/a7JOb5zIAIHY42+4/SQltkQcHdLR0yk3ZoATGZ7IUcMzMce
 0gD78mTAgbp06qIivVCnmdazLdfIRaJcTtJjAXB9GmlKDiCbveFYOFL7cE4FoQXlSIxG
 ttUiKrLm2iLb49BUaYEfwuOxm/RwxrY/8eFIOR4Pdvb3g0UEKaokXR5GYwvDtzosI8gk
 SQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=2m5q398k38315O240hENL757EB1UgDRXdzBv30jWt5k=;
 b=K0ZqcP3pOEMg4jvGucQ5gWxgpaq30CnfLUy6WLqUnyb918ra/qzDlemlpYH9StXCOt
 S5zFDYhRgfNJyl6M+U002xoaihIqoUgmc7fbeRJdlxTQoONbH64zsgg13wi45aPa0hku
 UE+8/JoUrT1ShTKmlCTfDL2nw8FUJGZ1YggUYspXjWqx6kHwYYxRwcBNiTWtOnS32k+R
 1jmH18aCpsJ2Ygt/uhWPddBL7JgHZ83NrjbnYnaIxJ9yfLFNn7JVIs50wb65gOFrV6Nr
 7oDaidr4pl6XMLZLJV8hIBYog62OUlFu0yqaRb2rV4wDSlJwtK7pE2DyN0ruQHFeZEE8
 x2og==
X-Gm-Message-State: AJIora8geRK5oduV/U7BEhRBSs3rmC/kLwx6PHi5j5TIGh+vJgkBhVRQ
 MeF14+VK1iFjvexLaY7vrSca6A==
X-Google-Smtp-Source: AGRyM1u4hOkA/XrRJn9+DmwsJ+jLLWC4gxqSmZVK6+XadYtilsmjgK9PXLQ69MYVPv45FuPpZAEkng==
X-Received: by 2002:a9d:7485:0:b0:61c:ba1f:dd5f with SMTP id
 t5-20020a9d7485000000b0061cba1fdd5fmr1983781otk.33.1659122872188; 
 Fri, 29 Jul 2022 12:27:52 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 f1-20020a9d5e81000000b0061c842245d1sm1358956otl.66.2022.07.29.12.27.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 29 Jul 2022 12:27:52 -0700 (PDT)
Date: Fri, 29 Jul 2022 14:27:48 -0500
From: Glenn Washburn <development@efficientek.com>
To: brutser@perso.be
Cc: grub-devel@gnu.org, dkiper@net-space.pl, ps@pks.im
Subject: Re: [PATCH v3 0/3] Cryptomount detached headers
Message-ID: <20220729142748.71ef7b2b@crass-HP-ZBook-15-G2>
In-Reply-To: <ea-mime-62e42d52-3d39-40e2decc@www.mailo.com>
References: <ea-mime-62e42d52-3d39-40e2decc@www.mailo.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::334;
 envelope-from=development@efficientek.com; helo=mail-ot1-x334.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Jul 2022 19:27:55 -0000

On Fri, 29 Jul 2022 20:56:18 +0200 (CEST)
brutser@perso.be wrote:

> 
> testing detached header failed:
> 
> 
> 
> 1. built grub payload with following modules: ahci usb_keyboard part_msdos part_gpt at_keyboard cbfs cryptodisk luks2 lvm gcry_rijndael gcry_sha1 gcry_sha256 gcry_sha512
> 
> 2. encrypt a partition: cryptsetup luksFormat --type luks2 -q -h sha512 -s 512 --pbkdf pbkdf2 --header /path/to/header --luks2-metadata-size=16k --luks2-keyslots-size=512k /dev/sda1
> 
> (where --luks2-metadata-size=16k --luks2-keyslots-size=512k is optional, this is just to minimize header size, but I also tested without).
> 
> 3. from the grub cmd, i try to decrypt this partition using: cryptomount -H /path/to/header (ahci0,msdos1)
> 
> 
> 
> 4. I also tried luks1 encryption with detached header.
> 
> 
> 
> whatever I try, I always get the same error:
> 
> "no cryptodisk module can handle this device"
> 
> 
> 
> Is this feature not 100% implemented yet, I saw people already verifying the patches and would expect this to be working, so if yes, this seems like a bug.

This feature should be working in all cases, and if not there may be a
bug. I responded to your off-list email before seeing this one. I'll
repeat what I said there and let's continue this discussion on the list.

I see nothing obviously wrong with what you're doing, given the
information above. To further debug this, would you be able to send a
log of the serial output when the GRUB envvar debug is set to "all"
while running the cryptomount command? If so, please send compressed in
a reply to this email on the list.

If you can't because of hardware issues, would you be able to replicate
this in QEMU and grab the serial output from there? If you can boot the
system via other means, you should be able to use the raw disks (the
one with the LUKS volume and the other with the filesystem containing
the header file).

Glenn


