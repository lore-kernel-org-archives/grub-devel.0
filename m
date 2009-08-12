Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbDhw-0004hZ-2Y
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 09:17:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbDhu-0004g1-1q
	for grub-devel@gnu.org; Wed, 12 Aug 2009 09:17:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbDht-0004fd-5L
	for grub-devel@gnu.org; Wed, 12 Aug 2009 09:17:33 -0400
Received: from [199.232.76.173] (port=34448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbDhs-0004fa-VY
	for grub-devel@gnu.org; Wed, 12 Aug 2009 09:17:33 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:39957)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MbDhs-0005yD-Bd
	for grub-devel@gnu.org; Wed, 12 Aug 2009 09:17:32 -0400
Received: by fg-out-1718.google.com with SMTP id l27so737731fgb.7
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 06:17:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=8/WxTuueRbDD0gplu4a1T84OxouoXlhIDS2lgevrxxQ=;
	b=vze84rJEecwf3B8HX3zpiITPAmiKp3xdws+qLfIuZx/e7dQs9PJL89qhy0KTLwoquj
	PljqdZq6ETa7k3eL9v42nK7gg8J6NJeUHhrYZmYv40MNz44HxkFMtPKPACLrlG3AGkxS
	WrlfvW/Iopr1ySZQGx4QFvc16MsoEiB0sN2lk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=n/m9yyQRpaMqttlSthEuQR1JEP9//uwoPAMHsN7onKK4cfUUlgWNQR/5NNFg+mL5Gb
	YFil4WmR4SXoIlU2LztaBuTl7JrVAimsVZw4xTX32wyBW6WB0HOO7gO/CKOzIOzLVdIO
	Nd43isGQsHLymHTnBrXtuSbP4R++xAKfm1zhU=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.94.7 with SMTP id r7mr135676fgb.11.1250083051491; Wed, 12 
	Aug 2009 06:17:31 -0700 (PDT)
In-Reply-To: <d7ead6de0908101243u2b0edc5cs2ce13031dbdb861a@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0908021501ua94438ayef06861e930b5817@mail.gmail.com>
	<a5d587fb0908090455m6b8ccab1i72dcfba681b64150@mail.gmail.com>
	<d7ead6de0908100536o1755c775ra6d6e3d456f524d6@mail.gmail.com>
	<a5d587fb0908100634v4932c3d1s9e4f061845f16dce@mail.gmail.com>
	<d7ead6de0908100711i1bf09dbai6e120ca122f8e3bd@mail.gmail.com>
	<a5d587fb0908100738y7bb7c742k1d5a6f3000bc11a8@mail.gmail.com>
	<d7ead6de0908100810s38cc259q680041012057ca09@mail.gmail.com>
	<a5d587fb0908101141g4eed0b34mac14732509869e8b@mail.gmail.com>
	<d7ead6de0908101243u2b0edc5cs2ce13031dbdb861a@mail.gmail.com>
Date: Wed, 12 Aug 2009 15:17:31 +0200
X-Google-Sender-Auth: e794c513facb79db
Message-ID: <a5d587fb0908120617o5c0c09c3v6b713667404a2f1b@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Wed, 12 Aug 2009 13:17:34 -0000

2009/8/10 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>> I would like a video_fb function like
>> grub_video_fb_create_render_target_from_buffer(void * buffer, int
>> allocated, const grub_video_mode_info_t * mode_info)
> Well this is pretty much what we do directly. New fields can be added
> to fbrender_target with no problem. (btw currently driver manages only
> screen render target and completely delegates other functions to
> video_fb)
>> I am sure that for doing transparent rotation in video_fb
>> encapsulation is good. I can do without it or patch it in with the
>> rotation if I get it into working state.
> Actually it's enough to follow simple rules like
> blitting target on target isn't rotated but coordinates are adjusted

Why would it not be rotated?

Depending on the direction of the two targets a transformation may apply.

> blitting non-target on target is rotated.

If non-target does not support rotation then there is no other
possibility, obviously.

> This way video adapter doesn't have to know about nature of blitting oper=
ations.
> Anyway you need =C2=A0to adjust width and height returned by mode_info.
> A function video_fb_transform_coordinates can do this. This way

Yes, it can. However, driver unaware of rotation won't use it which is
why I want it to be internal to video_fb at least for drivers that do
not implement any operations themselves.

> framebuffer can apply any transformation, not just rotation w/o driver
> to know.

Obviously, the video_fb can do anything (within reason - it needs to
follow the current interface) behind the driver's back as long as
there is working encapsulation in place.

Thanks

Michal


