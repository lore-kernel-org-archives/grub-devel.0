Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asqLT-00043i-M5
	for mharc-grub-devel@gnu.org; Wed, 20 Apr 2016 07:30:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38856)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1asqLP-0003xV-V4
	for grub-devel@gnu.org; Wed, 20 Apr 2016 07:30:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1asqLL-00085f-R9
	for grub-devel@gnu.org; Wed, 20 Apr 2016 07:30:55 -0400
Received: from mail-yw0-x230.google.com ([2607:f8b0:4002:c05::230]:35272)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1asqLL-00085T-KX
	for grub-devel@gnu.org; Wed, 20 Apr 2016 07:30:51 -0400
Received: by mail-yw0-x230.google.com with SMTP id g133so43819105ywb.2
	for <grub-devel@gnu.org>; Wed, 20 Apr 2016 04:30:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=2YPhfRK7L7miIEohul/A1Vr/0Xfdi7PmPDBo9ry9++I=;
	b=YxVosMlACpr7e6hIpWP3otUJcbLC++VT9bkouZ2y1DhwFilFeoBa3WfJqjPmdbFS33
	RTpZHGpj7zE5oPMYqg6DbKxV4ub7TSWOFyn1L2FMP14jteOFZsIQrKH0ej0vTDajowvO
	M2zU0VTG7mmNQAz+qkNjFPbCrUlt+3Zexr0i8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=2YPhfRK7L7miIEohul/A1Vr/0Xfdi7PmPDBo9ry9++I=;
	b=VktF9lSCHnpwCpZaEJSHHfVCtG7MrOTWmGDUwYcH1NeJhd1g0E5xzS/KZLIZve0Yi1
	SFh4Vvs5KRrI/5QHElLL+mdqFNvJfWZm3DlG5xx5vbJd3218pCnu6Tg7HTv7ovVWePAq
	WGfcibGwBxeT4V1N7TZv1uc2IXhXrkAHVmF0oNtKn2hND2tU4+XgXbrUNQylTqmnhyrt
	L0n2GBAsoAA7LWhxu8Y5f43picaT7ORzCb3dRRnLdMmiUKmuIZ7n4Jmw4ZkxfIj9yte4
	t9+iQOGzUmieAz0opOFtGcaDbnztjXXqgyXMm07XtTvYcmbl0o/gJZSRhtybKBY3CPaU
	0oHQ==
X-Gm-Message-State: AOPr4FWPWWFc9CPfxbgHkIdg2NXGuPv3bPihW/HNIc9fNIXFAJozBuOHpKzL0ijL2zB67mCCCoAXBFh7sE7izbMp
MIME-Version: 1.0
X-Received: by 10.13.252.197 with SMTP id m188mr4877714ywf.281.1461151850818; 
	Wed, 20 Apr 2016 04:30:50 -0700 (PDT)
Received: by 10.129.129.195 with HTTP; Wed, 20 Apr 2016 04:30:50 -0700 (PDT)
In-Reply-To: <CAA91j0XchYwweaL=gD_kezOxCuO=JQQf9vxf=xXyseRWEmSDpg@mail.gmail.com>
References: <CAEHm_sgTgN8oVPy1VcqvBuginSBXQyQUegSJEq_70-nhDbRe4w@mail.gmail.com>
	<CAA91j0XchYwweaL=gD_kezOxCuO=JQQf9vxf=xXyseRWEmSDpg@mail.gmail.com>
Date: Wed, 20 Apr 2016 12:30:50 +0100
Message-ID: <CALrw=nHPCn89asOsDzn0R0YCMQhvgGPzOvmq2cr+eaJsFdM-JA@mail.gmail.com>
Subject: Re: verify not supporting all OpenPGP signature packets?
From: Ignat Korchagin <ignat@cloudflare.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::230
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
X-List-Received-Date: Wed, 20 Apr 2016 11:30:57 -0000

And http://lists.gnu.org/archive/html/grub-devel/2016-04/msg00040.html


On Wed, Apr 20, 2016 at 11:11 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> http://lists.gnu.org/archive/html/grub-devel/2016-03/msg00294.html
>
> On Wed, Apr 20, 2016 at 4:59 AM, Charles Duffy <charles@dyfis.net> wrote:
>> Howdy --
>>
>> When trying to validate a signature produced by the Go standard-library
>> OpenPGP implementation, I get the following:
>>
>> grub> verify_detached /test /test.sig
>> error: public key 00000000 not found.
>>
>> GnuPG verifies this same signature successfully. On investigation, there
>> appear to be two differences, and I haven't yet narrowed down which one is
>> relevant. Comparing the output of pgpdump between a working signature and a
>> broken one:
>>
>> ## This works in GnuPG but not GRUB2's verify
>> New: Signature Packet(tag 2)(284 bytes)
>>         Ver 4 - new
>>         Sig type - Signature of a binary document(0x00).
>>         Pub alg - RSA Encrypt or Sign(pub 1)
>>         Hash alg - SHA256(hash 8)
>>         Hashed Sub: signature creation time(sub 2)(4 bytes)
>>                 Time - Tue Apr 19 20:01:19 CDT 2016
>>         Hashed Sub: issuer key ID(sub 16)(8 bytes)
>>                 Key ID - 0x18C4A5DFD888B456
>>         Hash left 2 bytes - e8 64
>>         RSA m^d mod n(2048 bits) - ...
>>                 -> PKCS-1
>>
>> ## This works in both
>> Old: Signature Packet(tag 2)(284 bytes)
>>         Ver 4 - new
>>         Sig type - Signature of a binary document(0x00).
>>         Pub alg - RSA Encrypt or Sign(pub 1)
>>         Hash alg - SHA1(hash 2)
>>         Hashed Sub: signature creation time(sub 2)(4 bytes)
>>                 Time - Tue Apr 19 20:43:04 CDT 2016
>>         Sub: issuer key ID(sub 16)(8 bytes)
>>                 Key ID - 0xD452F94A220096E4
>>         Hash left 2 bytes - 43 69
>>         RSA m^d mod n(2046 bits) - ...
>>                 -> PKCS-1
>>
>> The visible differences here (other than the hash algorithm, for which both
>> are known to be supported) are whether the key id subpacket is hashed, and
>> whether the 0x40 CTB flag is set.
>>
>> Is there any upstream knowledge here, so I don't go chasing down false
>> paths?
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

