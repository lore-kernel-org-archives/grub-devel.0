Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7Bxx-00086O-IE
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 15:31:05 -0400
Received: from [140.186.70.92] (port=33836 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7Bxv-00081d-6M
	for grub-devel@gnu.org; Tue, 05 Apr 2011 15:31:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q7Bxu-0005EM-35
	for grub-devel@gnu.org; Tue, 05 Apr 2011 15:31:03 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:34444)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q7Bxt-0005E5-Uq
	for grub-devel@gnu.org; Tue, 05 Apr 2011 15:31:02 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q7Bxr-0005uW-BI
	for grub-devel@gnu.org; Tue, 05 Apr 2011 19:31:00 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q7Bxi-00025q-Ue
	for grub-devel@gnu.org; Tue, 05 Apr 2011 20:30:50 +0100
Date: Tue, 5 Apr 2011 20:30:50 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20110405193050.GH9163@riva.ucam.org>
References: <1302008107.14852.20.camel@alexander> <4D9B6A7D.4090306@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4D9B6A7D.4090306@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.140
Subject: Re: [PATCH] add proper variable quoting to grub-mkconfig_lib
 (Debian bug #612417)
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
X-List-Received-Date: Tue, 05 Apr 2011 19:31:04 -0000

On Tue, Apr 05, 2011 at 09:16:13PM +0200, Nicolas de Pesloüan wrote:
> Why do you use construct like "${x}" instead of "$x"?

There's a fair bit of this in existing GRUB code.  I agree it's fairly
pointless, but in general it's best for patches to follow local style.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

