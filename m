Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N45pX-0007m6-RO
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 00:44:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N45pV-0007lt-Ry
	for grub-devel@gnu.org; Sat, 31 Oct 2009 00:44:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N45pQ-0007j5-3a
	for grub-devel@gnu.org; Sat, 31 Oct 2009 00:44:44 -0400
Received: from [199.232.76.173] (port=54639 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N45pQ-0007iy-0l
	for grub-devel@gnu.org; Sat, 31 Oct 2009 00:44:40 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:45607)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N45pP-0000U6-KO
	for grub-devel@gnu.org; Sat, 31 Oct 2009 00:44:39 -0400
Received: by pwj10 with SMTP id 10so1035075pwj.26
	for <grub-devel@gnu.org>; Fri, 30 Oct 2009 21:44:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=4q5mlorQ1I7/ElMKzRRqcvEqxYwX4qN5cRE3yjMhZBw=;
	b=YZ6sKVWS+jYAB4pZeLJ8JK+XSUkZq0tlBbJMaxwrvelYLcys0tsL2XJhhIup5G54K/
	ID7PLA03awFeg+oxe7k0T7hy/vaZbge/laZazLjPeYP33mZjuGLAEnYEqXGBDQUxxOny
	RZ3aH5OFOLcuSP0S5Pw5q/fs90PtnYY3TFGxw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=I5/xOezSNMHJ2Dd0uzR9lXuBDk3S6/zVDJ7ODpvY4M58EGk+HuOk0Uvw+uVLKu+X7m
	DCHoJFqvV87TZMQaAB3lJE5zhzJvCRe1DOTkFlMmYb1uctFBpFwQzPLmcLA3CWWHMfK7
	CtVox91XvvI3FrJHS92HA/MHRx3yZK5vFFVVA=
Received: by 10.115.85.6 with SMTP id n6mr2212601wal.74.1256964278060;
	Fri, 30 Oct 2009 21:44:38 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.39.137])
	by mx.google.com with ESMTPS id 23sm515022pzk.12.2009.10.30.21.44.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 30 Oct 2009 21:44:37 -0700 (PDT)
Date: Sat, 31 Oct 2009 10:07:02 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20091031100702.4ac1c168@shiva.selfip.org>
In-Reply-To: <4AEB4474.7010801@gmail.com>
References: <20091029202000.61a00e31@shiva.selfip.org>
	<4AE9B79D.7050408@gmail.com>
	<20091029220121.792a3ce2@shiva.selfip.org>
	<4AEB4474.7010801@gmail.com>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.2; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: success booting hdt.c32 module with memdisk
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
X-List-Received-Date: Sat, 31 Oct 2009 04:44:46 -0000

On Fri, 30 Oct 2009 20:54:28 +0100
Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:

> J. Bakshi wrote:
> > On Thu, 29 Oct 2009 16:41:17 +0100
> > Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:
> >
> >   
> >> Hello
> >> J. Bakshi wrote:
> >>     
> >>> Hello list,
> >>>
> >>> Finally I got success booting hdt.c32 module ( hdt = hardware
> >>> detection tool) with the latest floppy image released by hdt team.
> >>> hdt.c32 is a syslinux module. As per their suggestion the
> >>> following config works for me from usb stick.
> >>>
> >>> menuentry HDT {
> >>> linux16 /memdisk
> >>> initrd16 /<hdt_floppy_image>
> >>> }
> >>>
> >>> Though it would be nice to see grub's power to directly load
> >>> syslinux module like this one :-)
> >>>
> >>>   
> >>>       
> >> I would be happy to have syslinux com32 glue level. Are you
> >> willing to code one?
> >>     
> >
> > I would Love to do so but as a Linux sysadmin my programming
> > knowledge is restricted in shell-script :-( If you permit me and
> > show me the direction then I can ask the required info at hdt group.
> >
> >   
> Basically you just need to get coding
> 1) Verify that the module is under compatible license
> 2) Put it into grub2 directory and add to rmk file
> 3) Fix all compile errors
> Binary compatibility is more difficult to get binary compatibility but
> is probably useless too as anyway you can't have non GPLv3+-compatible
> modules so source compatibility is enough. Additionally having them as
> source in grub-extras potentially makes it useful on non-pc as well
> 

Ok, then let me collect the license info first and the required module dependency from hdt group. I am sure inclusion of hdt in grub2 will give it an extra potential :-)


