Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNueu-0005Yq-2P
	for mharc-grub-devel@gnu.org; Mon, 06 Jul 2009 16:19:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNuer-0005Xl-OU
	for grub-devel@gnu.org; Mon, 06 Jul 2009 16:19:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNuen-0005Tn-OV
	for grub-devel@gnu.org; Mon, 06 Jul 2009 16:19:25 -0400
Received: from [199.232.76.173] (port=40846 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNuen-0005Tg-KN
	for grub-devel@gnu.org; Mon, 06 Jul 2009 16:19:21 -0400
Received: from main.gmane.org ([80.91.229.2]:51814 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1MNuem-0005rl-Lu
	for grub-devel@gnu.org; Mon, 06 Jul 2009 16:19:20 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1MNuek-0002kH-0S
	for grub-devel@gnu.org; Mon, 06 Jul 2009 20:19:18 +0000
Received: from ppp121-45-187-234.lns11.adl2.internode.on.net ([121.45.187.234])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 06 Jul 2009 20:19:18 +0000
Received: from arthur.marsh by ppp121-45-187-234.lns11.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 06 Jul 2009 20:19:18 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Tue, 07 Jul 2009 05:46:19 +0930
Message-ID: <2m2ai6-i7b.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
References: <4A51AE6A.6060708@impulze.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-187-234.lns11.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
In-Reply-To: <4A51AE6A.6060708@impulze.org>
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Caseless UUID comparsion in search command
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
X-List-Received-Date: Mon, 06 Jul 2009 20:19:26 -0000

Daniel Mierswa wrote, on 06/07/09 17:27:
> Just like some time ago in search_fs_uuid() the search_fs() function of
> search also needs to be caseless when comparing UUIDs, for some reason
> GRUB2 didn't find my UUID although I entered it as reported by blkid. To
> be on the safe side, just use strncasecmp. :) Patch against git master
> and ChangeLog attached. I await your feedback. :-)

Thanks, I tried it, but still didn't get any further with the following bug:

https://savannah.gnu.org/bugs/?26834 search for UUID fails with 
dedicated /boot filesystem on disk larger than what BIOS sees

Regards,

Arthur.



