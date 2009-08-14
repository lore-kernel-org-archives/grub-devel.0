Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbuBi-0007uY-Kc
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2009 06:39:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbuBf-0007tH-RD
	for grub-devel@gnu.org; Fri, 14 Aug 2009 06:39:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbuBe-0007s2-MM
	for grub-devel@gnu.org; Fri, 14 Aug 2009 06:39:07 -0400
Received: from [199.232.76.173] (port=58511 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbuBe-0007rs-BZ
	for grub-devel@gnu.org; Fri, 14 Aug 2009 06:39:06 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:6425)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MbuBd-0007Dz-Ex
	for grub-devel@gnu.org; Fri, 14 Aug 2009 06:39:06 -0400
Received: by fg-out-1718.google.com with SMTP id 22so297860fge.7
	for <grub-devel@gnu.org>; Fri, 14 Aug 2009 03:39:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=TqyYzpWyvI2RPESkD6QXWlu1kxyl4spkrYqz+pCGS6k=;
	b=vnjf/rt9gIJjMd2IY6qgWpFULAgLzKR2GIExb87ij9FhU/oPmpR71IxQ8y6bXiS+Uc
	Q1PyTI6AXUwMFYlIJgNnATcPEQjrNG91arLgNYegwOsAmKfZiKkYPFc6x9iWcc924kOk
	m7OBzf2J3t3uM+GwsaVDEVqdbi2pzXGb5y2sw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=f+PVFjDwF0AmJv0XFZ9fKMi5Ivs7btgeVGqgBCmRKFuRFbPHdVb0DARdif7rhLAil9
	1E+/kt5NYvtrBc53r3QY4TMw59RHhprtjdBeluG9Cuf3a4bWfbZLpBeLrRZzxBlwwVey
	rvm/HfIkGrsT7g5Tz8jaTtrXrB8dijtn1EzS0=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.241.28 with SMTP id o28mr1168302fgh.65.1250246344490; Fri, 
	14 Aug 2009 03:39:04 -0700 (PDT)
In-Reply-To: <a5d587fb0908131713y10a636fdo9e5e7642abf765a4@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0908100711i1bf09dbai6e120ca122f8e3bd@mail.gmail.com>
	<a5d587fb0908100738y7bb7c742k1d5a6f3000bc11a8@mail.gmail.com>
	<d7ead6de0908100810s38cc259q680041012057ca09@mail.gmail.com>
	<a5d587fb0908101141g4eed0b34mac14732509869e8b@mail.gmail.com>
	<d7ead6de0908101243u2b0edc5cs2ce13031dbdb861a@mail.gmail.com>
	<a5d587fb0908120617o5c0c09c3v6b713667404a2f1b@mail.gmail.com>
	<d7ead6de0908120645i319904ebm821784e51fcfec0c@mail.gmail.com>
	<d7ead6de0908130859k76f9ea20wf1d68599c997aec0@mail.gmail.com>
	<a5d587fb0908131713y10a636fdo9e5e7642abf765a4@mail.gmail.com>
Date: Fri, 14 Aug 2009 12:39:02 +0200
X-Google-Sender-Auth: 229bf6bdddec5499
Message-ID: <a5d587fb0908140339v5f83927et3cdd93950a3621c3@mail.gmail.com>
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
X-List-Received-Date: Fri, 14 Aug 2009 10:39:08 -0000

2009/8/14 Michal Suchanek <hramrach@centrum.cz>:
> 2009/8/13 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>>> Considering that vbe.c and sdl.c currently aren't affected a lot
>>> whether there is or there isn't encapsulation in place, I'm ok tih
>>> encapsulating it but if any driver needs the breach of encapsulation
>>> it will be broken and I'll post no opposition to it.
>>> I'll do the encapsulation tomorrow.
>> Patch attached. One incremental version (for review) and one complete

>
> In grub_video_vbe_setup function in vbe.c the default palette is
> loaded before the created render target is set as active. I guess this
> would be a problem if the palette was actually needed/supported.
> Changing the order to create, set_active, set_palette makes the code
> fail for me,though.
>
> In this same code struct grub_video_mode_info mode_info is added in
> the last round of patches but I cannot find where the changed code
> touches the variable. This is somewhat odd.

Looking at grub_video_vbe_setup I think this could get some more
decrufting but this is outside of the scope of framebuffer split and
can be looked at once the split is in.

Thanks

Michal


