Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6zS6-000470-SH
	for mharc-grub-devel@gnu.org; Thu, 21 May 2009 00:00:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6zS5-00046v-IW
	for grub-devel@gnu.org; Thu, 21 May 2009 00:00:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6zS1-00044J-Du
	for grub-devel@gnu.org; Thu, 21 May 2009 00:00:17 -0400
Received: from [199.232.76.173] (port=38078 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6zS1-00044G-99
	for grub-devel@gnu.org; Thu, 21 May 2009 00:00:13 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:62391)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <umphress@gmail.com>) id 1M6zS0-0006xP-RQ
	for grub-devel@gnu.org; Thu, 21 May 2009 00:00:13 -0400
Received: by ewy6 with SMTP id 6so1050526ewy.42
	for <grub-devel@gnu.org>; Wed, 20 May 2009 21:00:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=DanCNutswfVoY4CLsZ1tVYLN5VLPGO4zcfuwM/wJHds=;
	b=r8gkYM0esagnQCtIdotXoiLrfVMcdbzJu6ChhZPsDH9URwo1clswNflTdhTxRS5oGi
	E8Qe4bxq2CQo0GGElAvuSC9J1+IUYMyxW9rxFNeBKmwwOejPwJDFOT+982rI38jD00Rf
	HZpAdqCpLJUwNmVgaf1/I0PdG9ZqBJFrKUaYk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Owhux0nfpxiKWy6s6833UpSC0iKs9xEVYlhG1GfB4fAoasenGeu46PHxlbivOtKYsx
	CNJeLCGb4uxWK6kg/Xs6gzQHbZyk/5A4kUCVQIV2VNaYo/OBkWl1lQs8z8iDn8PxGw2i
	Vsqmh8tJ/VaKPRK3De5DHusoHDfLM9TKPwaWY=
MIME-Version: 1.0
Received: by 10.210.125.13 with SMTP id x13mr2644724ebc.93.1242878411300; Wed, 
	20 May 2009 21:00:11 -0700 (PDT)
In-Reply-To: <ca0f59980905202001l7eedb362t5c752d84d5fd312a@mail.gmail.com>
References: <1f29b8940905200743j4f8da5a8rf43fa7348878dc3a@mail.gmail.com>
	<1242833706.3392.1.camel@fz.local>
	<1f29b8940905201436n2b1400b7w102fda6d59a0a4da@mail.gmail.com>
	<ca0f59980905202001l7eedb362t5c752d84d5fd312a@mail.gmail.com>
Date: Wed, 20 May 2009 23:00:11 -0500
Message-ID: <1f29b8940905202100k17b25222s1b395250d57e1c0e@mail.gmail.com>
From: Chris Umphress <umphress@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Datecheck command (date comparison)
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
X-List-Received-Date: Thu, 21 May 2009 04:00:17 -0000

On Wed, May 20, 2009 at 10:01 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> Have you forgotten "insmod datehook" ?

It looks like I was. Thanks!

-- 
Chris Umphress <http://www.epicvoyage.org>


