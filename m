Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KAo5s-000818-Vt
	for mharc-grub-devel@gnu.org; Mon, 23 Jun 2008 11:36:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KAo5r-00080I-JZ
	for grub-devel@gnu.org; Mon, 23 Jun 2008 11:36:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KAo5q-0007z6-2N
	for grub-devel@gnu.org; Mon, 23 Jun 2008 11:36:35 -0400
Received: from [199.232.76.173] (port=45483 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KAo5p-0007ym-Pv
	for grub-devel@gnu.org; Mon, 23 Jun 2008 11:36:33 -0400
Received: from gateway04.websitewelcome.com ([67.18.125.4]:54910)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KAo5p-0006Uk-Rf
	for grub-devel@gnu.org; Mon, 23 Jun 2008 11:36:34 -0400
Received: (qmail 15121 invoked from network); 23 Jun 2008 15:41:41 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway04.websitewelcome.com with SMTP; 23 Jun 2008 15:41:41 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:54052
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1KAo5m-0002bk-BH
	for grub-devel@gnu.org; Mon, 23 Jun 2008 10:36:30 -0500
Date: Mon, 23 Jun 2008 08:36:30 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080623083630.6e51715b@gibibit.com>
In-Reply-To: <ca0f59980806230825p41215aaan3f0c29902749fec@mail.gmail.com>
References: <20080623063655.068e5154@gibibit.com>
	<ca0f59980806230715j50ff5f74g98be375e089d8016@mail.gmail.com>
	<485FBDBD.1070003@nic.fi>
	<ca0f59980806230825p41215aaan3f0c29902749fec@mail.gmail.com>
X-Mailer: Claws Mail 3.4.0 (GTK+ 2.12.10; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: DEFLATE compression
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Jun 2008 15:36:36 -0000

On Mon, 23 Jun 2008 23:25:13 +0800
Bean <bean123ch@gmail.com> wrote:

> On Mon, Jun 23, 2008 at 11:14 PM, Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac=
@nic.fi>
> wrote:
> > Hi Bean,
> >
> > Can you check the interface as you have previously worked with it?
> > This would free Colin to work on more important aspects.
>=20
> Hi,
>=20
> Ok. But I have other things to fix at the moment, is this urgent ?

It is not urgent.  I will defer implementing font compression until a
later date, as it is not critical to the design or functionality: it is
merely a nice optimization.

Thanks,
Colin


