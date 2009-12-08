Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHniV-0005Bp-QE
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 19:14:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHniT-00059e-JP
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:14:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHniP-000566-WB
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:14:09 -0500
Received: from [199.232.76.173] (port=38888 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHniP-00055s-JP
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:14:05 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:60281
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NHniP-00088r-JS
	for grub-devel@gnu.org; Mon, 07 Dec 2009 19:14:05 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 6D63228415527
	for <grub-devel@gnu.org>; Tue,  8 Dec 2009 01:14:04 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id E55F1EB4F8; Tue,  8 Dec 2009 00:14:14 +0000 (GMT)
Date: Tue, 8 Dec 2009 00:14:14 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091208001414.GA15511@pina.cat>
References: <20091207140923.GA6439@riva.ucam.org>
	<20091207201408.GA27276@pina.cat>
	<20091207205420.GI6439@riva.ucam.org>
	<20091207224630.GA31855@pina.cat>
	<20091208000033.GP6439@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091208000033.GP6439@riva.ucam.org>
User-Agent: Mutt/1.5.20 (2009-06-14)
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
X-List-Received-Date: Tue, 08 Dec 2009 00:14:09 -0000


Hi,

On Dec/08/2009, Colin Watson wrote:
> On Mon, Dec 07, 2009 at 10:46:30PM +0000, Carles Pina i Estany wrote:
> > Your patch conflicts with my one (Subject: gettext: grub_printf_ and N_)
> > but it's not a big problem. If you commit before I would adapt
> > my one, else I would adapt your one. 
> 
> Please go ahead with your patch after due discussion, and I'll adjust
> mine afterwards. It's too confusing to try to discuss both at the same
> time.

I just pushed my one since I understand that it's all right (using
grub_vprintf). And it's complementary with your one.

If you push your one (for which one I agree) I will adjust my pending
patches to follow the coding sytle.

Thanks,

-- 
Carles Pina i Estany
	http://pinux.info


