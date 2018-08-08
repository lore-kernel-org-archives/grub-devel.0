Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnDvA-0004HU-Ik
	for mharc-grub-devel@gnu.org; Tue, 07 Aug 2018 22:09:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41440)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amodra@gmail.com>) id 1fnDhN-0001A2-IF
	for grub-devel@gnu.org; Tue, 07 Aug 2018 21:55:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amodra@gmail.com>) id 1fnDhI-00045y-G0
	for grub-devel@gnu.org; Tue, 07 Aug 2018 21:55:41 -0400
Received: from mail-pf1-x441.google.com ([2607:f8b0:4864:20::441]:39952)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <amodra@gmail.com>) id 1fnDhI-00045u-7C
	for grub-devel@gnu.org; Tue, 07 Aug 2018 21:55:36 -0400
Received: by mail-pf1-x441.google.com with SMTP id e13-v6so312330pff.7
	for <grub-devel@gnu.org>; Tue, 07 Aug 2018 18:55:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=RnRhkLkWkYy6K6wY/HM47BQw6666pLFEIALFhMxTKgM=;
	b=QlMjhWaA50cUmrofudt6bPzU0UIg7ukQGo3tPeNlKjyP9jyCda5FwGxxStGqdLWroN
	bSxPyKLxiLMqdni8hP84HR9zMznuxbN7+Krdo4PG3m3XzNiAoNi3NejBzSYKniKn0J9u
	nlpMAshbtHIRLyJXybEzwK9OY1aaOxu6R6if/cYebICIwKm1CoSN3bkdkIf7duaH71RT
	QZOCMXW6Mn+5IqjbziPFO5eRbsXPBTDd3YiPGbXq2P4BEkYgM6YEheLFtuXC72eroMVh
	KCv/3el2qp2mwf3Q0Zpc8kdjjio6w6onJe89M+lbFjS4ll7ZEqhIKM14wsud5qYHSw7U
	g1xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=RnRhkLkWkYy6K6wY/HM47BQw6666pLFEIALFhMxTKgM=;
	b=Ojbj9kg0k/vdCltHnK5RYTUR5ysHMSzQQNVGi+6lZqBNMbs3RjDNQPIFTrT9KWMi0C
	fAvbiVgYYpllm8zgiaF0VpjD7tccoflMh7vKrcu+FmmXGXehotiy9QLVnB0hWHsT4iIt
	rB85vB84oUAS9XJx5ZrZMPAkgVHizoroE7ezNs+oFtn7OvFPaTodiKO8i1vmB7Lcz/5p
	3wDplYVOoPPlhPjZnJa8b11RswSR5ibmeNwzBbRIZynP/rDN+9uDUU2LmrZcSSjkRB9Y
	NdUqY6B9X8YjrRjP3qlSTykEW1OYcVe7uRd9svh7cYK5OwpQoLka7Ik6a4WP0nk4hR0E
	C6Zg==
X-Gm-Message-State: AOUpUlEXgK+OAY1KYmGNppAvQLLG+wLZn4iBq9U0OllFUo3FMijLigzU
	JN9rrOX2ZvmwO1ycTNL510naGucS
X-Google-Smtp-Source: AA+uWPwapq7FaZd+0Yprb0Qrg/6Nwc1oybZXghxcoAqxjhdxxYeeqMlWQ8XmEal1Jby9dKU2A+aDYw==
X-Received: by 2002:a62:201b:: with SMTP id
	g27-v6mr755849pfg.253.1533693334567; 
	Tue, 07 Aug 2018 18:55:34 -0700 (PDT)
Received: from bubble.grove.modra.org ([58.175.241.133])
	by smtp.gmail.com with ESMTPSA id
	s27-v6sm4635504pfk.133.2018.08.07.18.55.33
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 07 Aug 2018 18:55:33 -0700 (PDT)
Received: by bubble.grove.modra.org (Postfix, from userid 1000)
	id A183D80DF3; Wed,  8 Aug 2018 11:25:29 +0930 (ACST)
Date: Wed, 8 Aug 2018 11:25:29 +0930
From: Alan Modra <amodra@gmail.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: binutils@sourceware.org, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Recent removal of a.out and COFF support for sparc
Message-ID: <20180808015529.GP26457@bubble.grove.modra.org>
References: <2d2f1c2a-1715-1348-c35a-ad562a3acbb2@physik.fu-berlin.de>
	<27449274-9250-97a3-1ff9-8b9c818659d4@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <27449274-9250-97a3-1ff9-8b9c818659d4@physik.fu-berlin.de>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::441
X-Mailman-Approved-At: Tue, 07 Aug 2018 22:09:56 -0400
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
X-List-Received-Date: Wed, 08 Aug 2018 01:55:42 -0000

On Tue, Aug 07, 2018 at 05:56:58PM +0200, John Paul Adrian Glaubitz wrote:
> On 08/07/2018 12:51 PM, John Paul Adrian Glaubitz wrote:
> > binutils/bfd recently removed a.out and COFF support for sparc [1].
> I just noticed that COFF/a.out support for MIPS was removed as well
> and shortly after restored since it seems that GRUB also needs
> COFF/a.out support on MIPS.
> 
> So, can we have COFF/a.out support back, at least for sparc*?

I would rather remove all AOUT support.  AOUT as a format has been
obsolete since the advent of ELF in the 1990s.  See for example
J. Arnold "ELF: An Object File to Mitigate Mischievous Misoneism", In
Proc. of the Summer USENIX Conference, 1990.
COFF should have died too..

The sparc target obsolescence happened here:
https://sourceware.org/ml/binutils/2016-09/msg00184.html

You've had quite a bit of warning, but I guess you just built binutils
with --enable-obsolete, or stayed with older binutils.  Well, older
binutils are likely to be better for AOUT anyway.  So what's to
prevent you using older binutils for sparc-aout?

-- 
Alan Modra
Australia Development Lab, IBM

