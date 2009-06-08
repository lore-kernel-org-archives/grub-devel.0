Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDeuf-0003oi-0v
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2009 09:29:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDeud-0003nd-Ip
	for grub-devel@gnu.org; Mon, 08 Jun 2009 09:29:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDeuZ-0003kC-2u
	for grub-devel@gnu.org; Mon, 08 Jun 2009 09:29:19 -0400
Received: from [199.232.76.173] (port=57335 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDeuY-0003k6-RA
	for grub-devel@gnu.org; Mon, 08 Jun 2009 09:29:14 -0400
Received: from mail-bw0-f212.google.com ([209.85.218.212]:47525)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MDeuY-0006IP-9y
	for grub-devel@gnu.org; Mon, 08 Jun 2009 09:29:14 -0400
Received: by bwz8 with SMTP id 8so1302217bwz.42
	for <grub-devel@gnu.org>; Mon, 08 Jun 2009 06:29:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=X/2Qs+dTckL7HosQP/FH7H5QhmIkb1S+Pd+1eXnh5kA=;
	b=iGiqmfPLdi1/26caIJXKvTC0h07ZtyNVnME1Gt5zSjnLcVTmY8iu3jXCTLCkSl/m6Y
	+sKxm696yczLuIkgEv6KJmGgARDsrBACa8TMh6kJypGpII/r8ECGmTKuSRfAw74lfSBq
	LITe2A5cIYavx4CZzlzD7/amlGbBqmsc0h0Yo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Jgq1V4wULsRrNs7seKy+LgvXtyPFN/ku6xeYbThqhLfO6pYV78iRLLgikeKtqheLZ0
	piZIfUF3w95Xpt4XJYfMjsBZoXOg03QGwK9PldjRN56ZsXXbjzG1RPHVxzl/5StZNhx5
	FUequ3aQ3VUmjIOlu3iaKIFqJoApO+YHipmzE=
MIME-Version: 1.0
Received: by 10.204.53.72 with SMTP id l8mr6687468bkg.171.1244467751286; Mon, 
	08 Jun 2009 06:29:11 -0700 (PDT)
In-Reply-To: <d7ead6de0905170634r4ed906a8lfbeb7e427d5da401@mail.gmail.com>
References: <d7ead6de0905170634r4ed906a8lfbeb7e427d5da401@mail.gmail.com>
Date: Mon, 8 Jun 2009 15:29:11 +0200
Message-ID: <d7ead6de0906080629g25c01abw304e8e8e657127f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] gracefully ignore inability to retrieve C/H/S on LBA 
	disks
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
X-List-Received-Date: Mon, 08 Jun 2009 13:29:19 -0000

committed

On Sun, May 17, 2009 at 3:34 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> Hello. Here is a workaround for buggy BIOSes not supplying C/H/S geometry
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


