Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEfpP-0003sP-07
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 18:39:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48338)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mEfpN-0003sH-7J
 for grub-devel@gnu.org; Fri, 13 Aug 2021 18:39:01 -0400
Received: from mout.gmx.net ([212.227.15.18]:47281)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mEfpJ-0002Ab-O2
 for grub-devel@gnu.org; Fri, 13 Aug 2021 18:39:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1628894326;
 bh=aeGgAO9ZrcBZKaP1Z5/C7nJ8CsTEwqDxQ1/Re7E1em8=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References;
 b=bNCgzm5xT+PNoW4ebeYI7pZFGBjhM2DuN/OdhIKCU5PgAYN1Ecww50gP0NtH5DKEN
 VrseKaPK1ivreLzIYiX0eOlIwGXRXD16iS0CQ0t4Oq6hBj3fAjrQnA6JV5eiYMmzJd
 w4PQTdTpl+vyU9+AqCq4BUHzqpbH3n2tpseEVvpw=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [127.0.0.1] ([88.152.144.157]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MKKUv-1mX2Hx02kZ-00LpOi; Sat, 14
 Aug 2021 00:38:46 +0200
Date: Sat, 14 Aug 2021 00:38:46 +0200
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <dkiper@net-space.pl>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
CC: Leif Lindholm <leif@nuviainc.com>, Grant Likely <grant.likely@arm.com>,
 grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Nikita Ermakov <arei@altlinux.org>
Subject: Re: [PATCH 0/2] efi: device tree fix-up
User-Agent: K-9 Mail for Android
In-Reply-To: <20210813202249.zwknppfd4lyoxmym@tomti.i.net-space.pl>
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
 <175518e1-9d7a-0f69-41c7-042ba55bf87d@canonical.com>
 <20210802151842.2ycunjvbuulvwb34@tomti.i.net-space.pl>
 <67c43f0c-ff15-26d3-06a1-e00a553c0a07@canonical.com>
 <20210813202249.zwknppfd4lyoxmym@tomti.i.net-space.pl>
Message-ID: <720C236D-B532-48F4-AD30-1B8DD88797E8@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:u28CcqwB5r4x3Lw/ak3nXDRRQTZzGKxyl0UorAusE/HkSDRv5TH
 1C2ORUFgkhX722wnfQ5wIf/Hc+jFyCVtrz5cCinA//fPN+bV31XVF7UpzhVocjgBt5WZdZn
 QVTy9CcpN+yT32xSGukW5MkIlEPgejAGe0zRPtPuoOcEJc1NQ37chvjBf8X96WIFAWGKRs8
 +vIZ/7qLXM/Z8Wvdh0Xeg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:VOYU0CKouls=:P4H89S6apY1CAGaw4+/883
 VT8xdccsR2hsa0B7tfyLN3DtF7z4QkCWkIDxliuyookr4YFmBQX79R52nvab3qsHcLmtY8nI4
 0FvdF6zzFcFanDrjzHciGzY6LoylVfOscFdCEfcVwJCmSzCali2tL0YCsweYo8Qx7P8oXGHUC
 3BS9FENRoZmMLHutjHrM/iAn45xzTsVhMQjIa6M0jXqHryFFsUjatJ4u4js+ggy8uwW362Rqe
 1RECyHoxhss3Rb9W/31KxNISzp0cM1y+vTP2EEWlUgdHlNKj8mnQK1eodBP1ew+oe8GgQTRTz
 1xw1fMGY0jaxvUzKOC7hJzAHBsoB7iBOuxN2S0zpjrGeXbI8yLreelw1JV12v+RvDwXsZILsS
 Ho8d4R4L8QnGIpLasvR8Sy1+DAyukDISmRTUwgPtQ7mB1Qa9afITPHtVg4S1evzWnx2d9xyjv
 DvYI2QtZnRN20em1tP4lqcE9unIg9U2A9FLxKXhgasOU25OJUEAv2cYmMbZjYGZeJjYIPHDa0
 BgrAXYgGLTQNhJGPDZRHRlDFIJ+e5MsT6SZa6TYPV3LuMDm0vdMSZPQyFymFfTUB1KGWN7YeJ
 XWZp4KYiq3TZ98yDIEhGu7duVz2lnSEHs9jY+c+pBeAbkc/qkfv0aD9syttiy+M//JSYUUTzQ
 0P43gnqrX33i10L8vOOpaqoCqkMM1dCYOOhvLA9f2WB8XZLfbH7eWGUxOzcf2DNMu5SRN3C/1
 /X4qfRGGTOzsMOQhyvTvuf6MQ2zFEFss0c2v5UNLbHSykrnzbJ94xoXXW5+JEkykD3QaDU3/8
 5zJECwudFOwgdryaUzLI/nyb1TB26Nc7fXS4ViTddIVA2kll+gI3YVoGqHDcrwXFv92nNN/oi
 JHly72eUvL1HMq3/K+54cyZraHgpavbTOWu0H34LJlQ2Y3TveLeFTWxgsn7ON5+e2K4SvmpAG
 BHq8BOCPxe0n6kSgltkIOIPErM6KOQEEVQAw+UDYbhZp61fQNOUs0bnvzVEJg/fxxQbdGqEoW
 Cle5KKO5efHbVCRYOx/Ki9DMPRv+Na4miyPqQsnp03moMhfNo0enfn54dEQ1csbNDsWlaQiYz
 FRWZ+IR7z6XTSbrLd34sobSUih0EZ0xRgRCNzgL16vYHG0HFOobpQPkug==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 Aug 2021 22:39:01 -0000

Am 13=2E August 2021 22:22:49 MESZ schrieb Daniel Kiper <dkiper@net-space=
=2Epl>:
>On Fri, Aug 13, 2021 at 06:22:49PM +0200, Heinrich Schuchardt wrote:
>> On 8/2/21 5:18 PM, Daniel Kiper wrote:
>> > Hi Heinrich,
>> >
>> > On Mon, Aug 02, 2021 at 03:00:55PM +0200, Heinrich Schuchardt wrote:
>> > > Hello Daniel,
>> > >
>> > > I sent this series when you were in the middle of getting GRUB-2=2E=
06 out=2E
>> > > Unfortunately I did not see any feedback yet=2E Could you, please, =
share your
>> > > thoughts=2E
>> >
>> > Sure, I will try to do that next week=2E
>> >
>> > Daniel
>> >
>>
>> The series conflicts with the RISC-V series patch
>> "linux: ignore FDT unless we need to modify it"
>> https://lists=2Egnu=2Eorg/archive/html/grub-devel/2021-06/msg00010=2Eht=
ml
>>
>> My priority would be to have the RISC-V series merged first=2E Then I c=
an
>> rebase my series upon it=2E
>
>OK=2E=2E=2E
>
>> But anyhow feedback for the concept of devicetree fixups will be helpfu=
l=2E
>
>At first sight it looks good to me=2E Though it would be nice if somebody
>more familiar with DT than I would check the patches too=2E Leif?
>
>Heinrich, are you aware that devicetree command is disabled when UEFI
>Secure Boot is enabled? I think you should take into account that
>somehow in the next version of the patches=2E

I wonder why the devicetree command is disabled while the initrd command i=
s not=2E For an attacker the initrd is much more attractive=2E

For both the initrd and the dt it would be good to introduce signatures=2E

A devicetree before fixups is invariant and could be signed together with =
the kernel and checked against shims certificate database=2E

Best regards

Heinrich


