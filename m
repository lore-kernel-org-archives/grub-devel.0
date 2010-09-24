Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oz4I1-0002Pf-8I
	for mharc-grub-devel@gnu.org; Fri, 24 Sep 2010 05:09:57 -0400
Received: from [140.186.70.92] (port=54288 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oz4Hu-0002PK-CN
	for grub-devel@gnu.org; Fri, 24 Sep 2010 05:09:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oz4Ht-0000K6-66
	for grub-devel@gnu.org; Fri, 24 Sep 2010 05:09:50 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:37604)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oz4Ht-0000Jq-1Q
	for grub-devel@gnu.org; Fri, 24 Sep 2010 05:09:49 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oz4Hr-0008GG-Ek
	for grub-devel@gnu.org; Fri, 24 Sep 2010 09:09:47 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Oz4Hq-0002dP-00; Fri, 24 Sep 2010 10:09:46 +0100
Date: Fri, 24 Sep 2010 10:09:46 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100924090946.GD21862@riva.ucam.org>
References: <20100921183525.GP21862@riva.ucam.org>
	<20100923130819.GV21862@riva.ucam.org> <4C9B65F1.10909@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4C9B65F1.10909@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Re-enable grub-extras
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 24 Sep 2010 09:09:54 -0000

On Thu, Sep 23, 2010 at 04:36:33PM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Go ahead for both trunk and extras

Thanks.  I've committed all this now.  Note that this means that
grub-extras is no longer compatible with 1.98; there were some modules
where the contortions required to do that would have been too
complicated, such as lua where some of the interfaces it was using in
GRUB proper changed.  I hope this doesn't inconvenience anyone too much
(I know Robert has been hacking on the zfs module quite a bit), but it
doesn't seem too unreasonable given that 1.99 is close to release.  If
you need 1.98-compatible code, I suggest either using the 1.98 tag in
each module, or making a branch.

The grubinst question remains slightly open; rough consensus on IRC
seems to be to rename it to grub-mkntldrimg and install it, but I
haven't got round to this yet.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

