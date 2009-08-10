Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaU6p-0005LE-8V
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 08:36:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaU6o-0005L9-49
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:36:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaU6k-0005Kx-0C
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:36:13 -0400
Received: from [199.232.76.173] (port=54274 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaU6j-0005Ku-R1
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:36:09 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:42646)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaU6j-000082-CB
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:36:09 -0400
Received: by bwz22 with SMTP id 22so2775832bwz.42
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 05:36:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=y2KMwAlRxsu1CicFac5ze61gVErBV4Ea4BtvZhvC6Kw=;
	b=lrkFcMAEizUdsKsjMz/0UJVSBDQmKGeHblFojI/bJDochoklxRRgbc9VtNbXS5mkDX
	gbwQ75H4VNTRzguvFeIzqScMhYSm6aaik64t8btiNeMWkHlJbpcFN2YxczfNtf113RpN
	Rp5FBLaFLoqrXHSEt3rsN3eRY1t+RHryfl+Ik=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=kOVyCXE9SNHZiuF1YnffzdBwN2BNJh9t8pIJXQQwbqyOxRO60LGu+znIDuq086lh4a
	HdI7l+m9/iKI1GxgJevaNLNfgyC5qoKMfIGAOq2N3J3qOPWR2BUI4kEBqT/o6fN1lsQH
	UnKxiqCpOm3jgg2+/9lgC2LGtwrZEVoetz6Bc=
MIME-Version: 1.0
Received: by 10.204.70.196 with SMTP id e4mr6013922bkj.65.1249907768336; Mon, 
	10 Aug 2009 05:36:08 -0700 (PDT)
In-Reply-To: <a5d587fb0908090455m6b8ccab1i72dcfba681b64150@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090801150118.GB23133@thorin>
	<d7ead6de0908010810j2f3e08d7w799b1e3f8a2e41ec@mail.gmail.com>
	<d7ead6de0908010903h6d541ee6o9676cafc85d155ce@mail.gmail.com>
	<d7ead6de0908021501ua94438ayef06861e930b5817@mail.gmail.com>
	<a5d587fb0908090455m6b8ccab1i72dcfba681b64150@mail.gmail.com>
Date: Mon, 10 Aug 2009 14:36:08 +0200
Message-ID: <d7ead6de0908100536o1755c775ra6d6e3d456f524d6@mail.gmail.com>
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
X-List-Received-Date: Mon, 10 Aug 2009 12:36:14 -0000

On Sun, Aug 9, 2009 at 1:55 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
> Hello,
>
> both in the previous complete patch and Vladimir's git repository
> introduce a grub_video_rect_t type.
This is from Collin's double buffering patch.
> The other thing that bothers me is that the video drivers fill in the
> render target structure during video initialization.
>
> In my view the render target structure should not be public.
It isn't. If you read the code you'll see that video_render_target is
anonymous structure except in drivers.
> The video
> driver should fill in the video mode structure and then call a
> function that fills in render target based on video mode and video
> data (framebuffer memory). This code is currently replicated
> needlessly in the vbe and sdl drivers.
I split on the most natural spot I found - render targets. Everything
that works with render targets is moved to video_fb. Perhaps it's not
the best spot but cutting at natural function ensures drivers won't
have to undo something video_fb does. In future if drivers share code
which can be moved to vide_fb then I'm ok with it but I prefer to see
more real drivers first before fine-tuning split limit especially away
fro ma natural spot
As for moving data from video info to render target the problem is
that video_fb can't be aware about the structures used by drivers. and
so I see no way around it
>
> Bitmaps could be created in the same way.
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


