Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsmtC-0006HO-7K
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 19:45:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsmtA-0006Gp-Jz
	for grub-devel@gnu.org; Sat, 11 Apr 2009 19:45:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lsmt5-0006F7-VE
	for grub-devel@gnu.org; Sat, 11 Apr 2009 19:45:32 -0400
Received: from [199.232.76.173] (port=45984 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lsmt5-0006F1-QU
	for grub-devel@gnu.org; Sat, 11 Apr 2009 19:45:27 -0400
Received: from rv-out-0708.google.com ([209.85.198.245]:32551)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1Lsmt5-00087w-Cy
	for grub-devel@gnu.org; Sat, 11 Apr 2009 19:45:27 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1818416rvb.6
	for <grub-devel@gnu.org>; Sat, 11 Apr 2009 16:45:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=aA4u3/gtZc6G6f4rjiAphBr6leDaGD9xeuagc9v7R8M=;
	b=t7WNfZWpkHJ5p8z69ApgxDMAKNFERdaJWiNhjx8F1Tys81Bcu+xOpjA8s35AQrFSmZ
	lVu420Eu3Gi8NhmOUKMZRabYakyCyfzjEi3oQcaUtXbVn6gHxTGsaYkM0AZ3Mj2im++X
	JCOfS4uCviLlqcgYMaogArpdRWAYsZ3CzdY6s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=GToXrdcTvalAbSAvTfUgVOPnMDGNQxtg3bTMrHZEFkTvcJNrSIZYPatIO2wskZe8Pt
	OIfyQ7rQZpCsbbOdRuMhe5aa/pTCV+JxpWXmETJJpgF5cu/zawDM5fmcFeE7VPjbuG0D
	bLvzjbfVSy2f8i3B8lH7KoSsCE1xaitrPb6Hg=
MIME-Version: 1.0
Received: by 10.142.185.21 with SMTP id i21mr1952879wff.311.1239493526416; 
	Sat, 11 Apr 2009 16:45:26 -0700 (PDT)
In-Reply-To: <1239486733.3685.3.camel@fz.local>
References: <1239486733.3685.3.camel@fz.local>
Date: Sun, 12 Apr 2009 09:45:26 +1000
Message-ID: <7abf96460904111645l6580df86g6de72eb71f291258@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] remove BSD partition number from
	install_drive/grub_drive in grub-install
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
X-List-Received-Date: Sat, 11 Apr 2009 23:45:33 -0000

Which BSD?

On Sun, Apr 12, 2009 at 7:52 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Hi,
>
> on BSD grub-install thinks that you're wanting to do a cross-install
> when in fact you won't.
> The problem is that in install_drive the BSD partition number isn't
> removed before doing the cross-install check.
> I'm not sure if the regexp is okay so or if it could be better, but at
> least it works for me.
> Though then grub-install still fails with `grub-setup: error: cannot
> open `/dev/da0' in open_device()'
> --
> Felix Zielcke
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


