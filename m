Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f6XhQ-0005jD-9Y
	for mharc-grub-devel@gnu.org; Thu, 12 Apr 2018 04:35:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56099)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kristian.amlie@northern.tech>) id 1f6XhM-0005gd-75
	for grub-devel@gnu.org; Thu, 12 Apr 2018 04:35:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kristian.amlie@northern.tech>) id 1f6XhG-0001Kj-5K
	for grub-devel@gnu.org; Thu, 12 Apr 2018 04:35:16 -0400
Received: from mail-lf0-x22e.google.com ([2a00:1450:4010:c07::22e]:39468)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kristian.amlie@northern.tech>)
	id 1f6XhF-0001IF-PP
	for grub-devel@gnu.org; Thu, 12 Apr 2018 04:35:10 -0400
Received: by mail-lf0-x22e.google.com with SMTP id p142-v6so6486202lfd.6
	for <grub-devel@gnu.org>; Thu, 12 Apr 2018 01:35:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=northern.tech; s=google;
	h=subject:to:references:cc:from:openpgp:autocrypt:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=wgUHcC9oGgu9CaKWIrAldD0oMGu1bOTYGbUv+XNWEK8=;
	b=Ge9fDc9zdHvBZwSVZ9KABU4i1EyF/CPGgrKx82oIm0xf/UrXGb+3hvvl+MSvU3S9vs
	Kqb6elV5r4IdAGumry4FuVutwBaPXQE+kyBWopFzRbN4vlgac+r+fvZkBcfL0eU+ubx7
	Ln6ml87OSJbVlTWy97VBvEdB926U3+ij5nskknQY5AVktPk1tuLWlEeTiiewG6a6ISny
	slVdeaP2wR4ftiEWFHn9kExyLc1dy3k65Hc9JGxWGrOWnVY1AyzluOwkSOZcAanll7lL
	eEYJJJpXA96NHPDR87YOnB5UwmRMP5MS+bBpfCB0AIcLIZm2ccEHJ2OMc5T/VB/ZYiIo
	Ybyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:openpgp:autocrypt
	:message-id:date:user-agent:mime-version:in-reply-to
	:content-language:content-transfer-encoding;
	bh=wgUHcC9oGgu9CaKWIrAldD0oMGu1bOTYGbUv+XNWEK8=;
	b=LsxdfiazfXq3sORk0KKlJ1lTKEDiLRjJbWp8zsXS+G8e2EceUFFZCU2whRwojcUelK
	7yiLvRh4No3USpiNpwAWvIlUasztiMPvO6Zqbw9SyK+igwBB66dzDgzzarRBPRrEEnxd
	l3bhYVMXx+gzV5Tom1I5p28IsO1bVYo488ervMIgKA8kejtB5tt1efhwj6LMnRRI8zuE
	NXccL69nwGFhumj6mStEfxwrNgD+X6362nlEgf44i4w0Z4jPFJSOlNYsqZlMVFVH5wm6
	649GBtCv8N3tYoXcqL3Y2g0h5Xsv8wVfhReKV85MD2atymVBYioBzEDLfJQ1rs7HIHKx
	ImRA==
X-Gm-Message-State: ALQs6tBOnYyfdLBWlxOyHk4c+MbqMTjTxy6sNJ3Oc6h+XdJHr6O0pqsn
	VhrnMbpHvh/jKZOJPGNw5iCjOg==
X-Google-Smtp-Source: AIpwx4/DxwQUNutUfWcZ7VVU+eNi+q9FlrxHXiSm90GPDIEDJpbsie8jVvaQ6/sR5N+P6f3aBoLCpQ==
X-Received: by 2002:a19:101a:: with SMTP id
	f26-v6mr5148618lfi.42.1523522108165; 
	Thu, 12 Apr 2018 01:35:08 -0700 (PDT)
Received: from [10.20.33.225] ([195.159.234.190])
	by smtp.googlemail.com with ESMTPSA id
	63-v6sm611880lfr.61.2018.04.12.01.35.07
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 12 Apr 2018 01:35:07 -0700 (PDT)
Subject: Re: Checksummed environments
To: Daniel Kiper <dkiper@net-space.pl>
References: <cd6d150e-784a-9b7b-9e7d-0aec04212a50@northern.tech>
	<20180406123535.GB22814@router-fw-old.local.net-space.pl>
	<0cb713c1-1605-eb86-8e48-86f900397394@northern.tech>
	<20180410210933.GD25917@router-fw-old.local.net-space.pl>
	<20180412083320.GA12846@router-fw-old.local.net-space.pl>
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
Message-ID: <3713e9e0-5ffe-0058-78c1-beb151d792f7@northern.tech>
Date: Thu, 12 Apr 2018 10:35:06 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180412083320.GA12846@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Thu, 12 Apr 2018 08:35:19 -0000

On 12/04/18 10:33, Daniel Kiper wrote:
> On Tue, Apr 10, 2018 at 11:09:33PM +0200, Daniel Kiper wrote:
>> On Fri, Apr 06, 2018 at 03:08:23PM +0200, Kristian Amlie wrote:
>>> On 06/04/18 14:35, Daniel Kiper wrote:
>>>> On Fri, Apr 06, 2018 at 11:25:22AM +0200, Kristian Amlie wrote:
>>>>> Hey, I work for Northern.tech, developing update software for embedded
>>>>> Linux devices.
>>>>>
>>>>> I have a question about GRUB's environment block: This block is not
>>>>
>>>> I am not sure what exactly you mean by "GRUB's environment block".
>>>> Could you send me some references to the code?
>>>
>>> Of course, sorry if the context wasn't clear. I'm talking about the
>>> environment block mentioned here:
>>> https://www.gnu.org/software/grub/manual/grub/grub.html#Environment-block,
>>> which is used to store information from one boot to the next, using
>>> save_env and load_env.
>>>
>>>>> checksummed, and hence I reckon it can become corrupt if power is lost
>>>>> in the middle of a write.
>>>>
>>>> What about the other blocks?
>>>
>>> In theory, there is only one block, because it is written in-place,
>>> directly on disk, without changing any other filesystem blocks. Is that
>>> what you meant by "other blocks"?
>>>
>>>>> This is an important safety criterion for us, so we've been thinking of
>>>>> developing environment block checksumming as an extension to the
>>>>> existing save_env and load_env commands. The most likely approach will
>>>>> be to grab X amount of bytes at the end of the block and use these for
>>>>> the checksum.
>>>>
>>>> Could you tell us more about that?
>>>
>>> The idea comes from U-Boot [1], which uses a dedicated block on a
>>> storage device to store data, and uses a CRC32 checksum to make sure it
>>> is consistent. The motivation is to be able to detect that the block is
>>> corrupt, rather than accepting a block of data that may have incorrect
>>> data in if a write was interrupted midway by a powerloss. You can read
>>> more about it in the link.
>>>
>>> [2] https://www.denx.de/wiki/DULG/UBootEnvVariables
>>
>> I am OK with the idea. However, I think that the feature should have
>> a kind of switch to turn it off/on. At first sight it looks that new
>> environment variable is sufficient for it.
> 
> And/Or an argument for save_env/load_env...

Yes, I'm fine with either. How about a variable that determines the
default, and you can override it with flags?

-- 
Kristian

