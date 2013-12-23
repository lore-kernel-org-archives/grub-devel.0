Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vv5ZW-0000IS-Ty
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 08:29:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39131)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv5ZT-0000He-QG
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:29:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv5ZS-0003qv-QF
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:29:23 -0500
Received: from mail-wg0-x232.google.com ([2a00:1450:400c:c00::232]:51506)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv5ZS-0003qm-K6
	for grub-devel@gnu.org; Mon, 23 Dec 2013 08:29:22 -0500
Received: by mail-wg0-f50.google.com with SMTP id a1so4804282wgh.17
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 05:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=L+JTvbmd4LeWwGn6t8zP8xBGwfuZdTnIxYpYFaJU/h0=;
	b=HgCxnqlrUj+PAxi7kzrRxQkHHOQQtmfcAwvhycst1Cj6DovxLb5Zo3wbZhPeL2qlQ6
	Z5RWLtmomefrosdDwiFVN5zqiw3622SdpCv4PzK6EyfCxezEKkJb2BGJ2GobKo1K8NNW
	2mOQYfyi5xcEA/pzaQKjo8PrV6ZB+UVh3iG90XI9cz6SoJjJQVlFv8ihFhaB4SPSHQIj
	COu96QhBILn5rJpdYskzczCndJu1Udd5jE5Dokf5BFoeVuUpHqjZ6qgb2QJlE5YzSvrB
	a/w5Qwfl7RwgxMm1CpsGjtgttaf1m6Fn1P9qtITBYzOxHGfJCibGXDJt8P+CWLtHJ4GN
	ZfSQ==
MIME-Version: 1.0
X-Received: by 10.180.74.174 with SMTP id u14mr18891661wiv.45.1387805361117;
	Mon, 23 Dec 2013 05:29:21 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Mon, 23 Dec 2013 05:29:21 -0800 (PST)
In-Reply-To: <CAEaD8JPTHGRa-C8eQy8kU6u-5DMt+p54fS=yBys-6xygEHL-pA@mail.gmail.com>
References: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
	<CAEaD8JPTHGRa-C8eQy8kU6u-5DMt+p54fS=yBys-6xygEHL-pA@mail.gmail.com>
Date: Mon, 23 Dec 2013 17:29:21 +0400
Message-ID: <CAA91j0XE5ZqBwbk6X46Tn1vfXchpudL6V9SgY=XCKOQaeh0gRw@mail.gmail.com>
Subject: Re: "Decompressor is too big" building i386-pc image on Cygwin
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::232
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
X-List-Received-Date: Mon, 23 Dec 2013 13:29:25 -0000

On Mon, Dec 23, 2013 at 5:16 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> coyld you objdunp lzma_decompressor.image ?
>

Any specific options? Or I can just e-mail it to you (~6K)

> On Dec 23, 2013 1:43 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:
>>
>> bor@server ~/grub-2.02~beta1
>> $ ./grub-mkimage -d grub-core -O i386-pc -o grub.img
>> ./grub-mkimage: error: Decompressor is too big.
>>
>> bor@server ~/grub-2.02~beta1
>> $ ls -l grub-core/*_decompress.img
>> -rwxr-xr-x 1 bor None 3604 Dec 23 15:53 grub-core/lzma_decompress.img
>>
>> bor@server ~/grub-2.02~beta1
>> $
>>
>> Well, 3604 is indeed more than size it checks (0x9000 - 0x8200 ==
>> 3584). As I definitely can use beta1 on Linux for the same platform,
>> it looks like Cygwin related?
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

