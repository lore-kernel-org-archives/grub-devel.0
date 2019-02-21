Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwpqn-0006yW-2Q
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 10:01:25 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54793)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gwpqk-0006xO-PA
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:01:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gwpqe-0002kD-Rt
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:01:22 -0500
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443]:37216)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gwpqe-0002iw-Jt
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:01:16 -0500
Received: by mail-wr1-x443.google.com with SMTP id c8so30811392wrs.4
	for <grub-devel@gnu.org>; Thu, 21 Feb 2019 07:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=MzjS4upBnJIweWz1VVWiHbZclYQw/mZAxE1sabwF5jg=;
	b=zzMBw9YkTvXwIRiwFOLrX3gLK5quqWrWfV4vJhpyplGYgVLn/aX65KRiPO+hXuu0Dk
	+sDxFrUt89KsKVsXblbH8FOyMLQj8Vf8VOUJjvLi/mkPaYE2Fotgyv4m1FkBDG8YAuLU
	Dtt/uYP0UDY6a8GQiZRCtQInDxpMF+zIpuV1DV/p+9kG5XB7HVnQGwPmmBFMaj7ccSqY
	hhKQUnXAMgFZK3o4+okRR47fkhm86zby0NtASzKn9oykCIVKRuWDTLB3LrX3TOATdodU
	2Zv2e4iwUCupIkNO9n0LHal2yyd9lXuFOy13UCTPDEgznNtk5BmUxw3DlsmENdHvxXwN
	k8aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=MzjS4upBnJIweWz1VVWiHbZclYQw/mZAxE1sabwF5jg=;
	b=bvp/PIrxUGqNHBkOPml65E+C3sZacG5pgJ9yQ8eDRs4WT1umFvhgguUOGDwczEHGNz
	HMWdck4IyWaBHo6Tx+2QXlroxa+F1DepwoIZcKq5pB+nFi5xWRecjM3f+h5Y9frCVYVk
	Vs4ywtrn6k0kbRo/1vFKMbhv4zml4gyAuYIc2b0EHp4pVXZ7EPCav8O1EVnT9xCZzug6
	bLNd32iK3/A7g5rF5AMG8dO47ma5/shEK+8dB5g5I0vKBLe8u2esXLKI6ewJISkTahaU
	iSK9syD66344UF10zrg5T6kxlgUY1cJugb/uWjO0J0EH4xcEpGflFbc8erl4bMaWUUjW
	KNJA==
X-Gm-Message-State: AHQUAuaeSMRmsCUmWt8cuKt75KbDoDKDFovWx3uI/Ei0mWNfTVKBM0gi
	X8M+NIKLjHGezf4IUY5wlu9npg==
X-Google-Smtp-Source: AHgI3IZxOcneYSaA/eHGt4WRepgECZm3s0UM78mdlaq7i31cEwFMbdSAdSUzfvndIeQ0j3WT5ke1kA==
X-Received: by 2002:adf:cd87:: with SMTP id q7mr30825919wrj.92.1550761275317; 
	Thu, 21 Feb 2019 07:01:15 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	c186sm13133593wmf.34.2019.02.21.07.01.14
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 21 Feb 2019 07:01:14 -0800 (PST)
Date: Thu, 21 Feb 2019 15:01:12 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Steve McIntyre <93sam@debian.org>
Cc: dann frazier <dann.frazier@canonical.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190221150112.clfc23audncjwl32@bivouac.eciton.net>
References: <20190211024234.6975-1-93sam@debian.org>
	<20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
	<CALdTtnvcoCnkmdeK70_d4FHNWzDRshUuE+q8afUKBQwui-jfqQ@mail.gmail.com>
	<20190221145343.u5aeudro5llhsjt2@tack.einval.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190221145343.u5aeudro5llhsjt2@tack.einval.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::443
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
X-List-Received-Date: Thu, 21 Feb 2019 15:01:23 -0000

On Thu, Feb 21, 2019 at 02:53:48PM +0000, Steve McIntyre wrote:
> >> Right, this clearly needs a fix.
> >>
> >> > Heavily inspired by the existing code for x86.
> >>
> >> Mmm. I would much prefer if we could break out the efi test in a
> >> separate helper function. And clean it up while we're at it.
> >
> >fyi, I made an attempt at this a while back:
> >http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00082.html
> >http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00081.html
> >http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00083.html
> 
> Arg, sorry - never saw those or I'd have commented already. :-/
> 
> Looking now:
> 
>  * I'm not sure I'd bother with the is_efi() change in the
>    Windows-specific code but meh. :-)
> 
>  * You're only allowing arm-efi as a default when is_virt() is
>    true. While I'm also *initially* caring about armhf VMs myself, I
>    think that changes in recent U-Boot mean that arm-efi is a sensible
>    option on bare metal too?

My take is that at some point _after_ the next release of GRUB, we
should consider switching the default for arm. And at some later point
we should probably nuke the U-Boot port completely.

The U-Boot API is not properly maintained, and the UEFI API in U-Boot
is.

/
    Leif

