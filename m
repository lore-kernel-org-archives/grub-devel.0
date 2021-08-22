Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mHtzr-0002Ey-LJ
	for mharc-grub-devel@gnu.org; Sun, 22 Aug 2021 16:23:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44766)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1mHtzp-0002Bv-VW
 for grub-devel@gnu.org; Sun, 22 Aug 2021 16:23:10 -0400
Received: from darkstar.slint.fr ([172.105.89.79]:43416)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1mHtzn-0002PC-RE
 for grub-devel@gnu.org; Sun, 22 Aug 2021 16:23:09 -0400
Received: from ici.slint.fr (sfa89-1-78-208-157-71.fbx.proxad.net
 [78.208.157.71])
 by darkstar.slint.fr (Postfix) with ESMTPSA id ED76DA38C9
 for <grub-devel@gnu.org>; Sun, 22 Aug 2021 20:22:53 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1629656574; bh=12ZbueGhadyoRKsvbqQlgKK9Ije5ew4xpL9rfk9vO6k=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=IyBNY3u+s/eC2pwLavcavR2eNA7NIXSEiimRSn7oY+IpGUAERdM3DenMCnSlh187O
 WRPmtSR3WITCY0kZPEVNraV/DcaKHdXVA6v+Ry5WgYUrmbmM+U2P+O60Yt8XNbI7Ua
 PfaKwzkoR1Qd7xxJuW/ozVKSSowJJB+bQeq03Xi8ISVWJuddfTPF/KNciOpaGYyrQ9
 tgacaopIuqvOsU14Fp6pqYZinv5xIO7QapB200x7R3ZVgOAekzS1TvMvnC+ImmbEzI
 A4QDzNMKKf8yhRVmLvkk+TYvflVrYIQDs7DuHUqffEwytGR7lCm71H6i5QFjGeeQF6
 y7179JntyJjbA==
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
To: grub-devel@gnu.org
References: <34abca76-58c4-4da6-4f93-e1e43f480e61@gmx.de>
From: Didier Spaier <didier@slint.fr>
Message-ID: <2eec0a8a-6eb0-b350-3788-415e2fd1a292@slint.fr>
Date: Sun, 22 Aug 2021 22:23:00 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.13.0
MIME-Version: 1.0
In-Reply-To: <34abca76-58c4-4da6-4f93-e1e43f480e61@gmx.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.959, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 22 Aug 2021 20:23:10 -0000

Le 22/08/2021 à 21:50, Michael Schierl a écrit :
> On Fri, 16 Apr 2021 22:23:39 +0100, Colin Watson wrote:
>> I have on my to-do list an item to add something to the Debian release
>> notes about this, since that's a way to reach less-engaged users who
>> won't read the GRUB manual or mailing lists.  That will likely help to
>> some extent, although I can't say how much.
> 
> Did anything like this happen for the Debian Bullseye release? I found
> many interesting things in the release notes, but nothing about GRUB.
> 
> Also, updating some existing systems created emails about breaking
> changes in some packages to the root user (I believe it is
> apt-listchanges which is doing this) but nothing about GRUB either.
> (Those systems either used a large MBR gap or a simple setup with only
> ext4 and no LVM etc).
> 
> I also "just for fun" took the official Debian Installer ISO
> (debian-11.0.0-i386-netinst.iso) and used it to install Debian Bullseye
> into a new volume on an aleady existing LVM volume group (that is on a
> part_msdos style partition that still uses a small MBR gap). The
> installer did not complain, and proceeded to the point where it wanted
> to install GRUB, but then stopped with a fatal error while executing
> "grub install /dev/sda". Did not even show me the real error message.
> Seems that core.img was 33 KB large and could therefore not be embedded
> into the small MBR gap. To be honest, I am not sure whether this was
> still possible with the GRUB version included in Buster.

According to the packages browser grub-2.06 didn't make its way in any
Debian version at time of writing. That's all I know.

Didier

