Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BI0rf-0004k5-75
	for mharc-grub-devel@gnu.org; Mon, 26 Apr 2004 03:49:19 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BI0rV-0004gH-MD
	for grub-devel@gnu.org; Mon, 26 Apr 2004 03:49:09 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BI0qx-0004Wz-Us
	for grub-devel@gnu.org; Mon, 26 Apr 2004 03:49:07 -0400
Received: from [212.123.84.91] (helo=mail-relay-1.tiscali.it)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1BI0qx-0004Ws-Gj
	for grub-devel@gnu.org; Mon, 26 Apr 2004 03:48:35 -0400
Received: from localhost (82.84.233.246) by mail-relay-1.tiscali.it (7.0.027)
	id 408C8F6A00002F66 for grub-devel@gnu.org;
	Mon, 26 Apr 2004 09:48:35 +0200
Date: Mon, 26 Apr 2004 09:48:21 +0200
From: Daniele Bellucci <belch@linux.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040426074821.GA2298@charlie.minidns.net>
References: <Pine.LNX.4.58.0404252247270.6024@firda.uninett.no>
Mime-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <Pine.LNX.4.58.0404252247270.6024@firda.uninett.no>
Content-Transfer-Encoding: Quoted-Printable
Subject: Re: simple telnet/ssh frontend?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 26 Apr 2004 07:49:16 -0000


On Sun, Apr 25, 2004 at 10:51:12PM +0200, Kolbj=F8rn Barmen wrote:
|
|Hello,
|
|I'm quite fresh to this list, and I'm just curious...
|
|Are there any plans to integrate a tiny telnet (or better yet, ssh)
|service into grub? Would be very handy for boot manipulation of remote
|machines (along with the serial console support)  :)

At the moment we only have a netpoll based UDP stack .. no TCP ..
btw, it would be fine to have a netconsole over UDP


--=20

[Daniele]


