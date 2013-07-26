Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V2lal-0006i0-O3
	for mharc-grub-devel@gnu.org; Fri, 26 Jul 2013 13:14:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57727)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V2laj-0006hM-Lw
	for grub-devel@gnu.org; Fri, 26 Jul 2013 13:14:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V2lai-0007Bm-FR
	for grub-devel@gnu.org; Fri, 26 Jul 2013 13:14:09 -0400
Received: from mail-we0-x234.google.com ([2a00:1450:400c:c03::234]:50821)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V2lai-0007BQ-9E
	for grub-devel@gnu.org; Fri, 26 Jul 2013 13:14:08 -0400
Received: by mail-we0-f180.google.com with SMTP id p61so1887903wes.25
	for <grub-devel@gnu.org>; Fri, 26 Jul 2013 10:14:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=tkpyEflYLDu+xnO1LPgvcj4Yj8sIPXIL+kWKvuB9z8U=;
	b=hiCrHDYy34jrYEn3XgJpuubUgQAjHLA+mVu7OjwunJpPWpLEqr77gnmFZaqeKpRL93
	DpiXRPs0cJYR7yaFoK5oaJKCt8/5g1XXHBEDdtcdb49u3K6AYL6eHQ8Tho8bmyp4fZ/e
	jB4lQBGzStu/R1R2J2K971fBsd+0pvVFCTSQpz+W8JArv+HoxS85M35f3HSSFCYNc5En
	syKLBBPNzRMv/EZ+mzYv+JCUbFjzWetVLC+O0CWzuAuWK8bfQh1DDTUU6YqwuYv3HMRN
	MI/S4S8tpcuC3gSUtkxG0UrL6ZxQF2rhhiPZ4Lhhbi8FMZ8474Q3fE+FKLe3l8NCcGtX
	5DtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=tkpyEflYLDu+xnO1LPgvcj4Yj8sIPXIL+kWKvuB9z8U=;
	b=cYMYFeTYZ5wDt4zNjZwASc+uv5jk9chYMUtqzq+X9WTbLzzOnKJ99M8tAMmu+wQrTq
	/aAHNv2UTQCkWgi2o4hR86sGDBkOhnZJ4oEE0ys/3XoFJMj8UuAYDCyEWhnCvjeRiw/I
	QUHHZBdWL84Rj+YSespn2KCu8oGJ8ueQAAs4PAcTK4K+PMo6wK484UZuElMkCASv+0le
	4zt7uS0WP/9Qp5cR+27kcKJ4D5odewnCDJiqj6ZgJaRCtQgYANxRnzNJK1VHIB/kUmiN
	efSsnmg6nObRczFq5dYrrASRMOHKpk16wOzDT0Coz/Dq7FzS0x5/Ro8QHOknFUJXECxN
	KmQg==
X-Received: by 10.180.38.37 with SMTP id d5mr6424186wik.37.1374858847608;
	Fri, 26 Jul 2013 10:14:07 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id d8sm6118608wiz.0.2013.07.26.10.14.06
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 26 Jul 2013 10:14:06 -0700 (PDT)
Message-ID: <51F2AE5E.5070700@gmail.com>
Date: Fri, 26 Jul 2013 19:14:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130630 Icedove/17.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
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
	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>
	<51F2960A.6030805@volny.cz>
	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
In-Reply-To: <CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::234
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
X-List-Received-Date: Fri, 26 Jul 2013 17:14:10 -0000

On 26.07.2013 18:59, Javier Vasquez wrote:
> On Fri, Jul 26, 2013 at 9:30 AM, Aleš Nesrsta <starous@volny.cz> wrote:
>> Hi Javier,
>>
>> probably last chance to find the reason of Your GRUB USB keyboard trouble is
>> the debugging.
>>
>> I don't know how much debugging experience do You have, so there is short
>> "manual" what You need to have/to do:
>
> Hmm, I can access one laptop with 9 pins RS-232 port.  The mini-pc is
> a 3 pins serial port.  I don't currently have a way to connect them.
>
> I'll have to buy a some cable/converter...
>
Cable is shipped with fuloong. It's straight passive cable to RS-232.
> And I'm not experienced debugging through serial interfaces, but I can
> try to learn, :-)
>
> I'll let you know when having such a cable/converter...
>
> Thanks,
>
> Javier.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


