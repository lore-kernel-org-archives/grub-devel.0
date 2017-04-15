Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1czM2G-0001sj-AH
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2017 07:38:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39473)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1czM2E-0001sc-BS
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:38:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1czM2B-00039K-9X
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:38:34 -0400
Received: from mail-lf0-x232.google.com ([2a00:1450:4010:c07::232]:34539)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1czM2B-00038C-0b
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:38:31 -0400
Received: by mail-lf0-x232.google.com with SMTP id t144so50165708lff.1
	for <grub-devel@gnu.org>; Sat, 15 Apr 2017 04:38:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=M8dOGHFtlIu+Ku7+Poxr5OMSN34xbtcUSelyQDuxjKg=;
	b=dnGdaKp9K5oaLZj/Z/4gsrUtMtgkxdJft7Nz+pHdfMU+Ty5yrA3VBzNhkNst4Xp0VP
	AZaPkjKhCeJkHAK1EJEk6wVQSdSW1Y6CvYWsHLTI3QAR9cvSuI12Y1pKZUgugDVe7ZmB
	KXtWI1TxegYUZcxhSql9GIRmod07GNvMPk6L4gB7+H6ScrJQZdu2jwY2xmGQtXK63Z4m
	/ZjG/e9IkcZiyvuSahK0C8USgjzfG3sHggYcPDQyVYgzwLja18JyvCHVMT89GGbMWN6e
	WQPGRcdpmmk+hi9wdjn7LCvMEv9R5SgHtw42aN3xyyPDDbA6kL39r9dBqGZ0OHPz7ytU
	5/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=M8dOGHFtlIu+Ku7+Poxr5OMSN34xbtcUSelyQDuxjKg=;
	b=OTnmZ6gNyMPs1DO8i3kiKb82TBLukcpsrzHKqdwrNrxnE0UMMfSBmt9ohoR4K22tnv
	0MXqkcXItAHcZ9vsVScMC7BddcXwYNGpvqtQkEq8Qx2L5Ylqgb4+hL8u+I52U9gdSJet
	5tm2AGzmbrS3zyskliPIgGJhdOKhhEYHoLGL84nU7p6qR3GO1cWFhc5p5hDtaQndMVv8
	QeD+NDxg/hkE7fRfRbZk6E4kIPWdRh1Dz5JS798DgBJGYG2UrxcB0R9CpYjsfQs2Obgf
	o25QD5IZqdiksLgvY3g0jF8bQPH+AZJ0uIQUVE98yJyJ9EF9Lqa972feJ2iGllcLCYM6
	gsMg==
X-Gm-Message-State: AN3rC/6M/1f34q9WRSQTeJAHh/2eprE2l/7FCXFCKhoW5fCj7HFkERD1
	9pMKNSGlyNSKbBoo
X-Received: by 10.25.209.20 with SMTP id i20mr583395lfg.49.1492256309401;
	Sat, 15 Apr 2017 04:38:29 -0700 (PDT)
Received: from [192.168.1.5] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id r38sm903372lfi.67.2017.04.15.04.38.28
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 15 Apr 2017 04:38:28 -0700 (PDT)
Subject: Re: Support for search by disk id module
To: grub-devel@gnu.org
References: <7x2E7Enw9wkilxMD6FwVNb3TiLsX1pyyVtpr1RneBvfyNYokTJDktwHaa-8emGHsIkpLA2XsTxayMG5w05TDui1cY3TjQhc9os-_4kNbqc0=@protonmail.com>
	<579d86e5-328b-d6a4-be82-7a85d07c408d@gmail.com>
	<1rgXSGE-RNMpBC3hmgI3Wgz-suJglz3d2aMl3lEYOcPsz5t9nOiHqgDGcMsWwY0IRySjwLtEfu4v5w6cAb6DGHWwYbLCPty85gl-lbkMRXs=@protonmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <18def57b-5996-5080-c235-40e4f6760a77@gmail.com>
Date: Sat, 15 Apr 2017 14:38:28 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <1rgXSGE-RNMpBC3hmgI3Wgz-suJglz3d2aMl3lEYOcPsz5t9nOiHqgDGcMsWwY0IRySjwLtEfu4v5w6cAb6DGHWwYbLCPty85gl-lbkMRXs=@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::232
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
X-List-Received-Date: Sat, 15 Apr 2017 11:38:35 -0000

15.04.2017 14:27, Mat628 пишет:
> There is no established standard and this changed over time. GRUB uses
> platform firmware to access devices, so it can only use information
> firmware exports. In general we have no way to query for this information.
> 
> Would it be considered acceptable to call nativedisk.mod to allow for query
> of this information? i.e. instead of hd0 it would ata0 or usb0.
> 

a) You cannot really "call into" nativedisk; it replaces biosdisk which
has some consequences, like not being able to load anything that relies
on BIOS (most obvious is chainloading)

b) any solution should work for all platforms, not only i386-pc.

