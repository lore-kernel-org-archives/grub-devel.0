Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lbjrL-0000GI-2F
	for mharc-grub-devel@gnu.org; Wed, 28 Apr 2021 09:04:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43798)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lbjrJ-0000CW-Ag
 for grub-devel@gnu.org; Wed, 28 Apr 2021 09:04:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33812)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lbjrH-0000cQ-9I
 for grub-devel@gnu.org; Wed, 28 Apr 2021 09:04:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42682 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170201AbhD1NDz (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 Apr 2021 15:03:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 Apr 2021 15:03:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: HardenedArray <hardenedarray@protonmail.com>
Cc: grub-devel@gnu.org, foxboron@archlinux.org
Subject: Re: grub-2:2.06rc1-2 Installation Messages Related to Secure Boot as
 Displayed under Arch Linux
Message-ID: <20210428130348.4xr5hzpj5d22pbcj@tomti.i.net-space.pl>
References: <nVRe74taRXmlct2BKZYG-hgBqBYNC34P-1g8snlGN0xzzPwtDO4C529QssgWo15ew2AhiT3mXqW_Aq7xttsEzHg4lrVncyJIlNC6fle5K_M=@protonmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <nVRe74taRXmlct2BKZYG-hgBqBYNC34P-1g8snlGN0xzzPwtDO4C529QssgWo15ew2AhiT3mXqW_Aq7xttsEzHg4lrVncyJIlNC6fle5K_M=@protonmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 28 Apr 2021 13:04:05 -0000

Hi,

Adding Morten...

On Tue, Apr 27, 2021 at 03:11:54PM +0000, HardenedArray via Grub-devel wrote:
> As a heads up to those working on the Secure Boot aspects of grub, I wanted to
> provide the grub-2:2.06rc1-2 installation messages being shown to Arch Linux
> grub users during a 'pacman -Syu' run that happens to pull in the latest grub
> upgrade.
>
> 2/3) upgrading
> grub                                                                   
> [##################################################] 100%
> :: Recent versions of grub may fail to boot with secure boot enabled. The
>    message will look like this:
>     > error: verification requested but nobody cares:
>     > (hd0,gpt2)/grub/x86_64-efi/normal.mod
>     > Entering rescue mode...
>    Handle installation to UEFI with care and be prepared!
>    For details see: https://md.archlinux.org/F1JuYj5xQtWyhvH8_ilErg#

The main problem here is that you should built-in all required modules into
the GRUB image (grubx64.efi for x86_64-efi platforms) and then sign it. This
is the simplest approach.

> Not all Arch grub users are seeing these messages, as grub-2:2.06rc1-2 resides
> only in the TESTING repo.
>
> I do not run Secure Boot, so as expected, grub-2:2.06rc1-2 did not interfere
> with unlocking my LUKS2 encrypted /boot upon reboot.
>
> I am not sure any action is required, I only wanted those involved with Secure
> Boot to be aware of the information being shown to grub end users on Arch
> Linux.

Thank you for the report. AFAICT Morten will be working on relevant
documentation updates for Arch and GRUB upstream.

Daniel

