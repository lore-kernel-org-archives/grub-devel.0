Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaV1h-0005BH-HQ
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 09:35:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaV1f-0005A5-Gj
	for grub-devel@gnu.org; Mon, 10 Aug 2009 09:34:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaV1e-00059j-Lh
	for grub-devel@gnu.org; Mon, 10 Aug 2009 09:34:59 -0400
Received: from [199.232.76.173] (port=59901 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaV1e-00059X-20
	for grub-devel@gnu.org; Mon, 10 Aug 2009 09:34:58 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:24578)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MaV1c-0003Ry-RU
	for grub-devel@gnu.org; Mon, 10 Aug 2009 09:34:57 -0400
Received: by fg-out-1718.google.com with SMTP id l27so407160fgb.7
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 06:34:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=96mcJmCo11+4j1J3WHW/PE4R3VW6cplJ7J6s/HO4rEI=;
	b=hy1tMp4CS+Om59j6HKetfl8IL65ZrNVk6YCf5IexGVf1mDfXJ/V+Y/Y703BONehmsr
	AyhJJye0y8LC596EHRtFRnsr70AZHaoDYcUtGW3g3cd+EAJClO76o1OSR0cYM3qv3jSa
	O619WAJvvsYfCtS7BdG+b/ob9xvFQazp6vmLc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=PTS1A6+J2FiulEpiTkfx/gnuTMwdfk7kGOgtecpksvRO9spzvfRwdf6C98C3RkCxdZ
	oFpT+FvOqpXD/JdRqzb5e3Fe+wj/XI/JxXuX7bKUKpqBahkWVIvUu+JY/D6fhTQ29Nqf
	WRkesC+AHtpElRX9gRLT6jd4yLwhL+WTHc03k=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.81.12 with SMTP id e12mr1293108fgb.0.1249911295046; Mon, 10 
	Aug 2009 06:34:55 -0700 (PDT)
In-Reply-To: <d7ead6de0908100536o1755c775ra6d6e3d456f524d6@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090801150118.GB23133@thorin>
	<d7ead6de0908010810j2f3e08d7w799b1e3f8a2e41ec@mail.gmail.com>
	<d7ead6de0908010903h6d541ee6o9676cafc85d155ce@mail.gmail.com>
	<d7ead6de0908021501ua94438ayef06861e930b5817@mail.gmail.com>
	<a5d587fb0908090455m6b8ccab1i72dcfba681b64150@mail.gmail.com>
	<d7ead6de0908100536o1755c775ra6d6e3d456f524d6@mail.gmail.com>
Date: Mon, 10 Aug 2009 15:34:54 +0200
X-Google-Sender-Auth: d6a097fe106b6dfc
Message-ID: <a5d587fb0908100634v4932c3d1s9e4f061845f16dce@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Mon, 10 Aug 2009 13:35:00 -0000

2009/8/10 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Sun, Aug 9, 2009 at 1:55 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
>> Hello,
>>
>> both in the previous complete patch and Vladimir's git repository
>> introduce a grub_video_rect_t type.
> This is from Collin's double buffering patch.

OK, let's drop rectangles from here.


2009/8/10 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>>
>> As I understand it the code checks the bounds against the active
>> videomode and then sets the viewport on the active render target.
>> Since the active render target can be arbitrarily set by the user (to,
>> say an offscreen bitmap for rendering the terminal text) I do not see
>> how these two parts match.
> Well this code was already there before my patch. I just restructured
> it. It basically requires viewport to be legal. For offscreen

If the code works the way described above than it requires the
viewport to be inside the videomode bounds for any render target for
which viewport is set, including offscreen targets. This is not what
legal veiwport is about.

If it was broken to start with then it should be perhaps fixed in a
separate patch before the split.

> rendering use allocate_render_target
> In my patch I tried not to modify the behaviour as far as possible.
> Your comments about improving the design are welcome but could you
> start a separate thread? If an improvement that you propose is small
> in code send a patch together with proposal - it allows to speak about
> something that is here rather something that could be. If it's bigger
> then discuss before implementing, perhaps send a small pseudo-patch
> which shows how it will be implemented. Pseudo patches don't have to
> work but are just for discussion.

I can try to put together a patch that fixes this. It is not unrelated
to the fb split, though. The driver code messes with the wrong
structure here because it tries to do what should be done at the fb
level.


2009/8/10 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Sun, Aug 9, 2009 at 1:55 PM, Michal Suchanek<hramrach@centrum.cz> wrote:

>> The other thing that bothers me is that the video drivers fill in the
>> render target structure during video initialization.
>>
>> In my view the render target structure should not be public.
> It isn't. If you read the code you'll see that video_render_target is
> anonymous structure except in drivers.

Yes, but the driver that uses the fb library to handle rendering need
not touch the render target.

>> The video
>> driver should fill in the video mode structure and then call a
>> function that fills in render target based on video mode and video
>> data (framebuffer memory). This code is currently replicated
>> needlessly in the vbe and sdl drivers.
> I split on the most natural spot I found - render targets. Everything
> that works with render targets is moved to video_fb. Perhaps it's not

That's the point here. There are two places in the driver that work
with render targets but the code was not moved to video_fb.

One is the filling out of the render target structure, the other is
the bounds checking for viewport.

> the best spot but cutting at natural function ensures drivers won't
> have to undo something video_fb does. In future if drivers share code
> which can be moved to vide_fb then I'm ok with it but I prefer to see
> more real drivers first before fine-tuning split limit especially away
> fro ma natural spot

What I want to do here is the split to be exactly at the natural spot
- video_fb works with render targets, everything outside of there uses
them as opaque structures.

If other drivers used different (accelerated) rendering methods but
implemented only some of the rendering functions then sharing of the
framebuffer might be possible by using two render targets - one for
the accelerated operations, the other for video_fb operations. Making
that work with things like doublebufferenig might be somewhat
challenging, though.

> As for moving data from video info to render target the problem is
> that video_fb can't be aware about the structures used by drivers. and
> so I see no way around it

I do not want to move any data here.

Thanks

Michal


