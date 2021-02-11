Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAEQ1-0008RT-V3
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2021 11:02:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56036)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1lAEPu-0008Qh-HH
 for grub-devel@gnu.org; Thu, 11 Feb 2021 11:02:08 -0500
Received: from mout.gmx.net ([212.227.17.21]:40331)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1lAEPp-0004cf-Kx
 for grub-devel@gnu.org; Thu, 11 Feb 2021 11:02:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1613059318;
 bh=6ZU1ZHu7Jev1tY3P2TL/zRvVyjbpoUN4TlPTbxhnSU4=;
 h=X-UI-Sender-Class:Subject:To:References:Reply-To:From:Date:
 In-Reply-To;
 b=akYo77DQYHcX0ZELEkSpJUvAOzdEYqfudNxUAFDpqd26ZZrmIzQDZ7oOcZkYXmAiR
 MoroCdNniqIR0UL2+Ssv7ptHfbcFItaRSkXkPyASGencT5MEX0g6bbYvrFVPyvY1dB
 1YUQMyUueuqXB9lDBar9oANUVDpvXZhSL9GOi0c4=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [172.30.9.7] ([131.228.32.167]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N3bSt-1lsbp72WMV-010eQT; Thu, 11
 Feb 2021 17:01:58 +0100
Subject: Re: [PATCH v2 1/2] efi: SPI NOR flash support
To: grub-devel@gnu.org, Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <dbb0132e-54d1-f1ca-4d42-fbf81d8e9c86@gmx.de>
 <521ca300-6d1e-94ed-c87d-f4005a1f7870@gmx.de>
 <f121d27b-7ad0-bde2-11f8-25f7e2099dd5@gmx.de>
 <60272707-3e9c-2f7c-ceed-3ce1337f65b2@gmx.de>
 <ab9f7368-d882-1114-7bab-935a56dba529@gmx.de>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
From: Michael Lawnick <ml.lawnick@gmx.de>
Message-ID: <573c30ce-cc77-4188-d769-f7db636cfef6@gmx.de>
Date: Thu, 11 Feb 2021 17:01:57 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.1
MIME-Version: 1.0
In-Reply-To: <ab9f7368-d882-1114-7bab-935a56dba529@gmx.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:dg8E37GpCtucMg5ogIvraDGNZV03NRLm0vnqKUuBOpsKcqId/C4
 eCVIp3vxqHjGlseSqcRaB2Oo3oZOHQhHE3hmYkZZgCK6iAhcOeN5p/YWvx81Lrq5y3z581S
 HvGrpZRl91uuz++lsAhKZ7xCjDFATGsIzgN36pHFR8goICFpfudKCS1kjHKpR9kRgH18ntV
 lfrRF/AwCetz5VR17Bj+w==
X-UI-Out-Filterresults: notjunk:1;V03:K0:/pdLf999QW8=:AE2luLdgy1+bX5qTAnF9S7
 qZKAyyvcYHntbCrS47F+3FDi7o+7l/wmWYG5l5AzVOUHp/9mSPvrqdWSPDZqc43YtkGrV9abt
 SQjxSyG7uY+CpEYgL2C7GHvLH/GxGah0zGp3AYAnyG0Yohuoo4+x42Dxjjher4UldbS6S490f
 MVgsdyXGX7ewK6N3WbwNSaGG1M4pBbIQVwPZjvtH381n93g8X27iQDUQxYTOxRJUjHl8W0wV4
 f0MBoGnjWva1iKSLnWEVNUFARXhbULl87Phj9WO0SKzA6tHFTX7uOvu8AIJpQ33ozuTqGZjXg
 t1szBDLfbJdvXBw6Q2hemwpfkNhXgB6w6YKTLDpXILfbv655G/s4TOX8Xl1nizQIoNp+u5L5N
 T0tI0JGpTCxScsbBx3oZmBwZJHz/3hqxwwD/naJtAPr5oiklyDksianMh+vkaEuOIGXvu64u1
 aQbHlWo+MqRkBdeXEJvbvLmLRFsnEME/m2vY9EU5ZPqtLNkaWXDa6jcoUq+HZGBeDmS+P5JA2
 rxueAEFgNMvMqq9fjsjMFZPknYzeSDxPOXcM0Y9X98fGSQK6mOMXH/L3MR+goK3C6gGvmcDZ7
 p4X6npVUUutm0WwIDVQHNqw2oiKlhykUia7ZNIw7t46x1cAd+eJqsc9wf1UjL6ziTqUPzHs4T
 jSCdAHu0BaIMUjbuyRz8toTq6Gi48kFKPSwdXk6AmU+KhBTrSqqfl0BLVD1LgXrGk+BJLbt0Q
 vJhDNio0FokYAWy3PPTMGbljQdcheK+McTlPY0jFP4cGSTy6I1MLBn/zZDklQ4OGnNd/vYrI/
 R79HTOc+xoKpluMTzUgFclb7mnrqcmoocDNp5L9WUlqaXlAWGcxq6vxvfb2Z2A1syMVr7EZ5g
 ZS3fh2FPlujzegH7GxAg==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=ml.lawnick@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.119,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 11 Feb 2021 16:02:10 -0000

Am 11.02.2021 um 15:04 schrieb Heinrich Schuchardt:
> On 11.02.21 13:50, Michael Lawnick wrote:
>> Hi,
>> Several boot parameters are stored in our SPI flash to configure the
>> systems for different use cases.
>
> I still do not understand why you need access in GRUB. You can read and
> write the SPI flash in U-Boot on your embedded system.

In our latest system we get U-Boot from vendor. We try to change nothing
in it. To execute our boot management we let start GRUB as an EFI app.
The boot management needs configuration information which depends on
customer deployment scenario saved in SPI flash. It is our boot
management S/W which uses the EFI_SPI_NOR interface.

> Maybe you could provide a short example script showing how the new
> command would fit into the GRUB boot flow.

The spi_nor command is more intended as an example application and for
test, not intended for real use. I have no problem to deactivate it by
default (put it to separate config module) or even completely remove it.
My real point is the driver to abstract away the H/W and take EFI into
use if available.

KR
Michael


