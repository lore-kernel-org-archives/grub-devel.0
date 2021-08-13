Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEZxR-00034Y-9b
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 12:22:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53542)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mEZxP-000317-JL
 for grub-devel@gnu.org; Fri, 13 Aug 2021 12:22:55 -0400
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120]:45960)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mEZxN-0006H4-Eb
 for grub-devel@gnu.org; Fri, 13 Aug 2021 12:22:55 -0400
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPS id 5139940C8E
 for <grub-devel@gnu.org>; Fri, 13 Aug 2021 16:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1628871771;
 bh=lk87NhtsQUSPdb/vQqiIbfzcZf7gp77qhzxdf1QhLW4=;
 h=Subject:To:Cc:References:From:Message-ID:Date:MIME-Version:
 In-Reply-To:Content-Type;
 b=TvyDRzPquFRcSQYA6XVRoHwIq7m112ZX8TR4BBo8waD+jHOk3I7JxG/BgP+ifWEE6
 kI+BsD5Rq6R9AmIZjmpXZU3dD0chatG3tzAqV9kcEfmDR7UVNSkiDc1WL8JiRSNXZp
 BeaSR5T3HRFi/aHCrFi3LfhxPiH7ikmwTSszR9RmsbFCaUmd+EMs8u1hbSByxE4/HH
 qJR+dWN60M8HHV0QVTa/9WajLg/QdR0KK+fu5CnE62X0+BWNr/0RERNNL+i5L5FEpz
 rKDfrPMZ1Idg6J8dHg4/UYTxZzaRh1o05bvAejelfoWdkHNWxhxJ7pXFm9hzvimCXc
 HLnZS+mADMroA==
Received: by mail-wm1-f70.google.com with SMTP id
 v2-20020a7bcb420000b02902e6b108fcf1so3279136wmj.8
 for <grub-devel@gnu.org>; Fri, 13 Aug 2021 09:22:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=lk87NhtsQUSPdb/vQqiIbfzcZf7gp77qhzxdf1QhLW4=;
 b=t995xUmS8YC/mmwKbGqUp/1yLOLfY6vNlZ9PKPX2oOJGeqhJtgj6S1M8Lk9Ehg+Lap
 Wl565C4nWQY2frk1Xwn7pxrypc/thDlF75OeZPd58yopdzq5W8O2PhnWuwQjKe+1g8I8
 27bLlZX0QZFiwKXh7H/Xuasce3IjppVeJF86Gjtd682T4sKYlSYQAkQAy6+vCh46ACWK
 NqjHWYSlPIjO2YXLQGqlKX1t3av1iZVxuN6MWi//zjRT1pQ2tM5OEEq7J1z9yGGEa+s9
 wx880E3Ooqmnmiehvzk/zdQt0+/1kQJYsxu1ASAVVdaoqAyVP19uSFQV7S2+P3Zi/e69
 WoKw==
X-Gm-Message-State: AOAM531cf3kacS9gQ0ytuiDj6mQ7LVvkxy65fwZQ3TXYmfYMSMv/t88e
 JZioJ8I6iho+SPi7iQu80PS+QRHUgtXCPXJV5s9lj/bQjCL0CVCNZxSPuJAP3uM8dVPh4UJdJxq
 2KaTYfVK7BOYLCmBu88JzuUg4gOX5
X-Received: by 2002:a05:600c:154b:: with SMTP id
 f11mr3522736wmg.116.1628871771008; 
 Fri, 13 Aug 2021 09:22:51 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJwOMlQWMIuGbm3ILdBospRMMk/hJAkWZze/fDp9/WniA/u1zN0IZGe6ML8+nlnR15xG1fwdlw==
X-Received: by 2002:a05:600c:154b:: with SMTP id
 f11mr3522707wmg.116.1628871770817; 
 Fri, 13 Aug 2021 09:22:50 -0700 (PDT)
Received: from [192.168.123.55] (ip-88-152-144-157.hsi03.unitymediagroup.de.
 [88.152.144.157])
 by smtp.gmail.com with ESMTPSA id j6sm1965266wmq.29.2021.08.13.09.22.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 13 Aug 2021 09:22:50 -0700 (PDT)
Subject: Re: [PATCH 0/2] efi: device tree fix-up
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Leif Lindholm
 <leif@nuviainc.com>, Grant Likely <grant.likely@arm.com>,
 grub-devel@gnu.org, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ard Biesheuvel <ardb@kernel.org>, Nikita Ermakov <arei@altlinux.org>
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
 <175518e1-9d7a-0f69-41c7-042ba55bf87d@canonical.com>
 <20210802151842.2ycunjvbuulvwb34@tomti.i.net-space.pl>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Message-ID: <67c43f0c-ff15-26d3-06a1-e00a553c0a07@canonical.com>
Date: Fri, 13 Aug 2021 18:22:49 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <20210802151842.2ycunjvbuulvwb34@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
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
X-List-Received-Date: Fri, 13 Aug 2021 16:22:55 -0000

On 8/2/21 5:18 PM, Daniel Kiper wrote:
> Hi Heinrich,
> 
> On Mon, Aug 02, 2021 at 03:00:55PM +0200, Heinrich Schuchardt wrote:
>> Hello Daniel,
>>
>> I sent this series when you were in the middle of getting GRUB-2.06 out.
>> Unfortunately I did not see any feedback yet. Could you, please, share your
>> thoughts.
> 
> Sure, I will try to do that next week.
> 
> Daniel
> 

The series conflicts with the RISC-V series patch
"linux: ignore FDT unless we need to modify it"
https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00010.html

My priority would be to have the RISC-V series merged first. Then I can 
rebase my series upon it.

But anyhow feedback for the concept of devicetree fixups will be helpful.

Best regards

Heinrich




