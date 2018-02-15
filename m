Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGx8-00044a-DK
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:39:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54740)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1emGx5-00041Q-OD
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:39:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1emGx4-0002g1-UA
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:39:43 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:34024)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1emGx4-0002fV-N2
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:39:42 -0500
Received: by mail-wm0-x22c.google.com with SMTP id j21so541585wmh.1
	for <grub-devel@gnu.org>; Thu, 15 Feb 2018 02:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=IoYvFQCVpxPAT2ls9jFZDo/k7cWgTdab3DS+YZErjoE=;
	b=FFK4tKNyw5GffC6A7WeIzcksFod4Z8tRggj2j701uY7zibDliq20MKoautUPbBByl1
	8FZjtvLvTIFM4TcaSLZ4FxUdCSa2TENSclJRWrH+gZ4+yn1cflHwPmiQk5H0aaaRlUHy
	3y+BNZqNyx+PUkhtuBVKskrMblnum7q5QxkTM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=IoYvFQCVpxPAT2ls9jFZDo/k7cWgTdab3DS+YZErjoE=;
	b=S5vCc0iKskY2T1QZmp/vfKhbcl+Pu0ROsK4DtaU5gFHcKsi/EtBBdpHhovCbbYHUBn
	yBdX3OZv5HlqcQVyDpbr/Rwnw13AJZyahyRwxAzwNUck5Q3CTFwKhI39+H4ATe5YVovv
	Tyms6kBcVZ1sxR+jrjTAQDZLy2qJrHYdGp4L2dbYXWrmEAK08qrpoeb/1dfNkFpMKV9j
	DY/4uj4B2Op/Lh5amDG9YNr1y0rJemplZS4qb68uqMQ0gQQvY+BEOG4yHq6LgfYqvJZO
	RVd1w5mKGIMcdGZAH9bObbiQ9uuDkr5OcTmkhq1s0xhEoarfu3j7/3VFw8AbraJNtwgi
	Axlg==
X-Gm-Message-State: APf1xPCFot3uzYg9Adssyy1ldPQKAE2L2xO12Z6D1mmd7QLSj/j66+6L
	/nxVO4mqe8cBuVSYR+WGeOv50Q==
X-Google-Smtp-Source: AH8x2246eUqPnBK0jwHX8Ih8jUVxpiKeB3WfV97zW2YDxWzNFZsmTvePqXekjFNrdhO4YgC/+W7uiA==
X-Received: by 10.28.232.82 with SMTP id f79mr1808413wmh.72.1518691181183;
	Thu, 15 Feb 2018 02:39:41 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	v13sm19712734wrf.71.2018.02.15.02.39.40
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 15 Feb 2018 02:39:40 -0800 (PST)
Date: Thu, 15 Feb 2018 10:39:38 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 03/10] make GRUB_LINUX_MAGIC_SIGNATURE
	architecture-specific
Message-ID: <20180215103938.cvxp4qxcjzjr4r3q@bivouac.eciton.net>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-4-leif.lindholm@linaro.org>
	<20180215100516.GJ19041@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180215100516.GJ19041@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Thu, 15 Feb 2018 10:39:45 -0000

On Thu, Feb 15, 2018 at 11:05:16AM +0100, Daniel Kiper wrote:
> On Thu, Feb 01, 2018 at 06:18:51PM +0000, Leif Lindholm wrote:
> > Rename GRUB_LINUX_MAGIC_SIGNATURE GRUB_LINUX_I386_MAGIC_SIGNATURE,
> 
> Missing "to" between GRUB_LINUX_MAGIC_SIGNATURE and
> GRUB_LINUX_I386_MAGIC_SIGNATURE.

Both forms are valid (it wasn't a typo).

> I will fix it during commit.

But I don't mind if you change it :)

> > to be usable in code that supports more than one image type.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> 
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thanks!

/
    Leif

