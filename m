Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ghuWk-0005Po-BO
	for mharc-grub-devel@gnu.org; Fri, 11 Jan 2019 05:59:02 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52160)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ghuWh-0005O4-WC
	for grub-devel@gnu.org; Fri, 11 Jan 2019 05:59:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ghuWh-0006oB-3a
	for grub-devel@gnu.org; Fri, 11 Jan 2019 05:58:59 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a]:35008)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ghuWg-0006nT-Tm
	for grub-devel@gnu.org; Fri, 11 Jan 2019 05:58:59 -0500
Received: by mail-wm1-x32a.google.com with SMTP id t200so1951938wmt.0
	for <grub-devel@gnu.org>; Fri, 11 Jan 2019 02:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=hyBceM8VjUvi9xA1zsX37X4aH6JdBw+t7QJHokQO9X0=;
	b=DOUwhxE9Rb/+2oHMsNer3PUD+bseVWsW7bO7Aja844lxygoi5fDmMNVj3YHNgZNfEs
	1wI7m85dIuVHgnKiX1xOle5FurhJcQv8j0LMY8f9UkkWyoinz2fz1x3ToUeXH/xlyPus
	rEyukIMUsnhImWTVbRuecRBQ3QbOBmbfaa8Mg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=hyBceM8VjUvi9xA1zsX37X4aH6JdBw+t7QJHokQO9X0=;
	b=iMmOuofiZXhpMatlSDXjd16bYoSri6+TIlK17VUyLYQpL5F1P0txcD+cpKG3cbzLwi
	oqUWD5Wxrbsz4WTPEW/iLepfhARvo42LpKPSZNX0u+bL8qtywnW/tWQDNF+nY8lRrUxc
	PuGoND84MV/ytu0QVs2p6FyVosidy3bISM0/4BhLVRm8JgiYXSIAivEiH97mhqVGTIuD
	3e+sFSxDgDNCicOVWPqbD6J2ajnzsZH4Rqk74R4TYQvccDm2Wo4GGe4dEBf8G/6NW2OL
	M6yWSG3L6xwaTfEMJNNsCsRS0DO3sQ2Ytu/do9xQl7aEx0VOm8h93o+91Bs494OgMaF3
	vs/w==
X-Gm-Message-State: AJcUukethdln9tc15jD244BR6IHRuykLBj6YGhPvCeSTfm4cYi69uVUn
	DNJ83X00Yv5ZO/L4cLRmA2mzqA==
X-Google-Smtp-Source: ALg8bN7rGnHCbda/KBeWiF/Fc4MfcPvTcoz+WacvcI5rZBFCLduKsm2qYh3l6nqvYFL1S/1M/qEyMg==
X-Received: by 2002:a1c:990c:: with SMTP id b12mr1913351wme.106.1547204337074; 
	Fri, 11 Jan 2019 02:58:57 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	c21sm2633110wre.71.2019.01.11.02.58.56
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 11 Jan 2019 02:58:56 -0800 (PST)
Date: Fri, 11 Jan 2019 10:58:54 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@suse.de>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>,
	Peter Jones <pjones@redhat.com>, Matthew Garrett <mjg59@google.com>,
	Benjamin Brunner <bbrunner@suse.de>
Subject: Re: Discuss support for the linux kernel's EFI Handover Protocol on
	x86 and ARM
Message-ID: <20190111105854.4byy3hjcft6oeziy@bivouac.eciton.net>
References: <20190110081208.GA5021@mazu>
	<1CE00885-C88C-4D0C-B41C-3BBDDB65F716@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1CE00885-C88C-4D0C-B41C-3BBDDB65F716@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::32a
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
X-List-Received-Date: Fri, 11 Jan 2019 10:59:00 -0000

On Thu, Jan 10, 2019 at 09:59:38AM +0100, Alexander Graf wrote:
> > Am 10.01.2019 um 09:12 schrieb Michael Chang <mchang@suse.com>:
> > 
> > Hi,
> > 
> > With the advent of new verifier framework and shim lock protocol support
> > to the grub's community, we are driving to the world of UEFI Secure
> > Boot, well, almost ..
> > 
> > There is a missing piece in the puzzle remaining, that is booting linux
> > kernel via it's own EFI Handover Protocol's entry. Strictly speaking,
> > the interface is not part of the UEFI Secure Boot, but we have to use it
> > to avoid problem of using UEFI LoadImage Protocol, which will not work
> > with shim and it's Machine Owner Key (MOK) as they are not part of
> > firmware's KEK and db.
> 
> So really dumb question here: What if we didn't use the MS key? What
> if instead, we just provide a SUSE/openSUSE key and give customers
> the ability to sign their own grub+Linux binaries?
> 
> Then we would only need to lobby with platform vendors to include
> our public key in the delivered Keystore in parallel and everything
> would "just work".
> 
> The only reason shim needs to provide its own key management is that
> on most x86 systems, we (and customers) don't have control over the
> keystore, right? We can just push to not have that problem on ARM.

Sure. That's a valid (and I think Ard would say preferable) decision,
and should "just work" with upstream GRUB. But that's for each distro
to decide.

> Am I missing anything?

As I understand it, there was a concern with the wording in UEFI
2.(3?, 4?) that made it possible to interpret it such that only one key
had to be supported.

It all comes down to who wants to make sure the key is already in
shipped systems..

/
    Leif


