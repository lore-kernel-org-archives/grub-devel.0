Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XxjQR-0005Ev-4s
	for mharc-grub-devel@gnu.org; Sun, 07 Dec 2014 16:31:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43434)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlec@j-schmitz.net>) id 1Xxgkc-0005Zj-DD
	for grub-devel@gnu.org; Sun, 07 Dec 2014 13:40:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jlec@j-schmitz.net>) id 1XxgkU-0006iE-RP
	for grub-devel@gnu.org; Sun, 07 Dec 2014 13:40:10 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:57286)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlec@j-schmitz.net>) id 1XxgkU-0006bv-Ij
	for grub-devel@gnu.org; Sun, 07 Dec 2014 13:40:02 -0500
Received: from jmac.jlec.de (ip-178-200-226-231.hsi07.unitymediagroup.de
	[178.200.226.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested) (Authenticated sender: jlec)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 8C892340589;
	Sun,  7 Dec 2014 18:39:57 +0000 (UTC)
Message-ID: <54849EF8.7070708@j-schmitz.net>
Date: Sun, 07 Dec 2014 19:39:52 +0100
From: "Justin Lecher (jlec)" <jlec@j-schmitz.net>
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.10;
	rv:31.0) Gecko/20100101 Thunderbird/31.3.0
MIME-Version: 1.0
To: Andrei Borzenkov <arvidjaar@gmail.com>, Justin <jlec@gentoo.org>
Subject: Re: [PATCH] bash-completion: Remove obsolete usage of 'have' function
References: <1417836143-14836-1-git-send-email-floppym@gentoo.org>	<20141206095951.269bdf8c@opensuse.site>	<loom.20141207T191218-814@post.gmane.org>
	<20141207213700.69b5f4f7@opensuse.site>
In-Reply-To: <20141207213700.69b5f4f7@opensuse.site>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 140.211.166.183
X-Mailman-Approved-At: Sun, 07 Dec 2014 16:31:29 -0500
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 07 Dec 2014 18:40:18 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

On 07/12/14 19:37, Andrei Borzenkov wrote:
> bash-completion will process /etc/bash_completion.d and will
> source current grub completion just fine. But if you want to really
> adapt it, just removing calls to have() is not enough; you also
> need to fix install target and probably split it in separate files
> for each command.
> 

So you would accept a patch splitting the monolithic file into
separate completion definition along with the necessary fixes in the
buildsystem? If so, I will send the patch.

Justin
-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0

iQJ8BAEBCgBmBQJUhJ74XxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9w
ZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXQyQ0JDQjFGMzBDQ0UxMjFGNENDNDgxMDdC
OUQ0RjIzMUJEMTU1OEFCAAoJELnU8jG9FVirYeoP/AiuCQvtpZkPGGbc1pDQMQsM
OndstG1iS8clMYTkeD+GAbi+eBfBMIYpocJsYcXOekfklMtCdOxIrxrJrhXQuhjI
PndHIO8rEDODy2tNynHieNomOpfDgcOZ3cX615k/qa7WWCtKdEsg9xADwIvZPKHD
KSREENfztA+ymm6asfIWMrXZVxrfrPsctcRwHwmr32WetSNdmQwx8kNa+P+xW5Vp
7Z+XlAgG+9mS6eWP7t30fmRBRMKZauJawPbnpUD7BUZ4Zd9ynsHIZ5SX47ewI4AM
heHRg6Ik5xddnvdG2cjGSDwTtVREj7xkvtaL48o27UpgSCOemkOTHXnIVeCN5+G7
pomLWQIqvLic4vR/17o0z2JHjoeDJpSYp5sTeUHj9g7CUnZ/qaGN1DffEgh/DsLy
GhmEaaeecNLuvk2J95a75t1GXv9a8qzgxSdqmcgock7kjoyR4GSjymI680GrtR1x
4ge01M5/J5CUd8UIrm7z6Wonb8CX6DJbf1FU9qygu43MZZbTV19a/Q/TH/RPDsRk
9Ovnsw2tQZaXWHpaR8XDd5XYsQCaYXegZaWJSSs0WBLmygDqbAKBYyj6pXLIhyKR
oUjqz/cHEujWjOepLhnUeibDk+09ROULo22kNVGmmRt7FNBkUvNysasF+nrHc/7N
VyECfb7DBPoI1efMSVtd
=Jl7m
-----END PGP SIGNATURE-----

