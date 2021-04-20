Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYuH0-0007U7-0g
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 13:34:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52404)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1lYuGy-0007Ty-KA
 for grub-devel@gnu.org; Tue, 20 Apr 2021 13:34:52 -0400
Received: from darkstar.slint.fr ([172.105.89.79]:56656)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1lYuGw-0003OD-Gw
 for grub-devel@gnu.org; Tue, 20 Apr 2021 13:34:52 -0400
Received: from ici.slint.fr (sfa89-1-78-208-157-71.fbx.proxad.net
 [78.208.157.71])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 0BF76A4009;
 Tue, 20 Apr 2021 18:34:37 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1618936478; bh=niqLmVrYWhvPsBPreOez2J1W7OM3iuhDBaNePg2ri4E=;
 h=Subject:To:Cc:References:From:Date:In-Reply-To:From;
 b=SbqBgyg9FCypB1WlAJQ7Aw4+3cQO1iBWEXhAGEdszBSZyokidLb8U1daph6IfX9ei
 b2llcRc6k6BHOJv0VFR3L7EpYWFf6WvUUa/j1E2WqxKkRAtMFe0FLc+rO6Dmh9jfrm
 MKKP/IKvXecQgXBHE4g7DiCbRrMzBu6cxoTBd9a6UmGwWwgU+Jdn4CoIMhVAdZad6e
 pj6jAaKn1XAwAU5wz3SlxGypsopPLSVnf1U4ZeHJdNtaHz81iQioEAISQVzjfwW0RN
 DBbD7CxZQUYhxMbdp4mlkeJUMIzfytYo2O8oHkuZL5QdRQjQIBijKxkrJvu0N4aQRl
 fZtpCEgSxu+Nw==
Subject: Re: GRUB 2.06
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
 <ab89f445-2c34-436b-11a5-943f07046de1@slint.fr>
 <20210420135316.z5y4hukixhgkkp6w@tomti.i.net-space.pl>
From: Didier Spaier <didier@slint.fr>
Message-ID: <3159d36f-be1c-5d8e-e5f5-3a1a5acac4a2@slint.fr>
Date: Tue, 20 Apr 2021 19:34:03 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <20210420135316.z5y4hukixhgkkp6w@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 20 Apr 2021 17:34:52 -0000

Hi Daniel and John Paul Adrian,

Le 20/04/2021 à 15:53, Daniel Kiper a écrit :
 > Hi Didier,
 >
 > On Thu, Apr 08, 2021 at 11:26:08PM +0200, Didier Spaier wrote:
 >> Le 08/04/2021 à 21:28, Didier Spaier a écrit :
 >>> I am fine with shipping GRUB up to some commit in Slint, but not all
 >>> distributions accept to do that, or to carry a zillion patches as does
 >>> Debian.
 >>>
 >>> As result, end users complain "GRUB is broken" whereas a patch that 
fix the
 >>> issue of which they suffer of has been committed upstream a long 
time ago.
 >>>
 >>> An example that comes to mind is:
 >>> 6643507ce30f775008e093580f0c9499dfb2c485
 >>>
 >>> Folks running Slackware-current also suffer of it:
 >>> 
https://https://www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544
 >>
 >> Sorry, wrong link, read:
 >> 
https://www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/#post6236544
 >
 > I tried a few times but I am not able to open this link. Sorry...
 > Could you explain your problem here?
 >
 > Daniel

Sorry for the link

Let's try again to paste it:
https://www.linuxquestions.org/questions/slackware-14/requests-for-current-14-2-15-0-a-4175620463/page4.html#post6236544

Anyway here is the posts' content, minus the forum's formatting:

-- pasted post below

Originally Posted by teoberi below:
The root cause is GRUB itself and if I understood correctly from what I 
read on the mailing lists it is not certain that problem will be solved!
@Didier, do you know anything about this?

Answer by Didier:
Indeed, this patch has been committed more than one year ago! From git 
log in the master branch:

[code]commit 6643507ce30f775008e093580f0c9499dfb2c485
Author: Simon Hardy <hidden>
Date:   Tue Mar 24 13:29:12 2020 +0000

     build: Fix GRUB i386-pc build with Ubuntu gcc

     With recent versions of gcc on Ubuntu a very large 
lzma_decompress.img file is
     output. (e.g. 134479600 bytes instead of 2864.) This causes 
grub-mkimage to
     fail with: "error: Decompressor is too big."

     This seems to be caused by a section .note.gnu.property that is 
placed at an
     offset such that objcopy needs to pad the img file with zeros.

     This issue is present on:
     Ubuntu 19.10 with gcc (Ubuntu 8.3.0-26ubuntu1~19.10) 8.3.0
     Ubuntu 19.10 with gcc (Ubuntu 9.2.1-9ubuntu2) 9.2.1 20191008

     This issue is not present on:
     Ubuntu 19.10 with gcc (Ubuntu 7.5.0-3ubuntu1~19.10) 7.5.0
     RHEL 8.0 with gcc 8.3.1 20190507 (Red Hat 8.3.1-4)

     The issue can be fixed by removing the section using objcopy as 
shown in
     this patch.

     Signed-off-by: Simon Hardy <hidden>
     Reviewed-by: Daniel Kiper <hidden>[/code]So it's already in 2.06~rc1.

-- end of pasted post

So, it's hard to understand for many end users that:

1. The issue appeared after gcc-10 began to be used, well after the 
release of grub 2.04.
2. It has been fixed long ago.
3. But for the fix to be effective one of these conditions should be met:
a. A new grub version has been released and is provided by the 
distribution they use.
b. The distributon they use patches the source of GRUB 2.04 to bring the 
fix.
c. The distribution they use provides a package build from a source 
pulled from with the patch already committed.

Unfortunately if none of these conditions is met many users tend
to blame GRUB instead of the distributions and go saying in fora "I'll 
avoid to use GRUB, it's broken"

Best regards,
Didier

