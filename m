Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUgIi-00046k-9P
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 08:24:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUgIf-00042S-JJ
	for grub-devel@gnu.org; Sat, 25 Jul 2009 08:24:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUgIa-0003uv-VM
	for grub-devel@gnu.org; Sat, 25 Jul 2009 08:24:29 -0400
Received: from [199.232.76.173] (port=58412 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUgIa-0003uZ-Q1
	for grub-devel@gnu.org; Sat, 25 Jul 2009 08:24:24 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:40230)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUgIa-0007l2-Ea
	for grub-devel@gnu.org; Sat, 25 Jul 2009 08:24:24 -0400
Received: by fxm12 with SMTP id 12so1438593fxm.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 05:24:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=B+OKcZ06vGmLsl/C6mciwXByU8vhwccK5EOTZRh7rjY=;
	b=MiKhiE34d5hHnDLEwMyMPLVREHpLOe7WTbyxbi5Z8Nniux6xcY1o7PBrAP0ZD1j40Q
	e6qoJeG6N8QqHBXRZcJfkWVNUbRgu7H2ESa+2q4DfkM+kJDnHCOQ93AyweB+lIbf23/R
	s5f/g5YKvles1wjVaaHlB2xkjDtbseZCsTzSI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gk1DgasMJMwvDe71lyLpfCWEYTQBvEOKWIjGl+0hJ6zv91Mb53WPYrh6i/PFW63iGU
	U5JUn36omVxWOR3Ha4qb1bwtxNkzsx/hV1YLcRA90dCmWf8CWpm3HX7XMtgvGEcdY9c9
	QEWi6vuvBl5xGl9KhUWLoulm3dGC7S+8kGOJs=
MIME-Version: 1.0
Received: by 10.204.113.12 with SMTP id y12mr797767bkp.214.1248524662799; Sat, 
	25 Jul 2009 05:24:22 -0700 (PDT)
In-Reply-To: <20090725114437.GA11825@thorin>
References: <20090725114437.GA11825@thorin>
Date: Sat, 25 Jul 2009 14:24:22 +0200
Message-ID: <d7ead6de0907250524s56885fcet1e2e9e219d6be5f5@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] DAC palette width retrieval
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
X-List-Received-Date: Sat, 25 Jul 2009 12:24:29 -0000

> Now I'm not completely sure where does this belong. =A0I think it's somew=
hat
> generic and we can reasonably expect other OSes to want this information
> too, but I'm not completely sure.
For me putting these values to *_mask is ok but it may put some limits
for future cards but as payloads have no way to tell them more info it
should be a problem. Do any payloads need *_mask_offset? Even if so it
shouldn't stop the patch from going in if it fixes problems for linux
since only other payload where grub currently gives video info is xnu
and Darwin doesn't boot in anything with depth different from 32
anyway (or I couldn't figure out how to do it).
*_mask normally shouldn't be used in index color by internal grub
functions anyway. And if payload needs a special convention for
passing color info for indexed modes it should be handled by loader
Check however that this patch doesn't break gfxterm
>
> An alternative would be to do this query in the Linux loader, but this ha=
s
> the disadvantage that we're putting backend-specific code in the loader w=
hich
> aims to be completely backend-independant someday.
>
It is backend-independent with my framebuffer patch and I don't want
to go backwards.
> Also, tell me what you think about the "getset" hack. =A0It looks like a =
clean
> way of providing both functions in less space, but then I'm not sure if w=
e
> really want both functions. =A0For now we only use the "set" one. =A0Then=
 again,
> once you have "set" getting "get" comes really cheap.
>
It's ok but once we get my mm functions in and move this part to
vbe.mod splitting get and set will be a good idea

+	  if (status !=3D 0x004F)
It should be GRUB_VBE_STATUS_OK
+	    /* 6 is default after mode reset.  */
+	    width =3D 6;
Looks like a hack and some boards may have different value. Is there a
better way?
+	  mode_info->red_mask_size =3D mode_info->green_mask_size
+	    =3D mode_info->blue_mask_size =3D mode_info->rsvd_mask_size
+	    =3D width;
Perhaps mode_info->rsvd_mask_size could be left at 0?
I don't think index colors have any alpha
--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


