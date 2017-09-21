Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv3c0-0002ON-Hh
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 11:42:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48980)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dv0vp-0004Yc-6I
	for grub-devel@gnu.org; Thu, 21 Sep 2017 08:50:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dv0vj-0004eV-4d
	for grub-devel@gnu.org; Thu, 21 Sep 2017 08:50:17 -0400
Received: from mout.web.de ([212.227.15.4]:51618)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <frank.scheiner@web.de>)
	id 1dv0vi-0004aR-R2
	for grub-devel@gnu.org; Thu, 21 Sep 2017 08:50:11 -0400
Received: from [192.168.178.250] ([88.66.154.135]) by smtp.web.de (mrweb004
	[213.165.67.108]) with ESMTPSA (Nemesis) id 0MFeoH-1e8ysY1p1p-00Eg13;
	Thu, 21 Sep 2017 14:49:55 +0200
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>
Cc: Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>, 664128@bugs.debian.org,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
From: Frank Scheiner <frank.scheiner@web.de>
Message-ID: <28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
Date: Thu, 21 Sep 2017 14:49:53 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Provags-ID: V03:K0:HG3ICdERFxW+uhtVYX0rSbCdcXdI/5NbPaf/2fm4VpqQViCrbxw
	FSB+JIi8582Zj2TkXUxXdkx+hp1cDpBW45k41ozPmRIZawYDNz/hGd0Nr5j2b5vYlgRdURk
	nVqhv0XDhRtdftuLsojhIs0xz7DuH2QpkpMYb66HyeQClJP0OyMTDo/BThd/+fkfAblDZ5y
	nLLWpfst/CP+ySRcvg5YQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:AJ97KGPsG3o=:GEJBLlKaEwZyNkzcribIKs
	9m7nmGE/3Bv61Vr1jGSnw7+AfwwR2Qow3+Az723Hp6YImBBCsPTh8k+1zNv09xNgJMg7Rh7nG
	Kc8Lah8DJ65EiOBVl7vpyaOjCd3lmXyBbFvlZ9FF2h7Cd/TZMPhgSaIX4hGN+/y6fMoXPozjg
	SsfIWRdeS7S2k1NqPgpIAhSsziGJtS2vjB5HGZ9wlbptzKIAKSL63jIb5FAUCHS8U6Iy3myyi
	qmm4fA3EUe4j2Sk/XP0hMDxlQbBn7I9NieM8qYCXEFuoyNefXVErpKidjHVkTq9qPHjM5qsHh
	+SudI1Id02XFjyoVbsVYI3u0jEEjWPCi0jstbCXDSlRfID0kDxQJPPZFP2RZkDL4bR8YSulOy
	bw5lOpl3KjWg2bFrNMHYO7Em9RlAY3OagXRLTs5povOEAwNkL4pl0TEJqT+RbrSClA36V9GKG
	takLhcMu/MoO0m6eXHjiNn397yyDhBP0tvqqf/E8K/kXpa01n3PAN6Dk8NpA6stbR2kMQTxCj
	8lz2DJUZZgOLGwewgX3NzjrP5CxAPIew7S3l58AS4BM+wM9DNM/2MVuj6usus56BKshgo1SCq
	dUUhuut8r22yed03VIv1b6DUkvOeHvevzNpamCyiSiHV/Ws2iHSYOyFtw1KMR0Ox2pit131YW
	WY6PCGSCMH0r+fsNG+ao+2TW//gX2AuSu4wSxZt/4upt8If9avoFmxso/ziOGiLd6zsIg6IT2
	FYreVRtMS8sQV9UGI0gkVoqP5BsXpcgSRNxepLpNh5VPWjp9SIV3G+sQNFSlglqGTwlycFwC9
	J6SUXxGAH4sBZGqj+ayMXSH+ojCuS9Nh89KH+1lFUCH1VK4mRc=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 212.227.15.4
X-Mailman-Approved-At: Thu, 21 Sep 2017 11:41:59 -0400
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
X-List-Received-Date: Thu, 21 Sep 2017 12:50:18 -0000

On 09/21/2017 02:21 PM, John Paul Adrian Glaubitz wrote:
> [...]
> What we need are people who are willing to extensively test d-i
> images with GRUB on powerpc and ppc64 and report back.

I can offer to test with all sorts of Power Mac G4s and an Xserve G4 for 
powerpc. I still need to buy a few CD-RWs though. :-)

  Also, I'm
> not yet sure whether I have understood how exactly GRUB is properly
> configured and used on powerpc and ppc64.

(1) Mathieu's pointer to [1] (with Grub's expectations) came a little 
too late for me and the howto I provided on [2].

(2) It looks like Rogério Brito on [3] wanted to make sure that his Grub 
installation also works with what yaboot "dictated" during installation 
(e.g. 800 KB HFS partition, etc.).

I'm unsure what the best approach would be. Assuming that on updates to 
Grub a new grub.img needs to be created, with approach (2) only a single 
file needs to be copied to the HFS partition. With approach (1) I 
actually don't know if the HFS partition will contain all the Grub 
modules in addition. But approach (1) seems to be the "default" for Grub 
and most likely the shipped tools also have the same expectations.

[1]: https://bugs.debian.org/691207

[2]: https://lists.debian.org/debian-powerpc/2017/09/msg00034.html

[3]: http://cynic.cc/blog/posts/running_grub2_on_powerpc_macs/

Cheers,
Frank

