Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7YRw-00056a-BT
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 15:31:32 -0400
Received: from [140.186.70.92] (port=54787 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7YRu-00056R-1d
	for grub-devel@gnu.org; Wed, 06 Apr 2011 15:31:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q7YRs-0001Mb-JG
	for grub-devel@gnu.org; Wed, 06 Apr 2011 15:31:29 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:53225)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q7YRs-0001Lx-Ev
	for grub-devel@gnu.org; Wed, 06 Apr 2011 15:31:28 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q7YRq-0002I3-If
	for grub-devel@gnu.org; Wed, 06 Apr 2011 19:31:26 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q7YRo-0003If-Al
	for grub-devel@gnu.org; Wed, 06 Apr 2011 20:31:24 +0100
Date: Wed, 6 Apr 2011 20:31:22 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20110406193122.GL9163@riva.ucam.org>
References: <1302008107.14852.20.camel@alexander> <4D9B6A7D.4090306@gmail.com>
	<1302031960.30533.7.camel@localhost> <4D9B7692.2020309@gmail.com>
	<20110405205306.GJ9163@riva.ucam.org> <4D9B8959.4090504@gmail.com>
	<1302103913.4698.4.camel@localhost> <4D9CAD80.3070107@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4D9CAD80.3070107@gmail.com>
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
X-List-Received-Date: Wed, 06 Apr 2011 19:31:31 -0000

On Wed, Apr 06, 2011 at 08:14:24PM +0200, Nicolas de Pesloüan wrote:
> a="`echo "$b"`"
>          ^ Is this quote closing the first one or opening a nested quote.

It nests.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

