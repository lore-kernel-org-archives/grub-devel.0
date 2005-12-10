Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ElCCY-0001Ir-BZ
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2005 16:24:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ElCCW-0001H4-KS
	for grub-devel@gnu.org; Sat, 10 Dec 2005 16:24:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ElCCW-0001Ge-0n
	for grub-devel@gnu.org; Sat, 10 Dec 2005 16:24:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ElCCV-0001GT-TF
	for grub-devel@gnu.org; Sat, 10 Dec 2005 16:24:15 -0500
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ElCDw-0003h6-Dv
	for grub-devel@gnu.org; Sat, 10 Dec 2005 16:25:44 -0500
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id D2FC370209
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 23:23:48 +0200 (EET)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 29558-02 for <grub-devel@gnu.org>;
	Sat, 10 Dec 2005 23:23:48 +0200 (EET)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 7DF267011C
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 23:23:48 +0200 (EET)
Message-ID: <439B4769.2000401@nic.fi>
Date: Sat, 10 Dec 2005 23:23:53 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.4.1 (Windows/20051006)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <435B72E9.6070603@nic.fi>
	<200511181206.49374.okuji@enbug.org>	<43836C33.5090508@nic.fi>
	<200511252125.29459.okuji@enbug.org>	<4387AC45.20208@nic.fi>
	<20051126153624.3b4f486f@synapse>	<43891089.1050403@nic.fi>
	<87ek4lq4ak.fsf@xs4all.nl>	<439AAE9A.3050504@nic.fi>
	<877jacmzsu.fsf@xs4all.nl>
In-Reply-To: <877jacmzsu.fsf@xs4all.nl>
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
X-List-Received-Date: Sat, 10 Dec 2005 21:24:16 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>=20
>>> First of all I'd like to see some double buffering feature.  Will tha=
t
>>> be somehow possible?  In that case we need functions like:
>>>
>>> - Switching to a buffer, making it visible.
>>> - Selecting which buffer is used for output.
>> Yes, double buffering is possible of course ;) It's not even hard one.
>> There are some issues that must be decided.
>>
>> Most important one is, what you want to do with double buffer, do you
>> want access to actual pixel data? Should this access be hidden or
>> emulated. What happens when there are different graphics modes. Do we
>> need to implement pixel data conversion layer.
>>
>> Or do you want only to hide some possible artifacts? Eg. having many
>> changes to whole screen per refresh cycle? Current idea was only draw =
to
>> screen when there is something new to draw.
>=20
> Right, but in that case you can draw to another buffer and just
> switch.  Usually that switch changing a pointer or offset in a
> register of your video card.

Offset in video card might not be accessible. With VBE it is hidden from
coder and there is optional function to setup screen starting position.

>> Now if we assume that there will be double buffering then there is
>> problem where the actual data is stored. As we don't have fancy driver=
s
>> for each video card there, we must use provided features of VBE (or
>> similar interface).
>=20
> If double buffering is not available we have to make a copy of the
> buffer to the video memory.

Ok.

>> In banked modes, switching the bank can be slow, and if we require tha=
t
>> double buffer is store on video memory, accessing (read&write) can be
>> slow. It could also limit some modes from user as there is no room for
>> double buffer. And worst case is here that some implementations of VBE
>> can be buggy in this case... Ever seen div by zero from video bios ;) =
?
>=20
> AFAIK you can access all video memory from protected mode without bank
> switching.  Please correct me if I am wrong.  Anyways, we can always
> implement double buffering in software or make it optional or so.

Only when there is complete frame buffer available. It's not case with
banked only video cards :). Fortunely those are starting to be rare, but
there are some still left. I noticed that someone added to TODO list (in
wiki) to support banked modes in VBE, there might be a reason for this.

Oh btw. That crashing thing was when setting up frame buffer dimensions
(and it failed quite badly). And this is needed when supporting hardware
double buffering.

But we can emulate this in software to ease it out as you suggested.

>> If we store this memory to host memory, then accessing it is fast, but
>> swapping the whole screen can be slow. We could of course implement so=
me
>> dirty regions to optimize transfer time. Now if you want direct access
>> to frame buffer data (read&write) then who is responsible to make sure
>> pixel data is correct for the display? Do we need to convert pixel dat=
a
>> on transfer?
>=20
> In that case the pixel data should be correct for the display so it
> can be directly copied.

Ok.

> Anyways, if the hardware is capable of doing double buffer, I would
> prefer that to avoid flickering.  It could be optional or so.  But it
> would be nice if the option is there.

I think this must be standard feature from coders point of view.
Otherwise there might be mistakes on handling it correctly.

>> My idea was following in current implementation:
>> - Supply basic operations on video driver
>> - If there is complex graphics needed, use bitmap (it would have
>> transparency support)
>=20
> How would it support transparency?

Using "alpha" component of the colors in bitmap. If it is zero, it is
completely transparent (no need to draw a thing), if it would be 255 it
is completely opaque. And between those, it would require some calculatio=
n.



