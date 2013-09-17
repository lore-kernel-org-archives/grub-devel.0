Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VM1xR-0004rK-HP
	for mharc-grub-devel@gnu.org; Tue, 17 Sep 2013 16:33:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35926)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VM1xP-0004py-L6
	for grub-devel@gnu.org; Tue, 17 Sep 2013 16:33:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VM1xO-0006at-LZ
	for grub-devel@gnu.org; Tue, 17 Sep 2013 16:33:11 -0400
Received: from mail-vc0-x233.google.com ([2607:f8b0:400c:c03::233]:55583)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VM1xO-0006ak-IG
	for grub-devel@gnu.org; Tue, 17 Sep 2013 16:33:10 -0400
Received: by mail-vc0-f179.google.com with SMTP id ht10so4621399vcb.10
	for <grub-devel@gnu.org>; Tue, 17 Sep 2013 13:33:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=W8PI1gGe9tNgwo4KiyLpW4Zm1/i6DzMYPihvFPMmrJE=;
	b=t4CvO4rPMYwD8tjs+u9xMo6z1youSz2WgeWWoNQ8xD+iGSFrMw7nxcVfoi+O+iEjy8
	Q6EVWGB79GYksn88QAyMTbsH1YOePBzVjFF4VdrcA8PD51k3XxCBZgiXmBNgy13GhIQM
	qlSQCqKL+QxE+2rBX3shfaCXOxL1SWGcRZ/9sJQ/12Tgq+6b/qC7YsZTcLPeIcdywOGu
	UaoesZEZK7IwHfQjzYa+YQddpQGDpykFwni9mGVm/1HH01sZrofWhitat2DCvY8RXr02
	zaxnxH5svUk9HOmTbw1+bZQ8QQYG1V5MQSFH9IPfJsDI53qQFchqiJtWeRMKyJOlxofS
	crcQ==
MIME-Version: 1.0
X-Received: by 10.220.182.69 with SMTP id cb5mr1815992vcb.41.1379449990153;
	Tue, 17 Sep 2013 13:33:10 -0700 (PDT)
Received: by 10.220.185.138 with HTTP; Tue, 17 Sep 2013 13:33:10 -0700 (PDT)
In-Reply-To: <5238AD0C.60608@gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <51E59EFE.6080301@volny.cz>
	<51E81366.10804@volny.cz>
	<CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
	<51EB078D.3070303@volny.cz>
	<CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
	<51EBFE3F.2020509@volny.cz>
	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>
	<51F2960A.6030805@volny.cz>
	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
	<51F2AE5E.5070700@gmail.com>
	<CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>
	<51F522F1.1030507@volny.cz> <51F524DE.4040903@volny.cz>
	<CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
	<5238AD0C.60608@gmail.com>
Date: Tue, 17 Sep 2013 14:33:10 -0600
Message-ID: <CALUrRGeduz4CEZmCq-oQRVp=u+6uRNP2UqZOQuVjxLe0FKWG=A@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::233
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
X-List-Received-Date: Tue, 17 Sep 2013 20:33:12 -0000

On Tue, Sep 17, 2013 at 1:27 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 17.09.2013 19:24, Javier Vasquez wrote:
>> # stty -F /dev/ttyUSB0 9600 -echo
>> # cat /dev/ttyUSB0 > ttyUSB0.txt
> It's 115200 not 9600

My mistake, the adapter is not a null modem.

It'll take me more time then, :-(


--=20
Javier.

