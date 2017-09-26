Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dwv39-0000Zo-HF
	for mharc-grub-devel@gnu.org; Tue, 26 Sep 2017 14:57:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54161)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dwv36-0000YK-QD
	for grub-devel@gnu.org; Tue, 26 Sep 2017 14:57:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dwv33-0007RN-OZ
	for grub-devel@gnu.org; Tue, 26 Sep 2017 14:57:40 -0400
Received: from mout.web.de ([212.227.17.11]:62338)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <frank.scheiner@web.de>)
	id 1dwv33-0007KV-F0
	for grub-devel@gnu.org; Tue, 26 Sep 2017 14:57:37 -0400
Received: from [192.168.2.181] ([80.130.161.253]) by smtp.web.de (mrweb103
	[213.165.67.124]) with ESMTPSA (Nemesis) id 0LshSX-1dCu0Z0oLB-012DTA;
	Tue, 26 Sep 2017 20:57:30 +0200
Subject: Re: Maturity of GRUB on powerpc/ppc64?
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
From: Frank Scheiner <frank.scheiner@web.de>
Message-ID: <d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
Date: Tue, 26 Sep 2017 20:57:29 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Provags-ID: V03:K0:avZUIfVUDY0jKC0wvaiotHCIcgaOrvF6+gtFQDsV6HSaV5UlYTv
	FhASHkuaIHp91Bw0dA2MlVD57yBfn/h9xQEbOqebRouOjgzMYTGF+j1NNMvcTXhQXikfheO
	cFKSY0BjAQ78YwyuLDlmKQHQBY3o32jCPBT843y/+QuQQYPIUnhUgZQcsJIZGuVtq8obvIx
	3EPVBlhffuRx0/foSXIvQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:FAwirv8WT/0=:fPpTi0AkDxRKajdCbFbxqU
	naQcXgd8zAYrsp1OllX6PKEKxAcMtJoE7aFmqH+3IES1LokRSQA4WEicmwXy1Sr174woSh4th
	IN9hc6+mB2xS8HyrBNbsAB7bCQeAD3SYX8ZFGP4hSU1TRzg8dr9cZV/Y9pQrml7FUMrsDL7ky
	6zF8KOehLlAlatE9Z8GAqbbFzmQX+RLYDyJ5CGCkNy2OKzsmZG5lC6JJVxJC/OjqqZK6oizoD
	Ecanr/lTftGcS5AK1SXnQflagweheK3E1uGHtbnUT5kRtVLWFOK2Ype1H8/axbo0ex4kXWBww
	4prNUDSF4jAFzCVvmK2pLsSa4HF1B0y9ja+tSqRHzWM9rgAjv0cTXgu3/DUV3CODRPr6ei6/Q
	12kHpf0nmBv7YuuHpplhFGwrr4ENZhC/qaF46iLdRm05BlMNkfDcLP0pSBakbop+qvKTgwvr8
	31XeBeWVshFsFpabp7LR3WXxa/hNu0PBCPkMn0SK+bQZs/Uo8Tebzz5XjkZN+S5XotGTjmGtZ
	XU6/QwKnEUe8FIi6Lzc133tiuFFkqgRgjYWlmyAEEqp+fR9K4xin3fUqtgXYl7j4/XXrifl+9
	fuwxtgWtAEub7Mw56pTPv8Htg1F8RfF4KuyQ7GbTrMc5i79+WGWX3NOQ3nPI3IbYAv9KLIkqz
	rA3oF2e7RYtSuInBROKbJBLSDv1r1133tmHo5ri+ukaILQhnt9lDPqcrtl3VLgtpLr3BSok16
	KFGqPBpmJNPblO2m678U/GKu+VDOwpx8VfFTOwtOLaScBDtRga3e6iZeciRyB+dJTcGFIuNBC
	dsW0IOlaOAkHLoUYtxTNfA52doJKptPW4GR7ireaVwZI63VpsA=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 212.227.17.11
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
X-List-Received-Date: Tue, 26 Sep 2017 18:57:42 -0000

Hi,

On 09/26/2017 03:19 PM, John Paul Adrian Glaubitz wrote:
> Hi!
> 
> On powerpc systems, Debian-Installer contains the following warning
> when trying to set up GRUB as the default bootloader [1]:
> 
>   "grub-installer/grub_not_mature_on_this_platform ARCH $ARCH"
> 
> Does anyone know whether GRUB has matured on powerpc or is it still
> considered experimental?

Sorry, I'm a little occupied recently, but I was successful in 
installing and using Grub to boot my Xserve G4 on Debian Sid this 
weekend. Haven't tried on other G3 or G4 Power Macs yet, though.

I'll describe details maybe later this week. In short, it works similar 
in general to what I described for the Power Mac G5 (11,2). On the 
Xserve G4 I used it without separate partition for `/boot` without an 
issue (the partition for `/` was formatted with EXT4 during the original 
Wheezy installation on this machine). It cost me some time to find out 
what was the correct setting to activate the serial console. By default 
Grub uses a glass console, even if there is no graphics card installed. 
But this is usually not an issue for the workstations.

Cheers,
Frank

