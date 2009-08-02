Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXjFL-0005zk-Sv
	for mharc-grub-devel@gnu.org; Sun, 02 Aug 2009 18:09:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXjFK-0005zf-NL
	for grub-devel@gnu.org; Sun, 02 Aug 2009 18:09:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXjFG-0005zT-4j
	for grub-devel@gnu.org; Sun, 02 Aug 2009 18:09:38 -0400
Received: from [199.232.76.173] (port=47296 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXjFG-0005zQ-0w
	for grub-devel@gnu.org; Sun, 02 Aug 2009 18:09:34 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:43139)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MXjFF-0002ZN-ER
	for grub-devel@gnu.org; Sun, 02 Aug 2009 18:09:33 -0400
Received: by bwz22 with SMTP id 22so2783278bwz.42
	for <grub-devel@gnu.org>; Sun, 02 Aug 2009 15:09:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=qdF2xrAcv9Vdn4oVBSeHfmRJCx8+f9VWZpisZboCaMM=;
	b=E6mDWVmoJybuscGmi4fVI8mL3lrj6EbThcghQFwtQxxOGw8Dn9pwMz0Vse5YAGpN6b
	ZnYlDNihZ842cormuVTWtjxp+8OiznfUReYKdTYyNx8LCz8DV/f9DAjRPQLJiwqStVNN
	cr+eBCqw2iTwZXzSC7McQOV/Fejos+vf1bkmA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=lUUVLP5E7qMJLtuDbX7HFJlnLuoXFCucFe6c+AT1MRwL1xFHILXhP8/rPZm72HtG0v
	mVyme5X+1Q9bIDru5y85CSOm23bQKQ4NhJ5RgQP5WUFcEXgG31OFPuMkJjIOu6T0hSHZ
	HK2EuukPb+2Zf4mG/csoD803zOAOMVu8dNrrQ=
MIME-Version: 1.0
Received: by 10.204.101.2 with SMTP id a2mr4358955bko.104.1249250972279; Sun, 
	02 Aug 2009 15:09:32 -0700 (PDT)
In-Reply-To: <20090802220236.GG15139@thorin>
References: <d7ead6de0906110851w2c309341p9f7dc20e9f82228f@mail.gmail.com>
	<d7ead6de0907161352n34fa7ce6se64416fead1a7b02@mail.gmail.com>
	<20090802220236.GG15139@thorin>
Date: Mon, 3 Aug 2009 00:09:32 +0200
Message-ID: <d7ead6de0908021509v52a5aae7s34c55f25bbea6b35@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Sun, 02 Aug 2009 22:09:39 -0000

>> + =A0 =A0 =A0grub_device_close (dev);
>
> I don't think we should allow chainload at all in partitions other than m=
sdos
> ones. =A0There's no existing use of this for other labels "in the wild", =
and we
> shouldn't encourage it to appear IMO.
Actually it's something which happens with GPT. Suppose you have an OS
on your GPT which has no multiboot support. In this case you use
gptsync to create a fake msdos partition map and boot your OS. But
probably in this case this code should create a fake partition entry
at %es:%di too. Creating a fake entry may also be beneficial for
extended partitions and may make some targets which usually doesn't
support booting from extended partition to boot however
>
> If we have partitions and the "pc_partition_map" match fails, I would jus=
t
> abort.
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


