Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZT26-0002xc-2U
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 13:15:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZT25-0002xX-9i
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:15:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZT20-0002x2-9T
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:15:08 -0400
Received: from [199.232.76.173] (port=44128 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZT20-0002wy-66
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:15:04 -0400
Received: from mail-bw0-f207.google.com ([209.85.218.207]:33598)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MZT1z-0003Vv-Pp
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:15:03 -0400
Received: by bwz3 with SMTP id 3so1589757bwz.2
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 10:15:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=c+Xit4kuhvJ4hdukGmF9PaS5mMaQhphIC4hCKeY7i80=;
	b=qbhoGIHWkULAazASrYfOX9S464mklZ+XofZM5LbbGVCpa63KST/9lBoAxhm1gSExfo
	E5rEbgNttvUo3TvlZrFc2FUag1SyeDnGAVESTnzBU3Y6cUhrcq4hbqyGFuVDfu6/47Z4
	UxW+E+jPRdZVm/BafUE0QZpJrIGW4bJQ921gU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ph2WTDId0fzIpm8xPJJr+jAxnZ3/P+sTNEQrV7rIFvdRRlTgp8ZotQiHKJWGjpjuCR
	+MhNTJRY9MxUbq640K81gywRw2U9d2bV8XelE3thK1+msI9cpK65yBEVjr1GiyDZrAl3
	dhTC8Z2tjeawRmxJJCSuIMEWKUCDpveE8f6Nk=
MIME-Version: 1.0
Received: by 10.204.118.70 with SMTP id u6mr3329904bkq.198.1249665302352; Fri, 
	07 Aug 2009 10:15:02 -0700 (PDT)
In-Reply-To: <20090718191622.GL8867@thorin>
References: <20090716034703.29978.94862.stgit@ct.roinet.com>
	<20090716034715.29978.53910.stgit@ct.roinet.com>
	<d7ead6de0907180817m4f36e2c3oafb3f420f5c4f1b8@mail.gmail.com>
	<20090718182258.GD8867@thorin>
	<d7ead6de0907181134y7f5041ccgcde897995afe2ab8@mail.gmail.com>
	<20090718191622.GL8867@thorin>
Date: Fri, 7 Aug 2009 19:15:02 +0200
Message-ID: <d7ead6de0908071015o2c6419d6p6929921d4be847c6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] RFT: Remove ABS macro from boot/i386/pc/boot.S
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
X-List-Received-Date: Fri, 07 Aug 2009 17:15:09 -0000

On Sat, Jul 18, 2009 at 9:16 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Jul 18, 2009 at 08:34:41PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Haiku can be compiled and can use either gcc 4.x or gcc2.95. The main
>> reason for them to keep gcc 2.95 possibility is the binary
>> compatibility with BeOS. As Fran=E7ois Revol explained me on IRC C++ ABI
>> changed from gcc2 to gcc3 and as BeOS and Haiku heavily rely on C++
>> it's impossible to launch BeOS apps under Haiku if it was compiled
>> with gcc4.
>
> Ok, but this doesn't seem to be related to GRUB, since we don't need to
> link its utils with any proprietary code. =A0Can't they compile runtime
> libraries intended for BeOS compatibility using gcc2 and use gcc4 for
> GRUB (and, well, just about everything else)?
>
gcc2 even the one updated by haiku has bugs. I don't think we should
go long way just to support it. Hence I withdraw my request for
holding this patch back because of it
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


