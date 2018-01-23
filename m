Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1edt0O-0004aA-Lj
	for mharc-grub-devel@gnu.org; Tue, 23 Jan 2018 02:28:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47906)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1edt0M-0004Zd-Qr
	for grub-devel@gnu.org; Tue, 23 Jan 2018 02:28:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1edt0J-0001Qu-LG
	for grub-devel@gnu.org; Tue, 23 Jan 2018 02:28:26 -0500
Received: from mx2.suse.de ([195.135.220.15]:52739)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jgross@suse.com>) id 1edt0J-0001Po-45
	for grub-devel@gnu.org; Tue, 23 Jan 2018 02:28:23 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 7A909ABD0;
	Tue, 23 Jan 2018 07:28:20 +0000 (UTC)
Subject: Re: grub PVHv2 booting patch series - no block devices available in
	guest
To: Andy Smith <andy@strugglers.net>
Cc: grub-devel@gnu.org
References: <20180123071833.GW29360@bitfolk.com>
From: Juergen Gross <jgross@suse.com>
Message-ID: <bd76b1b6-0d55-5e7f-e715-46a5d4458e9e@suse.com>
Date: Tue, 23 Jan 2018 08:28:19 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <20180123071833.GW29360@bitfolk.com>
Content-Type: text/plain; charset=utf-8
Content-Language: de-DE
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Tue, 23 Jan 2018 07:28:28 -0000

On 23/01/18 08:18, Andy Smith wrote:
> Hi Juergen,
> 
> I am trying out your grub PVHv2 guest support patch series as found
> at <https://lists.gnu.org/archive/html/grub-devel/2017-11/msg00054.html>
> 
> I have a Xen 4.10.0 host on which I've cloned
> https://git.savannah.gnu.org/git/grub.git and applied your patch
> series.
> 
> When the guest is booted as type = "pvh" and using the generated pvh
> grub image as kernel, it does boot grub which does successfully find
> /boot/grub/grub.cfg within the guest. The selected kernel and
> initramfs are read and it does boot that but there do not appear to
> be any block devices so it ultimately fails to find root filesystem.

You will need some more Linux kernel patches:

https://lists.xen.org/archives/html/xen-devel/2017-11/msg01681.html


Juergen

