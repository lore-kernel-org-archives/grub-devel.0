Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o0MHb-0001G3-QY
	for mharc-grub-devel@gnu.org; Sun, 12 Jun 2022 08:01:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35398)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1o0MHR-0001DM-8m
 for grub-devel@gnu.org; Sun, 12 Jun 2022 08:01:23 -0400
Received: from mout.gmx.net ([212.227.15.15]:48609)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1o0MHN-0006U0-2F
 for grub-devel@gnu.org; Sun, 12 Jun 2022 08:01:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1655035254;
 bh=YLEsmDO4kTVBSYn0aOFRn8y5ekoncRW3j99DXE4nxT4=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Z8lTvCMO0WhzusUS3930go+wiI9L0JuEn45YaxN/eUAmaFvGJ9s2DrgIdT62wvltI
 K3B3XbKRViHKp1HHRGX1InYcut8R5C/9/B6m15WdlNbVeEAu5PJjcJ99ONdaRB0vVy
 9aJqjpI1lJr/+9JCluR6U54+kYdkovDxaHWiazRE=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.178.23] ([84.145.191.24]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MjS5A-1nL1Ei1PgY-00l176; Sun, 12
 Jun 2022 14:00:54 +0200
Message-ID: <28647d19-4590-126b-b1fd-7835afa46340@gmx.de>
Date: Sun, 12 Jun 2022 14:00:53 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.10.0
Subject: Re: [PATCH 0/3] Add support for EFI file system transposition
Content-Language: de-DE
To: Pete Batard <pete@akeo.ie>, grub-devel@gnu.org
Cc: scdbackup@gmx.net
References: <20220606165034.811-1-pete@akeo.ie>
From: Michael Schierl <schierlm@gmx.de>
In-Reply-To: <20220606165034.811-1-pete@akeo.ie>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:8niga7z8g/xW96gq4nsa9be9jk7lUr5YncLFdKNkVaux9FoyzM0
 LZmuM89zG+730Qc6MmcdLmlPzAEjtukX/QchJ1UsL+u+kW92e6g7elUQHHmJ4CaTRuE1SeR
 X2zY3csN+UyZOvh96gT74+RGlFpPfXtpb38IUyZ0jTcbMD8uaBbr1VDlhq7pP4yPnRwjYsd
 00h7sKkUQTcoRqaApxPww==
X-UI-Out-Filterresults: notjunk:1;V03:K0:6WwBPNRSyjk=:jzafh/0xVNQ0/+Fh2Q7aKC
 syF2agN4BGMPH9q8ILPb0clBwVfwiBM2vCXHkAdOsjABgfSSnIwbZFz9CRW2tSROceFdmJLom
 laR5+69gsk/pZJfYP32e5nDExLSKuJyKBBYIktBr0ZMuuNA+wkEL3r0S5hTRNcvZIqkuQ8ejo
 PaInry68k2iyETd7ybo+YxWad/cVipP7ffls08kbdjcviHbAePhIIB+NX9K6X/pjrnzWOrNkn
 KJrdxh8WUbzsxZ66YQeObjoFluC2oRtEBVA9pyih3/+1PPjnVNsg5vzcLrXGMTT3grC54+Ep9
 FEy7Vg5wnzTZwu8EQtP/weS4g3R+8kimKvVxOgUMBi7ktALxpO38GZ5zHd+LurkNbtJxO9rH7
 96GFDNaE2bHnBPVCRe5kQ6N097gqDSMuPuymreHRdkwi1S6AK/TITIVUEXVy3dxZ2GIU/4t2q
 uRK3k3IWC8/4W0lFXgw9huRFgy+QX/JClPxC4sbo0qmrd5PswxS6kqELY2RcjX9DHDG8aSlk0
 1dQTE2L5ok/7/u+LK0M7qYuJcxF4lWY2Fw8wqvBO2+g7h9WGuhW31aUiaOKVwA6WbSsR98xVo
 msD3UE2MC27mlM6ldzJQvbFdRDWuSUvH4eN/XpjftuvUPUEFhc2ja/eatPo/ZWDGa9D1V+InA
 Mqb5ndx1b1Fv36wkCgWq7NQtCi587Uhz0gIolRz4IbZ6GfQA6R29epgBYD27KkvvGmO23b6tp
 WbHboRR0eiVfqnyq1RpD5EA99Lwl9mcO/zeXQS4SZCt6Eb09UfI0OUv+2H+H4pFIdCXOkagXX
 8lT9iHjfxOJ4f/4Gt48azRy+Qje3PUHMwV2JzXELvST3+S7zTjQRPrBbO3xoxGcQVMIa1Gldk
 0ymIr99L4ng2b0QhRvK3lLZLeDr/G5tkFs6lXo6kjW0ebf/pvVNw0wPffWum/ppTyxBOF1WQq
 fiXfRMulA9HzCIemryDxrQ/yK3S6ZGPdzfUa5CmxlSDXVzJRVIfBYMMHYh8tg5KynxZD17Y5i
 q3ENUJAiiS6ggMrfRS60jhoHQky4SBiYHo1vxshT/bxx6fJxq1mGPyt0FBoTP/CWg7aIXtsTN
 8t6ZLNILw26gG206E1O5q9NGELgNjYwcljW7gNirUeMmC9iiYQ+++1pjQ==
Received-SPF: pass client-ip=212.227.15.15; envelope-from=schierlm@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 12 Jun 2022 12:01:29 -0000


Hello Pete et al,


Am 06.06.2022 um 18:50 schrieb Pete Batard:
> Hello everyone,
>
> This series of patches adds file system transposition support, for UEFI =
boot media created with grub-mkrescue.
>
> File system transposition means the ability to take the content of a UEF=
I bootable media and copy it, at the file system level, to a partition tha=
t was independently created and formatted by the user, while preserving th=
e ability of the media to boot in UEFI mode.
>
> We see this as a much needed improvement to GRUB when one of the core co=
ncept of EFI is to do away with the requirement to have to create boot med=
ia at the block level, one of the major pain points of BIOS systems' users=
.


I fully agree to these efforts, yet for a different reason.


It happens from time to time that I am (without any preparation) asked
to fix somebody else's computer (which probably does not boot or there
is another problem to use it for accessing the internet). In that case,
I always have a USB flash drive in my wallet that is USB2go capable
(i.e. has a second plug to connect to my smartphone) which is
partitioned as a single large FAT32 partition full of rescue tools
(acting as ESP) and some magic to be able to use some of the tools also
when booting in BIOS mode. Most of the tools are selectable from my GRUB
boot menu (secure boot capable, of course), yet some depend on specific
file names on the ESP, so I first need to rename some files on the
device to use them (which is not a problem as I can do this on my
Android smartphone prior to booting from the drive).

Also, sometimes while trying to help, I encounter an article about yet
another tool in the Internet, which I would like to download on my
smartphone and add to my USB drive to use right away. And here is the
caveat: To be able to do so, it either needs to come as an .iso (hybrid
or not) which is loopback.cfg bootable (i.e. has a loopback.cfg which
can be loaded from GRUB and then search the .iso on the ESP and boot
from it), or as an archive of an EFI system partition I can extract on
my smartphone (i.e. .zip or .iso) and copy to my USB drive (moving away
files that are in the way so that I can restore them afterwards).

And while lots of tools nowadays are "fit for UEFI" (unfortunately, not
so often Secure boot), finding an way to get those files on my USB drive
from my smartphone is often impossible, which means I cannot help them
right now and probably will have to do some "homework" before I meet
them next time.

Therefore, having more software that can be booted via either of the two
mentioned ways would help me as well (or other standard ways that
support the use case of adding software on demand without special apps
on an Android smartphone).


Just my 2=C2=A2,


Michael

