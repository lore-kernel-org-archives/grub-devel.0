Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1BKI-0000ti-1S
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 14:31:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42156)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1BKA-0000qe-6O
 for grub-devel@gnu.org; Tue, 14 Jun 2022 14:31:38 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a]:44701)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1BK7-00010O-FY
 for grub-devel@gnu.org; Tue, 14 Jun 2022 14:31:32 -0400
Received: by mail-qt1-x82a.google.com with SMTP id t21so6714219qtw.11
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 11:31:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=f1UuySi6u8wfOYeAXKwzoHUON4c8w4W84oS4c++mlTA=;
 b=clfk4gSZkcv3y9ZwSxmIm7rxZIA01TyuDRW5XJMWtkNDxhQOgZU1eIPazwQPEO08lK
 3umdptpPHKFJCZTrDY0/oQyg1zA8491vYc6QbwgSGDUAl5rCsG5flllRU8z+0UY0hegR
 sbaEv2dbJR6LbFCoHw32Bgzz3SfKEog8jhiv3M/o/gEtx3pBy+ZuPoslY2NR/N3jNph0
 bpLj6dS+ylIAofSBPM0GVClBzeBiiogXHF/pQLAYtCVw3PIdDTZGUwUCrM8vHwOhXDW9
 O1pH3UKE6C0Rx87Ro4Ey2JnCbGH0pecrItmg3lRKuoIRFg/zxyw+9+8wvdJpndm6LuXp
 XHQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=f1UuySi6u8wfOYeAXKwzoHUON4c8w4W84oS4c++mlTA=;
 b=2ptyyp/IZf4xs7Ip0U6GkFWCI0rfz0aVhdkcfbADSzgPgW529Gd/MJsrKz6Yl5RgYX
 aU0Ercd2F4rOmJ3qKgWOYuW1RqxU5XnupXk4QhUDggJtcjWbxXMBVbKDJkxHZVFWggqF
 jRg/b1p/gcml5vAbdlBLdH7DFC6o5Qc9/JHQ549M5uitckWPB+o60fCrfXGnWVEa6fhs
 pz0xVEvn+rNDdpfTAazzfWS4H76/2V3B0l3FEWfNi3fpII2dWGLc9WpcQgpyu311Xg0D
 vwFBl9C2nyDFktrvTrT/cdDaNutZMtfPIJd0AfR93f4vPWXyxs5fDheY2Y1Nf9pdrHkM
 A4ZQ==
X-Gm-Message-State: AOAM531mWfh4KchDxVf5iZ/KWLpI3wBk9cO7/dm3HBLca4bVFX5ZPc3o
 iSMcaO2nkeJ7SJkoUSRG2r/A9A==
X-Google-Smtp-Source: ABdhPJwSpHVfrzmkkyiE5zfQFHaydeRERkOQcqWQsTRGBl8ijrIfeXlEbT2KkxadZl73VJOQYF4oRw==
X-Received: by 2002:ac8:5b15:0:b0:306:6c1b:fc08 with SMTP id
 m21-20020ac85b15000000b003066c1bfc08mr1736924qtw.196.1655231488897; 
 Tue, 14 Jun 2022 11:31:28 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 o134-20020a37a58c000000b006a6539862f8sm9908940qke.40.2022.06.14.11.31.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Jun 2022 11:31:28 -0700 (PDT)
Date: Tue, 14 Jun 2022 13:31:20 -0500
From: Glenn Washburn <development@efficientek.com>
To: Josselin Poiret <dev@jpoiret.xyz>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, Patrick
 Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 0/2] Have LUKS2 cryptomounts be useable with grub-probe
Message-ID: <20220614133120.48d489e2@crass-HP-ZBook-15-G2>
In-Reply-To: <20220614134730.7439-1-dev@jpoiret.xyz>
References: <20220520192035.313b5ede@crass-HP-ZBook-15-G2>
 <20220614134730.7439-1-dev@jpoiret.xyz>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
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
X-List-Received-Date: Tue, 14 Jun 2022 18:31:39 -0000

On Tue, 14 Jun 2022 15:47:28 +0200
Josselin Poiret <dev@jpoiret.xyz> wrote:

> Hello Glenn,
> 
> I took the time to rebase all the patches on the latest master, then
> remove the problematic parsing, keeping only the cipher part, as well
> as add some additional error checking for grub_cryptodisk_setcipher
> and grub_crypto_lookup_md_by_name.  I also took note of another mail
> saying that we shouldn't pretend to support LUKS3 if it ever comes
> out, so I've modified the first patch to only recognize LUKS1 and
> LUKS2.  With Fabian's patch [1] applied, this made grub-install
> install fine on a LUKS2 drive with a 4096 sector size.
> 
> I hope all the logic errors were corrected (removing the complicated
> part should have helped).

Great, thanks for the update! Except for a couple minor nits, it all
looks good to me. Adding Patrick and Daniel.

For the whole series:
  Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

> 
> [1] 8075647.T7Z3S40VBb@linux-e202.suse.de
>     (https://lists.gnu.org/archive/html/grub-devel/2022-06/msg00097.html)
> 
> Best,
> Josselin Poiret (2):
>   devmapper/getroot: Have devmapper recognize LUKS2
>   devmapper/getroot: Set up cheated LUKS2 cryptodisk mount from DM
>     parameters
> 
>  grub-core/osdep/devmapper/getroot.c | 102 ++++++++++++++++++++++++++--
>  1 file changed, 97 insertions(+), 5 deletions(-)
> 

