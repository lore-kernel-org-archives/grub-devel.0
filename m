Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kqYFv-0000kJ-Bj
	for mharc-grub-devel@gnu.org; Sat, 19 Dec 2020 04:10:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36170)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kqYFt-0000k9-Cy
 for grub-devel@gnu.org; Sat, 19 Dec 2020 04:10:25 -0500
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130]:34281)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kqYFr-0005F2-0f
 for grub-devel@gnu.org; Sat, 19 Dec 2020 04:10:25 -0500
Received: by mail-lf1-x130.google.com with SMTP id o19so11768641lfo.1
 for <grub-devel@gnu.org>; Sat, 19 Dec 2020 01:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Kinlg4X5kfwLdi10pbqNVe8wTfTecyhLX3BJj0UdldE=;
 b=ochQaB/kkasjNOpVbi/uWHfHIXUUWla8Tg2xcuSSydiBpIoFDx9mdvKrJlYrwvvUq8
 W9gLIK6g3Du0Q3CE0EuXXB9Y992LxIgbz9o4d23Y0qJcQxUyaNgsyCN0c71bOYi7Ab9m
 ZS/HulsM/xmgDjjaL/l9b3UJC25uJjPB1+VuSsKoUWY9BS3Larew7lz5A+mhqx67ReFY
 qLh2xF787nQeVJJNesPw3J/T0q8SM1NFOTW1DYKPCreiFj6Opw29uGGbtpeMOJ+4F8CL
 rOM27OJJBI5s044HYFvbt0m5F7DvY1V/ezQ7xTSLKdaK7hT1E32hJSzY7dY2MbmC9vxS
 1Z8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Kinlg4X5kfwLdi10pbqNVe8wTfTecyhLX3BJj0UdldE=;
 b=OmFdU3VjG2sQT5LhcXMyNCBKRXonH9/2An+nOKDAvD5zrqcTX8KeWHpTTKMPnO8uAb
 9z9WbsJTvBvVPTP7A5fq2d72/Up6GyiyxW3yhQI83NoDbp/1RBDkQMnzikXecRXVq0qn
 4iPdpWcP1/OgRE/qrfRJ8jeSWF6xdMeJWbv5j400uazDjE7PzfNe7iXKMkV97AWRVSgA
 CBMhFIn2cKosU5QliYrl0iuIMiaOp7iWyDQ+3lgZNYSGiP2gSI09xR5CzdE2bJNxu1HU
 rWQJTJ6WJKQkZKGG5t1o7kYRwYzFJACSsC7ut/zUXbIdcEyGbe+OIbKac7bC7p+dGZfg
 yRUA==
X-Gm-Message-State: AOAM530iWcesmFzGfD6fxVRj47RTC3L+SxadYaoonjVcDCXNAKViVItI
 sc5bYlEi6YXPbj1yTyPzBa3jGw==
X-Google-Smtp-Source: ABdhPJwaqLpXfbUETDeeJLksBielwhLHuCC8nBt29KYFNhtsXZdewJIPy+L3FPgey2yXIuJasKaHpQ==
X-Received: by 2002:a19:8112:: with SMTP id c18mr2876233lfd.455.1608369020704; 
 Sat, 19 Dec 2020 01:10:20 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id z14sm1249087lfq.130.2020.12.19.01.10.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2020 01:10:20 -0800 (PST)
Date: Sat, 19 Dec 2020 03:10:07 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, The development of
 GNU GRUB <grub-devel@gnu.org>
Subject: Re: Mips-arc tests ever work?
Message-ID: <20201219031007.5b4f73ad@crass-HP-ZBook-15-G2>
In-Reply-To: <061902ac-b834-a3d0-d9c7-5355cb942cf4@physik.fu-berlin.de>
References: <20201205063355.3e8b9ce5@crass-HP-ZBook-15-G2>
 <86030c7e-ab2e-a26b-da80-b51222ee6a98@physik.fu-berlin.de>
 <20201205131007.59a76b65@crass-HP-ZBook-15-G2>
 <061902ac-b834-a3d0-d9c7-5355cb942cf4@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=development@efficientek.com; helo=mail-lf1-x130.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 19 Dec 2020 09:10:25 -0000

On Sat, 5 Dec 2020 21:28:05 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> On 12/5/20 8:10 PM, Glenn Washburn wrote:
> >>> So can anyone familiar with this tell me an appropriate machine
> >>> type of the above listed to use instead of indy?  Perhaps Vladimir
> >>> who committed that code can chime in?
> > 
> > Ultimately, I just want to know what machine should I use if not
> > indy for the "mips-arc" target?  I know very little about mips and
> > what an appropriate machine type would be for emulating this target.
> 
> I guess "malta" would work, too.

Ok, I've gotten around to testing with the "malta" machine type and I
get the following error:

$ qemu-system-mips64 -M malta -nographic -monitor file:/dev/null -fw_cfg
name=etc/sercon-port,string=0 -serial file:/dev/stdout -cdrom
/tmp/test-mips-arc-75f96ab1/./file_filter_test/tmp.THAl4u4RAX -boot d
qemu-system-mips64: Could not load MIPS bios 'mips_bios.bin', and no
-kernel argument was specified

I suspect the -kernel should be needed, but I imagine I do need a bios.
Do you know where I can get a mips bios file? I also get similar
errors for mips-qemu_mips, mipsel-arc, and mipsel-qemu_mips.

Glenn


