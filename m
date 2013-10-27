Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaVA3-000761-8U
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 14:34:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49396)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaVA1-000754-B0
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:34:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaVA0-0004cS-K1
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:34:01 -0400
Received: from mail-ve0-x235.google.com ([2607:f8b0:400c:c01::235]:41648)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaVA0-0004cM-F1
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:34:00 -0400
Received: by mail-ve0-f181.google.com with SMTP id jz11so4237366veb.26
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 11:34:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=b6DsDD1BIgxqnC/0UM0R0FRp0b3/+ATr+8EhfmRqFsU=;
	b=TIcqpr6ZaxVir/TCnIze6rvCpdclk+4wdlgK/D+FsbgbiIU2csBzrvxeCzEEg+j/Ag
	s4fZ1RmHbt91tBVSUOI7boUXMrwfEyWKtJ4esozdqqjEoXmE7/Nohbu0pc7/dOTSH59i
	v1whaI56rMYVtQyq6WZLrBLgqTcyYXin9l2CcBjmsgDC9yPrc+L1auEQSiW2WuW7DrIU
	Fg8k1X7F9fM69gcXBepmEk1xNqOZurw6KHBtwYFVcQp3GGAPIVs0Z21fB9+qSK/oQNm4
	T1LXlMvs4mB2JMLKa8VCj2H9nostMfmpPgy9vuR/YnvbagxIjZwvlJkZglX9QiXGe698
	2+Tw==
MIME-Version: 1.0
X-Received: by 10.52.64.143 with SMTP id o15mr9030247vds.16.1382898840034;
	Sun, 27 Oct 2013 11:34:00 -0700 (PDT)
Received: by 10.221.57.200 with HTTP; Sun, 27 Oct 2013 11:33:59 -0700 (PDT)
In-Reply-To: <526D5531.7030601@gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<51E45E19.6080401@volny.cz> <51E59E32.4080608@volny.cz>
	<51E59EFE.6080301@volny.cz> <51E81366.10804@volny.cz>
	<CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
	<51EB078D.3070303@volny.cz>
	<CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
	<51EBFE3F.2020509@volny.cz>
	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>
	<51F2960A.6030805@volny.cz>
	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
	<51F2AE5E.5070700@gmail.com>
	<CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>
	<51F522F1.1030507@volny.cz> <51F524DE.4040903@volny.cz>
	<CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
	<5238AD0C.60608@gmail.com>
	<CALUrRGeduz4CEZmCq-oQRVp=u+6uRNP2UqZOQuVjxLe0FKWG=A@mail.gmail.com>
	<CALUrRGeXHE7pCAtdEc0vR1KD0DLR2b_yfbKhFLF3DBuD4tRJ3g@mail.gmail.com>
	<526D5531.7030601@gmail.com>
Date: Sun, 27 Oct 2013 12:33:59 -0600
Message-ID: <CALUrRGcXHm+S9cFxGc+kUYYZaKEobJBWjCVAEB_S-KfntS6vLw@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 27 Oct 2013 18:34:02 -0000

> It's because your grub.cfg tells grub to switch to gfxterm.

OK, I'll re-dump removing such call, :-)

Thanks,

-- 
Javier.

