Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kisa5-0000Dc-0b
	for mharc-grub-devel@gnu.org; Thu, 25 Sep 2008 11:16:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kisa3-0000Cj-H8
	for grub-devel@gnu.org; Thu, 25 Sep 2008 11:16:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KisZz-0000CS-3M
	for grub-devel@gnu.org; Thu, 25 Sep 2008 11:16:34 -0400
Received: from [199.232.76.173] (port=40533 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KisZz-0000CL-0e
	for grub-devel@gnu.org; Thu, 25 Sep 2008 11:16:31 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:27190)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1KisZy-0005gI-PN
	for grub-devel@gnu.org; Thu, 25 Sep 2008 11:16:31 -0400
Received: by ti-out-0910.google.com with SMTP id u5so282075tia.10
	for <grub-devel@gnu.org>; Thu, 25 Sep 2008 08:16:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:reply-to:to:subject:date
	:user-agent:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:message-id;
	bh=+3gi8a7MY5DW6SVY5xFEX60U6EgBr5EQVBHaB1O8yqI=;
	b=V4j2B16+mrnOkpduVKrM0T1ecK053GTcndrDTylyRU7rMNF5YYbkpGqbx26Bo8Fsgx
	KXAZKARHVkEbq1Tmm5IUguDMqSBmNdtPZEN4nAxMmfJu4rEoDnRnyI1h9bMS//EzLbRd
	G5EcN7sd5JdHRv9HOfBcQoxuR7bAWl/1D0kDM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:reply-to:to:subject:date:user-agent:references:in-reply-to
	:mime-version:content-type:content-transfer-encoding
	:content-disposition:message-id;
	b=WRRkyyQpFi9aQosWPOOL3TVeZJNio3d3xXvJ62vP0H/t7iwW2VWF5ugeJv7otFdZbb
	sIXk0nchwGWKrlDpJ+MIJTZwdTvtnIBZDu9oS1GUNbhSuBrKPTRvEYhAMw41LiQ/OrCf
	rALF45W9YbyqP5tDU4k1sWqF9QyJsIvfoDThk=
Received: by 10.110.2.2 with SMTP id 2mr11782930tib.31.1222355788233;
	Thu, 25 Sep 2008 08:16:28 -0700 (PDT)
Received: from debian ( [202.78.233.234])
	by mx.google.com with ESMTPS id 2sm138648tif.0.2008.09.25.08.16.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 25 Sep 2008 08:16:27 -0700 (PDT)
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 25 Sep 2008 20:49:27 +0530
User-Agent: KMail/1.9.9
References: <200809232051.22749.bakshi12@gmail.com>
	<200809242049.51271.bakshi12@gmail.com>
	<1222270041.4106.3.camel@fz.local>
In-Reply-To: <1222270041.4106.3.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200809252049.27373.bakshi12@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 summer code theme in debian?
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
X-List-Received-Date: Thu, 25 Sep 2008 15:16:35 -0000

On Wednesday 24 Sep 2008 8:57:21 pm Felix Zielcke wrote:
> Am Mittwoch, den 24.09.2008, 20:49 +0530 schrieb J.Bakshi:
> > On Wednesday 24 Sep 2008 8:17:56 pm Marco Gerards wrote:
> > > Patch things yourself.
> >
> > Thanks for your respons.
> > Whare I can get this patch and how to apply the patch ?
> > Kindly let me know.
>
> http://grub.gibibit.com/
>
> That's Colin's page about his GRUB GSoC work and there you find his
> Bazaar Repositorys.
> I personally don't use it but it seems like you need the `gfxmenu'
> branch
>

thanks a lot for your kind help


>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel




