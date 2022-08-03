Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oJLHu-0001lG-5I
	for mharc-grub-devel@gnu.org; Wed, 03 Aug 2022 16:48:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42856)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oJLHo-0001k3-R1
 for grub-devel@gnu.org; Wed, 03 Aug 2022 16:48:13 -0400
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b]:43613)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oJLHl-0006EM-FM
 for grub-devel@gnu.org; Wed, 03 Aug 2022 16:48:12 -0400
Received: by mail-qv1-xf2b.google.com with SMTP id j11so13793533qvt.10
 for <grub-devel@gnu.org>; Wed, 03 Aug 2022 13:48:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=ysnRGeH8gjg+CTbr7MgRpd3NuEAJolnBmNCO+RYY5aA=;
 b=Gcohn8BGYLP8wY9sj6A0gT0wYSFwK/KX/XhQ/ILC/1c/vHRAF6j4pe4BQMqln/+4Bj
 IkvZD9tNR8sdmGv72iz2aktvYQ8QHAX1xIBbqIwddtar0dnA+EH4ZY4XsUnCtW2TdIFD
 o0B5wEKmSgjWho8LD4nyvYchm8Qgiz+fTBS5d+EpQp0m1tTKAR8FCug5n31onA84o5Cs
 cr+RAsVrawivYwoneec74yyQ8J/uKBePsMZObxdPE63he+4Uose6r9IdZ//q0RmJdVRi
 qiZjFpQ7PCOhbYezG5gzHehDfHDQD7sOGJwCKH3CR20OqTpS7AwjDUDw/lC7Goo+9UDr
 MDUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=ysnRGeH8gjg+CTbr7MgRpd3NuEAJolnBmNCO+RYY5aA=;
 b=MUijMmyh4pRs+SxNofnI6MyleyksO+aoNpBgsTuSDyzl1UzJxyO/7H0cSoOj3Hps2B
 tl2UTvRET+1rpT84l1i5i8XU919gYAbLjRgas9F/fPeSTpLb2v5K0TK9TLnI6vU08OBW
 iViQJcP+ZdnWC9bR3YvWQBv5xwhIf/q4lT0VGhyfv+PExbQYUlt5638hjzLTMOANJ4my
 LAjnNhCXs0FRxxa7Z9bbgXkmjWXCC1lJY39ZUf5mGMXL4I6VJotMbfaerQmOcj+NGZZB
 6pE008jey0cmY3E9CvSiTKp1BdPZrHNLNt5naFJM8qdp8d6ugrxx849Hw5hzYVEUIRwx
 UoiQ==
X-Gm-Message-State: ACgBeo1JULLhIEtvfYAFUuPNzkcE1SFv53tfeYiJY0nIGNkSF6i3Oxox
 gNPm7a0iWkLY3emN5vhSfXe+Qg==
X-Google-Smtp-Source: AA6agR7wMWmoMZQSKrRW5elo0jPxLnyQTmLjeXvfKVSqMuhc5bTKPK9wFQ5sBm4t5dsm7VLGMfRiUQ==
X-Received: by 2002:a05:6214:1ccf:b0:470:85e2:dc3e with SMTP id
 g15-20020a0562141ccf00b0047085e2dc3emr23500425qvd.52.1659559686860; 
 Wed, 03 Aug 2022 13:48:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 bp8-20020a05620a458800b006a6a4b43c01sm13045654qkb.38.2022.08.03.13.48.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Aug 2022 13:48:06 -0700 (PDT)
Date: Wed, 3 Aug 2022 15:47:58 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 1/2] luks, luks2: Force header.uuid to be NULL
 terminated
Message-ID: <20220803154758.036ae11f@crass-HP-ZBook-15-G2>
In-Reply-To: <20220803133058.2f5nkrp55jjulvgx@tomti.i.net-space.pl>
References: <cover.1658475502.git.development@efficientek.com>
 <5b736b245bc6470b77c08073410c0d1d0e0d5a62.1658475502.git.development@efficientek.com>
 <20220803133058.2f5nkrp55jjulvgx@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2b.google.com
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
X-List-Received-Date: Wed, 03 Aug 2022 20:48:15 -0000

On Wed, 3 Aug 2022 15:30:58 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Jul 22, 2022 at 02:43:13AM -0500, Glenn Washburn wrote:
> > According to the LUKS specification the uuid header field is of data type
> > "char[]", which is defined as "a string stored as null terminated sequence
> > of 8-bit characters". So enforce this by adding a null byte as the last byte
> > of the uuid. The LUKS2 specification defers to the LUKS1 specification in
> > this regard.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> In general Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...
> 
> Though I want to ask you to add a sentence to the commit message saying
> why current code works now. And a second sentence should say the part of
> existing code making it work will be removed by subsequent patch.
> Otherwise it is not really clear why this patch is needed...

Looking at this again, this patch really isn't needed in a functional
sense, with or without the following patch. I think I might have seen
this as desirable at one time because this was written before Patricks
commit 1066336d (luks: Fix out-of-bounds copy of UUID).

Its not needed for the subsequent patch because UUID comparison is
always bounded. I'll drop this change.

Glenn

> 
> Or maybe we should merge patch #1 and #2... However, I do not have strong
> opinion here.
> 
> Daniel

