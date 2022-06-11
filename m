Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nzygT-0008D8-P7
	for mharc-grub-devel@gnu.org; Sat, 11 Jun 2022 06:49:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45410)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1nzygQ-0008A1-OC
 for grub-devel@gnu.org; Sat, 11 Jun 2022 06:49:34 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331]:38832)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1nzygN-0008Ow-NL
 for grub-devel@gnu.org; Sat, 11 Jun 2022 06:49:34 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 m39-20020a05600c3b2700b0039c511ebbacso2247203wms.3
 for <grub-devel@gnu.org>; Sat, 11 Jun 2022 03:49:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akeo.ie; s=google;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :references:from:in-reply-to:content-transfer-encoding;
 bh=zXYJohkxo0gk99vz9C9+6RojTDnyE1z7VCudNcBMe+c=;
 b=ehIFnrJ97kohH/7otl4mmzbN69NynZK+DpUZ7ei4zGqReMBIUNxWBdddbM4/2V7vQJ
 2EU+jdrsNf4tTHPdrXtg68EM7GHdiok/8w/FxPrf+G9vitS3oNuyCmgiZ8K1tPohpNZO
 4SGGx2J3NLbGqx8jYgLibuUMaoOt4OugJSSZ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=zXYJohkxo0gk99vz9C9+6RojTDnyE1z7VCudNcBMe+c=;
 b=QN3Dvy01quWdB78djp/arZNYW8BotsNGifqy5ctgF1rFZeCMI5FAytaASUtR1sJxU4
 9kHsey9uJJoaLrcAArxyebpx+T358Bpv/lUpX0ht9QfNbQsYBp6SA9xdwWYqGFpUfgLg
 DICqt5ZegafRIOM/yc7kuUaf3ndPiSgP3FQ9x2iq7Yqkm5uee51rfeswMF9SeOR/W8N8
 AKqUlEPz6hgzy2f/afL4BFB7npydINOxtwaDCy+8AhagJ81J1gWgkc9Hpdg/dmCga0Kk
 QdaUwEN28j9p1wquL9Fg1VoCNif7Qn6pDm2uF2HJ7uujQ76k/Ygwe0SNnhDSWPCL0pMK
 illw==
X-Gm-Message-State: AOAM531RLDomAxf0Rah9Lkr7tDcpldWoQ4BhHD4AHm2cHkQHAVBFJLtX
 1e8fErY1MNO29Ccu2tO+jKANo5pdjaKYhA==
X-Google-Smtp-Source: ABdhPJz3aLivLb1rrEu731a+ztXatVVvigQ/wSfEBu57cqN4PfdFC0C7juBCSIpdxYqlgJqD2kDVOg==
X-Received: by 2002:a05:600c:3d18:b0:39c:474c:eb with SMTP id
 bh24-20020a05600c3d1800b0039c474c00ebmr4226231wmb.87.1654944569205; 
 Sat, 11 Jun 2022 03:49:29 -0700 (PDT)
Received: from [10.0.0.104] (ip-84-203-44-37.broadband.digiweb.ie.
 [84.203.44.37]) by smtp.googlemail.com with ESMTPSA id
 t7-20020a05600c198700b0039c5fb1f592sm2292901wmq.14.2022.06.11.03.49.28
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 11 Jun 2022 03:49:28 -0700 (PDT)
Message-ID: <0f005252-8727-3443-1932-62e76c5f5d1a@akeo.ie>
Date: Sat, 11 Jun 2022 11:49:27 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.10.0
Subject: Re: GRUB 2.12 release, etc.
Content-Language: en-GB
To: grub-devel@gnu.org
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
From: Pete Batard <pete@akeo.ie>
In-Reply-To: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331; envelope-from=pete@akeo.ie;
 helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 11 Jun 2022 10:49:35 -0000

Hi Daniel.

Thanks for keeping the list posted on your release plans.

On 2022.06.10 18:20, Daniel Kiper wrote:
> If you think some features and fixes should land in the GRUB 2.12 please
> replay to this email.

Well, I sure would like the grub-mkrescue patches I posted on 06/06, 
that fix support for EFI file system transposition, to be included in 
the next formal release as, I am directly aware of this issue negatively 
impacting users of Proxmox and Super Grub2 Disk for instance, and I have 
validated that an updated grub-mkrescue would immediately fix the 
problem we've been seeing there.

And that is not counting how it would dramatically improve the lives of 
users who create EFI bootable media on Windows (for whom I believe have 
provided enough direct examples of how not having ISOHybrid media that 
supports EFI file system transposition is resulting in a very subpar 
first time experience... if they actually decide to boot their Linux 
media at all) as well as open the door to some very desirable modes of 
using the boot media, such as one drive installation (for which I gave 
an example with RPi4/ARM64, but which is far from being limited to SoCs 
or ARM64 -- for instance, because Debian does make a deliberate effort 
to support file system transposition, it is very much possible for 
anyone to perform a one-media system boot & installation of Debian 11 on 
AMD64 in UEFI mode).

In other words, I am currently sitting on way too many examples of how 
the lack of EFI file system transposition support for the grub-mkrescue 
produced ISOhybrid images is negatively impacting end-users, not to want 
to flag it as something that should be included as a matter of priority 
in GRUB 2.12.

Thank you,

/Pete

