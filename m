Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1El2qX-0000Gh-7g
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2005 06:24:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1El2qB-0000Fr-1l
	for grub-devel@gnu.org; Sat, 10 Dec 2005 06:24:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1El24Y-0006H0-Dr
	for grub-devel@gnu.org; Sat, 10 Dec 2005 05:35:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1El21a-0005kz-1k
	for grub-devel@gnu.org; Sat, 10 Dec 2005 05:32:19 -0500
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1El22u-0007Av-9j
	for grub-devel@gnu.org; Sat, 10 Dec 2005 05:33:41 -0500
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 0786B702F2
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 12:31:51 +0200 (EET)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 25201-10 for <grub-devel@gnu.org>;
	Sat, 10 Dec 2005 12:31:50 +0200 (EET)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id B05CF702DC
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 12:31:50 +0200 (EET)
Message-ID: <439AAE9A.3050504@nic.fi>
Date: Sat, 10 Dec 2005 12:31:54 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.4.1 (Windows/20051006)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <435B72E9.6070603@nic.fi>
	<200511181206.49374.okuji@enbug.org>	<43836C33.5090508@nic.fi>
	<200511252125.29459.okuji@enbug.org>	<4387AC45.20208@nic.fi>
	<20051126153624.3b4f486f@synapse>	<43891089.1050403@nic.fi>
	<87ek4lq4ak.fsf@xs4all.nl>
In-Reply-To: <87ek4lq4ak.fsf@xs4all.nl>
X-Enigmail-Version: 0.93.0.0
Content-Type: text/plain; charset=ISO-8859-1
X-Virus-Scanned: by lut.fi
Content-Transfer-Encoding: quoted-printable
Subject: Re: Video subsystem draft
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
X-List-Received-Date: Sat, 10 Dec 2005 11:24:44 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>=20
>> Vincent Pelletier wrote:
>>> By the way, I think we should start a discussion on the API common to
>>> all architectures for framebuffer handling.
>> Currently there is a terminal implementation that uses video subsystem
>> to render screen. So basicly in every arch there must be a video drive=
r
>> if you want graphical console.
>>
>> You can see my current idea how to use video driver in grub wiki:
>> http://grub.enbug.org/VideoSubsystem
>=20
> As I still can't log in on the wiki, I better reply here :-)
>=20
> First of all I'd like to see some double buffering feature.  Will that
> be somehow possible?  In that case we need functions like:
>=20
> - Switching to a buffer, making it visible.
> - Selecting which buffer is used for output.

Yes, double buffering is possible of course ;) It's not even hard one.
There are some issues that must be decided.

Most important one is, what you want to do with double buffer, do you
want access to actual pixel data? Should this access be hidden or
emulated. What happens when there are different graphics modes. Do we
need to implement pixel data conversion layer.

Or do you want only to hide some possible artifacts? Eg. having many
changes to whole screen per refresh cycle? Current idea was only draw to
screen when there is something new to draw.

Now if we assume that there will be double buffering then there is
problem where the actual data is stored. As we don't have fancy drivers
for each video card there, we must use provided features of VBE (or
similar interface).

In banked modes, switching the bank can be slow, and if we require that
double buffer is store on video memory, accessing (read&write) can be
slow. It could also limit some modes from user as there is no room for
double buffer. And worst case is here that some implementations of VBE
can be buggy in this case... Ever seen div by zero from video bios ;) ?

If we store this memory to host memory, then accessing it is fast, but
swapping the whole screen can be slow. We could of course implement some
dirty regions to optimize transfer time. Now if you want direct access
to frame buffer data (read&write) then who is responsible to make sure
pixel data is correct for the display? Do we need to convert pixel data
on transfer?

My idea was following in current implementation:
- Supply basic operations on video driver
- If there is complex graphics needed, use bitmap (it would have
transparency support)
- When bitmap is loaded, it would be converted to device compatible bitma=
p
- If there is a need to generate bitmap data, it should be done in
emulated pixel buffer (something like R8G8B8A8) and then converted to
device compatible bitmap.

Ps. I will answer rest of your questions later on, now I need to move on
elsewhere :)


