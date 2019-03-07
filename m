Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h20Yo-0004du-BL
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2019 16:28:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48354)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1h20Ym-0004cL-7T
	for grub-devel@gnu.org; Thu, 07 Mar 2019 16:28:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1h20Yl-0000EU-By
	for grub-devel@gnu.org; Thu, 07 Mar 2019 16:28:12 -0500
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:37772)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jesusdf@gmail.com>) id 1h20Yj-0000Ay-SU
	for grub-devel@gnu.org; Thu, 07 Mar 2019 16:28:11 -0500
Received: by mail-ed1-x544.google.com with SMTP id m12so14727262edv.4
	for <grub-devel@gnu.org>; Thu, 07 Mar 2019 13:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:openpgp:autocrypt:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=J2hZsI5KHneWiVnqshs8Fd8up/dRf4M673Yak8178uM=;
	b=lXaqdO6XEb496bv4bLXA6cIZ5WCAwjcNTb5UGpdeiePr6n4ZLtYlNaQ9BkaXefYFTj
	/75sWAG2vC8mTJ2XNu5182EZ6VJZ0vZQ4lnDzAJUERgRvtYGYFsNQ2MksVxrAzp5/Sdu
	SpsT89ayUqCp4J33QP20jrt+klKytGq4zhc0R4dAaiOOYaY2QEq4lB0l6jigYDv5hqlI
	phafQkFw8TUDIXnyhgSFcJbwAkZHmAIRCe6yxXoqYW/k331fWBelKh0WG3pJ2cNCkwSi
	lVy+fN/fpXfhJCU5WFE4UU3zwRP6bhFpq0jI5ROFfwNpm2ybuZCzgU8n86M3c+83yh8x
	95Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:openpgp:autocrypt
	:message-id:date:user-agent:mime-version:in-reply-to
	:content-language:content-transfer-encoding;
	bh=J2hZsI5KHneWiVnqshs8Fd8up/dRf4M673Yak8178uM=;
	b=bffexb4iSvvwlG+Ak7DVFIShrVUJ8TnSiVTdLGSPZ20NTVbu4TPWIFSglIN8rs4RyI
	iMo8t1LG3R0rBHuzwg+MmTf1f0w1v1L3iPfSv1V4Q7Dzj0Jr8izRoPf4W6xYwoJXlZ5D
	CPnf6wC4AP3/bLO2oer7JcGLFGpmWyaIRhjXCLy1MIjIFsHvaxZZj3cHUbMu3QumwkR8
	k3uejG0JJ73wL5JGyZM58Yvh1HwTCYgFwyezkQVOEFhK2npou0CF9vZyhp5fYO6xOedS
	G76CIqtLQkTUZosKH3QONqvoByLGMe5htII9FFJCytR9U1oWWQceJB5ylmbLnshEP1k0
	VRow==
X-Gm-Message-State: APjAAAUm//lSbqjbW+QyvQR0VqadeZQM9ZZv4LTkQbuJ36qHXQYebSgO
	Etpxp04ApY5fYXiqFZbuA0G94l1+
X-Google-Smtp-Source: APXvYqxXgrwTtu48reZWQKCY+nKUF/CzXDt0T0GlHjRqzXc4lMeb8wGBUdlEj3DT/XldzFNVcr8g5g==
X-Received: by 2002:a17:906:6c93:: with SMTP id
	s19mr9325372ejr.155.1551994087951; 
	Thu, 07 Mar 2019 13:28:07 -0800 (PST)
Received: from [192.168.1.11] (112.red-81-47-147.staticip.rima-tde.net.
	[81.47.147.112]) by smtp.googlemail.com with ESMTPSA id
	b29sm1623084eda.48.2019.03.07.13.28.06
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 07 Mar 2019 13:28:07 -0800 (PST)
Subject: Re: [PATCH v2 2/2] Add new MSR modules (rdmsr/wrmsr)
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <20190301171742.17396-1-jesusdf@gmail.com>
	<20190301171742.17396-2-jesusdf@gmail.com>
	<20190305110950.pnyso3klj2tkyrph@tomti.i.net-space.pl>
	<5d8f9309-5ea6-4cdc-5105-ea3aedbc348b@gmail.com>
	<20190306103246.pkamttlk5gbsqcxv@tomti.i.net-space.pl>
	<CAPo7o_5d2rsb13+iVopwtcZJGYWK1uHzJn21_ece747Jw56Qzw@mail.gmail.com>
	<20190306143057.gkthocy5t6ojbzks@tomti.i.net-space.pl>
	<a6ffa3f8-a95d-b944-527d-b012614694c7@gmail.com>
	<20190307195821.6ufrwnt5dwtwv2tx@tomti.i.net-space.pl>
From: =?UTF-8?B?SmVzw7pzIERpw6lndWV6IEZlcm7DoW5kZXo=?= <jesusdf@gmail.com>
Openpgp: id=25B5907521F72F0D2A85805AF2B86990C97D83AE;
	url=http://pgp.mit.edu:11371/pks/lookup?op=get&search=0xF2B86990C97D83AE
Autocrypt: addr=jesusdf@gmail.com; prefer-encrypt=mutual; keydata=
	mQENBE0EQN4BCADJd9SXqsXllmTx1IIMLUTnSoMAjNzD3JTakEwkDRO2mena5MQMYosSS/lv
	XFtlY+16IxPOP4rTIIvInqE9D7mwWvXsuqlR8GBUH7y0wssdCmm1STAQicVSfa8hW2Gi4vrk
	zH3aAWdguLZeuQwtITvpGHcZOcfOsmu5KesH4nHpgUmfrSY+5ZrKLeHIwOxH0K4vAX9Cu5+B
	RO/2PBMvuB50cCXKMrUtOrn7UitZ8UIlgVWFolRnMoZwoMTsaDR/59nYwCUZcR5U5EwcLTrx
	nGT23g8kAt+keCkQLyz23LpXoBLFv4umB0+ZUki18Nv5kdBxfAOiDUBSM/jj/8P8jViPABEB
	AAG0Lkplc8O6cyBEacOpZ3VleiBGZXJuw6FuZGV6IDxqZXN1c2RmQGdtYWlsLmNvbT6JATgE
	EwECACIFAk0EQN4CGwMGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAAoJEPK4aZDJfYOuAucI
	ALN5iJnjNvRUsRLmCghisiLPbM8C2X0ctqr+fKYmN6tSZ7YKIe4dmuqnVS6PGPm2wAaW+X9E
	3C/cg/ShSe9s55+v018Fq1UUXKPd6MM1CRohr5BR8YtA2uRC5hY0DpANdDop1hAM0DOb1M46
	I1c/9P5NLA/mQinFikdPglzID1p2UgzoXeCNaYQuUBcOY8nXsfZM2IMtZPzXj6QT7Hpqh1qe
	Jw/ujucayQ5uo2ZQH2BfLhDCDG7S9YhKiy9S8CcSmgXb4a+V7r5U4kJIeu16ioKr7wMy1bjE
	bmN6YAEJcsddaQgH3qLi42tS2c7oIxrCPM22aqkuuOYEWjT4UPHQ3f+5AQ0ETQRA3gEIAMm6
	gXWdJN8oQvYB5qxQdzXb+ph5JTzL+URMVuGJyePHIoxpy+saYlx05pPxtWmVtqTzHhahqgDw
	E5c8XpaY/LjJ/q3LHkUofwF1DhxbkuHYKTbIiVTXKQRiVS596N+CTECjF1WDBAtfO+AGOp98
	tpPtHa5oeBuhS8X7va3qOhTIz7NXp9cM9gfZAH1y9gspxZxikVOgOHQQK3t9F34mdmfIQZj0
	D3rWwCQW6kJzy0YSsB2w/ewYb1d3fS5QMZsfoVCrcN/Q3CcTR8dRtc41zDUv5zyherrCCWSk
	c3ghUWt6QEF4gCNJvOf22gBQBYJI/BCrLaVZuhczU2w9qAZnwdkAEQEAAYkBHwQYAQIACQUC
	TQRA3gIbDAAKCRDyuGmQyX2DrjRzB/0RTqLR6P+J+znCWrG+zTx/voXgUfenB1JF/lt8wDHw
	9eSgmh+bvS+I6cGF0FLz9j+zpRggDGSKWuVrDZ8FsfsrMy0V6HfRJlkNtR1DpuRvM8mnTK8o
	or7yrwkGeGJ7IhhYMPCEPGOrWbQwiSuHUoO1B0GKMT0gqkFoCEnjp9RKwbORMdw3ya6l6SMK
	xKromJkKLYfwlt0Ju77k0n1CEv6b+VSHjPlctZLqu1eUyDKsewXb/K7/VyAePzg8elWCt6qK
	RtOfPf+43ULVI5r5uKOxDcH/nmSMJW86Jqtn6Vlyt1/YnKQQHGeed6io8XuLpl864dzTpReX
	8XRRy5VFKUa8
Message-ID: <c50dacc8-46d1-7a99-a7e2-f0d1bc925729@gmail.com>
Date: Thu, 7 Mar 2019 22:28:06 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.1
MIME-Version: 1.0
In-Reply-To: <20190307195821.6ufrwnt5dwtwv2tx@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Thu, 07 Mar 2019 21:28:13 -0000

El 7/3/19 a las 20:58, Daniel Kiper escribió:
> On Thu, Mar 07, 2019 at 07:05:20PM +0100, Jesús Diéguez Fernández wrote:
> 
> [...]
> 

[...]

>> - And from a practical point of view, in case that I need to setup a
>> custom handler for this, is it mandatory to ship the patch with it or
>> could it be added later (maybe adding a TODO now)?
> 
> I can accept this patch series without #GP handler if:
>   - you add warning to the GRUB doc that #GP for rdmsr/wrmsr are not
>     handled and system reboots; so, potential users have to be careful
>     using these modules,
>   - you add TODO notice to the code saying that generic #GP handling
>     should be added to the GRUB code,

That's what I had in mind.

>   - you promise me that at some point, let's say after GRUB release,
>     you will try to implement generic #GP handler.
> > Is this acceptable for you?
> 
> Daniel
> 

I think that having a generic #GP handler is a nice improvement.
As I said before, I don't know exactly the size of the rabbit hole I'm
entering, so I can't guarantee a delivery date, but I do guarantee that
I'll do my best.

GRUB is becoming very interesting to me, if you don't mind having a
newbie around here, maybe making one question or two sometimes, then we
have a deal. :)

Jesus

