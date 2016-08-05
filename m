Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bVdu7-0002q4-BE
	for mharc-grub-devel@gnu.org; Fri, 05 Aug 2016 08:07:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56713)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matt@console-pimps.org>) id 1bVdu5-0002oB-5P
	for grub-devel@gnu.org; Fri, 05 Aug 2016 08:07:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matt@console-pimps.org>) id 1bVdu3-00007J-5O
	for grub-devel@gnu.org; Fri, 05 Aug 2016 08:07:04 -0400
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:38536)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matt@console-pimps.org>) id 1bVdu2-00007C-T1
	for grub-devel@gnu.org; Fri, 05 Aug 2016 08:07:03 -0400
Received: by mail-wm0-x22d.google.com with SMTP id o80so33959905wme.1
	for <grub-devel@gnu.org>; Fri, 05 Aug 2016 05:07:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeblueprint-co-uk.20150623.gappssmtp.com; s=20150623;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=Blft0UOXf1InPDHvXbo/d7vUk7QafhwwZ/7AzjGWVQE=;
	b=nayHyXMbkVfKJIiOy9UyAq00FbYaaG+YrjB15XuLiCPPvwcGN4frr51P1US7NF55Iz
	DRrBK4ZiJa1Wm4wYm/cQeCLZNJGEbqPx7yhKS7Os4esAYjFrAy+2q3Xnjesxot1EyBGM
	69yVVQiNGoLLfcFJcTph+HIebBsmXhvKDO8/qxCPGmwaKEkwx6Kw0jth5lSGErobzpPJ
	LBouPjH7xFg3mCYwse+gGzgmAnAD1fCSxQmDZyv+WeSmhFb4rEjwuWwKdJUS/eio07jv
	o45eOsh12Y+gZyxJLCOnAcKhIGEGiiPvPefXYOkg2PFxq0kx9i5+rior+F2KY+WeGg/4
	rFuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=Blft0UOXf1InPDHvXbo/d7vUk7QafhwwZ/7AzjGWVQE=;
	b=aDLWU3mwpiZ6sRIsVsTVR8Dj2SuezLXLLqAw6R68hN9rxTTMs4akJpWsWbQQGMSFpj
	GGqrinzUF37ObHA5SYE9/ld+Aec50U6x2kdtre0W0F5Uwkdzlvux/Zm1b3rpYlXjlHoT
	/ipzqyfY944EOL3DAqQ1PKDJ4CrqP1qzYsC/4vpaQokNkZn7sdhDJGp+Jz7ILMci28ta
	ujAR/onFF+CPEYMWpBPKWvLUoJZ2+kb2gQgoB1H5A8ygkS5092Syv4a7sOMC248SNmGW
	LYukYmBAuVnxrKyo1zQEJDPNeopxBjoELmwZ9LCiZPFSTPcLM5NWouNnZRSsjE8/9IaN
	hcaw==
X-Gm-Message-State: AEkoouuHLE97D/jlyk1xCDi7ynXz501XghtZplStQ4jkam0qqwBVLPPD0QcIRxmFtfRhNQ==
X-Received: by 10.28.230.205 with SMTP id e74mr3251384wmi.42.1470398822004;
	Fri, 05 Aug 2016 05:07:02 -0700 (PDT)
Received: from localhost ([2a02:c7f:9225:4100:14ab:2ce:8697:740b])
	by smtp.gmail.com with ESMTPSA id
	q23sm8353360wme.17.2016.08.05.05.07.00
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 05 Aug 2016 05:07:00 -0700 (PDT)
Date: Fri, 5 Aug 2016 13:06:59 +0100
From: Matt Fleming <matt@codeblueprint.co.uk>
To: Lukas Wunner <lukas@wunner.de>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
	Andreas Noever <andreas.noever@gmail.com>,
	Pierre Moreau <pierre.morrow@free.fr>, reverser@put.as,
	grub-devel@gnu.org, x86@kernel.org, linux-acpi@vger.kernel.org
Subject: Re: [PATCH 1/6] efi: Retrieve Apple device properties
Message-ID: <20160805120659.GQ3636@codeblueprint.co.uk>
References: <cover.1469616641.git.lukas@wunner.de>
	<833d193b8a18b0afe168c515e9e56a857ece4bd1.1469616641.git.lukas@wunner.de>
	<20160804151345.GM3636@codeblueprint.co.uk>
	<20160805114219.GA4952@wunner.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20160805114219.GA4952@wunner.de>
User-Agent: Mutt/1.5.24+41 (02bc14ed1569) (2015-08-30)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Fri, 05 Aug 2016 12:07:06 -0000

On Fri, 05 Aug, at 01:42:19PM, Lukas Wunner wrote:
> 
> So I could cap the number of loop iterations but it would be pointless.

OK, thanks for the explanation.

