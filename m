Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1uSE-0001Sj-0r
	for mharc-grub-devel@gnu.org; Wed, 14 Apr 2010 00:43:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1uSC-0001Sc-2x
	for grub-devel@gnu.org; Wed, 14 Apr 2010 00:43:56 -0400
Received: from [140.186.70.92] (port=52169 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1uS9-0001ST-PX
	for grub-devel@gnu.org; Wed, 14 Apr 2010 00:43:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1O1uS7-0007yD-UO
	for grub-devel@gnu.org; Wed, 14 Apr 2010 00:43:53 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:65467)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1O1uS7-0007y6-Pe
	for grub-devel@gnu.org; Wed, 14 Apr 2010 00:43:51 -0400
Received: by pwi2 with SMTP id 2so7554642pwi.0
	for <grub-devel@gnu.org>; Tue, 13 Apr 2010 21:43:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=2mha1ceNtTUsF44fbPTkvHBQj5nqVT+B2xwP4SBw/dQ=;
	b=ZniaDUR8qWAXNJKIlt24HzuFMZPMS2zoYwHoXylOf0YqJbVnX7Kgfp0OZll3HoQ4Dq
	pnEu7FTJt5sjPJ28FnlhOVbtGUnQjs6btsOD6Cq2lbdyi49/qP78q1thrk0Nf9uM9DMA
	2NJm1kIUGTplzMusRXqdZz7fbdJ1Ri1VolY80=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=BRvAlkUyLD7talvxTzxKUY3tDJtlFyD5eu/P8FrEqLU+vlanZofCDVh+WTUR3jCUhx
	qNT0fF+OOPhhZj+/WdLy5wAb3FdJiVNzOEqGRJQ4a9xiYYKbW0iJvXGQ8F8eRVImMiq0
	pvbpD6rZ3GGvqloA+SAl/SwDqR/aRbZ+oUO4Q=
MIME-Version: 1.0
Received: by 10.142.186.8 with HTTP; Tue, 13 Apr 2010 21:43:34 -0700 (PDT)
In-Reply-To: <y2jd019d53c1004120949keebac3b1if422251578736821@mail.gmail.com>
References: <20100410211015.GA26131@pina.cat>
	<20100412000906.GG11833@riva.ucam.org>
	<y2jd019d53c1004120949keebac3b1if422251578736821@mail.gmail.com>
Date: Wed, 14 Apr 2010 10:13:34 +0530
Received: by 10.142.122.9 with SMTP id u9mr3073144wfc.339.1271220214376; Tue, 
	13 Apr 2010 21:43:34 -0700 (PDT)
Message-ID: <i2zd019d53c1004132143y119bcc06u713d2f26772361b1@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: marcos@softastur.org, malditoastur@gmail.com
Subject: Re: escape strings in grub.cfg
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Apr 2010 04:43:56 -0000

On Mon, Apr 12, 2010 at 10:19 PM, BVK Chaitanya <bvk.groups@gmail.com> wrot=
e:
> On Mon, Apr 12, 2010 at 5:39 AM, Colin Watson <cjwatson@ubuntu.com> wrote=
:
>>
>> In other words, only ' is special (as a terminator) when reading a
>> single-quoted string, and the sequences " $ \\ \" \n are special inside
>> a double-quoted string. =A0(Incidentally, I think there's another bug
>> here; if $ is special, \$ should be special as well.)
>>
>
>
> Nice catch! =A0There is indeed a bug. =A0We cannot escape $ in dquote
> strings currently, this needs to be fixed.
>


FYI, this bug is fixed in mainline.



--=20
bvk.chaitanya


