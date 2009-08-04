Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYQKX-0005T8-1b
	for mharc-grub-devel@gnu.org; Tue, 04 Aug 2009 16:09:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYQKV-0005T2-L3
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:09:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYQKR-0005NE-4K
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:09:51 -0400
Received: from [199.232.76.173] (port=35718 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYQKQ-0005N1-W0
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:09:47 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:35202)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MYQKQ-00060T-5V
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:09:46 -0400
Received: by fxm26 with SMTP id 26so1952546fxm.42
	for <grub-devel@gnu.org>; Tue, 04 Aug 2009 13:09:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=A91JwPUeLZauEFWuiaI8kBLdrcfEKjr3fv6F/pViH5s=;
	b=RvhjMhnbnmpfenb1nNS0e5wBlJBimmkbjbGi6RCtr4r48HTpkIEoIdWqw0WM4f4BLT
	yuqUpW16Vc7XXrUv6kzi3I+X4hCybJVGHDPSehtcKf4QvG2p7fpxuS242cPiYrveAE48
	PcRKToVZx+cyMicT240aU3nfCETs7Ye2v3UT8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Iw9OQYKw6NOe/YIdU5DoNMEynKa3iAlODZsyAyraNuVeTxBLuFBTTUvjuPEO2+alk6
	mKa9Q37oF0kNOMIxAYgIpXwmlZuVvtUTed6gku9bsQUDUFBP5vo69VyLEqCEMnhsrz9u
	jJ1dnknjJ7YotdB0Qt9aZSACGXa0HclNO5Sl8=
MIME-Version: 1.0
Received: by 10.204.58.73 with SMTP id f9mr48545bkh.164.1249416584742; Tue, 04 
	Aug 2009 13:09:44 -0700 (PDT)
In-Reply-To: <20090804192715.GA14820@thorin>
References: <20090802232422.GA23320@thorin> <20090804192715.GA14820@thorin>
Date: Tue, 4 Aug 2009 22:09:44 +0200
Message-ID: <d7ead6de0908041309v888c2ael39c9e51906a1083@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ntldr support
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
X-List-Received-Date: Tue, 04 Aug 2009 20:09:51 -0000

On Tue, Aug 4, 2009 at 9:27 PM, Robert Millan<rmh@aybabtu.com> wrote:
>
> After thinking a bit about this, I don't think we want this command in
> its current form.
>
> The problem is it is misleading. =A0It leads the user to think it can loa=
d
> ntldr as a standalone file, but in fact it is reading the PBR behind the
> scenes.
>
I don't think it's of any problem since ntldr uses this PBR only as
superblock to identify the partition. As such I would rather consider
this loading as a special case of passing $root, just the form of it
is a bit weird

--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


