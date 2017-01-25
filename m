Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWHVN-0005Ek-1G
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 01:56:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cWHVL-0005CM-6k
	for grub-devel@gnu.org; Wed, 25 Jan 2017 01:56:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cWHVK-0006Tz-AL
	for grub-devel@gnu.org; Wed, 25 Jan 2017 01:56:27 -0500
Received: from mail-qt0-x241.google.com ([2607:f8b0:400d:c0d::241]:35249)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cWHVK-0006Tv-6v
	for grub-devel@gnu.org; Wed, 25 Jan 2017 01:56:26 -0500
Received: by mail-qt0-x241.google.com with SMTP id f4so29748015qte.2
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 22:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=7k6XjcU3wTGe7XRe/qamHW4gtnPNppjPeJcHB8o3mx4=;
	b=leWt2RNK1hS0wHbUcEaIst6vOo2t4mEniVTm1P+IuW1dyJMIm2A/9bcWVZQB4H5QGc
	6n+hLbKaeM8A95Z/6/Z2wqhxHEQ5lXKmDZ9KqPk6npsoG7EZilx4wo7Er9gJvTMPbaQG
	4SxepJ6OZGLFisrF4tYIex2YuABjDT1YApLU4THyhNqYdXhpogbKo1rs9eUljFIYyhVm
	djurerP2UrvNbCidsG9/yyWKoHcs6U/JcATstsnRBHAdg7sz85FkI//pUMCtpfV9R1lW
	VG4Y5p5udSipmZgP/8ijXzCC+CKsHQIonwmsrGW17baxnYiGEKt+QDCIHKTjKo/6yQ4/
	xBnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=7k6XjcU3wTGe7XRe/qamHW4gtnPNppjPeJcHB8o3mx4=;
	b=D8xdOiY9WoMgLTr4EP1hyO2L1TiVX1mSg11Bl3BRHM0HAq0RW+apZ4blgEbFek62GP
	AeUysSv0mIdb7VtVQvn529XasrRxkIIIQst6qDtff3ad5swWl7J5Nrh/t8S0+be1wy1K
	5BMdD0hyeMSAxhLpvZWyF+I1/ApL7Z8grptlyXdbn7YRcGg5cJ4/EFsi7rvEMdixDy5Z
	/F8qq3fzqIi0fqfF9SYpsomUQxwvzPU3grHsQBfi2nwkvjl+qjik62isPvLfZKD18fUo
	HkBk+d4I2f16y0F8pZCqVMJt4+GfXTFlOJyqjt2k8KMQ3jDOPJV8nZVCRW0w7H1x+85y
	3N3g==
X-Gm-Message-State: AIkVDXKJ6eOgZF3st6gOH63Gt71+4dnrdAP26jMMnaMaNo6qX4bdmwyVJQxhyb6xNxrmubr9TeuKIHYd9HK9eg==
X-Received: by 10.200.40.242 with SMTP id j47mr31640614qtj.24.1485327385490;
	Tue, 24 Jan 2017 22:56:25 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.245 with HTTP; Tue, 24 Jan 2017 22:56:25 -0800 (PST)
In-Reply-To: <CAPeXnHuMxXqHDs3W_HoFvsJVNBMYjGqp+UgGL7j5SRwSBnzx6w@mail.gmail.com>
References: <20170124003601.24612-1-mjg59@coreos.com>
	<20170124003601.24612-5-mjg59@coreos.com>
	<411c7ef8-85a2-afd8-7446-0fd8d3d98616@gmail.com>
	<CAPeXnHvEWz_3Dwmkqn+y3SBRKuQB=SdBK+4x-NmZnc1LbGagJA@mail.gmail.com>
	<f3b6b1cf-5266-de41-6956-156671776404@gmail.com>
	<CAPeXnHsLX8G+YmFm_XrgxiZKjkZ0RR8TKZ2bMqunft4RerofCw@mail.gmail.com>
	<a0381e34-c561-e5a7-459e-68cc49f0435a@gmail.com>
	<CAPeXnHuMxXqHDs3W_HoFvsJVNBMYjGqp+UgGL7j5SRwSBnzx6w@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Wed, 25 Jan 2017 09:56:25 +0300
Message-ID: <CAA91j0WLKLSFnGzOnuEvV5N9ec3LLxv0bUYTdkbZjSac+nmVsw@mail.gmail.com>
Subject: Re: [PATCH 4/4] Allow protocol to be separated from host with a
	semicolon
To: Matthew Garrett <mjg59@coreos.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::241
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Jan 2017 06:56:28 -0000

On Wed, Jan 25, 2017 at 7:25 AM, Matthew Garrett <mjg59@coreos.com> wrote:
> On Tue, Jan 24, 2017 at 8:15 PM, Andrei Borzenkov <arvidjaar@gmail.com> w=
rote:
>> 25.01.2017 07:06, Matthew Garrett =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>> I don't understand - grub_net_open_real() already handles this case:
>>
>> Because bootfile from DHCP packet is not used to set device part of
>> $prefix. Setting bootfile to (http,host)filename will end up with full
>> prefix "(tftp,$next_ip)(http,host)base-name-of-filename". If you mean
>> something different, please explain.
>
> If prefix isn't set then won't bootfile be interpreted as the device plus=
 file?
>

No. That would mean "parsing URI" that I mentioned.

>>> Because we ship prebuilt images but don't know what IP addresses users
>>> will be using for their deployment servers.
>>>
>>
>> I can think about implementing URI parsing (somewhat in line with UEFI
>> HTTPboot spec) and/or supporting partial $prefix that sets only
>> protocol, something like "grub-mknetdir --prefix=3D(http,)", where serve=
r
>> part is filled from DHCP ACK.
>
> We need the ability to pass port as well, so that would still be insuffic=
ient.

Good. So start with design proposal that is extensible enough.

But TBH - all of this can already be implemented using grub scripting.
Use custom DHCP options or parse bootfile using regex. No code changes
is needed - we support generic scripting for a reason.

