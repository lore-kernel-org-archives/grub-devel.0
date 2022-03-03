Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPvLm-0000cc-Qq
	for mharc-grub-devel@gnu.org; Thu, 03 Mar 2022 18:59:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44908)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy@strugglers.net>)
 id 1nPvLk-0000Xi-T3
 for grub-devel@gnu.org; Thu, 03 Mar 2022 18:59:13 -0500
Received: from use.bitfolk.com ([85.119.80.223]:47609 helo=mail.bitfolk.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy@strugglers.net>)
 id 1nPvLi-0004L4-Qh
 for grub-devel@gnu.org; Thu, 03 Mar 2022 18:59:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitfolk.com
 ; s=alpha;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:
 Subject:To:From:Date:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=dP0shSl7Mvxr6By6MpKGjGc2MMSSQ8KMgRKh7Aiqm08=; b=wlukjvmkQB6zCi4pGU6XqW6c8s
 swvFeFw1LX8BnmcxvLaA5zs60ee8kAK1TdGW6WPr+IJ02iGWMn2nLRowLAo/W543p5wqO5lw/fMHh
 8efoU5FVff5cBfgITRc+jPKvCHRfPGHI6Lts5pq69zM8Hm37y9ieu0MMHVoDfzeI4GhE+CzqjqPI5
 Dk0k8e7H3vYa1Vew3WPjcy5666HA04CM0VjrvLjUOyW/gxf/hl3UPIovZ6K2Uxhr+lxNPwKlA6Hp+
 34rMTy+txdIHqe7Q4GoMjJD0MaVfs31B8gGCQffdjdZtpYDQgGgP3UttexDIAjwpACqAQIIZ5+5eZ
 7S4PKYTg==;
Received: from andy by mail.bitfolk.com with local (Exim 4.89)
 (envelope-from <andy@strugglers.net>) id 1nPvKx-0006ER-TZ
 for grub-devel@gnu.org; Thu, 03 Mar 2022 23:58:23 +0000
Date: Thu, 3 Mar 2022 23:58:23 +0000
From: Andy Smith <andy@strugglers.net>
To: grub-devel@gnu.org
Subject: Re: Load grub from grub (XEN-PVH)
Message-ID: <20220303235823.fy7xtxudkya37eou@bitfolk.com>
References: <em0e3c77cb-ae37-4824-98a8-203662721183@desktop-19ukaum>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <em0e3c77cb-ae37-4824-98a8-203662721183@desktop-19ukaum>
OpenPGP: id=BF15490B; url=http://strugglers.net/~andy/pubkey.asc
X-URL: http://strugglers.net/wiki/User:Andy
User-Agent: NeoMutt/20170113 (1.7.2)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: andy@strugglers.net
X-SA-Exim-Scanned: No (on mail.bitfolk.com); SAEximRunCond expanded to false
Received-SPF: none client-ip=85.119.80.223; envelope-from=andy@strugglers.net;
 helo=mail.bitfolk.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 03 Mar 2022 23:59:13 -0000

Hi Shaun,

On Thu, Mar 03, 2022 at 08:59:17PM +0000, Shaun Reitan wrote:
> if I try to use a distro like CentOS 8 I run into problems because
> they look to have patched in something called blscfg and what ends
> up happening is I get the error /boot/grub/i386-xen_pvh/blscfg.mod
> not found.

I have worked around this at the moment by doing:

echo "GRUB_ENABLE_BLSCFG=false" >> /etc/default/grub

in the CentOS guest, which disables that feature and ends up
producing a grub.cfg that upstream GRUB understands.

> I'm curious if there is a way to build a grub2 PVH image that would load
> grub2, it's config and modules from the disk?

I think that should be doable but I don't know exactly how to build
that image right now. The Debian package of grub-xen-host gives the
file /usr/lib/grub-xen/grub-i386-xen_pvh.bin (amongst others). If
you install that package in a Debian guest are you able to load it
with a (dom0) grub.cfg like

if search -s -f /usr/lib/grub-xen/grub-i386-xen_pvh.bin ; then
  menuentry "Load PVH GRUB from guest /usr/lib/grub-xen/grub-i386-xen_pvh.bin" {
    search -s -f /usr/lib/grub-xen/grub-i386-xen_pvh.bin
    echo "Booting (${root})/usr/lib/grub-xen/grub-i386-xen_pvh.bin..."
    multiboot /usr/lib/grub-xen/grub-i386-xen_pvh.bin
    boot
  }
fi

If that works then I'm assuming there is no such package in CentOS
that provides grub-i386-xen_pvh.bin so you'll have to make a package
yourself for installation in guests. You probably already know how
to do that since you've done it for your dom0, but if not, it is not
too difficult.

I have only ever tried the PV version of the above and that worked,
but there is no interest amongst my users in running their own grub
binary so I haven't tried it again in years and haven't updated it
for PVH, which is now my default. CentOS and Fedora switching to
blscfg before upstream GRUB has the feature is irritating but as
long as it can be disabled I will do that.

Cheers,
Andy

