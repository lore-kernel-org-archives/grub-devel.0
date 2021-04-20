Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYuUb-0002YL-B7
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 13:48:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55376)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lYuUZ-0002XU-7y
 for grub-devel@gnu.org; Tue, 20 Apr 2021 13:48:55 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:39323)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lYuUW-00011G-T3
 for grub-devel@gnu.org; Tue, 20 Apr 2021 13:48:54 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lYuUB-003iK8-Pd; Tue, 20 Apr 2021 19:48:31 +0200
Received: from dynamic-077-011-011-198.77.11.pool.telefonica.de
 ([77.11.11.198] helo=[192.168.1.10])
 by inpost2.zedat.fu-berlin.de (Exim 4.94) with esmtpsa (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lYuUB-003KVd-FD; Tue, 20 Apr 2021 19:48:31 +0200
Subject: Re: GRUB 2.06
To: Didier Spaier <didier@slint.fr>, grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
 <ab89f445-2c34-436b-11a5-943f07046de1@slint.fr>
 <20210420135316.z5y4hukixhgkkp6w@tomti.i.net-space.pl>
 <3159d36f-be1c-5d8e-e5f5-3a1a5acac4a2@slint.fr>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <f7a9cebc-fa0f-27d1-5de9-d80e5938eb6c@physik.fu-berlin.de>
Date: Tue, 20 Apr 2021 19:48:31 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.9.1
MIME-Version: 1.0
In-Reply-To: <3159d36f-be1c-5d8e-e5f5-3a1a5acac4a2@slint.fr>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 77.11.11.198
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Tue, 20 Apr 2021 17:48:55 -0000

On 4/20/21 7:34 PM, Didier Spaier wrote:
> So, it's hard to understand for many end users that:
> 
> 1. The issue appeared after gcc-10 began to be used, well after the release of grub 2.04.
> 2. It has been fixed long ago.
> 3. But for the fix to be effective one of these conditions should be met:
> a. A new grub version has been released and is provided by the distribution they use.
> b. The distributon they use patches the source of GRUB 2.04 to bring the fix.
> c. The distribution they use provides a package build from a source pulled from with the patch already committed.
> 
> Unfortunately if none of these conditions is met many users tend
> to blame GRUB instead of the distributions and go saying in fora "I'll avoid to use GRUB, it's broken"

I think it's reasonable to expect from a distribution that they backport upstream fixes, at
least in Debian, openSUSE and Fedora, it isn't a problem.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

