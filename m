Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mckmy-00052t-SN
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 14:49:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mckmw-00052o-QZ
	for grub-devel@gnu.org; Sun, 16 Aug 2009 14:49:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mckmr-00052c-7B
	for grub-devel@gnu.org; Sun, 16 Aug 2009 14:49:05 -0400
Received: from [199.232.76.173] (port=35439 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mckmr-00052X-0U
	for grub-devel@gnu.org; Sun, 16 Aug 2009 14:49:01 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:56436)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mckmq-0005nq-Hw
	for grub-devel@gnu.org; Sun, 16 Aug 2009 14:49:00 -0400
Received: by bwz18 with SMTP id 18so1879220bwz.31
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 11:48:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=KI+yWH6diYC4HJ4HWapExA/L4gvuUPM/gc54moglpu8=;
	b=At9YS0PZuiRtU3E3DHr2q3JpIqTzJxnKoLNlqk8ZBOq4pZjEhmUDIluhEG1jLN+Ctv
	SF6+tJJ6/boGB2eLadQqN82AQUP6TM2qsm7eSP7eKgHOsYn8OFno4Vxg0R0G2cdxZoZp
	abZcT58JdppLmbZHpxfOHT34ZorBvUtBcZRfs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=XuUtY64rXAFB0cc4+T6ldXS9qTnBedjm6zAI0N7AIjjyAkKLjW2qX0Qcem7H69PY9W
	EpGiROAYnHGuV5Zt/9Ja8gwS+gqheq3sZUS3eR2A+MsXhz2SBlRp+Ek534eYqX5e1zHp
	CCerOABoJDrW8L7AjMbXYLgGnkk9aKiGYWSCk=
MIME-Version: 1.0
Received: by 10.204.160.66 with SMTP id m2mr2196703bkx.156.1250448539348; Sun, 
	16 Aug 2009 11:48:59 -0700 (PDT)
In-Reply-To: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
References: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
Date: Sun, 16 Aug 2009 20:48:59 +0200
Message-ID: <d7ead6de0908161148y42b24e56nfff333f028019a7b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] FB driver for EFI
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
X-List-Received-Date: Sun, 16 Aug 2009 18:49:07 -0000

On Sun, Aug 16, 2009 at 9:20 AM, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> This patch adds efi fb driver, with it, you can use graphic mode in EFI.
>
> Add the following modules in grub.efi:
>
> video efi_fb gfxterm font png jpeg
>
> And use this in grub.cfg to enable graphics mode: (0x0 means use the
> current screen size, you can also specific size like 1280x800)
>
> loadfont /unifont.pf2
> set gfxmode="0x0"
For the record. After discussion on IRC we concluded that settting
gfxmode by default to any value is unportable and gfxmode if not
expliitly specified by user must be autodetected. I don't like 0x0
syntax so I introduce "auto" keyword in my patches
> terminal_output.gfxterm
> background_image /splash.png
>
> The patch can be downloaded at:
>
> http://github.com/bean123/grub/tree/master
>
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


