Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iXS4u-0000Lh-Kt
	for mharc-grub-devel@gnu.org; Wed, 20 Nov 2019 10:39:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36156)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mpartap@gmx.net>) id 1iXS4q-0000Ey-KG
 for grub-devel@gnu.org; Wed, 20 Nov 2019 10:39:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mpartap@gmx.net>) id 1iXS4p-0005dt-6T
 for grub-devel@gnu.org; Wed, 20 Nov 2019 10:39:32 -0500
Received: from mout.gmx.net ([212.227.17.21]:56129)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <mpartap@gmx.net>) id 1iXS4o-0005cH-Oo
 for grub-devel@gnu.org; Wed, 20 Nov 2019 10:39:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1574264363;
 bh=MJ594N5vPg4WQjypPeXd4UPWVlex93ZJxb1NuqKiMGk=;
 h=X-UI-Sender-Class:To:References:Subject:Cc:From:Date;
 b=R++t3/O8Fdb6zBoim/2ppNM/lSPJdghx1enMCREXbW8HWMdEZSeZINyoDSK84RffS
 NIodfzOOJ9AlD9vfQB1b+vb+YWWGsJztRr1GkiHWINcdS8gPe6m99YJ7Kmb9NbXep5
 mrrCHADBrEYOrObdpL2Qr+30kKF01y6B0xMElx5Y=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.1.201] ([89.16.157.93]) by mail.gmx.com (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M72sJ-1iUObl3kQp-008Zka; Wed, 20
 Nov 2019 16:39:23 +0100
To: nvinson234@gmail.com
References: 
Subject: Re: workaround for MS Windows' insanity (ignores partition types /
 hidden flag since 2018)
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Marcel Partap <mpartap@gmx.net>
Autocrypt: addr=mpartap@gmx.net; prefer-encrypt=mutual; keydata=
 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
Message-ID: <b9e634f5-79fa-6291-1ff3-f7ec3f0c41d7@gmx.net>
Date: Wed, 20 Nov 2019 16:39:02 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.2.2
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:emsdHAGaExNhDacfuKz/HdOBtzVzUZokma8BNPj6FiDilrUUj+p
 m2u4JUPBJSbad/aw4Tj0z5jgeGimgDgSh++aoSGovSEWG1I/7N1+V4cGXn9EGCGDIbmI3BD
 6u+mNZoS75N5uoh+jraM9AlWbDMwxx/cl65MnksyGd0rfva9wcNGTzfTHwqAOL3Na1Q6mgG
 lOaDADP43IGv+aVkw60pg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:gnerUMvdXcY=:njisTDP5qcO/80zfEgVRZ5
 aTXNYcCImuhBlO97mB/kR9pEalXjD4C7UCk7I3kDKNjBiPeBwx7EM6mP+04LGIebqpaYiEsKh
 b5v22G8LGmLu5moLtt1DBwGSq/sAC42fNEPuwYWxK64lrvH/H/W7cg7wjrtsDKbmj5sPYjvIB
 mUOjB9S15dLUFTztGerwbfnUfchChpHTFQmT8lEUPpRiJ4wamPXd4fkMnbMSGQVYxhTfMoGGf
 BLNjq5Qopm29Pack9XFLdQv6iZx1RzBB1IGLl7dzYKCA+t6Ryrz81o4C9o2vIwPVN0W4fGbPv
 4wG/JHolGv3GEaUo3T9wHAmmp+fjyig3M01AetwMq2HyXHxIt89J5spa+pOlAs5SmN3MdHNbS
 4iZnF9VRu+U/hbl2A3zGCgfzmSjprxCG6quJraVhVo0ffSWJYRyJbyg6nO0P0RaVPKxLb/pfS
 RFimw/nd1wu71Ea9AUayWvlehCefNgqEHLuDE7M69qAUmRXPP3dyUdo8Kg2B4kjm+jH6QevsH
 mvMrLiPcB2Ywp4yDsAKa+dJI4Qo8WSW7FfDnGzx7SR32Q9bOCaza/BlIAuy/2hFcHJM9B7IRI
 SCCddsMjfboX5sFfSlFG+MLyEEDUNLpZHGs1LYNQwPl5bUfNw30qBpIQpKayzUzkYA/B5Zsf0
 grjwZweImb4ozXq5FmMN+bP8P1Jl7v3JYT/hIvFFbwKSZbvf3IMSs4NpUv7fLVgVbl7ijAS+l
 ltao1obthY/QFrBU02Yuv4rdx/qzQl1nzv641v6VJIyOrB4RMaZRqaDm3EFDJEsZHjVkxyRJH
 pT9irOCQjYr0TpIokirpKTcu6KNPMrPge5F1KrY7gtJGKEyWfTuaWP23tLdzHTSekV/HAAeaJ
 penoMjQXCZT2ePhvZ3VnWtdh9OvReQrcergXQjMEH/EBPZ8SUgUyGvvR8drM9faxjpCjG6+KR
 /L1mypOGzXlWV3MzAn12EEslzSPUIcP8o1sdk0s2fLehrO50sdIYNlnf60RaZfhEJSHCP4Apw
 +Wl/Z4Ij/9DTShVydZsC8MtZeBv2iY5naqHPiSnZOHEZEvvMSPUEAVnKWcl4HvNNTjEdwJ/E7
 B/tQizpUCZqtcsEg1/yQFS+f4OKhNUWkKZ37wlG9IVz63duj6iIxSavfmch37UrtaFvE86wOe
 uhBZ6zJ2PZhv9OGGM4WRcSTtEzU9JY6fucBxWB4O5bYLfMw82ZRmlXc3DiLJ3ohsAsFGNosXi
 AvOY9sNhDRDnrqsMjWpkO2t7Bc6Ig3kFomkLxAJrdio7Qqrwa/OB/I1LuxrM=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 212.227.17.21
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
X-List-Received-Date: Wed, 20 Nov 2019 15:39:35 -0000

Thanks Nicholas,
that's actually a great idea. However, in the current set up, we use an ISO image as a loop device and boot from that.. as in:

> menuentry "Live-System (FSFW Uni Stick Xfce 1213m buster amd64 mit Persistenz)" {
>     echo -e " \n \n \n Bitte einen kleinen Moment Geduld.."
>     echo -e "(je nach USB-Stick braucht das System bis zu 5min zum Starten)"
>     set isofile=/boot/FSFW-Uni-Stick-Xfce_1213m_buster-amd64.hybrid.iso
>     loopback loop $isofile
>     linux (loop)/live/vmlinuz boot=live findiso=$isofile components locales=de_DE.UTF-8 keyboard-layouts=de timezone=Europe/Berlin utc=auto net.ifnames=0 persistence-label=linux-
> userdata,linux-systemconfig,linux-systemdata,linux-system persistence-encryption=none,luks persistence-storage=directory,file,filesystem mitigations=off rootpw=Risiko quiet loglevel=3 splash persistence
>     initrd (loop)/live/initrd.img
> }

It requires a bit of rework on our install script.. I'll try and report back. If it doesn't work (i.e. successfully boot without windumb asking to format), my previously proposed workaround wouldn't work either I guess.
Best regards,
#marcel

P.S.: (please cc, not on list)

