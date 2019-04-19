Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHZ0H-0008GB-FN
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2019 15:16:53 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58442)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1hHZ0E-00089n-TC
	for grub-devel@gnu.org; Fri, 19 Apr 2019 15:16:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1hHYvT-0005rK-N0
	for grub-devel@gnu.org; Fri, 19 Apr 2019 15:11:56 -0400
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:47082)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jesusdf@gmail.com>)
	id 1hHYvS-0005q4-A8; Fri, 19 Apr 2019 15:11:54 -0400
Received: by mail-ed1-x541.google.com with SMTP id d1so5070370edd.13;
	Fri, 19 Apr 2019 12:11:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:openpgp:autocrypt:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=pLlsfQJMrtgNLLVdqr15mr0rn2V1igeyrXQSpPxR1TM=;
	b=mIMeCTUu14lqXdFR/ZPZaNEVanRjVgt424dtGVGSJOlr0Isi1BTWFlgeyXM84jB0/0
	3YEp1b6C9NHbzuKGlfIJW7p7XKFD18ziAuliyqAk3i213w5V5wKCupARL1eIaJLZfYs4
	vRDEphzryh9l7B9HtOjVapTowzSlmaR0IO+PTt9ae4HCUhKoatQCCwlcRR8bzqBD5coB
	0dl1Jxa6n5Mgb7jR6A8TpdqZLbkLJNcrXND/2vtqOEn55+Uph/xYqnI96u7Toh6YqRBa
	AXmdh6ycoYm8N5PT50Ecm73I+96W6fUML1lLKWiUayBY685G2BKeoMBhVp8XQGyBnDF2
	2bXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:openpgp:autocrypt
	:message-id:date:user-agent:mime-version:in-reply-to
	:content-language:content-transfer-encoding;
	bh=pLlsfQJMrtgNLLVdqr15mr0rn2V1igeyrXQSpPxR1TM=;
	b=Mkk92d8Dx2nHncfnTxE2EnHmUgRKpJVQDarksJ1ZdGbR3uBCxYhwbBk6oeeb7KaKfM
	K9jMQM8yxhSZkvn3ieamR2LngSA8BCt9CK1vb5G/HGRDjxXsYFJjPoB6/IzTiahvHsbz
	OYnjBU23+rporo9vLUFzvS43nR3tT94doJ3ZgQlaRWBiCu0GUR2r3xY0ggQ704Nzidgx
	6eHxYQ5vZgKhdwlb8oHeX+Nn+lgAqp2eTx/7zgg0Y3hWh5kVLbRJt0DDLZ8qPZgl6IO7
	kwPebnjmxGL56bP5MwnqB0uWDG/tLtTH5UoXTcHGDEdYSLmlTftZep1Q8RYUM7qtQzwS
	RRyA==
X-Gm-Message-State: APjAAAUgnyQ9FuTha7g7HeH60XTaCI/XWydwHGe/q0kmbUHCkgMuclDT
	O1M9mXnLPLXSBWLBRry9CBw3JmFK
X-Google-Smtp-Source: APXvYqzOFTJif7CRjgPyd3VFUAeA7ZLkfjWup/bPZFYzdSRzqhcH1EvNP4NsJEBbpjYpR2lNT4QHAQ==
X-Received: by 2002:a50:e448:: with SMTP id e8mr3432229edm.163.1555701112378; 
	Fri, 19 Apr 2019 12:11:52 -0700 (PDT)
Received: from [192.168.1.11] (112.red-81-47-147.staticip.rima-tde.net.
	[81.47.147.112]) by smtp.googlemail.com with ESMTPSA id
	j12sm1549244eda.71.2019.04.19.12.11.50
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 19 Apr 2019 12:11:51 -0700 (PDT)
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Julien ROBIN <julien.robin28@free.fr>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Alexander Graf <agraf@csgraf.de>, Leif Lindholm
	<leif.lindholm@linaro.org>, bug-grub@gnu.org
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
	<20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
	<83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
	<ed33810b-fb66-8a68-5876-3fd7550bdea9@free.fr>
	<ceb35722-ccfe-af79-13f2-1d9dd0a56b2f@gmx.de>
	<408ff89c-3b07-94eb-9db1-3977f02c8c0c@free.fr>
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
Message-ID: <51cf4e0f-d546-5b13-d04c-f5bcd04913e8@gmail.com>
Date: Fri, 19 Apr 2019 21:11:50 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <408ff89c-3b07-94eb-9db1-3977f02c8c0c@free.fr>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Fri, 19 Apr 2019 19:16:52 -0000

El 19/4/19 a las 17:32, Julien ROBIN escribió:
> Thanks Heinrich, so I tested with your approach and u-boot.bin.
> 

[...]

> 
> 
> /PS : may be making a summary of all architectures/configurations tests
> tutorials would be useful ? Even if it's just QEMU (it would even be a
> lot of work), and used on new releases or wide changes, or just from
> time to time to see if no accident happened in any recent changes. It
> would also be an awesome tutorial for people starting to deal with grub/
> 

As a complete newbie, I can confirm that this is a real need. I recently
contributed a small modification and didn't know exactly which
compilation options I should enable. I finally used a configuration I
found elsewhere, but that's inconsistent if the official way ignores
some warnings or the other way around, treats all warnings as errors.

I know that recently a travis configuration file was added to test that
GRUB builds fine on different platforms. I think that improving it has
more value than just creating a plain text documentation.

The travis integration requires that the code must be hosted on github
(or setup something like this https://stackoverflow.com/a/49019950 ).
Would it be possible to set a remote copy of GRUB's repository on
github? I mean, not my personal copy, but an official mirror, something
like the linux kernel has.
That would allow anyone to make trivial forks on their github account
that can be tested with travis. To deal with the PR submissions on
github, the kernel has a bot that automatically replies to people (see
this example
https://github.com/torvalds/linux/pull/663#issuecomment-474615610 ).

This way around, the only documentation that should be added to
grub-dev.texi would be this workflow:

Fork from github -> make changes -> validate travis build -> send patch.

Jesus

