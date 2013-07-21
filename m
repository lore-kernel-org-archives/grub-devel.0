Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V0zym-00028Z-E2
	for mharc-grub-devel@gnu.org; Sun, 21 Jul 2013 16:11:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38331)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V0zyi-000286-CT
	for grub-devel@gnu.org; Sun, 21 Jul 2013 16:11:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V0zyg-0000vS-SG
	for grub-devel@gnu.org; Sun, 21 Jul 2013 16:11:36 -0400
Received: from mail-ve0-x236.google.com ([2607:f8b0:400c:c01::236]:33832)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V0zyg-0000vO-O4
	for grub-devel@gnu.org; Sun, 21 Jul 2013 16:11:34 -0400
Received: by mail-ve0-f182.google.com with SMTP id ox1so4632699veb.13
	for <grub-devel@gnu.org>; Sun, 21 Jul 2013 13:11:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=qwWoU7BaPQ+kr6SKXESMBvVPr2mREQ3MpBeEXaWIh4s=;
	b=zy7UGjBkPBV4GICV3Fivbe7gg5bsGzv1p58hPhBnafXxSatxV6WU+lg7e90+0QsZ/T
	mk16AybfOWD/cZC8eW5srMjapNzN9McMRouvYYWNsaYrbIT54shNwpWrSb5hL83w+2bw
	ADS4jkhwlzg6mRpV5r5EkxxlUksodxZv9TDH0F5CtF2Nb0O0ZBJomaXmuIFIh33DbwHG
	OQ3cZ6Qc2vCCHrG1koUyaqpaTfVmh3aTr3K0I1zYQtbPvWfuniMCqLHE9bFlz65aWYXa
	od8MIGNsRFexIi4O/cOUVNuSY5P4bAi/5wq6fhGyz28Mi3PdrTJ9a+G/0n9VI5lSgJ0j
	0C7w==
MIME-Version: 1.0
X-Received: by 10.221.64.18 with SMTP id xg18mr8531123vcb.57.1374437494369;
	Sun, 21 Jul 2013 13:11:34 -0700 (PDT)
Received: by 10.220.163.70 with HTTP; Sun, 21 Jul 2013 13:11:34 -0700 (PDT)
In-Reply-To: <51EBFE3F.2020509@volny.cz>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <51E59EFE.6080301@volny.cz>
	<51E81366.10804@volny.cz>
	<CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
	<51EB078D.3070303@volny.cz>
	<CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
	<51EBFE3F.2020509@volny.cz>
Date: Sun, 21 Jul 2013 14:11:34 -0600
Message-ID: <CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
Subject: Re: [PATCH] Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image
	generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Jul 2013 20:11:38 -0000

| On 7/21/13, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:
| ...
| Hm.
| Could You make following additional test?
| ...
|
| 4.
| Boot the PC. During boot check this:
| - If USB disk blinks when ls command is issued (i.e. if USB disk is
| accessed by GRUB).

No, it doesn't.

| - If ls command output contains somewhere at least "usb(0)" or "usb(0)
| usb(0,msdos1)" or whatever similar.

Unfortunately no.

|
| 5.
| Send the result to us. :-)

Done, :-)

Thanks,

--=20
Javier.

