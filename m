Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l1oP4-00081D-HM
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2021 05:38:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35524)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1l1oP2-00080V-Ha
 for grub-devel@gnu.org; Tue, 19 Jan 2021 05:38:24 -0500
Received: from mout.gmx.net ([212.227.17.21]:60631)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1l1oP0-0008C2-LP
 for grub-devel@gnu.org; Tue, 19 Jan 2021 05:38:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1611052700;
 bh=JRcsfVVGJv4sjlWpIQMYfuWJPp/4LunrCz74Dew3s9o=;
 h=X-UI-Sender-Class:To:From:Subject:Date;
 b=MGp5XK9GJdYhCchJTpj97+LztOSM2KL5JK1a3QRXjiXSK3da/fek0e3RNfaCfpQCs
 VH+Vbor+JtSt4bgo9KwAvtKWRbSD3RujdJfX7J6rw4eR4QqOb5zVbYPUY0YA5CT2zI
 I5HaQdLVB1qtFc6YUky3Ws0D4q+lJQ/PxGsUqR+k=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [172.30.9.9] ([131.228.32.169]) by mail.gmx.com (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mo6qp-1lpx4B2c95-00pZJb for
 <grub-devel@gnu.org>; Tue, 19 Jan 2021 11:38:20 +0100
To: grub-devel@gnu.org
From: Michael Lawnick <ml.lawnick@gmx.de>
Subject: [RFC] efi spi flash support - where to place
Message-ID: <2d4eb2cf-bdef-930e-f87a-689c16127390@gmx.de>
Date: Tue, 19 Jan 2021 11:38:19 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:2HtaFs9jHhQXj91i3dx7SVK4ZOIDCl0j0q5XZwLyQdPuxYsM8Nx
 7wDbGWkp7MwgBsIWqF3hwEWaDK5R/3LVZUh1EYfPzK5FGZVDfYXZDl0nqyAtt1FHxcXFl70
 k6yq86A6ZcDOvPkzH9mKO9XdLa3+KxtBHHSK7+k7KMb7mXj2uk71dbKLHs9Zawp8pWB//fC
 u2LYXhpXVapcxmwDFOe0Q==
X-UI-Out-Filterresults: notjunk:1;V03:K0:CwOR0APg3FM=:uBtwYPa8T4AAqePRtyUkHY
 ig2YEYhymalg0ioKKVZmYV8r0aKrNfOtTl7aDZ2MoRIMgn2FltTHdV27jjrka7B2jnvaI24cp
 qB4NHbsBPyWcBTwDHXFTpKIlOs9lFP6zlTsSHrLT6hKXweNnmg9LC9XJcwh+azB9JmUWotssk
 RvXu0baDLxNmp1YwIJCOaATj5/oZWFpMim3Xpnblg0y+flb5PI/FAYw9cEHxuNOhjcYRLvN90
 OoWOX1k6+Im2xOh4l409dOTvtS59JsfX1qTwuniiZEqxMJ23Z4LKfyr4+ZJIxm3NMI8lKU8jT
 afARN4yvkTJQON8EhsnEyu7qfJTM0FwRHxZqWbN2m7hqVjE15oSR0GZfc8JeiNnZ85sxA1w8Y
 HHpmHPUlNrUeQgaY8v38Z6UBzucR3tcYFyjbMIhBzqUTb+adKscoTSm7bVjBpKXr0FRAANI4j
 aTPAADrCeewaO4IZPzhyTbQh7YriqufrRs6u5xvSNdsgil4b9OEKQpIObRnnyVoM74rziV453
 YkMhe5BZpsGDbv31ikKFDrAv94981x8T4QOeNJaOWoomzw2TU7Op36qksaVGIUIXhzVbw6FAo
 CHPpCWlRFTxt9EwMQ9tVC2gJ98cmFRgyJ5B+DNe1QAqolaT0/I1Pdso9baaXUrl82nPW9E5B8
 BQW/TsgjxVP0V6+VIiRNImJuJ/UonpxjTTf5GbWKH94Jkjp5lKuSbMUB0LGSJIi+LS1l9C3zj
 vr0CIai5GMV6624jbuL1QL4RyDXXOTcPO6IroL478e0cglS9LB50H43RRjvgqxe9efjHG3kpu
 ykavTjgYQOTQ0Sx8hfJIKWScbbFafWXoxQaCijiKUWHntcbeFlcw7DcKsOMz0UFG0g5hMsI6U
 OOY0Wqz+FXVaXm29/2fw==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=ml.lawnick@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 19 Jan 2021 10:38:25 -0000

Hi all,

first of all, I am new to this group/grub. So please be patient if I
violate some group internal rules, just point it out.
Formerly I worked many years on U-Boot.

I have made a driver and command line tool for accessing SPI NOR flash
via EFI interface which I would like to upstream.

Q: where to place the efi driver, where to place the command line handler.

Currently I'd say
- create grub-core/flash/efispinor.c for the driver
- create grub-core/commands/efi/efispinor.c for the command line tool.

Is this acceptable?
Is there any specific branch where these files should go into?

KR
Michael

