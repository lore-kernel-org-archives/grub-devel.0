Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfMiZ-0003GB-Iy
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 19:43:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfMiX-0003G5-Ma
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:43:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfMiT-0003FJ-2d
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:43:21 -0400
Received: from [199.232.76.173] (port=35026 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfMiS-0003F7-Ul
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:43:16 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:53144)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfMiS-00076g-Rn
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:43:17 -0400
Received: by ewy7 with SMTP id 7so1991379ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 16:43:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=l/DnCDqs6NlIf9B3eg1py/VrKhpsFjv6U5JsyHgSQXY=;
	b=GfgxE8z8wldTj8hPm2QwZJnlx+KWnvWxFapztIr+5Fvdb34O2f8mgSeRA7bJn33pVI
	V5NwbzNv6sVPRDDCJc3UDGfY3NOl+UZdvcAUIjFSaxIsaj2NEF6vetHMwKxl96ladf7z
	3wa3muRILtjGOPdPe0YknNQmgBl2vh5o/mYe8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rdxDWRMgh1Q1ZN8QKbl8vXA6s4VkY6YdbpvNqNRU+zU0vAunzKZnlGpXaomGkwAKoA
	uzpRXh65oGn61eUKAq/Gxxd58MQVFUNO++eHx/Q0+FyfREeGUE/YDyWjG7LhmBtp4H5U
	1NC7hSmBzvkhplgbDQ5FP1ZufbzopCVC5BXjE=
MIME-Version: 1.0
Received: by 10.210.17.16 with SMTP id 16mr4184753ebq.17.1251070995808; Sun, 
	23 Aug 2009 16:43:15 -0700 (PDT)
In-Reply-To: <20090823225957.GF25769@thorin>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
	<d7ead6de0908231405i64962786s2a152605b3624ce@mail.gmail.com>
	<20090823225957.GF25769@thorin>
Date: Mon, 24 Aug 2009 01:43:15 +0200
Message-ID: <d7ead6de0908231643i76c449e5jd0e37cd174522861@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Sun, 23 Aug 2009 23:43:21 -0000

On Mon, Aug 24, 2009 at 12:59 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sun, Aug 23, 2009 at 11:05:47PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> It broke grub-install. I already fixed it.
>
> Sorry, and thanks! :-)
>
Actually my first fix wasn't ok for efi and LVM users. New fix opens
new door: currently grub-probe transforms partition name into module
name. Why not actually make them coincide? E.g. rename
'msdos_partition_map' to 'part_msdos' ?
This would simplify the code
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


