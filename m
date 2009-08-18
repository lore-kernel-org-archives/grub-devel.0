Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdSsT-0006oM-0Z
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 13:53:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdSsR-0006ni-Bd
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:53:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdSsL-0006ln-7q
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:53:41 -0400
Received: from [199.232.76.173] (port=36091 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdSsL-0006lf-1U
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:53:37 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:62829)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdSsK-0006hp-A2
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:53:36 -0400
Received: by bwz18 with SMTP id 18so3012105bwz.31
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 10:53:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=aXKMUKOotkFFIiiJVRF2OdzjasmN4k5EXsqSp3T+Pjs=;
	b=HRlhxf5eHmuUl3Dz4+6MpoN7IgnoHjhlsoVMB4Kwcm2UWPB+wRqzZM+lplq3gLI93a
	SYgGDqJhgnwviqVpaiKptqeSlqEayHgmHUTRtaBfDydA6I1SdP783Qd/sKohHybomPwt
	14JNu5kYzVBqeAyS7e76vHy0nMEzRDdob4exo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qgCIDDY5zE547PNTAXaqOuQfimN2WH1txUJ7XzH6xHMiPVZuy/5E9ArSTeEgO86f3D
	LjysSAoGvbqmUj6h1Ouea+zduAvEAoDcRsW3A6t2DV9vcxdQ6AgsCVy+YQ4Crhwjad8B
	kGw6R7h3SbyrO6PczhpUKbtirpzVLz4RdL6jQ=
MIME-Version: 1.0
Received: by 10.204.148.76 with SMTP id o12mr3981696bkv.147.1250618010777; 
	Tue, 18 Aug 2009 10:53:30 -0700 (PDT)
In-Reply-To: <1250617493.3810.15.camel@mj>
References: <1244022215.3429.17.camel@fz.local> <1244062540.20653.11.camel@mj>
	<1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
Date: Tue, 18 Aug 2009 19:53:30 +0200
Message-ID: <d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Tue, 18 Aug 2009 17:53:43 -0000

>
> I'm sorry, I'm very busy these days. =A0I don't know what message you are
> talking about, but I still have a lot of mail to read.
>
> I don't insist on changing the default, as long as GRUB behaves
> correctly. =A0I have verified that setting GRUB_TERMINAL_OUTPUT=3Dconsole
> in /usr/local/etc/default/grub would disable gfxterm, and that should be
> OK.
Why not to change default to use console? I understand that distros
may want background image or other beatiful stuff but IMO mainstream
should remain simple and reliable and in this case using gfxterm at
least on some console is less reliable than old and proven console
approach. I'm ok with providing an option to choose gfxterm but I
don't see why it would be default in mainstream
>
> The only problem I see right now is that it's not documented in the
> textinfo documentation, so that users won't be able to figure it out
> without reading the code.
>
> --
> Regards,
> Pavel Roskin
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


