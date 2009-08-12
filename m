Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbAIZ-0003pZ-L8
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 05:39:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbAIX-0003pH-49
	for grub-devel@gnu.org; Wed, 12 Aug 2009 05:39:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbAIV-0003p2-Ow
	for grub-devel@gnu.org; Wed, 12 Aug 2009 05:39:08 -0400
Received: from [199.232.76.173] (port=33983 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbAIV-0003oy-EW
	for grub-devel@gnu.org; Wed, 12 Aug 2009 05:39:07 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:56522)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MbAIU-0003KJ-RA
	for grub-devel@gnu.org; Wed, 12 Aug 2009 05:39:07 -0400
Received: by fg-out-1718.google.com with SMTP id 22so988950fge.7
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 02:39:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=N9thq14JlHCBYt25JeIxfOoFJUxEzzPT2ZNysE4vNcc=;
	b=ITbpNI8GH5K6jBtHKqhCHvwM0ZbQaSxGz9sdqTtI9a2CQhW+crDBbc6hienWKiK3Rw
	9WBscSHOmcvMSFV/NyNjwvwDsJXE8nYzynl2f6qFMqaRqFL6/WhWQodcTmMFI1UvOkcz
	3zR7IzKovc3TUvlf+z+VTQpsXzy0Jez7U7GNM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=UC7fHEvBf0y5bMeH2rmiwJIcgMMEMhgOsUUU4p2eTnzfrvulGyg7wZWc2L8fO8fThc
	M29GGrJm48WHtb9t0uNdLYLs92VMsZk1otKfiwFylEX6e4o35imIl4awFmUNYx7oXrrd
	5KiFvS0V3syXgcAVR2e3ytltDH8xh0BFDDnFs=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.9.7 with SMTP id 7mr28494fgi.6.1250069941231; Wed, 12 Aug 
	2009 02:39:01 -0700 (PDT)
In-Reply-To: <20090812003800.GC8561@thorin>
References: <d7ead6de0908110633s234ba1a1s3be4cb9adc5b5af2@mail.gmail.com>
	<20090812003800.GC8561@thorin>
Date: Wed, 12 Aug 2009 11:39:01 +0200
X-Google-Sender-Auth: 15c7500c070cae56
Message-ID: <a5d587fb0908120239q6ad9d051o6f6649055988a54b@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Wed, 12 Aug 2009 09:39:09 -0000

2009/8/12 Robert Millan <rmh@aybabtu.com>:
> On Tue, Aug 11, 2009 at 03:33:13PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Hello. A bug was filed that embedding code in grub-setup.c was
>> ignoring partmap metadata which could cause its overwriting. To avoid
>> usage of metadata and because of upcoming sunpc embedding support I
>> propose to move embedding to partmap/*.c. For this I devised an
>> interface which enables future reusage of embedding for other too if
>> necessary.
>
> Can this go in util/i386/pc/ instead? =C2=A0This is basicaly ad-hoc code =
and
> doesn't seem very meaningful in generic partmap/*.c.
>

I wonder, it here any firmware that supports multiple partition formats?

On i386 the only requirement would be that the first sector contains a
loader signature but some BIOSes may be overly smart and perform some
checks on the partition table. Firmware on other platforms (like
OpenFrimware or EFI) might be more picky and require a valid partition
table it understands.

Thanks Michal


