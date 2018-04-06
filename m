Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f4Nch-0004BL-N2
	for mharc-grub-devel@gnu.org; Fri, 06 Apr 2018 05:25:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57077)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kristian.amlie@northern.tech>) id 1f4Ncf-0004Am-JC
	for grub-devel@gnu.org; Fri, 06 Apr 2018 05:25:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kristian.amlie@northern.tech>) id 1f4Ncb-0006c6-M5
	for grub-devel@gnu.org; Fri, 06 Apr 2018 05:25:29 -0400
Received: from mail-wr0-x232.google.com ([2a00:1450:400c:c0c::232]:34995)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kristian.amlie@northern.tech>)
	id 1f4Ncb-0006ay-2Q
	for grub-devel@gnu.org; Fri, 06 Apr 2018 05:25:25 -0400
Received: by mail-wr0-x232.google.com with SMTP id 80so914364wrb.2
	for <grub-devel@gnu.org>; Fri, 06 Apr 2018 02:25:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=northern.tech; s=google;
	h=to:from:subject:openpgp:autocrypt:message-id:date:user-agent
	:mime-version:content-language:content-transfer-encoding;
	bh=YpVYz6BdbtROwl9u/N1AreQ/1hginxerXPNGs5i6MHU=;
	b=EJwTLNYKC7zdVs78iqyIqJxMTLub8i5gFbr6mBkxIJT16slX5KjlmHnLJQfLVC3F27
	9M/xZ/S1lVjpVEKj69UQEeAXtU7MvFSwxretvtbPCEz5eU8pvsZDKUA0NQQzzs6U6aVt
	v8fQtOpxC3A+08OIsW4cPIcbxgSulofUWKxO7yWWPVDj/uGDaoRnhwe5romrpl849L/f
	Y7NBUPUP7iCsMMJVhd9WlVbGdJt433X09Bd52g+IDoty6kO06VESrDtAkIj/EBCzQWKD
	Vj3T6G0ljtdmajAari6XAFBFOG55Tw+MDvOarYWwNkpKKfBHY3ZUb7e30kD1g3ku+J8A
	udKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:openpgp:autocrypt:message-id
	:date:user-agent:mime-version:content-language
	:content-transfer-encoding;
	bh=YpVYz6BdbtROwl9u/N1AreQ/1hginxerXPNGs5i6MHU=;
	b=kgpGpK01KZgoB1/vm8eF4IK/981BB1SBaHqTmAe/bYh/IT0jGUb45TtOv5oDHwQyhM
	aFmU4ddlz3SdGSQSWTZ4Cz0/k0FeQ/WFOVE+MIestcZn7E9vXgW6U2meXJ48h5Fu4eXC
	/VmUoSdqykxEJi8SHxLaHCkrS5SzrvkEvdxfh+uC4lREbZl30D2+bYkp8DUCC4wb7lP7
	qNcNC7prU2cfiNAjle43q5eK3IRfsS2t+pC+pNA1QVTueWeLNL+U8IcMrFJIMhN5WMUP
	Um6lMY8hZN3UvA3zHyrp5jkuwFVtLfy/M8fov1gQ6zNcZLL0WadaiTnIK7b77k0wL5HN
	rL9Q==
X-Gm-Message-State: ALQs6tBAhRsEjDtjqgPFARJtTSlvR1ccmINx/Cg/IRTmelzq7SbeB18a
	Z7UNedUmLEOIxpabJnm7EZjZzg==
X-Google-Smtp-Source: AIpwx4/jMJlhiwkykxnfUfbHj6KgAS46XwdQyzuEQQFekEcOKjj8gUUDLugCecpH0t2c3gN5JvnLqA==
X-Received: by 2002:a19:dd89:: with SMTP id
	w9-v6mr16096800lfi.82.1523006723699; 
	Fri, 06 Apr 2018 02:25:23 -0700 (PDT)
Received: from [10.20.33.225] ([195.159.234.190])
	by smtp.googlemail.com with ESMTPSA id
	d4-v6sm1985529lfg.65.2018.04.06.02.25.22
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 06 Apr 2018 02:25:23 -0700 (PDT)
To: grub-devel@gnu.org
From: Kristian Amlie <kristian.amlie@northern.tech>
Subject: Checksummed environments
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
Message-ID: <cd6d150e-784a-9b7b-9e7d-0aec04212a50@northern.tech>
Date: Fri, 6 Apr 2018 11:25:22 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::232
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
X-List-Received-Date: Fri, 06 Apr 2018 09:25:30 -0000

Hey, I work for Northern.tech, developing update software for embedded
Linux devices.

I have a question about GRUB's environment block: This block is not
checksummed, and hence I reckon it can become corrupt if power is lost
in the middle of a write.

This is an important safety criterion for us, so we've been thinking of
developing environment block checksumming as an extension to the
existing save_env and load_env commands. The most likely approach will
be to grab X amount of bytes at the end of the block and use these for
the checksum.

This would also allow us to fall back to an earlier environment file if
the current one is corrupt, hence implementing redundancy.

Is this something that the GRUB project would be interested in? We want
to upstream this if possible, since we think many people may benefit
from this.

-- 
Kristian

