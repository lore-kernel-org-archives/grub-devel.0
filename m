Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB8uW-0008I0-MS
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 10:54:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB8uU-0008Fr-FR
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:54:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB8uR-0008DX-1u
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:54:46 -0400
Received: from [199.232.76.173] (port=56909 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB8uQ-0008DE-MJ
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:54:42 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:51711)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MB8uP-0002lB-SW
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:54:42 -0400
Received: by bwz5 with SMTP id 5so8345420bwz.42
	for <grub-devel@gnu.org>; Mon, 01 Jun 2009 07:54:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=LGUZjTMpqgdACDG8gV2/hBJnt8yEE5pGdWq/EOC1MKA=;
	b=YDU+tqF0xsGRPrc7TS+bsmvC3U3ZTB50h1OZ9IwF4ymDH7kSxZPaj2gdFJ7/tZB4Ex
	9cBRsr5xbUcnc/Ce72wS3UQSxcCSpDPMs2y18v7DEpMJFR4qa7rIWn3Aaw/ven8bA+JP
	zrCOHRwR9nUlgO7kAywwdH5ehuPi3tqc/Eyvk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=swlfg78CuGY2wwy/quIEZgDheh6n2YZiNfM/AhiUBHBemlk6yTo6yvGgeTE5pdRB1B
	Wj1Rh8cf9eFyLfvGlZK+EBPAnCYUtvBKA3eN9NrcAdgYfj0AY85chEtZTy7VuuWY2TSI
	cVFSVtLQWsbWxwRxeut60BkSQORYDTEcRyJgw=
MIME-Version: 1.0
Received: by 10.204.50.195 with SMTP id a3mr5768492bkg.123.1243868080250; Mon, 
	01 Jun 2009 07:54:40 -0700 (PDT)
In-Reply-To: <4A23EA42.9080103@ed.ac.uk>
References: <4A23EA42.9080103@ed.ac.uk>
Date: Mon, 1 Jun 2009 16:54:40 +0200
Message-ID: <d7ead6de0906010754j47b45724i145d6ddc994413fe@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: background image support in for efi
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
X-List-Received-Date: Mon, 01 Jun 2009 14:54:46 -0000

On Mon, Jun 1, 2009 at 4:48 PM, James Jarvis <James.Jarvis@ed.ac.uk> wrote:
> I note that the vbe module is not created when compiling for efi platform.
>
> Am I right to assume then that splash images are not supported on the EFI
> platform (i386 and x86_64).
>
> If adding it is a short/simple task I may consider it but knowing whether it
> is worthwhile would be a useful start.
This is authomatic once I complete vbe/framebuffer split (now I have
time for it at last)
>
> James
>
> --
> The University of Edinburgh is a charitable body, registered in
> Scotland, with registration number SC005336.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


