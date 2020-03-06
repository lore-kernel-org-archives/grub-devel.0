Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAGV9-0002ho-DM
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 12:11:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45057)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1jAGV5-0002h9-IV
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:11:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <didier@slint.fr>) id 1jAGV4-0007Sh-GL
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:11:03 -0500
Received: from darkstar.slint.fr ([172.105.89.79]:43640)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <didier@slint.fr>) id 1jAGV4-0007HV-3v
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:11:02 -0500
Received: from darkstar.slint.fr
 (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 53563BE791
 for <grub-devel@gnu.org>; Fri,  6 Mar 2020 17:10:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1583511046; bh=34Yvg+mpC/77BiGNzxmQysxNUbFmtmbR3Zoy93figMg=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=iUt8zt7WVOrk7qv7PNaVY4f5JAump+8hEIJztgtcj9Etuz+USdBeNpj0ThCMOqrUo
 JBRA6+fAg5Z9Qsgqlm2Qoy907cBJSJwwTBZbvRFTxgz5eDyOgbCW+m8pfKaPp/VE6F
 gBxNkf+RqGamQnT49wfEQ966a7r6BBKMNryNdNnkUOTw8J8Q5Ha7QJrCrznqAuPOA+
 O+ncv9X4ofq1ww2iMDJyIrjPaPH52dujQgFG5vEI5vIWK0PU0YcBpwjHCR3cufDi9F
 rgHLTu4bffU3fSlUzD1gF+j4bA8/U2XUg99uhghaGBs2P7w32YDc1k2YWTM4eOyFJ2
 F/p0eHXMvNDDA==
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
 <8e9fe552-1e47-f1f3-58b2-401abd77efec@slint.fr>
 <20200306163930.7nv4wzcd33squsci@csclub.uwaterloo.ca>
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
Message-ID: <1703937a-9f3d-2230-7527-ba17bda35e7b@slint.fr>
Date: Fri, 6 Mar 2020 18:10:58 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200306163930.7nv4wzcd33squsci@csclub.uwaterloo.ca>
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
X-List-Received-Date: Fri, 06 Mar 2020 17:11:05 -0000



Le 06/03/2020 =C3=A0 17:39, Lennart Sorensen a =C3=A9crit=C2=A0:
> On Fri, Mar 06, 2020 at 05:30:23PM +0100, Didier Spaier wrote:
>> That'd be just one less thing to care about for the Slint installer
>> in case of  an 'automatic' installation, nothing major.
>>
>> Do you confirm that a Bios Boot partition starting at 1 KiB
>> and ending at 1 MiB won't overlap the GPT and is big enough?
>=20
> It would absolutely overlap GPT since GPT usually starts at 512 bytes
> and goes up to 32KB or so.

My mistake, I should have written starting at 24 KiB as that is the
start address of the first usable LBA if I read correctly the UEFI
specification. Am I wrong?

Thanks for the heads-up.

