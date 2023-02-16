Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSdGF-0007kS-6z
	for mharc-grub-devel@gnu.org; Thu, 16 Feb 2023 07:21:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pSdGC-0007Wx-Vf
 for grub-devel@gnu.org; Thu, 16 Feb 2023 07:21:12 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pSdGB-0005AX-A8
 for grub-devel@gnu.org; Thu, 16 Feb 2023 07:21:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1676550065; i=scdbackup@gmx.net;
 bh=BDTX4mdFfU0SsFbzMlEWQ9DwqP7oPZ9p68EGWBFyu+w=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=hEu9jh8ro87riIu0CbPnmM/WTfWoVruiLQ8BRI8r15MZuIBGvO6KJD5YU33RYeI7n
 omScRx9p8ifMYUi6Ku000z2JcWN9mDUH7UPhg8D7QjGnqRhtQNIUUnIw354r0ofja+
 Mv/PdYekxGTWDxqYd4q3jSbH++aezpFyjlP7w0al1qfLSv7qDWMYQ3zfIcuP5HL1do
 dCX91KrNyqccGD3LJ3oM9PpLMW0rpfqKIV3ee7QpNftQWaIYdDTHnw3GNzEa4Lqfuf
 fQhCNQp8CtVISrFiIUEPzXTRVv/eUAXYc70SEub310S9k4F8M1j6ofO5OjndZlJpou
 EpGEXMvA5q7WA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.243.254]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1Mt75H-1oa6hM0qGP-00tRra; Thu, 16 Feb 2023 13:21:05 +0100
Date: Thu, 16 Feb 2023 13:21:30 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] docs: Document that the functional test requires the
 package xfonts-unifont
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Cc: daniel.kiper@oracle.com,development@efficientek.com
References: <bdc156866475e12adb2576185024750501f2d856.1676531227.git.development@efficientek.com>
In-Reply-To: <bdc156866475e12adb2576185024750501f2d856.1676531227.git.development@efficientek.com>
Message-Id: <17297390804726170209@scdbackup.webframe.org>
X-Provags-ID: V03:K1:3p2dt75FnFsk/g3MKdi+foYMRU+IU8Dpg2XJAkITA2GeoVOmaXn
 bPA29Ld93eEQmAWSz0iWzW8RPbBwaSP1L8TaGY2JgHuTGy1krTqeXcbkY31VKCfknG1166h
 UOnv5pj/A+v8mkmtXZSCDt4/VYtPgCKqMhEYZZWE4b33o0co9/Hz5QTRPD15U3186eBaZ4b
 3jXaS7rOEnuuDyobDxD+w==
UI-OutboundReport: notjunk:1;M01:P0:USOtNBFUtQI=;l2vJscTrQwSGjA0+xqB5swpLFAc
 bDvk8rg8xdHhY//U3dxUJDO5w6TYL0Iz8m9DRJhJs4lVYEuGkplaFW3hDisiTd+jY71R1Yw1Q
 Y7EHi33/Wdlt41F2XVwOqNObdwCTRp2jC/7VMXCiEUYu2ptzc/0OMRHUvEfUGSu25YuD0oRea
 z4sSbXyTqBhdfjZ2i+bpGWZl1siTdWj+xH4m0j/+GD9jGrpsd+ygBKHV16rhlUHAv3kESGnyi
 tiNnmd9DH4EhvHw5BL9lz2/2hV/YdD/GRYPm77M8owgFhq2qN8zR4PJo+53Fe3bcmF2iZOrY4
 eCMEl3VNg2T21JIyJ0A+rxcaUu9RKZqSeyASMV8InFKbfyRFW9HZ35SSubBAH0/X9OwxFdMcQ
 IqHYTUiaovs4qcKBcpcBU+WkonxNN6EbeSOiPXtQsXF8qfMaAt5KMYIeYHmkKbvVP12gY/46n
 KQ1cbseVNiY5Mytks49x2rwM9ekWNWDXdtLaTft9YuZI4P+w0aHHQsXJCrRS2m84xC+d5brIn
 QODykZtlogq6kvZs+YO251LdbBlcvxIPSWJ8BmvwEATrM7Zrrseag1tQJjf+Eg9WSyZFaje4+
 stXJujYJ/z9Dghc6aG1TQHgLwjBQYz8ZrZwWCvJluVFkgCFWpGSorXIZe13XQ6iXdsvMij1kH
 mdj2ZMVh642twBt8JYYraJb7RP405kxvQY/shEnzB9BE0rYDqEwV6Peao+mziLsM4XQ4rQwI4
 nVEToG3V8swQCP7gLXF58810cXkDJaIQkDMIZmaPMGCOAf+LQ1sAa9ioaHEHJdBFMJpxDC7jo
 0wpSoHfeSBHhdO7aLjAWdx8wmnj20YuwIrSGtTzmHbOHzP6lxLYaANWNurW4i0P9iF7eynB5R
 VHjCBBTcw1wUKMn7pDW/D163xJvUfaqM/BaIFxDe5DlfclNPcMoMp7nV5exQDadZOeOUiihNV
 XCLj2opk0tKzJcZhbY0FZCXbrQY=
Received-SPF: pass client-ip=212.227.15.15; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Feb 2023 12:21:13 -0000

Hi,

On Thu, 16 Feb 2023 01:15:01 -0600, Glenn Washburn
<development@efficientek.com> wrote:
> Document that the functional test requires the package xfonts-unifont
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  INSTALL | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/INSTALL b/INSTALL
> index 620dcceb48..d1d5a6b88a 100644
> --- a/INSTALL
> +++ b/INSTALL
> @@ -70,6 +70,7 @@ Prerequisites for make-check:
>  * xorriso 1.2.9 or later, for grub-mkrescue and grub-shell
>  * wamerican, for grub-fs-tester
>  * mtools, FAT tools for EFI platforms
> +* xfonts-unifont, for the functional tests
>
>  * If running a Linux kernel the following modules must be loaded:
>    - fuse, loop

Reviewed-by: Thomas Schmitt <scdbackup@gmx.net>


Have a nice day :)

Thomas


