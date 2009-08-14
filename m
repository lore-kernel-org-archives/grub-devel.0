Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mbwkq-0006ni-Mw
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2009 09:23:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mbwko-0006nd-GE
	for grub-devel@gnu.org; Fri, 14 Aug 2009 09:23:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mbwkk-0006nB-Gv
	for grub-devel@gnu.org; Fri, 14 Aug 2009 09:23:34 -0400
Received: from [199.232.76.173] (port=53066 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mbwkk-0006n6-8t
	for grub-devel@gnu.org; Fri, 14 Aug 2009 09:23:30 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:35943)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mbwkj-0005ZW-NI
	for grub-devel@gnu.org; Fri, 14 Aug 2009 09:23:30 -0400
Received: by bwz18 with SMTP id 18so1119967bwz.31
	for <grub-devel@gnu.org>; Fri, 14 Aug 2009 06:23:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=vxZl5rBjVXxJKtQYOuoAjzMGA5r6Ck5KiFbhlA8k3xE=;
	b=E/YeCn3afDXQU4Rmb+9rf6EPIaDlbZFWGHP7BKkOTIS+tmrm6QGF01wPlO/alaWZzK
	lknARPkK6E5+eMSgSF/0BXEOXTajopwG/qIsizNyCmuh+krtwhjC0//E90FAe+JSKlbQ
	6czOZg3nVOzQPuUzQtf0c0ZR76kLTPT4HuwBw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=s9o5XF8ZpY2EeDslJdDiEnsM/xEkasmBh4IvJqH2REPm9/Hviq3ELogTcB8Y5RI7bT
	FBQ91mTgzhyv1HWQRPeKovc9hFCJ6vNKYfFjJyz/zqkZpyBZ7yUkmIvQ3aBZV0aWwFuL
	FRBnT6eoQ/Q9vejbZ09NMtKNUguPCsEau7Uu8=
MIME-Version: 1.0
Received: by 10.204.55.15 with SMTP id s15mr1208814bkg.53.1250256204440; Fri, 
	14 Aug 2009 06:23:24 -0700 (PDT)
In-Reply-To: <a5d587fb0908140557m4c0484b6p82f8240efd766102@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0908100810s38cc259q680041012057ca09@mail.gmail.com>
	<a5d587fb0908101141g4eed0b34mac14732509869e8b@mail.gmail.com>
	<d7ead6de0908101243u2b0edc5cs2ce13031dbdb861a@mail.gmail.com>
	<a5d587fb0908120617o5c0c09c3v6b713667404a2f1b@mail.gmail.com>
	<d7ead6de0908120645i319904ebm821784e51fcfec0c@mail.gmail.com>
	<d7ead6de0908130859k76f9ea20wf1d68599c997aec0@mail.gmail.com>
	<a5d587fb0908131713y10a636fdo9e5e7642abf765a4@mail.gmail.com>
	<d7ead6de0908140441x4de7e83en4b12c3c02dbae7ce@mail.gmail.com>
	<a5d587fb0908140557m4c0484b6p82f8240efd766102@mail.gmail.com>
Date: Fri, 14 Aug 2009 15:23:24 +0200
Message-ID: <d7ead6de0908140623l42aa8d3ct62a1e6a1c45eb0da@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Fri, 14 Aug 2009 13:23:34 -0000

Framebuffer patch comitted and I removed framebuf branch on my repo.
>
> OK, I did not get why fbfill.h of the three private headers.
>
> Perhaps fbutil.h which already declares blit_info would be a better place=
 then.
>
I haven't looked in depth how private headers were organised, I just
moved the same layout to fb*. Perhaps we need only one framebuffer
private header now
>>> In grub_video_vbe_setup function in vbe.c the default palette is
>>> loaded before the created render target is set as active. I guess this
>>> would be a problem if the palette was actually needed/supported.
>>> Changing the order to create, set_active, set_palette makes the code
>>> fail for me,though.
>> Works for me. Have you forgotten about 'return' ?
>
> Yes, perhaps I did something wrong when reordering the calls for the firs=
t time.
>
It's already reordered in comitted version
>>>
>>> In this same code struct grub_video_mode_info mode_info is added in
>>> the last round of patches but I cannot find where the changed code
>>> touches the variable. This is somewhat odd.
>> grep is your friend:
>> =A0 =A0 =A0framebuffer.mode_info.width =3D active_mode_info.x_resolution=
;
>> and follows. Since now vbe.c can't manipulate directly the target.
>> Again, you're the one who requested encapsulation.
>
> Sorry, I just confused the
> grub_video_mode_info mode_info
> with the
> grub_vbe_mode_info_block mode_info
>
> Perhaps a more distinctive name for the latter would be helpful, though.
>
I'm ok with rename.
> This is a patch against the current (as far as git knows) framebuf branch=
:
This branch doesn't exist anymore since it's upstream ;)
>
> =A0 =A0* move video_fb_fender_target structure declaration to fbutil.h
Requires me to looks at how three headers are organised.
> =A0 =A0* remove duplicate assignment in create_render_target_from_pointer
> =A0 =A0 =A0 + quiet warning
Is already done in committed version
> =A0 =A0* rename local variable in grub_video_vbe_setup
Good
> =A0 =A0* remove grub_video_fb_get_video_ptr from video_fb.c (dup in fbuti=
l.c)
Good patch too
>
> Take which you want
>
Could you send them as separate patches with changelogs? It's
especially important in your case since you have no copyright
assignment yet and we have to decide which patches can go in without
such. I'm not maintainer so I need explicit consent from them to apply
your patches before you sign copyright assignment
> Thanks
>
> Michal
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


