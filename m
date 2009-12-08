Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHnVR-0008Hr-AR
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 19:00:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHnVP-0008GU-Gv
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:00:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHnVL-0008EJ-R6
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:00:39 -0500
Received: from [199.232.76.173] (port=56296 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHnVL-0008EC-Jy
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:00:35 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:32850)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHnVL-0006Yi-FS
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:00:35 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHnVK-0003JI-J9
	for grub-devel@gnu.org; Tue, 08 Dec 2009 00:00:34 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NHnVK-0003AN-00; Tue, 08 Dec 2009 00:00:34 +0000
Date: Tue, 8 Dec 2009 00:00:34 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091208000033.GP6439@riva.ucam.org>
References: <20091207140923.GA6439@riva.ucam.org>
	<20091207201408.GA27276@pina.cat>
	<20091207205420.GI6439@riva.ucam.org>
	<20091207224630.GA31855@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091207224630.GA31855@pina.cat>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Build failures on Ubuntu due to gettext
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Dec 2009 00:00:39 -0000

On Mon, Dec 07, 2009 at 10:46:30PM +0000, Carles Pina i Estany wrote:
> Your patch conflicts with my one (Subject: gettext: grub_printf_ and N_)
> but it's not a big problem. If you commit before I would adapt
> my one, else I would adapt your one. 

Please go ahead with your patch after due discussion, and I'll adjust
mine afterwards. It's too confusing to try to discuss both at the same
time.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


