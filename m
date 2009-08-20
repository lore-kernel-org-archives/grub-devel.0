Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeEgE-0002qj-Tp
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 16:56:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeEgC-0002qL-Bv
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:56:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeEg7-0002p7-Mp
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:56:15 -0400
Received: from [199.232.76.173] (port=53723 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeEg7-0002p4-ID
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:56:11 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:40937)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MeEg7-00063d-2b
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:56:11 -0400
Received: by bwz22 with SMTP id 22so177750bwz.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 13:56:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=CVi1PHvxaNpWBf1+YskzV+/VLEqcDGBP/24rK8z2DYI=;
	b=kSWhHGMw54qay2EHd/v8Ph7nVAllYQ3p9UzpSUmeE9+eZ3z7cOPNLCSfjMAfdaGeq4
	KT3YlBeJWr36x/SI9FuaQK0JzeWk2Xvqk4IqhyZO8dxS2AAxznEQODR43X9pWMxKYeRE
	EDHtAoG0xvVX9ULSK6LP0bcMCxV6yG9WKH+hs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Wl8kxpJEy9bfY0dD0HaY+9faQpN4OZEU/RcgDpH/RbmVZXczEPrjEtxYP4Z/L4epgo
	u77G67JP4Wg6E0O/hKn7GXNQo7lEmym1r35wmAG1AZE/AMBE0AELtGy4Fc7tXr1L41V8
	3sqjoEfkj2k9wUXWH1U6wuDCfi2Wil32adluA=
MIME-Version: 1.0
Received: by 10.204.34.199 with SMTP id m7mr224440bkd.48.1250801769623; Thu, 
	20 Aug 2009 13:56:09 -0700 (PDT)
In-Reply-To: <20090820162856.GE10903@thorin>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
	<20090819153453.GG7859@thorin>
	<d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
	<20090820162856.GE10903@thorin>
Date: Thu, 20 Aug 2009 22:56:09 +0200
Message-ID: <d7ead6de0908201356w28b393d2pd4982b09fa26289e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Thu, 20 Aug 2009 20:56:16 -0000

On Thu, Aug 20, 2009 at 6:28 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Aug 19, 2009 at 05:38:58PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Wed, Aug 19, 2009 at 5:34 PM, Robert Millan<rmh@aybabtu.com> wrote:
>> > On Wed, Aug 19, 2009 at 01:54:46PM +0200, Vladimir 'phcoder' Serbinenk=
o wrote:
>> >> This is a dirty import of multiboot specification from grub1. It
>> >> doesn't compile it unless explicitly requested since we don't have
>> >> appropriate autoconf tests yet. The main goal is to leave no current
>> >> documentation in grub1 trunk. Everything in this patch is copy-pasted
>> >> from grub1
>> >
>> > Actually, my plan was to move this to a separate module. =A0I even sen=
t a patch,
>> > long ago.
>> It would be ok with me to do so.
>
> Yes. =A0Would you like to review my patch?
>
+AC_INIT([Multiboot], [1], address@hidden)
Current version of multiboot spec is 0.69. If we want to increase
version we need to clarify few aspects first but I feel like its
discussion should be a separate thread.
Patch on ML archive is garbled (address@hidden around every @). Can
you resend it?
> See the discussion here:
>
> =A0http://lists.gnu.org/archive/html/grub-devel/2008-01/msg00051.html
>
> and the patch:
>
> =A0http://lists.gnu.org/archive/html/grub-devel/2008-02/msg00220.html
>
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


