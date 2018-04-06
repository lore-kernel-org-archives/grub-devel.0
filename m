Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f4R6Y-0000I7-4Y
	for mharc-grub-devel@gnu.org; Fri, 06 Apr 2018 09:08:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48288)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kristian.amlie@northern.tech>) id 1f4R6V-0000GR-NS
	for grub-devel@gnu.org; Fri, 06 Apr 2018 09:08:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kristian.amlie@northern.tech>) id 1f4R6R-0006Ne-BS
	for grub-devel@gnu.org; Fri, 06 Apr 2018 09:08:31 -0400
Received: from mail-lf0-x22e.google.com ([2a00:1450:4010:c07::22e]:43579)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kristian.amlie@northern.tech>)
	id 1f4R6R-0006N9-1L
	for grub-devel@gnu.org; Fri, 06 Apr 2018 09:08:27 -0400
Received: by mail-lf0-x22e.google.com with SMTP id v207-v6so463102lfa.10
	for <grub-devel@gnu.org>; Fri, 06 Apr 2018 06:08:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=northern.tech; s=google;
	h=subject:to:references:cc:from:openpgp:autocrypt:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=ob8mMxRBrFAl0/eX9lDHoBeKRLefgCRMCDgcuh4iOuc=;
	b=AuZ/i5pkoK7veBYCP3fvS8xcJL3gPDvncrmgl6qWfsyw81csMPsAj1bNm0+ckGbvKK
	igTmv4NXsY7tdV413Ik5W2iFTp49Zf+oAE1wql5CUL/zAF0uNiIhCKLYfHOocqgGhkEP
	+gfKxVBOF/KpqyGcpwfZWbkZRVyA7k/EgWH4yOsuUPVDp5koYhuXsRulI64PtHBpsSeV
	U4H33qK41Ivu+h3J8Oz3hpSJbkLggS9nJZ+dvMFdX6fnIm6mAA4pHSRjaLgGQe5A9wFv
	ymocgwq4a8tpMyn9rGyqrkTWJSc0GzMGUCGIE68s3UvJPFs+WzlOseTuyFN3NIR6YXuk
	LrAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:openpgp:autocrypt
	:message-id:date:user-agent:mime-version:in-reply-to
	:content-language:content-transfer-encoding;
	bh=ob8mMxRBrFAl0/eX9lDHoBeKRLefgCRMCDgcuh4iOuc=;
	b=LmZm5XWOf0go7rIk8+QizHVMZZB8jz23VTdVChAVRWSsaoBu6znJ0waEZc+0lUoaaq
	PVDXBYnmpqg+lVl8ZRjxlUHy4RPS9YcnHtrleL//rql+BBCiZamuY4XiSDkdkXOvdtvM
	57kjN845GGBvmq0ip/ih8u2DxSVlWaKbJMHTIPbhSCPc8rLteJ/steQOH+9COb1obifZ
	xdEZQo333pbHMTsCnyQElc3WeF3K6GSV1HylWBYFx4uj+GO64GqJcs8pOUXWE5B2uVWO
	lYFgD+Xdr7MwP5lRLNsxPHcdzBuAZUKcgkw7ojbE84l9iNgEu/Bch07CCXAxUcZfygVS
	+VEQ==
X-Gm-Message-State: ALQs6tD52e4T1qhHLquDcteyZ8KXISXZjmOJXdBwhdTCkJkyUxklkITE
	yecxGfwY8SSNgwJAGbAn+PaTbg==
X-Google-Smtp-Source: AIpwx4+/E/PS9SYxJXCcSOuUH5uFyV6qu6TJLsZE+NBcm6jEm4tmzEbNa5PwTrY07GoyPQRAOvyCZA==
X-Received: by 2002:a19:1b02:: with SMTP id b2-v6mr15688557lfb.3.1523020105428;
	Fri, 06 Apr 2018 06:08:25 -0700 (PDT)
Received: from [10.20.33.225] ([195.159.234.190])
	by smtp.googlemail.com with ESMTPSA id
	w73-v6sm2092227lfi.60.2018.04.06.06.08.24
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 06 Apr 2018 06:08:24 -0700 (PDT)
Subject: Re: Checksummed environments
To: Daniel Kiper <dkiper@net-space.pl>
References: <cd6d150e-784a-9b7b-9e7d-0aec04212a50@northern.tech>
	<20180406123535.GB22814@router-fw-old.local.net-space.pl>
Cc: grub-devel@gnu.org
From: Kristian Amlie <kristian.amlie@northern.tech>
Openpgp: preference=signencrypt
Autocrypt: addr=kristian.amlie@northern.tech; keydata=
	xsBNBFO1KB4BCADPoBKVUtAQJWjK6xQ7LaQsbDyhvF1cNsa0Le2JmBD5HbPVjr1M+5nOIDFa
	cYV48JjElddEEB4kGT47RSYNxqJCnsi5rlpDnu4BoDvKYfm84lSXalvCcQLVe2ZWYx4fFOHG
	sf67Mm0igQHX50Rav0XaRzigPrZN+kokEjrtQ6LIEZ9JAxBt2/aDhBZQRzKPzR/WntfkYZz/
	i0Bxg4K+kzffKQX+6xagGEhBLNr0Z4WnGMTuBtXTumoG3WTZW56QCelrIy39sPlLizfrk87W
	LjWtH5pR2ZMP4vRdLQgGZHFyzy+vrqyTa7lyTXwNP+EySkYvRh+Z0J/tFBM68+OLT8onABEB
	AAHNLUtyaXN0aWFuIEFtbGllIDxrcmlzdGlhbi5hbWxpZUBub3J0aGVybi50ZWNoPsLAgAQT
	AQgAKgIbAwULCQgHAgYVCAkKCwIEFgIDAQIeAQIXgAUJB/YYJwUCWrisXwIZAQAKCRD0ZEB8
	mWrwPyKACACS3BmkFQPJGCzh6zZHPg4OY4PD5975f0AEsCelumWr6utc5Fv/FAA8LxmfTMlp
	cCgCWRIJYz2ed3Wlv0ij5gJGV+P+paxJo7OnHRXuE0j4R7/EqOaVbb4/ugIJBjCpbDw9NHQf
	a+pE7CMQTiteLhrcR/CvkCMKPwS3YqrcPgiHQhl3+bdkhS+EtgaoYsl7takvoJj79zyVEmD+
	ongc5mQCl/bWPw9r4O74uByAoIBAfptlZIy12RIiQrwqKoSxeG3LG9IlU8E5Kt0QljK0zn39
	6rwtyOIZkyBnp9luba2qMxJAAk3xhSBvYSw5B++oYH096MSOIrYaGV4CzCVm0BeIzsBNBFO1
	KB4BCADesp6XBc9c5FJ232qIDZQa/4ySJ8xTikMt3PcKIamqag1llMHxD5yZ9XU1ljpRNFTJ
	w+ZQ0LGwpe8TAPa0cbvCmlMUCVgjSLzPCdR2GeTCKNY1O/H7MfIzJ8PU0cZfSQc9WuXsExUt
	d6UuaOTdI1yobZpebC9LkjTJGxqMLa5Oih5paAvxchw6dv0ZBUq27lo++fsO8Cm7c1N+0+yk
	o//BdFOq8W4ekfKFpQGtfOojgXEQHnwSQ6bj5S+lKHtTgXlR1t6tqbAGD9O+qNCgULdL15vj
	yfSNDlt7qFZKdy+xlfU1K5e3AXCtur7Z/CmYjzuInAciJJe6MBpRFRR8uUxpABEBAAHCwGUE
	GAECAA8CGwwFAlq4rCYFCQf2GAgACgkQ9GRAfJlq8D9jdQf/WY5NHcCY88jB6CWT1o4qpqF6
	qxlDgFqMn/X5Q+IG6fjCmmUQw303PynPW9q+Qqaj8gA5yuOP4rdE3vpCMuIpSIqM9BgFlD1A
	P35TyZER9qgPSmiyjqLWJcBNu91Zrd1etYQeaPtI40H+8x7vy+RHN3Gln8yz5gUkr0Xeh8Hn
	zaqP5wMlWn6mKZ8dq1iC8XqS9iR0JUwRJUoMj0OfaP1tGuDcv8OrY2LKgfsXOq3hv1JaJU4O
	K2jkPsiqjF4v8528DSlWqThAsQtR5G0Mwr3HWtauW46Ne0fcDaC/++MVw5/QO6TVIY07zm4V
	6hiVosSQLqAS/nqT9/20uQaNj41w9Q==
Message-ID: <0cb713c1-1605-eb86-8e48-86f900397394@northern.tech>
Date: Fri, 6 Apr 2018 15:08:23 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180406123535.GB22814@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::22e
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
X-List-Received-Date: Fri, 06 Apr 2018 13:08:33 -0000

On 06/04/18 14:35, Daniel Kiper wrote:
> On Fri, Apr 06, 2018 at 11:25:22AM +0200, Kristian Amlie wrote:
>> Hey, I work for Northern.tech, developing update software for embedded
>> Linux devices.
>>
>> I have a question about GRUB's environment block: This block is not
> 
> I am not sure what exactly you mean by "GRUB's environment block".
> Could you send me some references to the code?

Of course, sorry if the context wasn't clear. I'm talking about the
environment block mentioned here:
https://www.gnu.org/software/grub/manual/grub/grub.html#Environment-block,
which is used to store information from one boot to the next, using
save_env and load_env.

>> checksummed, and hence I reckon it can become corrupt if power is lost
>> in the middle of a write.
> 
> What about the other blocks?

In theory, there is only one block, because it is written in-place,
directly on disk, without changing any other filesystem blocks. Is that
what you meant by "other blocks"?

>> This is an important safety criterion for us, so we've been thinking of
>> developing environment block checksumming as an extension to the
>> existing save_env and load_env commands. The most likely approach will
>> be to grab X amount of bytes at the end of the block and use these for
>> the checksum.
> 
> Could you tell us more about that?

The idea comes from U-Boot [1], which uses a dedicated block on a
storage device to store data, and uses a CRC32 checksum to make sure it
is consistent. The motivation is to be able to detect that the block is
corrupt, rather than accepting a block of data that may have incorrect
data in if a write was interrupted midway by a powerloss. You can read
more about it in the link.

[2] https://www.denx.de/wiki/DULG/UBootEnvVariables

-- 
Kristian

> 
>> This would also allow us to fall back to an earlier environment file if
>> the current one is corrupt, hence implementing redundancy.
>>
>> Is this something that the GRUB project would be interested in? We want
>> to upstream this if possible, since we think many people may benefit
>> from this.
> 
> Great! However, first of all we need some more info about that.
> 
> Daniel
> 


