Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLs26-0005cn-Kb
	for mharc-grub-devel@gnu.org; Wed, 01 May 2019 12:24:34 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51092)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hLs22-0005Zw-74
	for grub-devel@gnu.org; Wed, 01 May 2019 12:24:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hLs1w-00032E-IC
	for grub-devel@gnu.org; Wed, 01 May 2019 12:24:28 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:38495)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hLs1s-0001pO-K9
	for grub-devel@gnu.org; Wed, 01 May 2019 12:24:22 -0400
Received: by mail-wm1-x341.google.com with SMTP id w15so7528022wmc.3
	for <grub-devel@gnu.org>; Wed, 01 May 2019 09:24:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=+FmRl52YpsdSw3+lBKKGaGE8YHpOKF2fWlfHcqGm65w=;
	b=bOZbHShr7Gj9WE2eIKOrMtcA9xDom1KKwo5kYp3bF3QEmcBTOkmDe8132oNm5l2zjg
	WPEWCnyf0bP7BCSmqOnxjfUuzx7ulCyrgNV9G8yWE2O6Yzyo96aN2rRcBGZ2RGGxWN7K
	9juMi/4P6LDEQSwhhO00oTdW/lrwZFqUvfz9cZ/Qs5V4qt6yEvaGejLrGJ14h0BTf5f0
	9eDEEDSsEKNiXgnF9tvdlyIFO5cWbgbpYEs9bf9PksND4K0DxM954vn1arMn5hWJ1bAK
	k4UzktZ8qHkI5z5L6K8tktDaGCE9SpD08XJqTaQi3r9msq3vbIfv/7aitudx5GfGftZm
	4tIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=+FmRl52YpsdSw3+lBKKGaGE8YHpOKF2fWlfHcqGm65w=;
	b=bwl60zyMhkB+wv79UbFq1x1F/o9+hP2WCjW8Ywg7ch/4kwMA5KW0NFO3PU7sWoRecD
	mOPk7Fvt77oYa7e1bKKfTQ7Dk3L86uiOQAhazmmFfoc3JTHyjtGzVWZ+gHS6psbkDnfF
	R2eubdGDV8BIuYO1lhri3NJulXjcLDmX0bkRRBNTNzweF/Q3YffDevuyGcRuTg3DKj7C
	bQL5kU3OAQYAbKWmPTdrCkESp7I0WTBLDn7zlkKCfTXJsuYFDN+SIJ57ScPyBMLRkB2b
	2+S1EAd3wSKP71wd+jB2MCeKkLa7CSJETHP1+7tf8ZzfJrpd8UR2+BAOrqAwZJ2aPDUA
	PBoA==
X-Gm-Message-State: APjAAAU9QknW21pcDPq0JKYuDmXDepSzsvNVjSw16ZEVFJk/Umwih6XH
	HJvf7HXcA6s4vhaptmuCfQKcRw==
X-Google-Smtp-Source: APXvYqxgWfXdJBjt6NgN4czXoUYUbYVwcHVmjSceadD+tALEKBbmFaph5Oo8WPzWtSQq9iFjP+XxYw==
X-Received: by 2002:a05:600c:2188:: with SMTP id
	e8mr7535647wme.78.1556727842508; 
	Wed, 01 May 2019 09:24:02 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	o6sm76648265wre.60.2019.05.01.09.24.01
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 01 May 2019 09:24:01 -0700 (PDT)
Date: Wed, 1 May 2019 17:24:00 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Julien ROBIN <julien.robin28@free.fr>, Steve McIntyre <steve@einval.com>,
	Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH v2 0/2] Fix fallout from 4k section alignment patch
Message-ID: <20190501162400.isn2zpcvh5s7wk2o@bivouac.eciton.net>
References: <20190430204357.25059-1-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190430204357.25059-1-agraf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::341
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 01 May 2019 16:24:33 -0000

On Tue, Apr 30, 2019 at 10:43:55PM +0200, Alexander Graf wrote:
> Commit a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
> broke ARM builds. There were 2 reasons for that:
> 
>   1) An NX bug that was lingering forever in the code base and only got
> triggered because of the change
> 
>   2) A missing adjustment in the original patch
> 
> This patch set fixes both issues, making 32bit ARM targets for UEFI
> fully functional again for me.

This looks good to me.
Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
Tested-by: Leif Lindholm <leif.lindholm@linaro.org>

Thanks!

> Alex
> 
> Alexander Graf (2):
>   arm: Move trampolines into code section
>   arm: Align section alignment with manual relocation offset code
> 
>  util/grub-mkimagexx.c | 30 ++++++++++++++----------------
>  1 file changed, 14 insertions(+), 16 deletions(-)
> 
> -- 
> 2.16.4
> 

