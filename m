Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Et490-0003Go-8p
	for mharc-grub-devel@gnu.org; Sun, 01 Jan 2006 09:25:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Et48x-0003GF-99
	for grub-devel@gnu.org; Sun, 01 Jan 2006 09:25:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Et48t-0003Fq-Q1
	for grub-devel@gnu.org; Sun, 01 Jan 2006 09:25:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Et48s-0003Fk-Cp
	for grub-devel@gnu.org; Sun, 01 Jan 2006 09:25:02 -0500
Received: from [81.228.8.164] (helo=pne-smtpout2-sn2.hy.skanova.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Et49l-0008Gx-3q
	for grub-devel@gnu.org; Sun, 01 Jan 2006 09:25:57 -0500
Received: from [80.222.173.234] (80.222.173.234) by
	pne-smtpout2-sn2.hy.skanova.net (7.2.069.1)
	id 43B3E4A60008AC82 for grub-devel@gnu.org;
	Sun, 1 Jan 2006 15:23:22 +0100
Message-ID: <43B7E601.8020209@nic.fi>
Date: Sun, 01 Jan 2006 16:24:01 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.5 (Windows/20051201)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <43B5E16A.8090505@nic.fi> <877j9lb4zg.fsf@xs4all.nl>
In-Reply-To: <877j9lb4zg.fsf@xs4all.nl>
X-Enigmail-Version: 0.93.2.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
Subject: Re: Update on video subsystem draft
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
X-List-Received-Date: Sun, 01 Jan 2006 14:25:08 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>> I have made some updates to wiki . Changed some parameters from
>> grub_[u]int32_t to standard C types ([unsigned] int). Added functions
>> used to manage and use render targets.
>=20
> Nice.  I am not really sure what a render target exactly is.  It would
> be really nice if this could be added to the documentation.

I will write short terminology chapter shortly containing that term.

>> Here is the URL there:
>> http://grub.enbug.org/VideoSubsystem
>=20
> Nice.  I can change some of the coding style so it matches the GCS if
> you do not mind.  I am not at home now, I'll do that when I am back
> home.

No, not at all. Please tell me what are your changes so I can improve my
knowledge of how to use GCS. (As I tried to follow that ;))

>> There is currently some issues with videoterm, screen is only rendered
>> when terminal refresh is called. Actually I would like to get more
>> information what each terminal function is supposed to do and how they
>> should be used. At the moment you have to blindly write commands at th=
is
>> point as command line is not refreshed all the time :).
>=20
> Right, and this behavior should not be changed.  This approach
> drastically improves performance for some terminal, I think the same
> is true for the frame buffer, right?

Yep, refreshing the whole screen is slow process. There must be a way to
render only certain sections of screen. There are currently some
"limitations" for this but still doable. I need to think more and then
decide whether API's should change or just to use currently available
method.

>> I would like to have some feedback on following areas:
>> - Is there all needed video API's present? If not give a description
>> what functionality is required and let's see where that should be
>> implemented.
>=20
> I'll look over it Monday, but it looks that way for now.  If we miss
> something we can always add it, but it is easier to do that now, of
> course.
>=20
>> - You are of course free to provide optimization ideas. At this point =
I
>> have only considered dirty regions.
>=20
> Ok.
>=20
>> - What would be a good way to debug code like this :)... I have VMware
>> running here and could use one of it's devices to get debug messages b=
ut
>=20
> For a GNU project VMWare is absolutely not an option.  You are of
> course free to do whatever you like, but it is not something that can
> be documented.

Well I don't even run a Linux natively on this system :). I use VMware a
lot for different things on this system, so for me it is natural to also
develop grub2 on this configuration.

But there are open source systems like bochs and others that might
support also virtual serial ports/nic's or so that can also be used on
VMware. Serial debugging could be a nice feature.

May I ask why that cannot be documented? Of course I can provide this
information on my own website if required.


