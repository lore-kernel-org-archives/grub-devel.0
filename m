Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VmPxt-00007V-Oo
	for mharc-grub-devel@gnu.org; Fri, 29 Nov 2013 10:26:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VmPxr-0008UT-DH
	for grub-devel@gnu.org; Fri, 29 Nov 2013 10:26:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VmPxp-00017n-7f
	for grub-devel@gnu.org; Fri, 29 Nov 2013 10:26:43 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:57149
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VmPxp-00017X-24
	for grub-devel@gnu.org; Fri, 29 Nov 2013 10:26:41 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1VmPxo-0007u7-Ao
	for grub-devel@gnu.org; Fri, 29 Nov 2013 15:26:40 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1VmPxn-0000xf-D5
	for grub-devel@gnu.org; Fri, 29 Nov 2013 15:26:39 +0000
Date: Fri, 29 Nov 2013 15:26:38 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [RFC][PATCH] Allow hotkeys to interrupt hidden menu
Message-ID: <20131129152638.GF16321@riva.ucam.org>
References: <CACtxs8pWwedHjgwRsShkAVPiYuAq=gyREq--AfUqVEsJHUJhEg@mail.gmail.com>
	<CACtxs8pzFhEAxjFG3B3ZDY2Y3V=KpsC=sbG_1RHkTTThnowmew@mail.gmail.com>
	<CACtxs8oYSbV-w=k_kLFWLZwVpPb8M3NhHcrW1OUrkTTZsM72ig@mail.gmail.com>
	<20131127234057.GA23139@riva.ucam.org>
	<20131128023056.GA19545@riva.ucam.org>
	<CAEaD8JMyTg4aGDx6me+f_KG-VupuH2toS5KdXnd0BGqitjEkiQ@mail.gmail.com>
	<20131128110428.GA9590@riva.ucam.org>
	<20131128212017.792f998c@opensuse.site>
	<20131128180537.GA16321@riva.ucam.org>
	<20131129101726.71ae8206@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20131129101726.71ae8206@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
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
X-List-Received-Date: Fri, 29 Nov 2013 15:26:44 -0000

On Fri, Nov 29, 2013 at 10:17:26AM +0400, Andrey Borzenkov wrote:
> В Thu, 28 Nov 2013 18:05:37 +0000
> Colin Watson <cjwatson@ubuntu.com> пишет:
> > On Thu, Nov 28, 2013 at 09:20:17PM +0400, Andrey Borzenkov wrote:
> > > Not only. If you hit ESC it will not "wait for input according to
> > > GRUB_TIMEOUT" - it will stop displaying menu.
> > 
> > No, that's not true in my tests.  If you hit Escape while a hidden
> > timeout is active and GRUB_TIMEOUT is non-zero, it'll display the menu.
> 
> Oh, sorry for my English, I see where confusion is. I meant "it will
> display menu and stay there indefinitely". But documentation says "it
> will display the menu and wait for input according to `GRUB_TIMEOUT'"
> which is wrong because timeout is already canceled at this point.

Ah, I see what you mean, sorry, and thanks.  I've fixed that for the
next version of this patch.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

