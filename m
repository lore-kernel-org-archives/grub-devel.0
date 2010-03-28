Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvsHA-0004hO-GA
	for mharc-grub-devel@gnu.org; Sun, 28 Mar 2010 09:11:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvsH8-0004fT-9E
	for grub-devel@gnu.org; Sun, 28 Mar 2010 09:11:34 -0400
Received: from [140.186.70.92] (port=44080 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nvs4O-0000S7-Ll
	for grub-devel@gnu.org; Sun, 28 Mar 2010 08:58:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1Nvs4L-0007A8-1E
	for grub-devel@gnu.org; Sun, 28 Mar 2010 08:58:22 -0400
Received: from web113216.mail.gq1.yahoo.com ([98.136.164.169]:32875)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1Nvs4K-00079p-Pk
	for grub-devel@gnu.org; Sun, 28 Mar 2010 08:58:21 -0400
Received: (qmail 31076 invoked by uid 60001); 28 Mar 2010 12:58:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1269781099; bh=PP23ShB1nRDOgOxap99paFigMP0V+P00k3fcHIjopP4=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=ZR8ZRNsRVEu0at2Z/YoI8WcwwseXCJqD6kiDmti3ekeiHI6cBLTWZw5WNvI9c0+ze8DPia8zMxictAadwevsFHR1C0lWTJ8P8joUhGFTICxLfe1m35qolA5V/Lv897SZerhu3LahpqvvRoAWzr6HlEpWfJuo7NUOagP0KvATqGs=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=vbPxCH2Mmm9P/wNbMYDnVy2Sz+apBV+iB5eQyjrvICEf+GxqQKnNPgs1sUj37VHw6rGCcUBfYyjyFkgPV3t9rYFUvfWEvHd5dfK4Q0qmmqVV14MqapiE7zaoLwhsLzTkDxSJjYeQUMV29dmuUUomNqIiJSNucjL0VBKQqkXrQYg=;
Message-ID: <183886.30279.qm@web113216.mail.gq1.yahoo.com>
X-YMail-OSG: c1aMzUsVM1lSSx3c3tyGVFnj_Qg2EnVraFRoVWvXNYoSSQc
	Miey7pC21HcbMJ64htCcKekj5QA77NiQPg2088rhHy7b_c0yMR0suW1Gj7Hy
	6HAhjS7XWayczLFIX9rmi1GjYYuBiELHgOAvWwcoEd29R1i7BmyrXVamU4.X
	PxXRL7tpxW9YxzTBIY3hYTOd6Se5_3RfDmuZYaIRg2510NdkmsD3nywNQjez
	qo5jaK5HuPFy8UJicwVPqoEKX5_ZjCMXWyX8SNrVbdmZWJGWJoXPl7ljfvH1 H13E6
Received: from [89.120.221.106] by web113216.mail.gq1.yahoo.com via HTTP;
	Sun, 28 Mar 2010 05:58:18 PDT
X-Mailer: YahooMailRC/324.3 YahooMailWebService/0.8.100.260964
References: <4BAF4E95.5080501@gmail.com>
Date: Sun, 28 Mar 2010 05:58:18 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4BAF4E95.5080501@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: Re: Switching multiboot2 to tagged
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
X-List-Received-Date: Sun, 28 Mar 2010 13:11:34 -0000

Sorry for the top-down reply, Yahoo! is stupid like that. Anyway, I saw a f=
irmware tag somewhere in a patch. What happened to that?=0A=0ACheers,=0ABog=
dan=0A=0A=0A----- Original Message ----=0AFrom: Vladimir '=CF=86-coder/phco=
der' Serbinenko <phcoder@gmail.com>=0ATo: The development of GRUB 2 <grub-d=
evel@gnu.org>=0ASent: Sun, March 28, 2010 3:41:57 PM=0ASubject: Switching m=
ultiboot2 to tagged=0A=0AHello, all. As nobody voiced any opposition to mov=
ing to tagged=0Amultiboot it's done. Spec is available at=0Ahttp://bzr.sava=
nnah.gnu.org/r/grub/branches/multiboot2/=0Aand implementation is already in=
 grub2 mainline (as multiboot2 command).=0ATo the best of my knowledge all =
fields are properly aligned and the=0Awhole is quite portable except "machi=
ne state" section which will have=0Ato be rewritten for every architecture.=
 If you're interested in seeing=0Amultiboot2 spec on your favorite (or non-=
fvorite) ISA feel free to=0Apropose ammendments.=0ASome of information whic=
h seems deprecated in multiboot1 wasn't carried=0Aover to tagged version. I=
f you disagree about their deprecation feel=0Afree to propose ammendments. =
They weren't removed because of being=0Aconsidered harmful but because upda=
ting them seemed like a waste of time.=0AAlso I'm aware that at least some =
people want more tags. Feel free to=0Apropose new ones.=0AIn short all amme=
ndment ideas are welcome.=0A=0A-- =0ARegards=0AVladimir '=CF=86-coder/phcod=
er' Serbinenko=0A=0A=0A      


