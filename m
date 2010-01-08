Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NTHlt-00053j-1A
	for mharc-grub-devel@gnu.org; Fri, 08 Jan 2010 11:33:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NTHlr-00052V-3v
	for grub-devel@gnu.org; Fri, 08 Jan 2010 11:33:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NTHlm-0004zf-Ix
	for grub-devel@gnu.org; Fri, 08 Jan 2010 11:33:06 -0500
Received: from [199.232.76.173] (port=39260 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NTHlm-0004zY-7n
	for grub-devel@gnu.org; Fri, 08 Jan 2010 11:33:02 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:61021)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1NTHll-0006cV-51
	for grub-devel@gnu.org; Fri, 08 Jan 2010 11:33:01 -0500
Received: by fxm28 with SMTP id 28so10738793fxm.26
	for <grub-devel@gnu.org>; Fri, 08 Jan 2010 08:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=uy65WqHgmABnGTDvZWhrbp7Sefpca/fsW/9oZrI/n+8=;
	b=VT95rUOAGRPtvSMN2LY4Zjdgcgx697tiNWWZpHLduZYFo5czNQZ41HWKm7pGIM2ayH
	1aALz4/BnpVg/r4ztoSrRkLGXxejIF2T6pJg54vPYg4QG0A4pfiwZ6ZXjA3vxAQqH3NE
	7zTKW3+XwbctLivfz1fvBCPUAXf5XC77wNT4E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=ee2iCL09/44/y+UUmzwg8VuqbMk0RBmwTXeOvCsZ5fSk2xbVIbChXhfmaVfSzxi4Cj
	NqXpkqADXOHpfCT+h7FSvysfGNBeDTlqXoGePREVgmZiP2csUNrw5Mvb4/mh4T0YlR3y
	oEULQ6zvfMHzHcFe8eW1bC+YWJO8cvhVIHePA=
Received: by 10.86.6.2 with SMTP id 2mr9253fgf.22.1262968378777;
	Fri, 08 Jan 2010 08:32:58 -0800 (PST)
Received: from shiva.selfip.org ([115.187.37.98])
	by mx.google.com with ESMTPS id 16sm8327796fxm.0.2010.01.08.08.32.55
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 08 Jan 2010 08:32:57 -0800 (PST)
Date: Fri, 8 Jan 2010 21:54:58 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20100108215458.31c5725d@shiva.selfip.org>
In-Reply-To: <20100107151345.GE3010@turki.gavron.org>
References: <20100107195957.793f75e7@shiva.selfip.org>
	<20100107151345.GE3010@turki.gavron.org>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.3; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB 1.98 available in debian lenny, How to get fancy terminal ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 08 Jan 2010 16:33:07 -0000

On Thu, 07 Jan 2010 10:13:45 -0500
Chris Jones <cjns1989@gmail.com> wrote:

> On Thu, Jan 07, 2010 at 09:29:57AM EST, J. Bakshi wrote:
> 
> > Hello everyone,
> > 
> > I am happy to see the availability of grub 1.98 in debian lenny
> > after the up-gradation I did yesterday night. The /boot/grub folder
> > now contains  unicode.pf2, unicode.ppf as well as GRUBtheme folder
> > containing winter etc. theme. Is there any doc to configure the
> > themes, vga terminal etc, so that I can do some experiment with all
> > these cool features ?
> 
> debian lenny?
> 
> | $ apt-get update
> | ...
> | $ apt-show-versions grub-pc
> | grub-pc/lenny uptodate 1.96+20080724-16
> | $ apt-show-versions grub2
> | grub2/lenny uptodate 1.96+20080724-16
> | $ apt-show-versions grub-common
> | grub-common/lenny uptodate 1.96+20080724-16
> | $ apt-get install grub2
> | Reading package lists... Done
> | Building dependency tree
> | Reading state information... Done
> | grub2 is already the newest version.
> | 0 upgraded, 0 newly installed, 0 to remove and 12 not upgraded.
> 
> or are you talking about testing or unstable?
> 
> CJ

I apologize for the mistake. It is squeeze; debian testing.


