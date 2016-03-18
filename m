Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agpo5-0001uj-4l
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 04:30:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33111)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agpo2-0001sr-AU
	for grub-devel@gnu.org; Fri, 18 Mar 2016 04:30:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agpo1-0000Jr-F8
	for grub-devel@gnu.org; Fri, 18 Mar 2016 04:30:50 -0400
Received: from mail-ig0-x234.google.com ([2607:f8b0:4001:c05::234]:35352)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agpo1-0000Jj-9m
	for grub-devel@gnu.org; Fri, 18 Mar 2016 04:30:49 -0400
Received: by mail-ig0-x234.google.com with SMTP id vf5so16608599igb.0
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 01:30:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=SGwGXTD1uhVWILi6xJV5KEE8iYlVCUG/rlT98gYuu3c=;
	b=W9D3jHe9nW7X1Zi7DzIqIn+wuA9QsultUhuxI01wa1utfmv/n+9zIwUecd1EpbyJRe
	PzgqfukmYNEpgsslvZ+kZRoyPXC3h2GUXyMdNUQNjIlD/u30Jsb3wHYBhfeNztpqK+BV
	ULsRyfayazjbgI3vP+RSrrQiGTSPd2RvM7R5lVSLg0AzyW1cUeKpBfScy5jZWyz7Cdu9
	/Y/c/j+UGf20QV0ewqc/lnxxoNY9VWqa+7A45V5b6qKSElLY4yTy+Uw2HPpFSGHI30rI
	QdtxvnyqmKaL2YOm+N97K40fpbLryAkC+Qyz4Vlj12u9YjWhlHk0EdgKt0qreJ/FnZlZ
	89jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=SGwGXTD1uhVWILi6xJV5KEE8iYlVCUG/rlT98gYuu3c=;
	b=JKPDl5/++OIV1T9FLmB1Opb+MRZWgIBQUn7q/Nu8QKhP9TRRj6mwR1/9aGFQDNKJF+
	VBSnP7pxmMuD/1d+JUG76/3ziVKQlHkOVbouwCQrxPQjT8hQpbd5uVcp9Dhfjm3t+H6k
	+StfSRL0GxI8s3Lc7MxWDqLo/XUxm7faPjanZAqa2R/BfUlJOMZ+sciyDHEtXlP7+hxV
	uDrZ6geNhoGIkMV37MYe66BK77cXN5CrbGU6ZX8H2St1YMNacyyXKO2yYQKXxmYLIFjj
	xbQJweiqA7r6a+giYXyeTdD4hRQUxU1AJx0w2alTX/EUG4wC+J4W/U33Celw7YCJH0vf
	AZiA==
X-Gm-Message-State: AD7BkJIOdQMlhRZvioaoVWPvyP5YxUW0+Vd7CNmurmjxPTdUf+NzYP8nq1EArY/V4qb5glr++Dutnmv75pjYqw==
MIME-Version: 1.0
X-Received: by 10.50.183.37 with SMTP id ej5mr35306091igc.55.1458289848758;
	Fri, 18 Mar 2016 01:30:48 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Fri, 18 Mar 2016 01:30:48 -0700 (PDT)
In-Reply-To: <CAEaD8JO33mKRn0NA-JgrLS6g7_oP9DnVvt-BV9_w8+Dei8XXfw@mail.gmail.com>
References: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
	<CAEaD8JO33mKRn0NA-JgrLS6g7_oP9DnVvt-BV9_w8+Dei8XXfw@mail.gmail.com>
Date: Fri, 18 Mar 2016 11:30:48 +0300
Message-ID: <CAA91j0UZ12ORQi4A-uqBtsZgL6O2d_RAdmhk0WkjtHNuZuFxXw@mail.gmail.com>
Subject: Re: sparc64 network autoconfiguration
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::234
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
X-List-Received-Date: Fri, 18 Mar 2016 08:30:51 -0000

On Fri, Mar 18, 2016 at 11:07 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> Le ven. 18 mars 2016 08:30, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=
=A9crit :
>>
>> Documentation says
>>
>> On sparc64 GRUB is unable to determine which server it was booted from.
>>
>> Could someone clarify what it means here? sparc64 is ieee1275 that
>> supports auto configuration for network boot - at least, it has code
>> to do it. So far the only platform where it is not possible seems to
>> be uboot (which is also missing from Platform limitations section).
>
> AFAIR sparc 64 doesn't provide fields code for ieee1275 depends on. Moreo=
ver
> sparc64 doesn't support booting via dhcp and works thorough rarp instead


Strictly speaking they boot via bootparams protocol, RARP is used for
initial IP auto-configuration. Sun/Oracle servers support DHCP boot
for quite some time; actually it is mandatory for Solaris 11 AI
(automated installer). I am not sure whether they export this
information in OBP though.

Someone from Oracle listening here?

