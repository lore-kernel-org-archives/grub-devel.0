Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hOpXr-0001Qr-Jq
	for mharc-grub-devel@gnu.org; Thu, 09 May 2019 16:21:35 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41123)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1hOpXp-0001Nc-Kz
	for grub-devel@gnu.org; Thu, 09 May 2019 16:21:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1hOpXo-00017W-Mv
	for grub-devel@gnu.org; Thu, 09 May 2019 16:21:33 -0400
Received: from mail-lf1-x141.google.com ([2a00:1450:4864:20::141]:43084)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1hOpXn-00016p-Vx
	for grub-devel@gnu.org; Thu, 09 May 2019 16:21:32 -0400
Received: by mail-lf1-x141.google.com with SMTP id u27so2489889lfg.10
	for <grub-devel@gnu.org>; Thu, 09 May 2019 13:21:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=UTRxxIS8jlr48sD3CETjRibI4WItcxKme7vxdCc+I74=;
	b=WDR16sqi5Trm17j27GTO989pQOrG5sdMg87/c5i2WoN68NkthTNsxiUyUhwJBlO2Qs
	ArZQ94Fz3JouXl5OBDlF+YJSP5fTK+AXCPKa464Ke1t3Gd/Vj2W+afGeJ+V93IIyeVD6
	FictqaHMQ53/7QBe7FpRlzO+EE9miavXONNAiLfwyHzT/DhiC53wcZU6aqgebIGbSvPH
	eFw7SQ8rz7oCixEWtGBZ5dA0SVqrmBlq1o82sy5R/mRo4dlvY+oXMTdwhLgTA1/sGXFb
	vA3P5WtDaGtppcOxZ5GKwcKQffs/ZNq2OHEVrTeCLL2FjtnDE1hOG18HPeF500kc3jjc
	8ttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=UTRxxIS8jlr48sD3CETjRibI4WItcxKme7vxdCc+I74=;
	b=LyoCKWX/f04hvBTaQfds6+T32yqGDqrKQr+jOk4DwSGOZXcTGgTN77840FUm/53szA
	bl4GRcGrMLahgUxr54r6vvuXY19Cq4RXegSLj1O5Afl9V2Zeh8DIW1HYY1Qu90h1a6NJ
	NDvngp2VJJ4OUOLKbOD2du0uR9jKDlsmQLy5nYgIay1I/H0mol1LXx9QiO2ASlRY64ST
	5mlCt/mDcQdk6sgx2bbtOEXuvVZSgF+7QuyL2KFWIihDimoWCjd6KpgL9Y3bn87oGGJI
	yLAIeAUVbA0IQTNeQhe1jSuKQds0VPFyPo5oYWq4Zop6t2fuGsZomk/pyxxSn1cluCEt
	mYFw==
X-Gm-Message-State: APjAAAXRpOOHt4DET1FSu75kn+PAIpnYfMDYqwAhh/Hyb0O8zuiJltPI
	h6J+BY/EIsR/rr5SJLam9aH+58bxrv4p1oyuONWKjSxO/tM=
X-Google-Smtp-Source: APXvYqzZLYHtXTrFh8Lerst3TSe5S2z5v2yCoxBeBpropAGcnad6L3Dg9AedbOwa72mNeTVn7pyX7bdfM2WKEM1MtZI=
X-Received: by 2002:a05:6512:206:: with SMTP id
	a6mr3790487lfo.18.1557433290300; 
	Thu, 09 May 2019 13:21:30 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JPTroOFN4utH-Tahfs1N0gsJvqvU8qSjntxNYvEHYh_Tw@mail.gmail.com>
	<9598678191334198503@scdbackup.webframe.org>
In-Reply-To: <9598678191334198503@scdbackup.webframe.org>
From: Chris Murphy <lists@colorremedies.com>
Date: Thu, 9 May 2019 14:21:18 -0600
Message-ID: <CAJCQCtSuwx2cmj2TSX4DpBKqk00v8ftwgVLG7mfPefobX70O3g@mail.gmail.com>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::141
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
X-List-Received-Date: Thu, 09 May 2019 20:21:34 -0000

On Wed, May 1, 2019 at 1:31 AM Thomas Schmitt <scdbackup@gmx.net> wrote:
>
> But this question is already decided by the EFI capable ISOs of Debian,
> Ubuntu, Archlinux, Fedora, and openSUSE. None of them has a partition
> table entry. I am not aware of failure reports which point to this as
> culprit.

Fedora ISO's use isohybrid and have multiple partitions on their ISOs:
MBR, GPT, and APM.
https://mjg59.dreamwidth.org/11285.html


-- 
Chris Murphy

