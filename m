Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VT915-0006x3-Cz
	for mharc-grub-devel@gnu.org; Mon, 07 Oct 2013 07:30:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42050)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VT90x-0006j6-PG
	for grub-devel@gnu.org; Mon, 07 Oct 2013 07:30:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VT90r-0003me-QX
	for grub-devel@gnu.org; Mon, 07 Oct 2013 07:30:15 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:38133)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VT90r-0003ZM-Km
	for grub-devel@gnu.org; Mon, 07 Oct 2013 07:30:09 -0400
Received: by mail-ee0-f41.google.com with SMTP id d17so3191959eek.0
	for <grub-devel@gnu.org>; Mon, 07 Oct 2013 04:30:02 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=DwQE0R2rxtKQ2ctv7JgYe3HHUXDhD7c9kVik4WVVb8I=;
	b=BlBb7Dduc/pWOhHPgtY/7oRNgMWIs9to7z4F9QKt0H19EX23Mp0H6vkYfY7WbEAxff
	IdKGrDhll317cmD8+iQGJGE3XOHadOZzNH472Ck2kZNMCdKcePoltSfpfDPJbaHTVgH0
	mI/bidMuf5P6ip8ikGniWAL+AI5Q54zL7w7NlR5h5mBs/9eSP0gHQu9jqynC7QaaIFJ+
	DfOylnZu2K3LDJ0QR5aQCNVJHdk58Po54ssUKOwpDhXS7EodHJ+O/R1/R/uVVEFZkagn
	tYwzt4MdRIuhSAdzUEoihUgeZJkWGwUgFwV6v76D0xp8gGtR3YiXvhFbk04xHQ/SO6N5
	oL3Q==
X-Gm-Message-State: ALoCoQkws9Auo8MhmNIcYgibkfzK4/Fm4nXwzBvk5wh26r9fVk2z7X8T82z2keRtoRcR5k1QtDAy
X-Received: by 10.14.29.67 with SMTP id h43mr48591301eea.7.1381145402327;
	Mon, 07 Oct 2013 04:30:02 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id m54sm62302485eex.2.1969.12.31.16.00.00
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 07 Oct 2013 04:30:01 -0700 (PDT)
Date: Mon, 7 Oct 2013 13:30:09 +0200
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFT] Rewrite timer on arm efi and remove leftover in startup code
Message-ID: <20131007113008.GE1557@rocoto.smurfnet.nu>
References: <524DF3DD.9030208@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <524DF3DD.9030208@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Oct 2013 11:30:22 -0000

On Fri, Oct 04, 2013 at 12:46:53AM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Current timer code for ARM EFI is horror. Can anyone test this?

I can verify that this works on my Versatile Express TC2 platform,
with no noticeable performance degradation (and it does increment).

However, could this be moved to kern/efi/init.c?
I will need the same function for the 64-bit ARM port (which I
intend to post a first version of later this week).

Hmm - trunk does not however seem to be able to successfully boot a
Linux kernel on ARM/UEFI currently. I will look into that.

/
    Leif

