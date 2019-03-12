Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h3qwA-0000bq-BP
	for mharc-grub-devel@gnu.org; Tue, 12 Mar 2019 19:35:58 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54502)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1h3qw7-0000bR-CT
	for grub-devel@gnu.org; Tue, 12 Mar 2019 19:35:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1h3qw6-00081U-3N
	for grub-devel@gnu.org; Tue, 12 Mar 2019 19:35:55 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:33764)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jesusdf@gmail.com>) id 1h3qw5-0007z7-OR
	for grub-devel@gnu.org; Tue, 12 Mar 2019 19:35:54 -0400
Received: by mail-ed1-x542.google.com with SMTP id d12so3844517edp.0
	for <grub-devel@gnu.org>; Tue, 12 Mar 2019 16:35:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:openpgp:autocrypt:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=knJn3C8/NVCNz68oBMjnMjHgOx6WXuLqmuAlO8nfkJY=;
	b=t9hHTsBUilIZiVUJocHl1pWXm+NUH7OHFxVeDnflg6Iz+p35HNUM+mM/z76Zuud/FX
	P0uc4tHBvGQ+RzFVcm/n1ARSxs7+OeCRbOL6bencEtVndfR6WIJrWOhTd0hyHXv/65KA
	eeo2vvf784ocYq3TmD5BWOhhbys8AwruolddHDFVmlCs5efW+xAuzoqMNQcWiRdhVgJ4
	M7nbmxIrdEvRn6Cz7ifVdHxX+amCDclCs37zELkUwl+KQNruBDm1HXgq7fQyOMkidwtJ
	qnj7msYSy9hMZJUYGGMxX7IvAV7LwNLtxPdIgdUwCpeU2AHyDgTU7jQeKR67kos8pom1
	1MWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:openpgp:autocrypt
	:message-id:date:user-agent:mime-version:in-reply-to
	:content-language:content-transfer-encoding;
	bh=knJn3C8/NVCNz68oBMjnMjHgOx6WXuLqmuAlO8nfkJY=;
	b=oMMQWsxvbJ+gCdEhBWNuVh/FIE1aeFTeBAtjXUqVcS8FNOMMuhHp7GpZ+yktFkw1no
	x8/7wVxAVIO1NfjWdNZ6WBY73idiuY2MOa/TStqEq4JnkF4f3FW3y2uFrJAAL+qrNHj7
	yRyI1bgm3bIN/L9dIiKJHepf1AhRZ8kMm7EHIwq3lbrmgr3fURbJa42cYiTFaIqIr89Y
	JX/lJK/JQ0LJD/nI47CLlUO7avuVOKaFAG1NTmX9aAKN8UcsipP8ApzYEQwV0sCB5jME
	gQ8ICuZhjcg5I3Cys/A8hhCL6DymmrXSpv7hcjAoNEXFiffrXKmSvenTVFzfF/SvOThx
	UyUw==
X-Gm-Message-State: APjAAAW5M38MFnVZRCXzkLo+ZPgXu7BN2r09+i+KsHRijcJJn/GBECTj
	YK1x+EEPhf5rYCUjnSyKljpHgbt+
X-Google-Smtp-Source: APXvYqzpLG6dN9Ns7Y32mtsXkYwaP6cfxlQitXEBQqAz4pUCADYN3s14Lx/mq0IZMOzMJkBnZGTBUA==
X-Received: by 2002:a17:906:1dd0:: with SMTP id
	v16mr834111ejh.204.1552433750128; 
	Tue, 12 Mar 2019 16:35:50 -0700 (PDT)
Received: from [192.168.1.11] (112.red-81-47-147.staticip.rima-tde.net.
	[81.47.147.112]) by smtp.googlemail.com with ESMTPSA id
	w54sm39727edw.82.2019.03.12.16.35.48
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 12 Mar 2019 16:35:49 -0700 (PDT)
Subject: Re: [PATCH v3 2/2] Add new MSR modules (rdmsr/wrmsr)
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <20190308002637.31530-1-jesusdf@gmail.com>
	<20190308002637.31530-3-jesusdf@gmail.com>
	<20190308111415.mjmtt3qthoxswpuy@tomti.i.net-space.pl>
	<20190312191259.rzcrsknbqpwk7hj7@tomti.i.net-space.pl>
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
Message-ID: <c0e68d75-f100-a3d9-9d18-fc2820a1af69@gmail.com>
Date: Wed, 13 Mar 2019 00:35:48 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.1
MIME-Version: 1.0
In-Reply-To: <20190312191259.rzcrsknbqpwk7hj7@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Tue, 12 Mar 2019 23:35:56 -0000

El 12/3/19 a las 20:12, Daniel Kiper escribió:
> On Fri, Mar 08, 2019 at 12:14:15PM +0100, Daniel Kiper wrote:
>> On Fri, Mar 08, 2019 at 01:26:37AM +0100, Jesús Diéguez Fernández wrote:
>>> In order to be able to read from and write to model-specific registers,
>>> two new modules are added. They are i386 specific, as the cpuid module.
>>>
>>> rdmsr module registers the command rdmsr that allows reading from a MSR.
>>> wrmsr module registers the command wrmsr that allows writing to a MSR.
>>>
>>> wrmsr module is disabled if UEFI secure boot is enabled.
>>>
>>> Please note that on SMP systems, interacting with a MSR that has a
>>> scope per hardware thread, implies that the value only applies to
>>> the particular cpu/core/thread that ran the command.
>>>
>>> Also, if you specify a reserved or unimplemented MSR address, it will
>>> cause a general protection exception (which is not currently being handled)
>>> and the system will reboot.
>>>
>>> Signed-off-by: Jesús Diéguez Fernández <jesusdf@gmail.com>
>>
>> LGTM. Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>>
>> There are a few comments nitpicks which I fix before committing the patches.
>>
>> If there are no objections I will commit the patches next week.
>>
>> Thank you for doing the work.
> 
> I had to tweak your patches because they broke build at least for coreboot
> and x86-64 UEFI. Now they are in.
> 
> Daniel
> 

Sorry to hear that. I'm fine with the changes, specially with the error
fixes.

To prevent repeating the same mistakes, I've compared the patches and
I've spot the following differences:

	+ Two missing casts to unsigned long long.
	+ An unused parameter in wrmsr command.
	- The includes should be sorted alphabetically.
	- Phrases in comments should end with a dot.
	- Some spacing and line adjustment changes.
	- Indent with two spaces.
	- Multi-line comments reformatted with asterisks.

Did I miss anything else?

About the formatting issues, before the v2 I found the GNU Indent
program. I tested it but it didn't quite follow up the final desired
format, so I didn't use it at all.
Do you use it or do you normally adjust everything manually?

I'm used to work in different environments with different coding styles
and rules (although all of them are less restrictive than GRUB), so I
tried to mimic the style of other preexisting files. Next time I need
more time and care before submitting the patch.

About the multi-line comments, I think that maybe they were ok? (at
least by the grub-dev docs specific rules):

Comments spanning multiple lines shall be formatted with all lines after
the first aligned with the first line.

Asterisk characters should not be repeated a the start of each
subsequent line.

Acceptable:

/* This is a comment
   which spans multiple lines.
   It is long.  */

Unacceptable:

/*
 * This is a comment
 * which spans multiple lines.
 * It is long. */


Thank you for your time and patience.

Jesus

