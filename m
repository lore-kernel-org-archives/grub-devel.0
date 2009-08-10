Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaVbX-0004Ft-58
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 10:12:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaVbT-0004Dp-UT
	for grub-devel@gnu.org; Mon, 10 Aug 2009 10:12:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaVbM-0004Ba-JO
	for grub-devel@gnu.org; Mon, 10 Aug 2009 10:11:57 -0400
Received: from [199.232.76.173] (port=51046 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaVbM-0004BL-2l
	for grub-devel@gnu.org; Mon, 10 Aug 2009 10:11:52 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:45518)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaVbL-00010R-J1
	for grub-devel@gnu.org; Mon, 10 Aug 2009 10:11:51 -0400
Received: by bwz22 with SMTP id 22so2842247bwz.42
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 07:11:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fB78tmEs6eVexfWAttY9ZzkGWMgqAWBnpSC1UUPU2v8=;
	b=B77i5a1Qz00Fa64n/5EneWFYbEC3e/udmrsjEb+61TOynKLBhbBdEmQ19uf8CxzS0i
	sApHog0PwbGdyWutN9vsHkdY05W5enAc8ZL+B3ousP9kI5x3BwDkb/p/cPuz2L1H39EB
	71tNRNfs4C8IfRsnI40io6Pd7908LB3vhC4/k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=H7TwqeUuu144RqtzYbUuhsr16LWo+VS+/7he4X4j9U5b8leaeKgnCyrnb9wsihItRy
	N/xhyet39rIo8M7udHBEEIL52t1SzIOKRzGPSl1RJWArkK9Ma9polGCzg66a3nNPxhez
	NhmLDCxhMtavBgMGTPF3x3+APkQzDurqv3WjI=
MIME-Version: 1.0
Received: by 10.204.61.137 with SMTP id t9mr6006199bkh.204.1249913510732; Mon, 
	10 Aug 2009 07:11:50 -0700 (PDT)
In-Reply-To: <a5d587fb0908100634v4932c3d1s9e4f061845f16dce@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090801150118.GB23133@thorin>
	<d7ead6de0908010810j2f3e08d7w799b1e3f8a2e41ec@mail.gmail.com>
	<d7ead6de0908010903h6d541ee6o9676cafc85d155ce@mail.gmail.com>
	<d7ead6de0908021501ua94438ayef06861e930b5817@mail.gmail.com>
	<a5d587fb0908090455m6b8ccab1i72dcfba681b64150@mail.gmail.com>
	<d7ead6de0908100536o1755c775ra6d6e3d456f524d6@mail.gmail.com>
	<a5d587fb0908100634v4932c3d1s9e4f061845f16dce@mail.gmail.com>
Date: Mon, 10 Aug 2009 16:11:50 +0200
Message-ID: <d7ead6de0908100711i1bf09dbai6e120ca122f8e3bd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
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
X-List-Received-Date: Mon, 10 Aug 2009 14:12:01 -0000

>
>
> 2009/8/10 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>>>
>>> As I understand it the code checks the bounds against the active
>>> videomode and then sets the viewport on the active render target.
>>> Since the active render target can be arbitrarily set by the user (to,
>>> say an offscreen bitmap for rendering the terminal text) I do not see
>>> how these two parts match.
>> Well this code was already there before my patch. I just restructured
>> it. It basically requires viewport to be legal. For offscreen
>
> If the code works the way described above than it requires the
> viewport to be inside the videomode bounds for any render target for
> which viewport is set, including offscreen targets. This is not what
> legal veiwport is about.
>
> If it was broken to start with then it should be perhaps fixed in a
> separate patch before the split.
>
Nothing is broken here. Just we don't use the things like setting
viewport outside the real screen. For offscreen rendering use
grub_video_create_render_target and then blit it later on. I like this
way. Unlike setting viewport to invisible coordinates it's clean and
doesn't create any issues if two parts of code decide to use the same
invisible offset. If you want us to consider to change this way of
doing you need to provide a useful testcase. Just tearing downing
existing, working and tested code without benefit isn't good.

> I can try to put together a patch that fixes this. It is not unrelated
> to the fb split, though. The driver code messes with the wrong
> structure here because it tries to do what should be done at the fb
> level.
Retrieving framebuffer address and parameters has to be done in
driver. Using any special functions to encapsulate this information
just leads to more calls and troubles for double buffering. The design
of video_fb.c is that it does only what it's explicitly asked to do
and doesn't try to be complete driver
>> It isn't. If you read the code you'll see that video_render_target is
>> anonymous structure except in drivers.
>
> Yes, but the driver that uses the fb library to handle rendering need
> not touch the render target.
Why not? It just passes parameters to values this way
> That's the point here. There are two places in the driver that work
> with render targets but the code was not moved to video_fb.
>
> One is the filling out of the render target structure, the other is
> the bounds checking for viewport.
Both pieces of code check against the current mode. It's just because
vbe does most of job for us that this code is a bunch of assignments
but it may be more complex. I don't see what your problem with filling
render target about screen parameters is
> What I want to do here is the split to be exactly at the natural spot
> - video_fb works with render targets, everything outside of there uses
> them as opaque structures.
>
Then you pass video mode info which is just a screen render target
>
> If other drivers used different (accelerated) rendering methods but
> implemented only some of the rendering functions then sharing of the
> framebuffer might be possible by using two render targets - one for
> the accelerated operations, the other for video_fb operations.
Actually this is another point why driver should be able to manipulate
framebuffer render targets. If you use acceleration then you may have
something different than a normal framebuffer. Trying to use
framebuffer on a screen as whole will cause strange effects. The
driver may however ask video_fb to do operations on some parts of
screen which are framebuffers even when the whole screen isn't. In
this case it's the responsibility of driver to determine which
accelerated render target corresponds to which framebuffer render
target
>
>> As for moving data from video info to render target the problem is
>> that video_fb can't be aware about the structures used by drivers. and
>> so I see no way around it
>
> I do not want to move any data here.
Well it's exactly what you ask.
>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


