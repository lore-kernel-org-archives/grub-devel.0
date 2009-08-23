Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAtV-0005xY-B7
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:05:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAtU-0005uz-1q
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:05:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAtP-0005lg-7b
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:05:51 -0400
Received: from [199.232.76.173] (port=57161 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAtO-0005lF-S3
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:05:46 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:44368)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfAtO-0006zC-B7
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:05:46 -0400
Received: by ewy7 with SMTP id 7so1703178ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 04:05:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IerpOwtQ9j0oIo+Lj6VrtfQNcxm3vu5UWfttEcQLMT8=;
	b=GKXzvqA/ITc6/J336jYUjKm/SfEQsbD4pMnnrc0L/KqTtf14D9ylfeS2ei1VPAWyWM
	e8av+balIMriqRO82GgQ94iH7x4EERnuqCRaojM6o3rBm2ZRvTWANtpsUCeN63znSbyI
	bspOtKAnDGS5WGMZ1JFwEX1VdpwkyxWAfaJXU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=t/yDOSOJG4ctMmm737dTef40QOK8WRwefpCiAsmG2wVB7uZoGKK/H9rLWXZRPns2Te
	fsZ+pHPLIddYLni25f+3BuxrXH21/h3UuSVd13guAM+Ey0wYCHDz3TLaB2to8JLuFj5s
	H8+Wcuohcxk1VmiO48+3RshM82GJcB96eMrgw=
MIME-Version: 1.0
Received: by 10.210.19.16 with SMTP id 16mr3016549ebs.25.1251025545214; Sun, 
	23 Aug 2009 04:05:45 -0700 (PDT)
In-Reply-To: <20090823104812.GG4130@thorin>
References: <d7ead6de0908210833p5dc96a48s95e96e4a5c9ba439@mail.gmail.com>
	<20090823104812.GG4130@thorin>
Date: Sun, 23 Aug 2009 13:05:45 +0200
Message-ID: <d7ead6de0908230405x3b1e7ac7vea4f0e8521e8b480@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Optimised 1bit blitters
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
X-List-Received-Date: Sun, 23 Aug 2009 11:05:52 -0000

On Sun, Aug 23, 2009 at 12:48 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Aug 21, 2009 at 05:33:30PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> + =A0for (j =3D 0; j < height; j++)
>> + =A0 =A0{
>> + =A0 =A0 =A0for (i =3D 0; i < width; i++)
>> + =A0 =A0 =A0 =A0{
>
> It's a bit odd, but GCC doesn't seem to optimize those in a single loop. =
=A0Could
> you use "i =3D 0; i < height * width; i++" instead? =A0(for this and the =
other
> similar instances)
There are some operations to do after completing inner loop.


--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


