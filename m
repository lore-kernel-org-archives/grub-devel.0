Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbhIh-0007L8-Kb
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 16:53:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbhIf-0007KS-Qg
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:53:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbhIb-0007IL-6W
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:53:29 -0400
Received: from [199.232.76.173] (port=47690 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbhIb-0007IG-2H
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:53:25 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:50971)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbhIa-0000zQ-Co
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:53:24 -0400
Received: by fxm1 with SMTP id 1so810995fxm.31
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 13:53:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=vseDzSiOj78o/4RCJnY5ukuGgHMy4yjSp1c3qdk9uyM=;
	b=JfM7qn0GMqLZi+ArMbMADxkbvmiEKVKGQkKh6tHZ5Ebe9POjG7md8QuYxzmypkZQRj
	BhiCPnalg1nJj5+XdwRRHOG4Ne06+XqEuRNytaxcfinNaxnsumRug9uB5nIfQ8f2O1Fg
	qJJY9laTPsJBMJyS81lZmQrlaZ/FXVmSRiz4w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=RqAaq/xhfUkifTtfE49pQeQsK3luO4wXhSUVZYJcuiLSpqgMdAFuUoXuIGOZ003sQ3
	mDJ9X/m/fCF2ViZGzLakLzoM66xA4vr3PfuXeW+eob7qY8JWgGY1J1WZRZ6KZooVVIOu
	tuMDz9z2GqwcgDTOmP0eKqYjo/9J+UpAN/F1U=
MIME-Version: 1.0
Received: by 10.204.34.14 with SMTP id j14mr844584bkd.55.1250196803315; Thu, 
	13 Aug 2009 13:53:23 -0700 (PDT)
In-Reply-To: <20090813203736.GH22130@thorin>
References: <d7ead6de0908110633s234ba1a1s3be4cb9adc5b5af2@mail.gmail.com>
	<20090812003800.GC8561@thorin>
	<d7ead6de0908120552g3610bb25j7b0490323b607159@mail.gmail.com>
	<20090813203736.GH22130@thorin>
Date: Thu, 13 Aug 2009 22:53:23 +0200
Message-ID: <d7ead6de0908131353w255dbe68gfdc5735a626577b9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFT,PATCH] Move embedding to appropriate partmap files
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
X-List-Received-Date: Thu, 13 Aug 2009 20:53:30 -0000

>> We may want to embed more in the future. Actually I think it's not
>> ad-hoc. Basically partition map defines a function which gives back
>> the sectors available for embedding.
>
> Is embedding useful elsewhere?
Yes. Consider a world of checksummed filesystems. In such world you
can't change the contents of the file by just writing to its blocklist
since it will break the checksum. Similar problems exist with RAIDs
and LVMs. On some systems we can't put grub-env in a file. For these
cases we can embed grub-env somewhere where we can write it with ease
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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


