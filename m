Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MErry-0000yc-2x
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 17:31:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MErrw-0000wg-HM
	for grub-devel@gnu.org; Thu, 11 Jun 2009 17:31:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MErrr-0000vx-Bo
	for grub-devel@gnu.org; Thu, 11 Jun 2009 17:31:31 -0400
Received: from [199.232.76.173] (port=46707 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MErrr-0000vu-2e
	for grub-devel@gnu.org; Thu, 11 Jun 2009 17:31:27 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:37784)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MErrq-0004el-F7
	for grub-devel@gnu.org; Thu, 11 Jun 2009 17:31:26 -0400
Received: by fxm17 with SMTP id 17so2509970fxm.42
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 14:31:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PrJUz7kbSN4yvD+IIIR7mMQCi9DlwcefO6McCt56fjM=;
	b=BrzlQlGNgDrCk8CoC+aujeAOdh5vPZrhbOpgEIUfl9NjO5nU2kV8IOsxyc5+lG6dVU
	iG0A/ZXhfdVYUn1YijUh+bqq7PpKUpxK98alTOCdonLAy7IquUhnGhi+LgnTvVw9g+Kw
	brRLZ+yOLHu0gzPWpZ7k07R+KgqoO0BZc/BpM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=w90q0itRyZ+NtJjoYtw4nC1RRhx3sEkdBST9qc4hLb/zqug4Q292qNtReblin14zKK
	D20Wq+f2tbcV29TcVzT5OasBEMhR4MmL7RNfLzWwvGhim5bdbefMpDB1LoKxy0HamA7J
	AlGmdboXu2JRvZ4yN3ViTpGmUPVBddsEFhxi4=
MIME-Version: 1.0
Received: by 10.204.112.11 with SMTP id u11mr2917328bkp.134.1244755885199; 
	Thu, 11 Jun 2009 14:31:25 -0700 (PDT)
In-Reply-To: <1244716115.3552.0.camel@fz.local>
References: <20090208134953.00aef328@gibibit.com>
	<20090209141116.GD4394@thorin> <20090209082425.3d5ff676@gibibit.com>
	<1244716115.3552.0.camel@fz.local>
Date: Thu, 11 Jun 2009 23:31:25 +0200
Message-ID: <d7ead6de0906111431w18074b9fg682bc2e62d6fdd38@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Faster text rendering by optimizing font glyph lookup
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
X-List-Received-Date: Thu, 11 Jun 2009 21:31:32 -0000

On Thu, Jun 11, 2009 at 12:28 PM, Felix Zielcke<fzielcke@z-51.de> wrote:
> Am Montag, den 09.02.2009, 08:24 -0800 schrieb Colin D Bennett:
>> On Mon, 9 Feb 2009 15:11:16 +0100
>> Robert Millan <rmh@aybabtu.com> wrote:
>>
>> > On Sun, Feb 08, 2009 at 01:49:53PM -0800, Colin D Bennett wrote:
>> > > This patch greatly=97*tremendously*, even, if higher-numbered Unicod=
e
>> > > characters are used=97speeds up retrieving a glyph for a particular
>> > > Unicode character. =A0This makes text rendering in general much fast=
er.
>> > >
>> > > My text benchmark shows the new text rendering speed is somewhere fr=
om
>> > > 2.6x to 31x of the previous speed. =A0Basically, PFF2 font files are=
 now
>> > > required to have the character index ordered in ascending order of c=
ode
>> > > point.
>> > >
>> > > Fonts created by 'grub-mkfont' already satisfy this requirement. =A0=
Fonts
>> > > created by my old Java 'fonttool' do not, and cannot be used any lon=
ger.
>> > >
>> > > The font loader verifies that fonts fulfill the character ordering
>> > > requirement, refusing to load invalid fonts, but the primary change =
is
>> > > in the 'find_glyph()' function, which now uses a binary search rathe=
r
>> > > than a linear search to find the glyph.
>> >
>> > Very nice!
>> >
>> > With this patch, how does retrieving glyphs from the complete unicode =
font
>> > compare to retrieving glyphs (without the patch) from the ascii ascii =
one?
>>
>> Here is the result of my benchmark with two kinds of text:
>> (1) 104 characters of ASCII English text, and
>> (2) 104 Unicode characters randomly selected from the characters in
>> =A0 =A0 unifont, uniformly distributed over all 61050 characters in the
>> =A0 =A0 font.
>>
>> Also, I ran the tests with both the 'ascii.pf2' and 'unicode.pf2' font
>> files generated by GRUB's Makefile. =A0Here are the results:
>>
>> ''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
>> 9 February 2009 videotest bench, text rendering
>> benchmark 640x480 resolution
>> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ASCII Text =
=A0Unicode Text
>> Algorithm =A0 =A0 =A0 Unifont used =A0 (Chars/s) =A0 (Chars/s)
>> --------------- ------------- ---------- =A0------------
>> Linear search =A0 ASCII Font =A0 =A0 =A0255113 =A0 =A0 =A0 12098 [1]
>> Linear search =A0 Unicode Font =A0 =A0250874 =A0 =A0 =A0 23068 [2]
>> Binary search =A0 ASCII Font =A0 =A0 =A0255746 =A0 =A0 =A0 96231 [1]
>> Binary search =A0 Unicode Font =A0 =A0255113 =A0 =A0 =A0194741 [2]
>>
>> [1] Note that using the ASCII font for Unicode text results in a
>> =A0 =A0 performance hit because the grub_font_draw_string() function wil=
l
>> =A0 =A0 use font fallback to search for the missing glyphs in another
>> =A0 =A0 font. =A0I had other fonts loaded while running the benchmark, s=
o
>> =A0 =A0 GRUB had to scan them for the missing characters.
>>
>> [2] These numbers, for full Unicode text with the full unifont, show
>> =A0 =A0 the improvement in worst-case performance when using the binary
>> =A0 =A0 search versus linear search.
>> ''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
>>
>> Note that most of the time is now spent actually rendering the bitmaps
>> on screen (instead of retrieving glyphs from the font), which actually
>> takes longer for the Unicode text because many of the glyphs are wider
>> than the English ASCII characters.
>>
>> (BTW, is there any way to run GRUB in a profiler? =A0I'd like to know
>> where the graphics performance bottlenecks are.)
>>
>> > Can we make unicode font the default now?
>>
>> I think so. =A0Using the full Unicode font does not seem to have a
>> significant effect on rendering speed now. =A0I will commit the patch if
>> it looks OK to you.
>>
>
> Now that Vladimir finally commited this, should we make it now the
> default or not?
I think we can make unicode fonts default now. Don't get too
overexcited though: we still lack ligatures. I don't know if composing
accents work and no bidi.But this subset is already enough to support
all European languages, Chinese, Korean and Japanese as long
characters are precomposed
> --
> Felix Zielcke
>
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


