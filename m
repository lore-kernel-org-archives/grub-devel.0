Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCOBM-0005IU-Tp
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 18:48:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCOBL-0005I4-6p
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:48:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCOBJ-0005HS-J7
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:48:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCOBJ-0005HM-9H
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:48:29 -0500
Received: from wa-out-1112.google.com ([209.85.146.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <plr.vincent@gmail.com>) id 1JCOBJ-00084G-0E
	for grub-devel@gnu.org; Tue, 08 Jan 2008 18:48:29 -0500
Received: by wa-out-1112.google.com with SMTP id k34so30662wah.10
	for <grub-devel@gnu.org>; Tue, 08 Jan 2008 15:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=N/Z+3pQSu6r5Gmy3HemSX4aRlnXbVp4It6RzlRReQuY=;
	b=n84V1m79sKQwQS/EFq4IoWRrAdODcH2+Cefw6tbAGYyuus5ZDiZaGMpCdY23fvw9Lo6NbOgPA6yhIH0VtRFfiOJi4u/zHdaF4lzzdRgz47oFYORhRzZ9GJWqKOLmATjbqzqecmIzuN0XQAyfg6kYKfwZZybHLWUYomEd+vAJKS0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jgoRAyKHKYumMoGtPE39OMPDAfjeT0Jn0cT3FEJFYXakIXwQPslQV9eZC/3E7T4s7n6Y3Z8NAhxlX/lJ8u96Z0Oj8r8Scv8cc5O+W+dEPw8kzIEKRjzadFACIIy2GaZH18I08kAvjrJ4Q8b677xhekxd8ALZYC/CytovCPRksMY=
Received: by 10.114.15.1 with SMTP id 1mr44434wao.27.1199836107626;
	Tue, 08 Jan 2008 15:48:27 -0800 (PST)
Received: by 10.114.24.20 with HTTP; Tue, 8 Jan 2008 15:48:27 -0800 (PST)
Message-ID: <6453447c0801081548w517b689fj2c487d9c24667a07@mail.gmail.com>
Date: Wed, 9 Jan 2008 00:48:27 +0100
From: "Vincent Pelletier" <plr.vincent@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080108233718.GB10662@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080108105057.GA24604@thorin> <1199816665.30874.13.camel@dv>
	<20080108202455.GA22878@thorin> <1199833036.21357.12.camel@dv>
	<20080108233718.GB10662@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: contradiction in boot/i386/pc/boot.S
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
X-List-Received-Date: Tue, 08 Jan 2008 23:48:31 -0000

On Jan 9, 2008 12:37 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Jan 08, 2008 at 05:57:16PM -0500, Pavel Roskin wrote:
> > That's
> > something I'll rather not do without seeing the original bug reports.
>
> Same here.  Maybe Okuji will know..

I have a box with this bug - sadly, I will not be able to reach it
within the next 2 months - so I can test various proposals if provided
with patches :) .

IIRC originaly this fix was dropped from gub to grub2, and I re-raised
the issue. But that's all, I don't think I touched the code.

Vincent Pelletier


