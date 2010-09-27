Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0GJa-0007Xe-F2
	for mharc-grub-devel@gnu.org; Mon, 27 Sep 2010 12:12:30 -0400
Received: from [140.186.70.92] (port=51685 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0GJX-0007WQ-6Z
	for grub-devel@gnu.org; Mon, 27 Sep 2010 12:12:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0GJV-00079F-Qg
	for grub-devel@gnu.org; Mon, 27 Sep 2010 12:12:27 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:33857)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0GJV-00078v-MS
	for grub-devel@gnu.org; Mon, 27 Sep 2010 12:12:25 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1P0GJT-0000Xv-Fw
	for grub-devel@gnu.org; Mon, 27 Sep 2010 16:12:23 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1P0GJS-0006DP-00; Mon, 27 Sep 2010 17:12:22 +0100
Date: Mon, 27 Sep 2010 17:12:22 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100927161222.GM21862@riva.ucam.org>
References: <4C9E5AA3.4030109@gmail.com> <4CA0B3F4.9090607@cfl.rr.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4CA0B3F4.9090607@cfl.rr.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFT] Reed-Solomon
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
X-List-Received-Date: Mon, 27 Sep 2010 16:12:28 -0000

On Mon, Sep 27, 2010 at 11:10:44AM -0400, Phillip Susi wrote:
> On 9/25/2010 4:25 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> > Hello, all. I've just finished Reed-Solomon and pushedit to
> > branches/solomon. About 8 sectors (including MBR) aren't protected by
> > Reed-Solomon. Obviously it can be improved but that would be for post-1.99
> 
> So you are adding bit error detection and correction to the boot loader?
>  You realize that the hard disk already does reed-solomon right?  So a
> second layer of it doesn't seem to have much point.

You're missing context.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

