Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asp6g-0000cw-SW
	for mharc-grub-devel@gnu.org; Wed, 20 Apr 2016 06:11:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45980)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asp6e-0000WX-3x
	for grub-devel@gnu.org; Wed, 20 Apr 2016 06:11:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asp6c-0003kl-TV
	for grub-devel@gnu.org; Wed, 20 Apr 2016 06:11:36 -0400
Received: from mail-ig0-x22b.google.com ([2607:f8b0:4001:c05::22b]:37746)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1asp6c-0003kS-Lz
	for grub-devel@gnu.org; Wed, 20 Apr 2016 06:11:34 -0400
Received: by mail-ig0-x22b.google.com with SMTP id g8so43890354igr.0
	for <grub-devel@gnu.org>; Wed, 20 Apr 2016 03:11:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=dwhP2C/grGG6EyImEfCUEbPT+WX4fjxVJBzWSEaOMd0=;
	b=J8X8GReRGRIOWW8iTlN1IQqZjV7wH6J+1t4330WMEdTX1+/I6inm2nFS6eNLEu0rGI
	RjzJ2tVoPLvcZegleaSAfkQraa0xfy2lOyeM5u4vXrXxahynoSgn5+zoOPbx7XYNCOhX
	NYuM1OhxQe5mOAiB1csUkCz3k/INd0xnkejRqbG092EHmTgWIdcOsWI5Y7fKLdGaWOzO
	y2G/ah+Sd0OjPFB7tN2t0KQQB0qcG3taIgtMWxqTzQQfS1yPtG5lGttJXfuPJIT4CzdU
	SNJe7g/MKAja79sRnC/iPgiLiLbA4h/saFpQEjZleIq0RtsImI9WeM6B1DRq7uSsAtoT
	18hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=dwhP2C/grGG6EyImEfCUEbPT+WX4fjxVJBzWSEaOMd0=;
	b=VuZvKonzElqsJXlGQfJ0Kge9xyADbaODCYKxzg62cO1yKFeTUJp4BzXeNSGQzyIqHd
	ROe2SaHtsjQ5vzKmcMcV43bS8tPDTQD3k0vb/z+BFF40U4TwyCM5m6yK5Q1E7GjAn7+I
	g5Y6+k6P1K3xsnDIoqJnHH6XHzyFrk7uWyEHf0HehfEWk0/B0UU67E5ZHXqMkw3IxMh8
	6DozRxEjKA4L433M6jcXdhbFRmcvQPcbqGmwsvmlrfZiDypCVHdrbq1dB/aEyYHn7++g
	lHfVA7JnBCE1g9OvtrhnBCqA5eNJ+qyiQs9AEcfBja5llBEAgoQyx0xrvuVtPz1Fn4Zm
	8aWQ==
X-Gm-Message-State: AOPr4FXiwZ/4JoVCgnotnXx2Jgt3xSb4PY/9/zkGOmIgz+jlGIOK3eq2OQCvTsws0KBg1Pop7yN3peu0ubohEA==
MIME-Version: 1.0
X-Received: by 10.50.228.171 with SMTP id sj11mr2593727igc.55.1461147093560;
	Wed, 20 Apr 2016 03:11:33 -0700 (PDT)
Received: by 10.107.6.145 with HTTP; Wed, 20 Apr 2016 03:11:33 -0700 (PDT)
In-Reply-To: <CAEHm_sgTgN8oVPy1VcqvBuginSBXQyQUegSJEq_70-nhDbRe4w@mail.gmail.com>
References: <CAEHm_sgTgN8oVPy1VcqvBuginSBXQyQUegSJEq_70-nhDbRe4w@mail.gmail.com>
Date: Wed, 20 Apr 2016 13:11:33 +0300
Message-ID: <CAA91j0XchYwweaL=gD_kezOxCuO=JQQf9vxf=xXyseRWEmSDpg@mail.gmail.com>
Subject: Re: verify not supporting all OpenPGP signature packets?
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::22b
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
X-List-Received-Date: Wed, 20 Apr 2016 10:11:37 -0000

http://lists.gnu.org/archive/html/grub-devel/2016-03/msg00294.html

On Wed, Apr 20, 2016 at 4:59 AM, Charles Duffy <charles@dyfis.net> wrote:
> Howdy --
>
> When trying to validate a signature produced by the Go standard-library
> OpenPGP implementation, I get the following:
>
> grub> verify_detached /test /test.sig
> error: public key 00000000 not found.
>
> GnuPG verifies this same signature successfully. On investigation, there
> appear to be two differences, and I haven't yet narrowed down which one is
> relevant. Comparing the output of pgpdump between a working signature and a
> broken one:
>
> ## This works in GnuPG but not GRUB2's verify
> New: Signature Packet(tag 2)(284 bytes)
>         Ver 4 - new
>         Sig type - Signature of a binary document(0x00).
>         Pub alg - RSA Encrypt or Sign(pub 1)
>         Hash alg - SHA256(hash 8)
>         Hashed Sub: signature creation time(sub 2)(4 bytes)
>                 Time - Tue Apr 19 20:01:19 CDT 2016
>         Hashed Sub: issuer key ID(sub 16)(8 bytes)
>                 Key ID - 0x18C4A5DFD888B456
>         Hash left 2 bytes - e8 64
>         RSA m^d mod n(2048 bits) - ...
>                 -> PKCS-1
>
> ## This works in both
> Old: Signature Packet(tag 2)(284 bytes)
>         Ver 4 - new
>         Sig type - Signature of a binary document(0x00).
>         Pub alg - RSA Encrypt or Sign(pub 1)
>         Hash alg - SHA1(hash 2)
>         Hashed Sub: signature creation time(sub 2)(4 bytes)
>                 Time - Tue Apr 19 20:43:04 CDT 2016
>         Sub: issuer key ID(sub 16)(8 bytes)
>                 Key ID - 0xD452F94A220096E4
>         Hash left 2 bytes - 43 69
>         RSA m^d mod n(2046 bits) - ...
>                 -> PKCS-1
>
> The visible differences here (other than the hash algorithm, for which both
> are known to be supported) are whether the key id subpacket is hashed, and
> whether the 0x40 CTB flag is set.
>
> Is there any upstream knowledge here, so I don't go chasing down false
> paths?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

