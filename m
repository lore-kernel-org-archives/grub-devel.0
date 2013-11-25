Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkzR5-0005fE-GK
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 11:54:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43907)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VkzQz-0005ez-Ac
	for grub-devel@gnu.org; Mon, 25 Nov 2013 11:54:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VkzQu-00025A-HB
	for grub-devel@gnu.org; Mon, 25 Nov 2013 11:54:53 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:44092
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VkzQu-00024s-BC
	for grub-devel@gnu.org; Mon, 25 Nov 2013 11:54:48 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1VkzQs-0004xO-Hu
	for grub-devel@gnu.org; Mon, 25 Nov 2013 16:54:46 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1VkzQr-0001XT-E1
	for grub-devel@gnu.org; Mon, 25 Nov 2013 16:54:45 +0000
Date: Mon, 25 Nov 2013 16:54:44 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: grub2 boot root-on-zfs errors
Message-ID: <20131125165444.GA5906@riva.ucam.org>
References: <CAPSTsktwAwCr+Oh05woU0sDUBkh_Z1eAph1gNUrnWeB965F=uA@mail.gmail.com>
	<528F0806.5000004@gmail.com> <20131122131652.GA19341@riva.ucam.org>
	<528F5C74.5080006@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <528F5C74.5080006@gmail.com>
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
X-List-Received-Date: Mon, 25 Nov 2013 16:54:58 -0000

On Fri, Nov 22, 2013 at 02:30:28PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 22.11.2013 14:16, Colin Watson wrote:
> > This will not be sufficient to build on GNU/Hurd (get_ofpathname isn't
> > directly relevant to that platform, but that function will be compiled
> > there anyway).  We need to avoid the use of PATH_MAX entirely, per:
> > 
> >   https://www.gnu.org/software/hurd/hurd/porting/guidelines.html
> 
> Sth like
> diff --git a/grub-core/osdep/unix/platform.c b/grub-core/osdep/unix/platform.c

Yes, that looks better to me.  Thanks.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

