Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRT0G-0005Ra-Dv
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 11:36:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRT0E-0005LA-GC
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:36:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRT09-00051Z-IJ
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:36:09 -0400
Received: from [199.232.76.173] (port=58312 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRT09-00051I-Ca
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:36:05 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:49473)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRT08-00064w-VA
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:36:05 -0400
Received: by ewy17 with SMTP id 17so72083ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 08:36:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=vdV2a51kcFDyUVbciZC5SEYm+swXO8khoz41VBsUR5A=;
	b=G6mApAM0uidjIHDCH3+erBA1AuE/TTWGNOCNNA96LjukWCcyQuAqeDAWg/mel3bBFB
	BgBMdAnE4ZLXRnfFqqlfpSTjYxegmHjVFNTvvfoJ/jPgP+KWveqUuQZH20Yvp/hhUHDV
	kDicAP0b3WOJUXJvasvjgFNi5wn/CFbQewE9w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Y/u1qbAE5rYy3Zw6PYRXZHD2XHSBJZnFAgvJqPem/yg2/Vl7NjfU0B3Dm5r/GTk62K
	knTdRPPX5W5/WTyoer6JMIIFDxleTyooAqpcb0re3OWfnKP2/6d83fJHiV7v6J6SO3kY
	2xx6Ft5VjZmLBSfVzNA/dzD2ykRqD5gK99oMY=
MIME-Version: 1.0
Received: by 10.211.196.3 with SMTP id y3mr2588534ebp.34.1247758563367; Thu, 
	16 Jul 2009 08:36:03 -0700 (PDT)
In-Reply-To: <20090715234435.qpip2e6g848o0k4w-cebfxv@webmail.spamcop.net>
References: <20090715010017.17865.58915.stgit@mj.roinet.com>
	<20090715010055.17865.4764.stgit@mj.roinet.com>
	<1247672002.4177.19.camel@mj>
	<d7ead6de0907151541y29164a99g543ea5bba9c3dc1c@mail.gmail.com>
	<20090715234435.qpip2e6g848o0k4w-cebfxv@webmail.spamcop.net>
Date: Thu, 16 Jul 2009 17:36:03 +0200
Message-ID: <d7ead6de0907160836k2055baf3kab45a5497c749ea9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 7/7] RFC: Use correct addresses, eliminate manual 
	relocations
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
X-List-Received-Date: Thu, 16 Jul 2009 15:36:10 -0000

On Thu, Jul 16, 2009 at 5:44 AM, Pavel Roskin<proski@gnu.org> wrote:
> Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>
> Sorry for the second reply. =A0I have some new data now.
>
>> AFAIR during compilation process relocation entries are preserved and
>> resolved only in the last step. Now thinking it should work even
>> without .bss.
>
> I wrongly assumed that I need it to eliminate the ABS macro, which is qui=
te
> intrusive. =A0It turns out ABS can be eliminated without any .bss section=
s. =A0I
> have no idea why ABS appeared originally. =A0Maybe some really old tools
> couldn't deal with the relocations.
>
I'm not sure whether supporting old tools is desirable. On one hand
some OSes may have kept old tools for binary compatibility (I think
especially about haiku which has plans to add multiboot support) but
on the other hand since nobody checks a compilation with old tools is
probably broken anyway. What do others think?
>> Anyway don't care much about compiling bootsectors under
>> darwin.
>
> We have to care, as we have a lot of preprocessor directives in the
> bootsector sources, and they stand in the way of other changes. =A0We sho=
uld
> either maintain that code or discard it.
>
No that you found a way to compile them I do care. Just after having
done all the workarounds and fixes to compile core and modules I
recieved an allergy to this toolchain but I will continue to support
it even if I won't spend a lot of time on it.
>> Apple's CC generates longer opcodes which breaks bootsectors.
>
> You mean Apple assembler. =A0And I know why it happens. =A0The Apple asse=
mbler
> assumes unknown labels to be global and generates long jumps. =A0I looked=
 at
> the source and it looks like only labels starting with "L" are considered
> local.
>
> I prepended "L_" to all labels that are used for jumps, and now the Apple
> assembler creates exactly the same boot.img as the native Linux assembler=
.
>
Nice. Now afaik the last barrier to grub-on-darwin to be functional
are trampolines.
>> Untill someone finds a fix darwin users will have to use bootsectors
>> compiled under linux. It's not a huge problem since very few
>> developpers need to modify boot sector
>
> I think I have a fix. =A0I'll post both patches for boot.S - one to remov=
e
> Apple preprocessor directives and the other to remove ABS. =A0If both wor=
k for
> everyone (I'm worried about Cygwin), we can go ahead with other files.
>
I'll check them on my OSes
> By the way, Apple cpp defines __APPLE__ and __APPLE_CC__,
Yves Blusseau told me about that just before I went to vacation and so
I haven't made use of this info and Yves submitted no patch despite me
encouraging him to do so
> so we don't need
> to define APPLE_CC. =A0But I hope to get rid of APPLE_CC in most places b=
efore
> the rest is converted to __APPLE__.
Perhaps in some cases we need something more fine-grained like test if
resulting image is Mach-O since mixed toolchains with some Apple and
some non-Apple components are possible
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


