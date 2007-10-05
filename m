Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Idn0b-0007Kb-4x
	for mharc-grub-devel@gnu.org; Fri, 05 Oct 2007 09:14:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Idn0Z-0007Jj-Oe
	for grub-devel@gnu.org; Fri, 05 Oct 2007 09:14:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Idn0Y-0007Iu-Bd
	for grub-devel@gnu.org; Fri, 05 Oct 2007 09:14:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Idn0X-0007Im-Ta
	for grub-devel@gnu.org; Fri, 05 Oct 2007 09:14:21 -0400
Received: from ug-out-1314.google.com ([66.249.92.175])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lydianknight@gmail.com>) id 1Idn0X-0000py-EI
	for grub-devel@gnu.org; Fri, 05 Oct 2007 09:14:21 -0400
Received: by ug-out-1314.google.com with SMTP id m4so556971uge
	for <grub-devel@gnu.org>; Fri, 05 Oct 2007 06:14:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to:references:content-type:date:message-id:mime-version:x-mailer:content-transfer-encoding;
	bh=hIvfzosrTlSGECN1e7m2DiALUbuSr4+X/B0sJwVIvUY=;
	b=XVfZrUmCuHhl49Ocao8HUBYUO78ma6+DbM9H9EaMLLMOyQxZio/hGeq9g3kS6376PPIK3bPgiVuuKQ4Ord06uQ52CL1vyrlbgvG8pbs08bEheSh/zKpZTaTyR5KKG6AQvyWVTPz3RJ1L8ZZBF3W9npohGAl2xu8qUWputmd43b8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:subject:from:to:in-reply-to:references:content-type:date:message-id:mime-version:x-mailer:content-transfer-encoding;
	b=hS6OO2Xa1WBgueFJpQeJjDl6eJgP255J7NU0xFulEwFm3MTy9wP/zXZpcnl7hCvmn+3sQNI2kIzJNS/EMzrWZJ8LU8R+NmB13kWc+/aRzZAQYCEe4Rom8dmV3Xzio8KKaQogQMCmsgAa7jkRPBtm+F54pm3S/XWlHFGiCW0zxro=
Received: by 10.67.16.2 with SMTP id t2mr3300461ugi.1191590059912;
	Fri, 05 Oct 2007 06:14:19 -0700 (PDT)
Received: from ?192.168.1.20? ( [88.25.47.130])
	by mx.google.com with ESMTPS id z33sm3332920ikz.2007.10.05.06.14.17
	(version=SSLv3 cipher=RC4-MD5); Fri, 05 Oct 2007 06:14:18 -0700 (PDT)
From: Julio Meca Hansen <lydianknight@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20071005115952.GA32297@thorin>
References: <1191479331.2427.0.camel@mobile.box.org>
	<20071004205358.GC23726@thorin>
	<1191534607.2586.5.camel@mobile.box.org>
	<20071005115952.GA32297@thorin>
Content-Type: text/plain
Date: Fri, 05 Oct 2007 15:15:13 +0200
Message-Id: <1191590113.2422.9.camel@mobile.box.org>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.1 
Content-Transfer-Encoding: 7bit
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: multiboot code asking for stubs-32.h under x86-64?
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
X-List-Received-Date: Fri, 05 Oct 2007 13:14:24 -0000

On Fri, 2007-10-05 at 13:59 +0200, Robert Millan wrote:
> On Thu, Oct 04, 2007 at 11:50:07PM +0200, Julio Meca Hansen wrote:
> > hmm... a regression test? but... the only thing that's not behaving
> > properly in my almost-fully-compiled system is the search for
> > stubs-32.h, I suppose the correct behaviour would be to search just for
> > stubs.h or in the excessive case, for stubs-64.h, but as I have a pure64
> > system there's not any presence of 32bit libraries...
> > 
> > anyway... if grub-1.95 can support journaled ext3 filesystems, it would
> > suffice to me, but I'm not sure and I was quite afraid of messing
> > something...
> > 
> > to be honest, I'm not much of an experienced programmer in linux and
> > performing a regression tests looks like a bit difficult, and you're
> > refering to wine instructions, but my system, to be clear... just needs
> > grub2 in order to obtain the 'stage 1' system status, that's...
> > 
> > just pure console linux, no aditional libraries, not any kind of X
> > server, no desktop, and so on... so I need this step successfully
> > fulfilled
> 
> Why are you compiling GRUB in 64-bit mode then?  It's not supported yet.
> 
> Doesn't the build system automaticaly ressort to 32-bit build for you?
> 

You leave me quite 'impressed' in the desillusional way haha but it's
ok, but try to understand my point of view for a moment...

I have a 64bit capable machine so I would like to have a 64bit system,
the previous time I built my 64bit system, used grub-0.97 because I
actually had a 32bit installation in another partition, so it did the
trick for me, but if I'm going for the *absolute* way I can't have a
32bit bootloader but a 64bit one, that's the reason I want to compile
grub2 for 64bit mode and you have to take into account my toolchain is
non-multilib (at least that's what suggests the installation method), so
I cannot produce any kind of 32bit code, but from the console output is
like I *almost* managed to get it done, just this stubs-32.h
non-existent reference blew my attempt...

And in the installation instructions I posted... they belong to the CLFS
Trac, and if the author (Joe Ciccone) stands grub2 can be compiled with
the given options, at least we can confirm that grub2 actually
*compiles* in pure 64bit mode, but not cvs grub2, that's what I asked
what could I do with this error, just that... :(

Isn't really any solution to this?

Julio



