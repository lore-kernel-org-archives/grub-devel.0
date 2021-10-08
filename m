Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mYtwx-0003P6-G9
	for mharc-grub-devel@gnu.org; Fri, 08 Oct 2021 13:46:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36950)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mYtww-0003Oy-4x
 for grub-devel@gnu.org; Fri, 08 Oct 2021 13:46:26 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:58752)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mYtwt-0002tZ-PB
 for grub-devel@gnu.org; Fri, 08 Oct 2021 13:46:25 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 9CED940017
 for <grub-devel@gnu.org>; Fri,  8 Oct 2021 17:46:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1633715179;
 bh=8f7p1vHAxS/1hgzkOpPGeQ9OSihB+bhV0l5Pw3xrb10=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=kueSu3hgHjMrfikxj3rbiiXBEjkw9TKg1VX6R5UOZ2jlOht+5xtiLnlb9Hue8RceC
 J2d3vDfcCkhTknW/rJBdyX8xxe7YCJXxHlAQAXJKMJzfFHlyCcxAFWkCIknxkmJkZZ
 BxaZIm6+HmbiCv9Fhssc4l9yEziFKvHWJkPV3gH2J4coooqHwzxHRa8ST9aq/T4nk+
 v1bi01SncIQeiizKV6/+w4ImsNIqG4PiSV1rlWa/Mu4Zj1Kmr6BJ7wvXSYD4XuWOsQ
 M3hu/+y+qF13RgWBOeueci+4HOUEqbIvutKKj6WZwUMjne6iOQIB42bTBidMPK19TN
 m9S5Ud15ehe8A==
Received: by mail-wr1-f70.google.com with SMTP id
 o2-20020a5d4a82000000b00160c6b7622aso7802253wrq.12
 for <grub-devel@gnu.org>; Fri, 08 Oct 2021 10:46:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=8f7p1vHAxS/1hgzkOpPGeQ9OSihB+bhV0l5Pw3xrb10=;
 b=cN5KW+iOmsTUgjhVfVv2MOiEBrjePsz8FoBb+Ru6M///BXbbC5QaVclSkkypnkCx1j
 1TBznY6BmtW2ka/7zyRQUd42PIIrBt8OpF1yeAc8B7HU38lTAyfXs8lDOqvo6VImMMaU
 hqs+mHgq0/oI/kF05UPp4Wv41BvA99zwXXKH0s/dqE6DLCajkiV2VFbhrAJvubo+vEiE
 mATcQTqbhsgERsAUwJhZtzUjTi7hIAWIqI0HWH34KlxeDT23PNirezIFpJSlMYFm/FXG
 3fpGj1Rh2RdsANDS4zLKBsPhHR2TzNoPU47leugEXoB/upDNohbRthwD3szh+q2laDNE
 scmA==
X-Gm-Message-State: AOAM532qArTaNJghJqr3lX5Ku2K7xJheEozq3CYoUgkPzTrZmdjLQwTB
 SXTcND/ad+FV0dSr8ImV/2kq4hB+qmm8G0qSgq88lLUe+Y7vpkq2xhEPhCg7xU6Nyx6EN1mnWI8
 487KSDRGCrN17ntgNl0LBYe4Ex8pe
X-Received: by 2002:adf:e902:: with SMTP id f2mr5934405wrm.197.1633715179350; 
 Fri, 08 Oct 2021 10:46:19 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzhCgXe/IFiwtxJ/BIYDZBLyBfv1fmzvMhSINcndVTuWQSCrJdrdLda+SHfM+CJ81lY2bLoLg==
X-Received: by 2002:adf:e902:: with SMTP id f2mr5934383wrm.197.1633715179175; 
 Fri, 08 Oct 2021 10:46:19 -0700 (PDT)
Received: from [192.168.123.35] (ip-88-152-144-157.hsi03.unitymediagroup.de.
 [88.152.144.157])
 by smtp.gmail.com with ESMTPSA id c7sm4610651wmq.13.2021.10.08.10.46.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 08 Oct 2021 10:46:18 -0700 (PDT)
Message-ID: <5805a009-4476-a76c-6a52-d3367c879ac4@canonical.com>
Date: Fri, 8 Oct 2021 19:46:17 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.2
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
Content-Language: en-US
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra
 <Atish.Patra@wdc.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Andreas Schwab <schwab@linux-m68k.org>, Nikita Ermakov <arei@altlinux.org>
References: <20210602211235.377366-1-arei@altlinux.org>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20210602211235.377366-1-arei@altlinux.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 08 Oct 2021 17:46:26 -0000



On 6/2/21 23:12, Nikita Ermakov wrote:
> Hello,
> 
> This is the second version of the patch series. The patch series is almost the
> same as the previous one except that the Heinrich's suggestions were
> implemented.
> 
> This series contains patches to add support for LoadFile2 protocol to load
> initrd on EFI systems. Also it contains patches to load Linux kernel with EFI
> stub on riscv platforms and unites arm and riscv codes together into common
> loader code for EFI systems.

Dear Daniel,

as all open questions regarding this series have been resolved, please, 
consider the series for inclusion into GRUB.

The RISC-V platform specification requires support for booting via UEFI. 
  Redhat/Fedora, SUSE, Debian, Ubuntu are all working on RISC-V and are 
therefore in need of this change.

Best regards

Heinrich

