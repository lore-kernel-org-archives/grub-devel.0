Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5cau-0000xW-NV
	for mharc-grub-devel@gnu.org; Wed, 04 Nov 2009 04:56:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5cas-0000wk-BU
	for grub-devel@gnu.org; Wed, 04 Nov 2009 04:55:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5can-0000sv-2H
	for grub-devel@gnu.org; Wed, 04 Nov 2009 04:55:57 -0500
Received: from [199.232.76.173] (port=56436 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5cam-0000so-TX
	for grub-devel@gnu.org; Wed, 04 Nov 2009 04:55:52 -0500
Received: from hel.is.scarlet.be ([193.74.71.26]:36519)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <rubisher@scarlet.be>) id 1N5cal-00027K-I4
	for grub-devel@gnu.org; Wed, 04 Nov 2009 04:55:51 -0500
Received: from webmail.scarlet.be (gresham.is.scarlet.be [193.74.71.215])
	by hel.is.scarlet.be (8.14.2/8.14.2) with ESMTP id nA49tmif029965
	for <grub-devel@gnu.org>; Wed, 4 Nov 2009 10:55:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=scarlet.be; s=scarlet;
	t=1257328549; bh=L1Ur2WT/2EWNQNLID5+ndKHou9M6DmcmbUUjNTm0H6M=;
	h=MIME-Version:Date:From:To:Subject:In-Reply-To:References:
	Message-ID:Content-Transfer-Encoding:Content-Type;
	b=Oocxo18Lm8Eb8MG1kpGt9wIwNlMif/ktqXUdSk6QZPLz3J8TpXxO/B9IDIffQwVBy
	fM+OLv7+kbr8qTAU0HpGu321+8dAuO2EtcwV6v8cp46fXt1KFrEfFhd7ek+sScSoDD
	W34kTxlD+pE+I+ckHb4jfKyBEipiKaX7XdXZ5aYM=
MIME-Version: 1.0
Received: from 57-67-177-38.mastercard.com [57.67.177.38]
	with HTTP/1.1 (POST); Wed, 04 Nov 2009 10:55:48 +0100
Date: Wed, 04 Nov 2009 10:55:48 +0100
From: rubisher <rubisher@scarlet.be>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1257257373.3366.3.camel@fz.local>
References: <1251463992.2547.24.camel@fz.local> <20090828162828.GB14976@thorin>
	<1251482319.2547.48.camel@fz.local> <20090828235514.GA17856@thorin>
	<1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local> <20091101220443.GA10713@thorin>
	<1257152083.3220.0.camel@fz.local>
	<3dcabc6941f94354cfb8f8ba8422a07d@scarlet.be>
	<1257244422.3366.2.camel@fz.local>
	<9780cc18280c05eadda3ae88117390eb@scarlet.be>
	<1257257373.3366.3.camel@fz.local>
Message-ID: <bf230c153fb88afda22753b206d0e45a@scarlet.be>
X-Sender: rubisher@scarlet.be
User-Agent: Scarlet Webmail
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset=UTF-8
X-DCC-scarlet.be-Metrics: hel 20001; Body=1 Fuz1=1 Fuz2=1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATH] grub-mkrelpath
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
X-List-Received-Date: Wed, 04 Nov 2009 09:55:58 -0000

Felix,

On Tue, 03 Nov 2009 15:09:33 +0100, Felix Zielcke <fzielcke@z-51.de>
wrote:
> Am Dienstag, den 03.11.2009, 14:51 +0100 schrieb rubisher:
>> On Tue, 03 Nov 2009 11:33:42 +0100, Felix Zielcke <fzielcke@z-51.de>
>> wrote:
>> > Am Dienstag, den 03.11.2009, 11:21 +0100 schrieb rubisher:
>> >> Hello Felix,
>> >> 
>> >> On Mon, 02 Nov 2009 09:54:43 +0100, Felix Zielcke <fzielcke@z-51.de>
>> >> wrote:
>> >> > Am Sonntag, den 01.11.2009, 23:04 +0100 schrieb Robert Millan:
>> >> >> On Sun, Nov 01, 2009 at 04:39:42PM +0100, Felix Zielcke wrote:
>> >> >> > 
>> >> >> > I added now a comment that this shouldn't ever happen.
>> >> >> > 
>> >> >> > New version avaible at
>> >> >> > bzr+ssh://bzr.savannah.gnu.org/grub/people/fzielcke/mkrelpath
>> >> >> 
>> >> [snip]
>> >> 
>> >> I am trying to build your mkrelpath branch on my ppc with debian
>> gcc-4.4
>> >> latest unstable release 4.4.2-1 and failed to build as far as I
>> >> understand
>> >> because isystem syntax is not correct; following diff help me to
>> complete
>> >> the build:
>> > 
>> > Which is the same as in trunk.
>> right no issue to compile trunk 2676 but as following way (svn 2676):
> 
> Right trunk contains my -I($srcdir)/include fix.
> merged now.
Sorry I don't agree with your fix:

here is what I grab from gcc-4.4 manual online:
-isysroot dir
This option is like the --sysroot option, but applies only to header 
files. See the --sysroot option for more information.

--sysroot=dir
Use dir as the logical root directory for headers and libraries. For 
example, if the compiler would normally search for headers in /usr/include
and 
libraries in /usr/lib, it will instead search dir/usr/include and
dir/usr/lib.
If you use both this option and the ?-isysroot? option, then the --sysroot
option will apply to libraries, but the ?-isysroot? option will apply to 
header files.
The GNU linker (beginning with version 2.16) has the necessary support for
this option. If your linker does not support this option, the header file 
aspect of --sysroot will still work, but the library aspect will not.

as far as I understand, this spec doesn't says that 'dir' has some default
value so may be the precompiler issue here is that without --sysroot or
--isysroot cpp collect garbage as 'dir' and failed to work (sorry I don't
remember how to trace in detail gcc to proof my hypothesis) but following
patch actually works to me on your branches 1802 and latest 1803:
--- ./Makefile.in.orig  2009-11-04 07:20:46.000000000 +0000
+++ ./Makefile.in       2009-11-04 07:57:44.000000000 +0000
@@ -75,7 +75,7 @@
 TARGET_MODULE_FORMAT = @TARGET_MODULE_FORMAT@
 TARGET_APPLE_CC = @TARGET_APPLE_CC@
 OBJCONV = @OBJCONV@
-TARGET_CPPFLAGS = @TARGET_CPPFLAGS@ -isystem=$(srcdir)/include
-I$(srcdir)/include -I$(builddir) -I$(builddir)/include \
+TARGET_CPPFLAGS = @TARGET_CPPFLAGS@ -isysroot$(srcdir) -isystem=/include
-I$(builddir) -I$(builddir)/include \
        -Wall -W
 TARGET_LDFLAGS = @TARGET_LDFLAGS@
 TARGET_IMG_LDSCRIPT = @TARGET_IMG_LDSCRIPT@
=== <> ===


> But I still have the feeling using -isystem is wrong at all or at least
> the =.
Well as far as I understand, yes for cross-compiling that would make stuff
easier?

A quick look at linux kernel build, it shows that also use -isystem but
not yet with '=' option so may be my previous patch would be more relevant.

I let you appreciate.

Tx,
    J.

PS: any idea where (in which part of this proj) should I have a look to
learn why ofs doesn't reach to find disks and their structures?)








