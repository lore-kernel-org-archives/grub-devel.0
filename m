Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5grl-0007d6-BA
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 14:20:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38206)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W5grc-0007XM-Ca
	for grub-devel@gnu.org; Tue, 21 Jan 2014 14:20:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W5grU-0007L3-RP
	for grub-devel@gnu.org; Tue, 21 Jan 2014 14:19:56 -0500
Received: from mail-wi0-f181.google.com ([209.85.212.181]:64490)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1W5grU-0007Kz-LL
	for grub-devel@gnu.org; Tue, 21 Jan 2014 14:19:48 -0500
Received: by mail-wi0-f181.google.com with SMTP id hi8so4771575wib.14
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 11:19:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=QU9doiabfi41OpIFNNo3ENESI+2mSNfKm/icpWhFSF4=;
	b=a8fIIh+h/Z0rKKPUM2RLRlc4VJSX2TZ/XipqQC2ZcjBLv9XZ5Xoe8P4U/bUjv11nNS
	KBD3XUS6T7iSpNrfrm1iWdzn6xy90v6wEzLJB2z3YL7ClF6jTCWAixv2uZks/esshiEU
	T07xoGmW59+vFC2WwqpQXDlCQ6nAhUYpJPFQ7OsPdGAoDyWikLMygwAmtFNL8U78LkHQ
	rJpfSJhPHnnq7QF8UNNDyicsv1PpJYNmM80p8I37QgYi5lznZ9lHQ5xVd52WbXOhgY7d
	E+J7WZR6SHGjg1Bx7H9YP6FLJWsUspmx+6yB+nCquQkOyCwNlYENmDDMjOs7RYKpKQZF
	Cz/g==
X-Gm-Message-State: ALoCoQnBSAwQZl1shFfZMWTwY8wfrCx83c0rEWxgNJndtkjfRVeUkJ1mIOHm+yiPd96f01n/GR73
X-Received: by 10.180.14.10 with SMTP id l10mr15867614wic.6.1390331986908;
	Tue, 21 Jan 2014 11:19:46 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net. [46.235.226.95])
	by mx.google.com with ESMTPSA id jw4sm9556304wjc.20.2014.01.21.11.19.45
	for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 11:19:46 -0800 (PST)
Date: Tue, 21 Jan 2014 19:20:30 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add linuxefi module
Message-ID: <20140121192030.GO30907@bivouac.eciton.net>
References: <1390260488-18091-1-git-send-email-lkundrak@v3.sk>
	<20140121202447.66091674@opensuse.site>
	<1390321812.12332.2.camel@x230.lan>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1390321812.12332.2.camel@x230.lan>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.181
Cc: "arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"lkundrak@v3.sk" <lkundrak@v3.sk>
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
X-List-Received-Date: Tue, 21 Jan 2014 19:20:03 -0000

On Tue, Jan 21, 2014 at 04:30:13PM +0000, Matthew Garrett wrote:
> > Is it relevant for arm64-efi? 
> 
> Not at the moment - it still requires architecture-specific knowledge of
> the boot protocol, and I don't think that's well-defined for arm64-efi
> yet.

Depends which bit of the boot protocol you mean.
The kernel interface is pretty well set.
Where we go with regards to UEFI Secure Boot is an open question.

I did have a look at turning the linuxefi patches into a generic
variant with architecture-specific hooks where required, but:
1) I still have hope of not needing the shim solution in the aarch64
   ecosystem.
2) I didn't have a gnu-efi port to build the shim with.

/
    Leif

