Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeGOM-0001nk-UW
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 18:45:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeGOL-0001m2-CY
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:45:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeGOG-0001iA-LF
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:45:56 -0400
Received: from [199.232.76.173] (port=48075 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeGOG-0001i7-G5
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:45:52 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:37923)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MeGOG-00058Z-4M
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:45:52 -0400
Received: by fxm26 with SMTP id 26so237195fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 15:45:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xYtye9WoKW0glSW6KlwVR8IA265IQmQPB+aljVVEcJg=;
	b=ofCxCUTRwyYp7XgRJFLNdY/hhqaot73lbyXEpTuYnteB1iVYKyB7atBoBkv9Z8F6W1
	R8VzHUoYzZO2fWH8Jft4ubGOXOEsOUiVhPEErcQL2XZZH2kYQZSl2CX8edsWjJ34Mhfn
	QJ4OfRYq1kN3Erhy+rXhFmBaQzPe/ateVdizY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=lDUJQV5lU4ISuupqrjWS8zZr6GolL1jsS8JRxTIyQYWCfbYXIeOT+t9dJCpWfXdGJ1
	/XjVE1qoeKQ4gVg0/QgCp9LNY3qD3AOfKGT49grneDBoVVqZyZivQ6V+kfPjV4BAnL0c
	2f05GdIniwQPN8/DtTyJBbtiCGcXLd2NBWksk=
MIME-Version: 1.0
Received: by 10.204.34.65 with SMTP id k1mr292349bkd.111.1250808351151; Thu, 
	20 Aug 2009 15:45:51 -0700 (PDT)
In-Reply-To: <1250806721.2668.62.camel@mj>
References: <1244022215.3429.17.camel@fz.local> <1244062540.20653.11.camel@mj>
	<1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
	<20090819151821.GC7859@thorin> <1250806721.2668.62.camel@mj>
Date: Fri, 21 Aug 2009 00:45:51 +0200
Message-ID: <d7ead6de0908201545t5f2b9e8dg4053404f36d101ef@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Thu, 20 Aug 2009 22:45:57 -0000

On Fri, Aug 21, 2009 at 12:18 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Wed, 2009-08-19 at 17:18 +0200, Robert Millan wrote:
>
>> The eye candy is nice but not so important. =A0For me, gfxterm should be
>> default on platforms where it's available, because it implements UTF-8,
>> which is necessary to support l10n.
>
> Fine with me. =A0 Just please don't rely on existence of modules.
gfxterm is currently slow and may account for sluggish user experience
(just type lsmod in qemu with grub-mkrescue image in gfxterm mode). I
have few patches to optimise it a bit. (like faster font blitting)
>
> --
> Regards,
> Pavel Roskin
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


