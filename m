Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGLZY-0004gu-8y
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGLZW-0004fs-Qj
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGLZS-0004cX-QR
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:38 -0400
Received: from [199.232.76.173] (port=46767 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGLZS-0004cM-IK
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:34 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:46111)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGLZS-0001ws-5n
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:34 -0400
Received: by mail-fx0-f216.google.com with SMTP id 12so1884346fxm.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 16:26:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=98VcUEQN/VsHSwd5zM2W8gZm/FWcVdPsr/pczET8iTM=;
	b=WK+uySm65k6mZLOzhDKZfIp8MYujph1hFeWODf3l9iDyhnLmgXGeIeXl/Gj+3BPUMP
	dqS8a+e28gV9blZi15JwfFqTNTk9h1Fjl4LmnXgZgnpGhhIDKcyTyElGKeUKxRGxUID+
	9fQySLrp7PM4tldtkg2ObbQkGS8KOl5gRfpRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=vLF8ajkv0EdxT9a9hUIHc1/E19KED/u2x/IIxr8nXw+ZHnc8fwgcGCMqRAcF09anTe
	EbKo71pCEanrgu5HOoMJETl5a05R2TXWH5gUTIhu/0DpoIckvIlg/GRHKDTBgcSKEM2K
	pMEsHP7UGKbmoiUdc3jgJtV+ocrpHFoSLt3/0=
MIME-Version: 1.0
Received: by 10.204.62.68 with SMTP id w4mr7558630bkh.93.1245108393585; Mon, 
	15 Jun 2009 16:26:33 -0700 (PDT)
In-Reply-To: <20090611211126.amcianuhmo4gkcck-cebfxv@webmail.spamcop.net>
References: <d7ead6de0905030342s1c4b2ca6q56ef130c8f4e48e9@mail.gmail.com>
	<1241369732.4472.27.camel@ct>
	<d7ead6de0906081350t6be2099lfe91e9910dcb4016@mail.gmail.com>
	<1244498513.25158.17.camel@mj>
	<d7ead6de0906100117o1be9472cx9e1d5832c3ae4793@mail.gmail.com>
	<20090611211126.amcianuhmo4gkcck-cebfxv@webmail.spamcop.net>
Date: Tue, 16 Jun 2009 01:26:33 +0200
Message-ID: <d7ead6de0906151626i6c916880m33dce611743437d4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] hfs+ uuid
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
X-List-Received-Date: Mon, 15 Jun 2009 23:26:39 -0000

comitted

On Fri, Jun 12, 2009 at 3:11 AM, Pavel Roskin<proski@gnu.org> wrote:
> Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>
>>> If the variable name is not specified, I think xnu_uuid should just
>>> output the UUID without any explanations. =A0Explanations belong to the
>>> help, not to the normal output.
>>
>> GRUB2 becomes increasingly more complex. We try to document it on
>> grub.enbug.org but when user needs the info the most his only system
>> is unbootable. Perhaps we should incorporate a more extensive help
>> into grub2 itself. man format looks rather easy to parse
>
> My point is that commands shouldn't be outputting any help text unless th=
e
> user requests it.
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


