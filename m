Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fsKZg-0002Xx-EY
	for mharc-grub-devel@gnu.org; Wed, 22 Aug 2018 00:16:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1fsKZe-0002Xp-Sh
	for grub-devel@gnu.org; Wed, 22 Aug 2018 00:16:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1fsKZd-0003yo-9a
	for grub-devel@gnu.org; Wed, 22 Aug 2018 00:16:50 -0400
Received: from mail-yb0-x236.google.com ([2607:f8b0:4002:c09::236]:42698)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <btrotter@gmail.com>) id 1fsKZd-0003xl-0k
	for grub-devel@gnu.org; Wed, 22 Aug 2018 00:16:49 -0400
Received: by mail-yb0-x236.google.com with SMTP id z12-v6so223971ybg.9
	for <grub-devel@gnu.org>; Tue, 21 Aug 2018 21:16:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=KBVAn5expSoRSLzP/gYt9mA+FJin4e6dQ/E/+Y55UUY=;
	b=mBUu8ngC2RpxoKeDbmgimB/OuOQ+uxPo3DdvinuGhSyMoCdD/r2G0I3iPI0EHy0SKK
	wNVtG0O9cmWLqqSTzSjwQVvIsiDqfQxSw+9VF2s0x69aqF//7QSHvpRHogKKp31R23TA
	gM44ZUH0XLF6MhrMcP0V7+YNKHdizt9Vrk1v6lW0qIkDIAvepHOxuLRUjF1ljLFpdLrA
	YO6cD9z6Sgb3CutiaEStAMMCy5Y6Rxy9HIl0D8KhbEuTuwGp2u6PIwAaN4eaejYkhM5O
	hO2qOpVXs9iZO7JDH4vaTG+dXjtppWbOYnf+uOtQM63vZq3elHLkcbeMT/VNNuQeB+kc
	trHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=KBVAn5expSoRSLzP/gYt9mA+FJin4e6dQ/E/+Y55UUY=;
	b=PIPTH1U+MaZIPT9Aef71GUK4WcjeGwXY8+9K/5HHeooSCH4vp39Wh2aMVSDiSnURW3
	HfxEYUlbPpu6ykZubANrDLIBD2fXm3w4f5sAoJVYoKcl8nacVGuS11QhGUhiLHXasVvK
	ynaVtiRURNOSahzicUL1kQs0d2TG5SDtfTFrf52OcGlptCj9DbOsNLKxEmliH6SHtRq6
	s8+e9pGteKVkyBijJJXxc1TSWWUctzKOBy9EOmmZe1A3qEdnf9RozCX+mFlyXlqaUA7r
	/zdVofQwHNUnDSjgQtw7qfaHWUS1c8aSduWc8GP5MzVn5SVIZCv9PKAt9LkeVHSRhjrC
	sNdQ==
X-Gm-Message-State: AOUpUlEp6MVgMf1bNVsLfH5OxLHCyLEjb+PfSvzoV3G8jfyGxpk3VPN/
	PGfyFmHML2AG/eOW3uUwbfANUz49UM4p6ENcXfCVNg==
X-Google-Smtp-Source: AA+uWPyD8ufh5caOc2DjPg75DjOsT+2YyMYLQ/H81XBB+jaaedg3AmfMZsab4iMJ3q2nN5IRhYMUoZ1TAx8uG19Lj8Y=
X-Received: by 2002:a25:7e47:: with SMTP id
	z68-v6mr21303217ybc.135.1534911407105; 
	Tue, 21 Aug 2018 21:16:47 -0700 (PDT)
MIME-Version: 1.0
Received: by 2002:a0d:d5d0:0:0:0:0:0 with HTTP; Tue, 21 Aug 2018 21:16:46
	-0700 (PDT)
In-Reply-To: <b17ae19589a24f95803c9ede2a54f924@zhaoxin.com>
References: <b17ae19589a24f95803c9ede2a54f924@zhaoxin.com>
From: Brendan Trotter <btrotter@gmail.com>
Date: Wed, 22 Aug 2018 13:46:46 +0930
Message-ID: <CAELHeEddwKCe6i1xWip7zMuxjSaCQJT59QNm2CGm3sWRm7yroA@mail.gmail.com>
Subject: Re: the rootcause of the grub2 that can support USB keyboard
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::236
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
X-List-Received-Date: Wed, 22 Aug 2018 04:16:51 -0000

Hi,

On 8/21/18, Sherry Zhang(BJ-RD) <SherryZhang@zhaoxin.com> wrote:
> But I have found the USB keyboard module-usb_keyboard.mod that I don't load
> ,
> So why the usb keyboard can be used when I don't load usb modules?

A better question is, why does "module-usb_keyboard.mod" exist in the
first place? In theory, GRUB should be able to use whatever the
firmware provides to access key presses and shouldn't need a module at
all.

However, there were a few incredibly dodgy computers (mostly "late
1990s" time frame?) where the firmware expects a PS/2 keyboard and
firmware's keyboard support doesn't work with a USB keyboard. GRUB
probably provides a "module-usb_keyboard.mod" so that USB keyboards
will work properly on these incredibly dodgy computers.

Note: I'm not a GRUB developer or anything, I just know how much
computers can suck. ;-)

- Brendan

