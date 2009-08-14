Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbkQF-0007xT-VC
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 20:13:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbkQD-0007xE-Qj
	for grub-devel@gnu.org; Thu, 13 Aug 2009 20:13:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbkQB-0007wp-6a
	for grub-devel@gnu.org; Thu, 13 Aug 2009 20:13:28 -0400
Received: from [199.232.76.173] (port=47999 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbkQB-0007wm-11
	for grub-devel@gnu.org; Thu, 13 Aug 2009 20:13:27 -0400
Received: from fg-out-1718.google.com ([72.14.220.154]:42795)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MbkQA-0007Ry-NH
	for grub-devel@gnu.org; Thu, 13 Aug 2009 20:13:26 -0400
Received: by fg-out-1718.google.com with SMTP id 22so250463fge.7
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 17:13:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=UcE7IODnjadO+RZKib86LF9Sd2SVfNEZ4IfNYH3+kFY=;
	b=Kkl8NWweNDBcka2hrBybBzuIqtX5GsFlbCv5p+hRJDQlMCmK9lA+BrQeQGseuBBYMs
	Lvv630KlSjkB3RUbtw5nYdNwTJUEYCVfr1eXPzM0zN/H5cH/gIeodXvHxFomrVGxZtzv
	80zZrONXnrpRcRzxbiMBW25TmmB0eEQ7sLPH8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=BCTnngHTwblnWCc1dNOOgjQNJ/7ZyYB8/6tGsjrpoCx/ljJ/ryB0ot5/1RJcOkHhCD
	SmqBpjyE+bqfGgCgRwJHyupXK1CHZl1Janrokj63CUOBqozMZYeioK19GnYrq1KzIQ+k
	gf6I0KSRZ6SAdsZzNfvqcMve3+Ts+jj3jntgM=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.27.13 with SMTP id a13mr1038012fga.49.1250208805187; Thu, 
	13 Aug 2009 17:13:25 -0700 (PDT)
In-Reply-To: <d7ead6de0908130859k76f9ea20wf1d68599c997aec0@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<a5d587fb0908100634v4932c3d1s9e4f061845f16dce@mail.gmail.com>
	<d7ead6de0908100711i1bf09dbai6e120ca122f8e3bd@mail.gmail.com>
	<a5d587fb0908100738y7bb7c742k1d5a6f3000bc11a8@mail.gmail.com>
	<d7ead6de0908100810s38cc259q680041012057ca09@mail.gmail.com>
	<a5d587fb0908101141g4eed0b34mac14732509869e8b@mail.gmail.com>
	<d7ead6de0908101243u2b0edc5cs2ce13031dbdb861a@mail.gmail.com>
	<a5d587fb0908120617o5c0c09c3v6b713667404a2f1b@mail.gmail.com>
	<d7ead6de0908120645i319904ebm821784e51fcfec0c@mail.gmail.com>
	<d7ead6de0908130859k76f9ea20wf1d68599c997aec0@mail.gmail.com>
Date: Fri, 14 Aug 2009 02:13:24 +0200
X-Google-Sender-Auth: d18935f8cb2b98bc
Message-ID: <a5d587fb0908131713y10a636fdo9e5e7642abf765a4@mail.gmail.com>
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
X-List-Received-Date: Fri, 14 Aug 2009 00:13:30 -0000

2009/8/13 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>> Considering that vbe.c and sdl.c currently aren't affected a lot
>> whether there is or there isn't encapsulation in place, I'm ok tih
>> encapsulating it but if any driver needs the breach of encapsulation
>> it will be broken and I'll post no opposition to it.
>> I'll do the encapsulation tomorrow.
> Patch attached. One incremental version (for review) and one complete
> (for patching)

The patch as presented here works for me.

However, I wonder some of the changes:

In the latest round of patches struct grub_video_fbrender_target
declaration was needlessly and somewhat illogically moved from
video_fb.h to fbfill.h.

I am not sure if this is to hide the structure from other code but it
logically belongs to video_fb.h.

In grub_video_vbe_setup function in vbe.c the default palette is
loaded before the created render target is set as active. I guess this
would be a problem if the palette was actually needed/supported.
Changing the order to create, set_active, set_palette makes the code
fail for me,though.

In this same code struct grub_video_mode_info mode_info is added in
the last round of patches but I cannot find where the changed code
touches the variable. This is somewhat odd.

In create_render_target_from_pointer the is_allocated is set to 0 twice.

Thanks

Michal


