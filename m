Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MtKdY-0001xB-De
	for mharc-grub-devel@gnu.org; Thu, 01 Oct 2009 08:19:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MtKdR-0001qd-TC
	for grub-devel@gnu.org; Thu, 01 Oct 2009 08:19:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MtKdL-0001jZ-Fe
	for grub-devel@gnu.org; Thu, 01 Oct 2009 08:19:47 -0400
Received: from [199.232.76.173] (port=49578 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MtKdK-0001iz-5H
	for grub-devel@gnu.org; Thu, 01 Oct 2009 08:19:42 -0400
Received: from mail-px0-f190.google.com ([209.85.216.190]:40799)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MtKdJ-0000tB-Mq
	for grub-devel@gnu.org; Thu, 01 Oct 2009 08:19:41 -0400
Received: by pxi28 with SMTP id 28so83709pxi.1
	for <grub-devel@gnu.org>; Thu, 01 Oct 2009 05:19:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ON3VJzeMX3vxpovxOtpP5efqgMwvs4hPozaG8FRKolg=;
	b=BNs0l4OAb4UmntiIFRuYWksdNxpXsn/1a7pcJhOuwPsLXOuc7x4RggjHeshvNZaWEo
	h5DCgcEPLaaQNJqtk5jwYQT3/hMoqZw/2wSGIMQjWtU868RS9Ml07cE14gf4kcuP1sMa
	oDKkqT0viwlo1eDr67eO17bUg7HS19MPJADfM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=fP2qGRJ/CAUdglje2gkCMBQ1bPKz/LkJsDpZ/KhuD37xGM+p2NdVbGMiZqPSFJDELD
	TeceiCUDuJRVS2s9tb8CGs46seceG0PJNT+z1/D1c9OxMz/x8NzURX5pZ7vhsLW2z+Uc
	E5wD8e4hHX+ITrL2OJFpySZU6VXosokZ3NFYU=
MIME-Version: 1.0
Received: by 10.140.194.7 with SMTP id r7mr95701rvf.294.1254399580760; Thu, 01 
	Oct 2009 05:19:40 -0700 (PDT)
In-Reply-To: <ca0f59980910010302o5743f8d2uea9eb7abae6464f0@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909280247r4ed44414r986e17fd96bb1364@mail.gmail.com>
	<ca0f59980909280348y207d0189kff39fc4b17082174@mail.gmail.com>
	<a5d587fb0909280444we46272ax6630584ed61152e3@mail.gmail.com>
	<ca0f59980909301252m4328f41bueac024c1a232f3bb@mail.gmail.com>
	<a5d587fb0909301621l77ef1fb5q58ff66caa535a85@mail.gmail.com>
	<ca0f59980909302206o35f79890s6be15dbd3cac9ebc@mail.gmail.com>
	<a5d587fb0910010141v34a7a6edv6b32a9f3a539f5a7@mail.gmail.com>
	<ca0f59980910010217i3276473fk889d9580fc77300a@mail.gmail.com>
	<ca0f59980910010302o5743f8d2uea9eb7abae6464f0@mail.gmail.com>
Date: Thu, 1 Oct 2009 20:19:40 +0800
Message-ID: <ca0f59980910010519i2759c4a3x4fffd81bf53783ce@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Thu, 01 Oct 2009 12:19:54 -0000

Hi,

BTW, I've fixed a small problem as indicated bty pxwpxw from ubuntu
forum. Previously to test Colin's patch, I enable double buffer
support for EFI, but now it's not needed anymore. The latest menu
branch disable double buffer for EFI.

The demo should be working on EFI now, I add menu_efi.cfg in the resource file:

http://grub4dos.sourceforge.net/menu.zip

The following modules should be added when generating grub.efi:
coreui loadcfg menutest gfxmenu textmenu

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


