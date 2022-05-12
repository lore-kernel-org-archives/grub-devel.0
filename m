Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npHAx-0006Og-65
	for mharc-grub-devel@gnu.org; Thu, 12 May 2022 18:20:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40474)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npHAv-0006OR-AW
 for grub-devel@gnu.org; Thu, 12 May 2022 18:20:49 -0400
Received: from mail-vs1-xe36.google.com ([2607:f8b0:4864:20::e36]:41971)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npHAt-0001TD-8r
 for grub-devel@gnu.org; Thu, 12 May 2022 18:20:48 -0400
Received: by mail-vs1-xe36.google.com with SMTP id w124so6642894vsb.8
 for <grub-devel@gnu.org>; Thu, 12 May 2022 15:20:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=/XpPXmAmA27ZPdk6a84xlomjeX7rL564+GMeK5OUvsw=;
 b=t84KTR1NxiWKEJHtHkqUCpn7mq70graTBF8ZWOMlzimAt9NnUGYiG9E4BMy4LXqXzo
 ByF+RKaUmzIKC4V1KAMIUDlfEsACKFcDKu2aT7HtTQKt9JocCw4t3XXIoeOKLdZWnk9j
 S3LhVIqUXthEif/jWwTVmh/sRujb9S6ie+7Ou5sSaM4yFo0UGT7eiRsjasF4hDXlFXUt
 QvrCfIdizvA8zcBySox0p9AoopIqn81tWsUQFUUtxG1HVj6Sdd6/WWHHAJiF8MJV+FbU
 70ct+r309ka4zpcGG0Xa49GSVVTWGCpCKBXXNfwAQqLJFTLa+k3o/ktH+YAe1xhnKZZK
 chXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=/XpPXmAmA27ZPdk6a84xlomjeX7rL564+GMeK5OUvsw=;
 b=TTBU+j6jJxiC18cBZLgNXT5lP8SITYJnzxB3nJnAL22H/ERS+ek3e+uodPcXfDRVLN
 r5E7MtR4JZHLCJSpTs7fabj/k4Cq2Rrbtcib6TiZpQIH4hgtIeEtYe5UD5nzhbNy5bQe
 pedKxgDPZmxT24CaMgBkPju8qbPuho9gNMwbZePLzuS5xXIG4MfXcljnPGwVF/I46Kxm
 zyE4F5sYxBQTIbw5nVe3zL38Hl1WVpenadSJFrmzt1CLaPJ3nqCbzk+rpebuMeFjNHjp
 sCOCPc0OTGNEVOw+XbhMKJuxEWmJYx/Bj8mcsC95KKQhZs8P8Y/Gh0q1SHSNfh8kTlmo
 DNDg==
X-Gm-Message-State: AOAM533DxHComD1+hjQN0Q9nv6vpVBDq6SaU/2W9pAUIiMJPin53Si6l
 RkN/pBh43dAI6N+br8sfq49xmw==
X-Google-Smtp-Source: ABdhPJyJi8sTcQZ/K1SgLdHW2gBE9i1DTpUzEecPCohtikr6J/T/bUUdKbSYueNDYbNq7KEsESWxew==
X-Received: by 2002:a67:b60b:0:b0:32c:e69e:15b3 with SMTP id
 d11-20020a67b60b000000b0032ce69e15b3mr1324044vsm.2.1652394045740; 
 Thu, 12 May 2022 15:20:45 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 y17-20020ac5c811000000b0034e98f6f2d8sm72986vkl.55.2022.05.12.15.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 12 May 2022 15:20:45 -0700 (PDT)
Date: Thu, 12 May 2022 17:20:38 -0500
From: Glenn Washburn <development@efficientek.com>
To: Josselin Poiret <dev@jpoiret.xyz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/2] Have LUKS2 cryptomounts be useable with grub-probe
Message-ID: <20220512172038.3617643e@crass-HP-ZBook-15-G2>
In-Reply-To: <20211211122945.6326-1-dev@jpoiret.xyz>
References: <20211209141526.002e83a4@crass-HP-ZBook-15-G2>
 <20211211122945.6326-1-dev@jpoiret.xyz>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e36;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe36.google.com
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
X-List-Received-Date: Thu, 12 May 2022 22:20:49 -0000

Hi Josselin,

Have this on my list of things to circle back to but it got pushed to
the bottom. So sorry about taking so long. Thanks for the submitting
this. This approach seems the most complete of the other patch series
attempting to fix this issue and I'd like to get it merged in in some
form.

On Sat, 11 Dec 2021 13:29:43 +0100
Josselin Poiret <dev@jpoiret.xyz> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> > Its not clear to me, did you test a LUKS2 device with sector size 4096
> > with this change? I believe DM does use 512-byte sectors internally,
> > but it can create block devices that report and use other sector sizes.
> > You can verfiy this by creating a 4096 sector size LUKS2 devices, open
> > it with cryptsetup, and then run "blockdev --getbsz /dev/mapper/<dm name>".
> 
> You're right, blockdev does indeed report 4096.  Here is an updated
> patch that parses the optional sector_size argument from the DM
> parameters, I have checked that it does indeed set the right
> log_sector_size.  I think it worked without it because you can
> technically just read with a lower sector size, but better be safe
> than sorry!

Actually you can't read an encrypted LUKS devices with a lower sector
size. Well, you can partially, but its like every nth sector. However,
I don't think this code every needs to do the decryption itself anyway,
which is the real reason a different sector size still works.

Glenn

> Josselin Poiret (2):
>   devmapper/getroot: Have devmapper recognize LUKS2
>   devmapper/getroot: Set up cheated LUKS2 cryptodisk mount from DM
>     parameters
> 
>  grub-core/osdep/devmapper/getroot.c | 107 ++++++++++++++++++++++++++--
>  1 file changed, 102 insertions(+), 5 deletions(-)
> 

