Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAFrn-0003yJ-OP
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 11:30:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49029)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1jAFrl-0003y3-P3
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:30:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <didier@slint.fr>) id 1jAFrk-0007ww-QK
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:30:25 -0500
Received: from darkstar.slint.fr ([172.105.89.79]:43632)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <didier@slint.fr>) id 1jAFrk-0007vm-Ic
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:30:24 -0500
Received: from darkstar.slint.fr
 (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id EEC31BE791
 for <grub-devel@gnu.org>; Fri,  6 Mar 2020 16:30:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1583508611; bh=BS7OjqPs8F7U7CbuqCOFhFLjg2nsJe1fnwIJjOiTo9k=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=cqz1wE0QI2nxWr1r5nlpi4Yhn3xfps122jf9olhU9mCKzQjjP6eoP0Le6gG8baE5Z
 iouFRvR0cenUKGkfUQZG4twq7MIpJjysNGCZVsd+QO7kKjc9gIIP3KZr2O9PiS7teL
 RkX2zozGWWuryPnRqcbF4DA3PXBzcHSd4d4QT7sqBV4IlGJ/CAAUxr7uj3JGPCmFA9
 GKkyNupvqyJq2qeGYQN0JNIbhjb57/uD0QjmWF3PqplQmx24u90QYxZlyWZXzSwFCU
 06M2fPY5S0HlBhxlae1ouKV0I3UPBxU2QfgWWfMUFVKftqfbw8YhTfLlPqzBTNt2jY
 c3vRCmp3fX2MA==
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
To: grub-devel@gnu.org
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
 <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
 <CAEaD8JOjGJoCODWzP4t_hWkd6048vZJmPYOg7KbfxbPXiqb4AQ@mail.gmail.com>
From: Didier Spaier <didier@slint.fr>
Autocrypt: addr=didier@slint.fr; prefer-encrypt=mutual; keydata=
 xsBNBFY6fG8BCADH4Hf/OaE2MwXRFMrU/9oDd+YPqR/wkhmIv0veDio84fsWA5qMz1De7TEv
 dNuxIVYTznuVOd/9lpdfxQ1KV9rgD7yoBPLmjbQA1vVjB+1QylIQUV0B9AYFUsxZP32Ic2pg
 TS3US/WiZyx+/jS50ri4kvT9iDtIEu7WBWFr8YMOoq3oLkHI8Y7gBG0WsK9XYN09glhtI+bA
 jLPr/ezwEg5M3FDb4U7XFq7GcA6EEzanKMAOHdZl3lta7dv5gpgdj+38j5jPfV1cJW+J1fha
 63X72xxXGs7V6J7NGpnW7SAKfTAMXsPXZwwGIuqMQs1Z89I+2ZPJPOoV8zMncTsWzHStABEB
 AAHNH0RpZGllciBTcGFpZXIgPGRpZGllckBzbGludC5mcj7CwH8EEwEKACkCGwMHCwkIBwMC
 AQYVCAIJCgsEFgIDAQIeAQIXgAUCXcBjnwUJGlHqEgAKCRDVAgLvYMA+6v/ICAC8Oa2zXOne
 zyuFrPtNsciJWYwWamW+g5TNaY9NPnyMRNKDi7IcP6PoDwHRI8YBgo+Z9w0qFKQ/WVSI/O6s
 gm7LnOX7OEHjnub4sjrr5PHcsPRjm6iJFIgGgD+waz0K5fxcc65ti3lgHLH1tkhORyiT5EFp
 0VllWDQfPHw5avm9oopJv1FuPfZhSlFT6QhjD2ARmOrxfFBjELQZjDidckOYf/8Stoh+aK5F
 5q69DpF+bSZzOtCht+S6LT+Im5zqMgq1Dfqb3FpnVO3MyhSLeGI2nB+OFNTBGByRFKHYRsHc
 VaQBjtfsr4HnC0UR2P/bDIk/oxLnIN9nHJuL6btcf9M6zsBNBFY6fG8BCACqDQKHSw0ElDkw
 PPpNguL0ujOyygO30xlLyfW9pWOEycHSLhLzvDTlFkvr5IxvyCDBIFBdzpkeQqh1+ZxrFliw
 Wyj+9/roJlIjxeAyNs2xQZ7tQM6K5xtbUs8O5YtkCCO3OegAiLgmzzgxes79Qy+V3ciKbl+v
 rsNu7T9ro3zZhyinci1eOCcKEtXFPQW5P4woB+6+JheN9pIiDkjojmdC+xkvDadP7kJYKp19
 Itys/CbNvxEoOLsgeJhsZSmNU2QNhXkLfr7+AC99fb/c5ZDTNPRBqgLJCp+gTxn1QVJrAbq2
 OP3refmSRxdA3yUDMjxEeHwDNZJL9aEtTDlTzPk5ABEBAAHCwGUEGAEKAA8CGwwFAl1EQo4F
 CQjq+XYACgkQ1QIC72DAPurGhAf+LKNM5AajZNNnccq3bWawqsY1P5ZtFvZLPxMbx2xsnYaM
 8UPe/tGfuxp+q1ouCRKgvtefjd2eBLGXaysCA5r3Jv+hgdjPKEJut3rARhTJMaDwjKOcOTHG
 AhFtpsjBkVXuCBxEpNBEypyis3w4kQUCxP7nro4yzdXY7s6EbadNd8nG4B8qFt4JxnqJnZWl
 97mBQFJjFXlkAM+0eAkpF+rYzL6QKCKydO2Xcz7UTSMe/blXtZUjHxyr8Nh1G+ywEbkmQP+l
 QhcxJYJbK+q4zNM0U64zzLRwIvVknpdEzJKiFXsydnm9VFE9tzC6a+h40du2OdhkoNDVuFSq
 aG2M5OmN/Q==
Message-ID: <8e9fe552-1e47-f1f3-58b2-401abd77efec@slint.fr>
Date: Fri, 6 Mar 2020 17:30:23 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOjGJoCODWzP4t_hWkd6048vZJmPYOg7KbfxbPXiqb4AQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: fr
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 172.105.89.79
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 06 Mar 2020 16:30:27 -0000

Le 06/03/2020 =C3=A0 15:38, Vladimir 'phcoder' Serbinenko a =C3=A9crit=C2=
=A0:
> What's the problem with having bios boot partition? You can put it
> exactly in the spot you describe (in fact I do so) and it works as
> well, just additionally it marks this space as occupied

That'd be just one less thing to care about for the Slint installer
in case of  an 'automatic' installation, nothing major.

Do you confirm that a Bios Boot partition starting at 1 KiB
and ending at 1 MiB won't overlap the GPT and is big enough?

Thanks,
Didier


