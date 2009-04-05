Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LqSpa-0005Xm-HO
	for mharc-grub-devel@gnu.org; Sun, 05 Apr 2009 09:56:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LqSpZ-0005XE-C3
	for grub-devel@gnu.org; Sun, 05 Apr 2009 09:56:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LqSpU-0005WF-Ty
	for grub-devel@gnu.org; Sun, 05 Apr 2009 09:56:13 -0400
Received: from [199.232.76.173] (port=60919 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LqSpU-0005WC-Ll
	for grub-devel@gnu.org; Sun, 05 Apr 2009 09:56:08 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:61877)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <futur.andy@googlemail.com>) id 1LqSpU-0005Ol-39
	for grub-devel@gnu.org; Sun, 05 Apr 2009 09:56:08 -0400
Received: by fxm10 with SMTP id 10so1680480fxm.42
	for <grub-devel@gnu.org>; Sun, 05 Apr 2009 06:56:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=9kJaeHLKBFaEsEbxsqjuk7P2b+5DExwS23r7u0msEnY=;
	b=Y7VEgkH6DDnPp0Ek6D9jFKf9dZFQanV5f81UzCEFgzIlNDn2geEYOUU19mR0YuF+A/
	y8C83mkBjCfLyu3WeIoHi66UrYaJJqbHYWrU2rRpl973YwUcNW22l3zew5b2EpJUgk6x
	V9gfGKzaGIckSDvWY1bDqE4cT48oVoLGBihu4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=fkZD+MKvCF1mw7svjlYv5j8wzxe+53XmfAjpcnc/PSHNCAaCNBTmp1Ism6XVT8c2o4
	bCOZgIBeq6Hv6KpNL0IAyG1MAIV6dXh/VIlsJwGt03IQhYp/rKCgxHFx95JH2bRoSJrS
	3Pm9Kjj4vC0NiES0Y4+hAKry+Xj4ucmiAkzUs=
Received: by 10.223.111.134 with SMTP id s6mr2754167fap.37.1238939767129;
	Sun, 05 Apr 2009 06:56:07 -0700 (PDT)
Received: from ?192.168.178.42? (p5B0CC4B2.dip.t-dialin.net [91.12.196.178])
	by mx.google.com with ESMTPS id 21sm2849801fxm.33.2009.04.05.06.56.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 05 Apr 2009 06:56:06 -0700 (PDT)
Message-ID: <49D8B875.4090604@googlemail.com>
Date: Sun, 05 Apr 2009 15:56:05 +0200
From: Andreas Born <futur.andy@googlemail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090325)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49D7744B.4040708@googlemail.com> <49D77664.5000409@googlemail.com>
	<49D7B682.3050008@earthlink.net>
In-Reply-To: <49D7B682.3050008@earthlink.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub2 svn2059
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 05 Apr 2009 13:56:13 -0000

BandiPat schrieb:
> Thanks Andreas, I just figured that out as well when testing on 
> another machine just now.  If you still have the file I sent you for 
> svn2059, would you mind testing it on your machine as well.  I'm 
> tempted to send you the svn2059 or 2065 to compile on your current 
> machine, to see if it behaves differently than the one I built.  Be 
> prepared though, as I'm sure you'll need to re-install svn2031 back 
> after 2059 fails to boot. Keep your LiveCD available to reboot!  :-)
I tested the svn2059-60.1 build on my current Zenwalk installation. It 
would boot here, but I have it installed to superblock of my ext3 
partition, so that might be the difference. Therefore I installed grub2 
to the MBR, but like that it would work too.
But I noticed two other problems:

    * If I drop to console with 'c' from the menu and then reload the
      menu with 'configfile (hd0,3)/boot/grub/grub.cfg', 'prefix' is
      unset and I can't boot. If I drop then back to console I can set
      'prefix' properly to '(hd0,3)/boot/grub' and boot from console,
      but configfile won't work.
    * With the 'linux' loader as opposed to the 'linux16' loader, I
      would always get a verbose splash, although I force a silent one
      with 'splash=silent'. My assumption was that the kernel parameters
      are ignored at all, but passing a wrong root resulted in a error.
      So either only 'splash=silent' is ignored or its something
      completely different. I think the problem is related to the one
      described in "New linux loader doesn't like vga=1".


Andreas



