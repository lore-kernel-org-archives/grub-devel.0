Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N25Sy-0007G1-3R
	for mharc-grub-devel@gnu.org; Sun, 25 Oct 2009 11:57:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N25Sx-0007Fo-4P
	for grub-devel@gnu.org; Sun, 25 Oct 2009 11:57:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N25Sr-0007FA-O3
	for grub-devel@gnu.org; Sun, 25 Oct 2009 11:57:09 -0400
Received: from [199.232.76.173] (port=48629 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N25Sr-0007F7-JQ
	for grub-devel@gnu.org; Sun, 25 Oct 2009 11:57:05 -0400
Received: from mail-px0-f203.google.com ([209.85.216.203]:39716)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N25Sq-00070e-6J
	for grub-devel@gnu.org; Sun, 25 Oct 2009 11:57:04 -0400
Received: by pxi41 with SMTP id 41so2158271pxi.24
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 08:57:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=2EmzNdGmwbJCcqbvE5/rieXQxDhbJlGgdnyxEI6+y3k=;
	b=olvH3B5c9OMO3X9NwK+QOwg8UXkGR5f0aviJL7J7EwG/HseEzYlL+ne7Vdkon03fMD
	LKXCl4ScgENVkS++7jU0hs4RWLJDzTkTavDzv4MQjN4E5WrbLcHI+nGH1aGTvlUjMD9U
	Ue3FGX2ud1qDWLDFnjWv+vMSN0+/Sa5XjKMUU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=J/l7/Oq8Fa+fj+aN5TOF6B1ESGgxb76faEXU8QT829E7O61f/Ywmi6okV9d59AzdGf
	1lPZccCk5+CVX4ClYrGpKJyviESL7itgsQzd3Tjvmf8FbUM2rjQCdoD4S3mP2ewze0g/
	Qj0oVrp47JFjBfCQ4gsTNz+3x44FeTK5u2pMA=
MIME-Version: 1.0
Received: by 10.140.200.15 with SMTP id x15mr1953844rvf.129.1256486222700; 
	Sun, 25 Oct 2009 08:57:02 -0700 (PDT)
In-Reply-To: <4AE46D3E.8050700@scarlet.be>
References: <KRWS8O$9B9756AFC9719FB815AF808F58014F73@scarlet.be>
	<ca0f59980910220231udbf5cb5jf2a8043304e0130e@mail.gmail.com>
	<4AE21358.60906@scarlet.be>
	<ca0f59980910232313h7e7e4d6eu223ad29d5f37d481@mail.gmail.com>
	<4AE46D3E.8050700@scarlet.be>
Date: Sun, 25 Oct 2009 23:57:02 +0800
Message-ID: <ca0f59980910250857k3ee8da2bw8a2f9cf5a08cfc68@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Sun, 25 Oct 2009 15:57:11 -0000

On Sun, Oct 25, 2009 at 11:22 PM, rubisher <rubisher@scarlet.be> wrote:
> at least i didn't encountered anymore ofs panic but in grub rescue sheel
> 'ls' just return an empty line;
> I can just grab 'lsmod' info:
> sh:grub> lsmod
> Name =A0 =A0Ref Count =A0 =A0 =A0 Dependencies
> linux =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =A0 boot,elf
> elf =A0 =A0 2 =A0 =A0 =A0 =A0 =A0 =A0 =A0 gzio
> gzio =A0 =A03
> ls =A0 =A0 =A01 =A0 =A0 =A0 =A0 =A0 =A0 =A0 normal,extcmd
> extcmd =A02
> sh =A0 =A0 =A01 =A0 =A0 =A0 =A0 =A0 =A0 =A0 normal
> normal =A04 =A0 =A0 =A0 =A0 =A0 =A0 =A0 boot
> boot =A0 =A06
> part_msdos =A0 =A0 =A01
> fat =A0 =A0 1
> minicmd 1
>
> but if I try to add another module (e.g. scsi or what else) it always
> respond:
> "error: invalid arch independent ELF magic"

Hi,

You shouldn't need scsi, which is used by ata module to access pci
bus, but openfirmware would export the boot disk for you.

Use these command:

set debug=3Ddisk
ls

This should print some debug information in grub console.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


