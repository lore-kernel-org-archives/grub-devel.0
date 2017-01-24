Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVve6-0003uH-JP
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 02:36:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cVve4-0003t5-BV
	for grub-devel@gnu.org; Tue, 24 Jan 2017 02:36:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cVve3-0002xM-HV
	for grub-devel@gnu.org; Tue, 24 Jan 2017 02:36:00 -0500
Received: from mail-qt0-x22a.google.com ([2607:f8b0:400d:c0d::22a]:33577)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cVve3-0002xF-DF
	for grub-devel@gnu.org; Tue, 24 Jan 2017 02:35:59 -0500
Received: by mail-qt0-x22a.google.com with SMTP id v23so167826150qtb.0
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 23:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=VyjGUQxYnuASp8hACbzw0QBi4R/RvjBhfVbNeAoCjD4=;
	b=HZivKIKUR0nLKDtODRDHC1WE8UWWKHCzFbrz61rd7D810JsgatE0CA6PYd76tydrNI
	wjAWJYW69hqWGyR/PQrH8PerSHUJSXtFb00mUjFCVmLIpivOluXKAaFVLaOJPwCwYrHh
	ltJoSfnT2I3ZPEoXlsbiJjCYu4zVSKxdl+M8ChHKwyDvWDUfwgxuUKNw4yomB5OsMbUh
	gR2EgEWV8khTjdL6NvQ3+zgAGk6UA/0vx6rqZhi9whrFabYO8h7E70shNVzFG616+N1X
	Uvkoa+YrO/WFsseerb+Yu9djkiWm+/uNZTUter4JT4Xkfp/ncfHOGOPLWRQbvrGSnA9V
	VWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=VyjGUQxYnuASp8hACbzw0QBi4R/RvjBhfVbNeAoCjD4=;
	b=CSKkWS1ieBcDHktsNU5JYC3rHG1/O0pHxs4IOZEqW4sECFJxqUP2FsCatd+0g8FGOW
	xFyCqhJl2Upr6U7+TOHgL5m/f+c5Q2mQeUciJ5vVAZE+SZGJgYq8RDzUnAVmccjZ9VKW
	iL//BWNb9ZjdjMd+6rlrpSt/DQiquQ4rYFtVb2L0pKn7gl9MFuI3ZvRd/dBIM7oEml/S
	/XJvgVI5AWo0cZEkcDrLA1PpRQOVuM5cUfstnbV5L5Y341SuPRLgwMM/ALB74naSI/Yv
	IjK1zsc5H86ch7V6NGfOHHu5VXuCD6BnEeYY1StGtK+2QEcDosgjBA0H0MBNnNi52NCo
	htzw==
X-Gm-Message-State: AIkVDXIWpusJ8r14i3qDtcEYDTQVEOJI9lDMzn/wCE+pvfqK01i36bH+jvMmW6pfbBbadlmhPqQxp7nFh5nbDA==
X-Received: by 10.237.61.8 with SMTP id g8mr28037946qtf.91.1485243358756; Mon,
	23 Jan 2017 23:35:58 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.245 with HTTP; Mon, 23 Jan 2017 23:35:58 -0800 (PST)
In-Reply-To: <CAEYzJUHqDD8QuBOoSPZWcC3KUV_3NN_-GWvALB+wrj-Jt=bVbA@mail.gmail.com>
References: <CAEYzJUFJgPEYTHw5-JWuuJHyyhAJzgDmaPVmF6oBvYgzKpMCog@mail.gmail.com>
	<CAEaD8JNtu0fDb8bj8L_ZNfX_b=dsMW48xv6CNBTnQVn=Tpr7wQ@mail.gmail.com>
	<CAEYzJUHqDD8QuBOoSPZWcC3KUV_3NN_-GWvALB+wrj-Jt=bVbA@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Tue, 24 Jan 2017 10:35:58 +0300
Message-ID: <CAA91j0Xdu=ev_1wvu_E=ykaufCjiRWQEHUxO1WepKTG94YHN5g@mail.gmail.com>
Subject: Re: Why is stdint.h so little used?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::22a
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
X-List-Received-Date: Tue, 24 Jan 2017 07:36:01 -0000

On Tue, Jan 24, 2017 at 10:08 AM, Bj=C3=B8rn Forsman <bjorn.forsman@gmail.c=
om> wrote:
> On 24 January 2017 at 02:33, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>> All files in posix_wrap are only for porting code to GRUB with little
>> modification. No GRUB-specific code should use it.
>
> That only explains half of it :-)
>
> What is better about writing grub_uint32_t instead of uint32_t? (To me
> it looks like a pointless indirection.)
>

GRUB boot time code is built without any standard headers at all, so
there is absolutely no difference between defining grub_uint32_t or
uint32_t, in both cases it must be defined in one of grub headers.
There is no indirection at all, because no uint32_t exists. For your
project you can add defines to avoid non-functional changes and then
simply do mass replace ones when porting is complete :)

