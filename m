Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqvW0-0008BF-1m
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 13:57:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqvVy-0008BA-2D
	for grub-devel@gnu.org; Sat, 10 Nov 2007 13:57:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqvVv-00087y-St
	for grub-devel@gnu.org; Sat, 10 Nov 2007 13:57:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqvVv-00087K-NU
	for grub-devel@gnu.org; Sat, 10 Nov 2007 13:57:03 -0500
Received: from pne-smtpout4-sn2.hy.skanova.net ([81.228.8.154])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1IqvVv-0007Hs-2s
	for grub-devel@gnu.org; Sat, 10 Nov 2007 13:57:03 -0500
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout4-sn2.hy.skanova.net
	(7.3.129) id 471A7B0C001234CD for grub-devel@gnu.org;
	Sat, 10 Nov 2007 19:56:43 +0100
Message-ID: <4735FE8A.4010507@nic.fi>
Date: Sat, 10 Nov 2007 20:55:06 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.6 (Windows/20070728)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4719265F.6090805@nic.fi> <87ve8aarb8.fsf@xs4all.nl>
In-Reply-To: <87ve8aarb8.fsf@xs4all.nl>
X-Enigmail-Version: 0.95.5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Layout testing for graphical menu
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
X-List-Received-Date: Sat, 10 Nov 2007 18:57:06 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>=20
> Hi,
>=20
>> I was hoping that someone else might stand-up but as there wasn't real=
ly
>> interest I made a draft. This is basically using Okuji's idea of using
>> CSS for specifying look. I made HTML page and example CSS filling
>> information. And of course it looks ugly as I didn't spent too much on
>> tuning it.
>=20
> Actually, I am still hoping you are interested in working on this! :-)
>=20
> What is the state of the current framebuffer support?  Are
> backgrounds, etc supported?

I think I have a local copy that supports backgrounds. I was kinda
waiting that new menu system would take over this. But I think new plan
would be to do several iterations on it... so I might commit improved
gfxterm that supports background (and is a bit faster, though needs more
memory). Next iteration would be to replace this functionality with
improved menu/themes. That version probably will not be backwards
compatible with first iteration, but I think we can live with that.


