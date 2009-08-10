Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaWVz-0005dW-0t
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaWVs-0005as-ML
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaWVp-0005Yn-1U
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:16 -0400
Received: from [199.232.76.173] (port=52746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaWVo-0005Yf-GP
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:12 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:61121)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaWVn-0005H0-UL
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:12 -0400
Received: by fxm1 with SMTP id 1so2359427fxm.31
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 08:10:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IzUHNpJYWgMstXyGOv3JtBur6XZzlhaJmZcOAzAU+7o=;
	b=PCKFwVeWeKvsm6vQ69xkFvyn9e06Om30XcN7x9eVvTLyy+ryIFjkeXp71QwUM7LFrX
	5jiAPXXtFl9oQXCW/aczmEJXjKgc/GJN6q7BuuskrEkuSF0JxxxSf0GPSCKIYGfGEbLQ
	7bOpSbTzPDol35KrlYLAI8dLBJk9/AyAfv7Xo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KWsK/ZsL9TgH8cF19mb3dxvbTgjLxVEHJzaGA0/0QmwQMOvGL9JfJGVwyGPs3ucF2a
	w/K5o/6PppvhAk5t3MYr7vx4hi1CdxwfQx7PavG+YnYNEVJN9udPfHiLK93PxHN7leL3
	SrJ/4NQo4VR0JqM/adOvdzStwLyUk2J7K2rlc=
MIME-Version: 1.0
Received: by 10.204.65.16 with SMTP id g16mr6119580bki.37.1249917010730; Mon, 
	10 Aug 2009 08:10:10 -0700 (PDT)
In-Reply-To: <a5d587fb0908100738y7bb7c742k1d5a6f3000bc11a8@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<20090801150118.GB23133@thorin>
	<d7ead6de0908010810j2f3e08d7w799b1e3f8a2e41ec@mail.gmail.com>
	<d7ead6de0908010903h6d541ee6o9676cafc85d155ce@mail.gmail.com>
	<d7ead6de0908021501ua94438ayef06861e930b5817@mail.gmail.com>
	<a5d587fb0908090455m6b8ccab1i72dcfba681b64150@mail.gmail.com>
	<d7ead6de0908100536o1755c775ra6d6e3d456f524d6@mail.gmail.com>
	<a5d587fb0908100634v4932c3d1s9e4f061845f16dce@mail.gmail.com>
	<d7ead6de0908100711i1bf09dbai6e120ca122f8e3bd@mail.gmail.com>
	<a5d587fb0908100738y7bb7c742k1d5a6f3000bc11a8@mail.gmail.com>
Date: Mon, 10 Aug 2009 17:10:08 +0200
Message-ID: <d7ead6de0908100810s38cc259q680041012057ca09@mail.gmail.com>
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
X-List-Received-Date: Mon, 10 Aug 2009 15:10:17 -0000

On Mon, Aug 10, 2009 at 4:38 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
> Yes, but set_viewport works on the active target. You create an
> offscreen target and set it as the active target and want to set the
> viewport on it. Depending on its size this function either needlessly
> limits you to the current screen mode or allows illegal viewport to be
> set.
>
> It simply compares apples and oranges.
>
Fixed in repo. New patch is coming after testing
> I just want the drivers not touch the render target structure so that
> it is possible to add features to video_fb (such as framebuffer
> rotation) later without breaking the drivers that do not use them.
>
> Because it breaks encapsulation and needlessly duplicates code.
I'm not sure that encapsulation is good in this particular case.
Clearly the driver should take the lead and not the framebuffer
library. Now it's coded with "library of functions" concept and
changing concept will put strains on drivers. I don't know which
approach is better in a long run
>> Both pieces of code check against the current mode. It's just because
>> vbe does most of job for us that this code is a bunch of assignments
>> but it may be more complex. I don't see what your problem with filling
>> render target about screen parameters is
>
> Exactly that it may get more complex. You have to change the code in
> all drivers then.
Why? Driver just sets fields framebuf? In which cases does it need to
be modified?
>> Then you pass video mode info which is just a screen render target
>
> Yes, without any needless redundancy.
Passing framebuffer parameters one way or another you have redundancy
> For that they should be able to create and use render targets but not
> manipulate them directly.
>
They do. They need to say "this render target is at ... with these parameters"
>
> The mode_info is already part of the framebuffer so I only ask that
> the driver fills in the mode_info and has a render target created from
> that rather than creating a render target itself.
mode_info lacks crucial data like framebuffer address.
> If features are later added to the render target (such as rotation)
> this code needs to be aware of them. However, if the structure was
> filled out in fb_video then these new features are transparent.
>
But if a driver partially accelerates rotation it needs to tell which
buffers are rotated and which aren't. Basically we have 2 possible
benefits but I'm not sure which one is better. What do others think?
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


