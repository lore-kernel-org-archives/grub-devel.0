Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J7qaO-0002OG-KH
	for mharc-grub-devel@gnu.org; Thu, 27 Dec 2007 06:07:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J7qaN-0002Nr-H2
	for grub-devel@gnu.org; Thu, 27 Dec 2007 06:07:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J7qaM-0002NZ-Vf
	for grub-devel@gnu.org; Thu, 27 Dec 2007 06:07:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J7qaM-0002NP-S1
	for grub-devel@gnu.org; Thu, 27 Dec 2007 06:07:34 -0500
Received: from py-out-1112.google.com ([64.233.166.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J7qaM-0003xv-NQ
	for grub-devel@gnu.org; Thu, 27 Dec 2007 06:07:34 -0500
Received: by py-out-1112.google.com with SMTP id a73so6068096pye.14
	for <grub-devel@gnu.org>; Thu, 27 Dec 2007 03:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=ceCRwBhTO2E1hVEOrCpET45YOxFZUg1rLrUuhNq3ryA=;
	b=Q/Zv5A4wi+oQhoYjKmxNwDS1W3hfvl98a/NduNepo3pXcma62zW/akUXgwnBpckDsztMIzmRY46w6FRTpO7Z76McfpNinKYvZpmSsX25OOKOATvP5Kaw4dTM5h8GREEvEWRXAFTSe82++9hZU7BwSI0cycosvYsNiM7y8mwAeDI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Yj2gqOYSCWTe1sgrwrb20Uni3B+WGne7gZgsyFhFbsq17IyzwT+uVQ9qso6WG4agd0Iy5jxZ1YaAd7CrGIrvGKPAzCjjNyCTvQlxcBiX8H1+VBhAifj/oVObE/fxHYSl7pci+3ErhPpyilYPHoeOWIRVG3S7a7rSNobZzWCsJ+k=
Received: by 10.35.84.9 with SMTP id m9mr9465807pyl.6.1198753653654;
	Thu, 27 Dec 2007 03:07:33 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Thu, 27 Dec 2007 03:07:33 -0800 (PST)
Message-ID: <ca0f59980712270307s51b099d8q84b26b2740148348@mail.gmail.com>
Date: Thu, 27 Dec 2007 19:07:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071227110029.GA32072@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1198575687.6484.25.camel@latsun.main.fg>
	<20071225110756.GA22389@thorin>
	<1198581793.6484.30.camel@latsun.main.fg>
	<ca0f59980712250337x6012cfd1ia451d39f21e69522@mail.gmail.com>
	<20071226071732.GB8632@thorin>
	<ca0f59980712260313j62600cd3o70a4583cf67ed26e@mail.gmail.com>
	<20071227095705.GA30225@thorin>
	<ca0f59980712270243o7a7381cdl7ec9e27256e7a9fc@mail.gmail.com>
	<20071227110029.GA32072@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Failed to build grub2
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
X-List-Received-Date: Thu, 27 Dec 2007 11:07:35 -0000

On Dec 27, 2007 7:00 PM, Robert Millan <rmh@aybabtu.com> wrote:
> Uhm I recall seeing macros for that already:
>
>   kern/i386/pc/startup.S:       DATA32  ADDR32  lgdt    gdtdesc
>
> I guess those are telling GAS to generate 0x66 and 0x67?

yes, adding the DATA32 ADDR32 prefix might work as well:

DATA32 ADDR32 leal  0x200 + data_start - data_next(%ebx,%eax), %eax

-- 
Bean


