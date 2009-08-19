Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdrZR-0005ck-HR
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:15:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdrZQ-0005cC-3E
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:15:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdrZL-0005aQ-Gq
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:15:43 -0400
Received: from [199.232.76.173] (port=57268 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdrZL-0005aM-7x
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:15:39 -0400
Received: from mail-fx0-f207.google.com ([209.85.220.207]:42468)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdrZK-0006p9-PF
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:15:38 -0400
Received: by fxm3 with SMTP id 3so320621fxm.32
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:15:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=+KZlnB3NVYtGjq1H6AUEvZwNY2FHoTO8kPhrvUnjYPM=;
	b=pmcpNez8quV2hr5yYsP2n38fPP8TkaliFYBgXVx8bWXCIaSRj18EOK+8YFbho8lSB9
	L/EnPrCfAs0xypzLW7A06mcPfuOTu0CyDJQVEKEGDJJB2MqGe7NBN6yMYjfrCmzoVlL2
	ZVHzT7sMqeStsSjvkKc2jOFKbSo22wpQCWHzA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=EoFM9mIaNnXi7E+QcmtdNgmc/0jOcjZsH35rS+q/vtgxyBpaobsS7uR8zthwe5d/OU
	E0edc1UNLDp+68jmwxTg5sD2UTNSzzRuXx+stii6YeugrSTZKhh9AYoyKjR34CnDsp8P
	6xXJuO+qzpI4LwV8XuUUpUOM2FhwKBXUhy4VI=
MIME-Version: 1.0
Received: by 10.204.7.195 with SMTP id e3mr5323258bke.118.1250712937567; Wed, 
	19 Aug 2009 13:15:37 -0700 (PDT)
In-Reply-To: <20090819195310.GE3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<20090819140139.GA4210@thorin>
	<20090819195310.GE3561@mammon.mene.za.net>
Date: Wed, 19 Aug 2009 22:15:37 +0200
Message-ID: <d7ead6de0908191315r7c6bfc2awb16bb2d324592a79@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 20:15:44 -0000

On Wed, Aug 19, 2009 at 9:53 PM, Michael Gorven<michael@gorven.za.net> wrot=
e:
> On Wed, Aug 19, 2009 at 04:01:39PM +0200, Robert Millan wrote:
>>
>> Can you give a reason not to provide the owner with any of:
>>
>> =A0- A printed copy of the private key corresponding to the chip he paid
>> for.
>
> Not really, although not having any trace of the private key reduces the
> chance of it being stolen. I find this point kind of moot though because =
the
> chip can be reset completely -- you don't need the private key.
>
burn it if you want so
>> =A0- A button in the back of the chip that disables "hostile mode" and m=
akes
>> =A0 it sign everything that was asked for (so-called "owner override")
>
> Because that would not make it secure from physical access.
>
there are ways to securily disable the button if it's needed.



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


