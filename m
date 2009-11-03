Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N5GWg-0003JN-VF
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2009 05:22:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N5GWe-0003HB-EU
	for grub-devel@gnu.org; Tue, 03 Nov 2009 05:22:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5GWZ-0003Ci-93
	for grub-devel@gnu.org; Tue, 03 Nov 2009 05:22:07 -0500
Received: from [199.232.76.173] (port=41748 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5GWZ-0003CS-18
	for grub-devel@gnu.org; Tue, 03 Nov 2009 05:22:03 -0500
Received: from hel.is.scarlet.be ([193.74.71.26]:41524)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <rubisher@scarlet.be>) id 1N5GWY-0002e2-DD
	for grub-devel@gnu.org; Tue, 03 Nov 2009 05:22:02 -0500
Received: from webmail.scarlet.be (gresham.is.scarlet.be [193.74.71.215])
	by hel.is.scarlet.be (8.14.2/8.14.2) with ESMTP id nA3ALv43004017
	for <grub-devel@gnu.org>; Tue, 3 Nov 2009 11:21:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=scarlet.be; s=scarlet;
	t=1257243718; bh=T3hNmVReZu3sM/b9NzQTkaP5g390q8KfHBwH2z2hG1o=;
	h=MIME-Version:Date:From:To:Subject:In-Reply-To:References:
	Message-ID:Content-Transfer-Encoding:Content-Type;
	b=E1Bsft2Ab4XiwbvA4monZVG+QlzFk0ThJtjoUm4F3/govtwqn0UKOW7FBrQtguCQd
	1o7Y6MsLIlu3D6jblgfdMjY/5I09JumxYKl2g9tyZy/LaeyPxSXBrr9iAAbEh0efb1
	d7m5qRWw0KWyi5Cd7hCS6lLyhCbGau4hNON92qCM=
MIME-Version: 1.0
Received: from 57-67-177-38.mastercard.com [57.67.177.38]
	with HTTP/1.1 (POST); Tue, 03 Nov 2009 11:21:57 +0100
Date: Tue, 03 Nov 2009 11:21:57 +0100
From: rubisher <rubisher@scarlet.be>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1257152083.3220.0.camel@fz.local>
References: <1251463992.2547.24.camel@fz.local> <20090828162828.GB14976@thorin>
	<1251482319.2547.48.camel@fz.local> <20090828235514.GA17856@thorin>
	<1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local> <20091101220443.GA10713@thorin>
	<1257152083.3220.0.camel@fz.local>
Message-ID: <3dcabc6941f94354cfb8f8ba8422a07d@scarlet.be>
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
X-List-Received-Date: Tue, 03 Nov 2009 10:22:08 -0000

Hello Felix,

On Mon, 02 Nov 2009 09:54:43 +0100, Felix Zielcke <fzielcke@z-51.de>
wrote:
> Am Sonntag, den 01.11.2009, 23:04 +0100 schrieb Robert Millan:
>> On Sun, Nov 01, 2009 at 04:39:42PM +0100, Felix Zielcke wrote:
>> > 
>> > I added now a comment that this shouldn't ever happen.
>> > 
>> > New version avaible at
>> > bzr+ssh://bzr.savannah.gnu.org/grub/people/fzielcke/mkrelpath
>> 
[snip]

I am trying to build your mkrelpath branch on my ppc with debian gcc-4.4
latest unstable release 4.4.2-1 and failed to build as far as I understand
because isystem syntax is not correct; following diff help me to complete
the build:
--- ./Makefile.in.orig  2009-11-03 09:21:53.000000000 +0000
+++ ./Makefile.in       2009-11-03 09:22:12.000000000 +0000
@@ -75,7 +75,7 @@
 TARGET_MODULE_FORMAT = @TARGET_MODULE_FORMAT@
 TARGET_APPLE_CC = @TARGET_APPLE_CC@
 OBJCONV = @OBJCONV@
-TARGET_CPPFLAGS = @TARGET_CPPFLAGS@ -isystem=$(srcdir)/include
-I$(builddir) -I$(builddir)/include \
+TARGET_CPPFLAGS = @TARGET_CPPFLAGS@ -isystem $(srcdir)/include
-I$(builddir) -I$(builddir)/include \
        -Wall -W
 TARGET_LDFLAGS = @TARGET_LDFLAGS@
 TARGET_IMG_LDSCRIPT = @TARGET_IMG_LDSCRIPT@
=== <> ===
(i.e. I have to rm '=' between isystem and its arg)

I don't know if it's specific to ppc arch, sorry.

Tx,
    J.









